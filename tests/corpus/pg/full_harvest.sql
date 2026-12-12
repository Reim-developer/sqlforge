-- PostgreSQL regression full harvest.
-- Statements extracted from the PostgreSQL 19.0
-- regression suite (src/test/regress/sql, tag
-- REL_19_0) by tools/extract_pg_regress.py.
-- PostgreSQL License; see the PostgreSQL source
-- distribution for the license text.
-- Includes known gaps: tools/pg_differential.py
-- --full measures them as unclassified divergences.
-- The gated shard is statements-*.sql in this
-- directory; the gap inventory is
-- tools/pg_known_gaps.txt.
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
-- source: update.sql:35
UPDATE update_test t SET t.b = t.b + 10 WHERE t.a = 10;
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
--#
-- source: update.sql:205
ALTER TABLE part_b_10_b_20 ATTACH PARTITION part_c_100_200 FOR VALUES FROM (100) TO (200);
--#
-- source: update.sql:207
CREATE TABLE part_c_1_100 (e varchar, d int, c numeric, b bigint, a text);
--#
-- source: update.sql:208
ALTER TABLE part_b_10_b_20 ATTACH PARTITION part_c_1_100 FOR VALUES FROM (1) TO (100);
--#
-- source: update.sql:212
:init_range_parted;
--#
-- source: update.sql:213
:show_data;
--#
-- source: update.sql:216
EXPLAIN (costs off) UPDATE range_parted set c = c - 50 WHERE c > 97;
--#
-- source: update.sql:219
UPDATE part_c_100_200 set c = c - 20, d = c WHERE c = 105;
--#
-- source: update.sql:222
UPDATE part_b_10_b_20 set a = 'a';
--#
-- source: update.sql:224
UPDATE range_parted set d = d - 10 WHERE d > 10;
--#
-- source: update.sql:226
UPDATE range_parted set e = d;
--#
-- source: update.sql:228
UPDATE part_c_1_100 set c = c + 20 WHERE c = 98;
--#
-- source: update.sql:230
UPDATE part_b_10_b_20 set c = c + 20 returning c, b, a;
--#
-- source: update.sql:234
UPDATE part_b_10_b_20 set b = b - 6 WHERE c > 116 returning *;
--#
-- source: update.sql:236
UPDATE range_parted set b = b - 6 WHERE c > 116 returning a, b + c;
--#
-- source: update.sql:241
CREATE TABLE mintab(c1 int);
--#
-- source: update.sql:242
INSERT into mintab VALUES (120);
--#
-- source: update.sql:245
CREATE VIEW upview AS SELECT * FROM range_parted WHERE (select c > c1 FROM mintab) WITH CHECK OPTION;
--#
-- source: update.sql:247
UPDATE upview set c = 199 WHERE b = 4;
--#
-- source: update.sql:249
UPDATE upview set c = 120 WHERE b = 4;
--#
-- source: update.sql:251
UPDATE upview set a = 'b', b = 15, c = 120 WHERE b = 4;
--#
-- source: update.sql:253
UPDATE upview set a = 'b', b = 15 WHERE b = 4;
--#
-- source: update.sql:258
DROP VIEW upview;
--#
-- source: update.sql:262
UPDATE range_parted set c = 95 WHERE a = 'b' and b > 10 and c > 100 returning (range_parted), *;
--#
-- source: update.sql:269
CREATE FUNCTION trans_updatetrigfunc() RETURNS trigger LANGUAGE plpgsql AS
$$
  begin
    raise notice 'trigger = %, old table = %, new table = %',
                 TG_NAME,
                 (select string_agg(old_table::text, ', ' ORDER BY a) FROM old_table),
                 (select string_agg(new_table::text, ', ' ORDER BY a) FROM new_table);
    return null;
  end;
$$;
--#
-- source: update.sql:280
CREATE TRIGGER trans_updatetrig
  AFTER UPDATE ON range_parted REFERENCING OLD TABLE AS old_table NEW TABLE AS new_table
  FOR EACH STATEMENT EXECUTE PROCEDURE trans_updatetrigfunc();
--#
-- source: update.sql:284
UPDATE range_parted set c = (case when c = 96 then 110 else c + 1 end ) WHERE a = 'b' and b > 10 and c >= 96;
--#
-- source: update.sql:291
CREATE TRIGGER trans_deletetrig
  AFTER DELETE ON range_parted REFERENCING OLD TABLE AS old_table
  FOR EACH STATEMENT EXECUTE PROCEDURE trans_updatetrigfunc();
--#
-- source: update.sql:294
CREATE TRIGGER trans_inserttrig
  AFTER INSERT ON range_parted REFERENCING NEW TABLE AS new_table
  FOR EACH STATEMENT EXECUTE PROCEDURE trans_updatetrigfunc();
--#
-- source: update.sql:297
UPDATE range_parted set c = c + 50 WHERE a = 'b' and b > 10 and c >= 96;
--#
-- source: update.sql:299
DROP TRIGGER trans_deletetrig ON range_parted;
--#
-- source: update.sql:300
DROP TRIGGER trans_inserttrig ON range_parted;
--#
-- source: update.sql:310
CREATE FUNCTION func_parted_mod_b() RETURNS trigger AS $$
BEGIN
   NEW.b = NEW.b + 1;
   return NEW;
END $$ language plpgsql;
--#
-- source: update.sql:315
CREATE TRIGGER trig_c1_100 BEFORE UPDATE OR INSERT ON part_c_1_100
   FOR EACH ROW EXECUTE PROCEDURE func_parted_mod_b();
--#
-- source: update.sql:317
CREATE TRIGGER trig_d1_15 BEFORE UPDATE OR INSERT ON part_d_1_15
   FOR EACH ROW EXECUTE PROCEDURE func_parted_mod_b();
--#
-- source: update.sql:319
CREATE TRIGGER trig_d15_20 BEFORE UPDATE OR INSERT ON part_d_15_20
   FOR EACH ROW EXECUTE PROCEDURE func_parted_mod_b();
--#
-- source: update.sql:322
UPDATE range_parted set c = (case when c = 96 then 110 else c + 1 end) WHERE a = 'b' and b > 10 and c >= 96;
--#
-- source: update.sql:332
UPDATE range_parted set b = 15 WHERE b = 1;
--#
-- source: update.sql:335
DROP TRIGGER trans_updatetrig ON range_parted;
--#
-- source: update.sql:336
DROP TRIGGER trig_c1_100 ON part_c_1_100;
--#
-- source: update.sql:337
DROP TRIGGER trig_d1_15 ON part_d_1_15;
--#
-- source: update.sql:338
DROP TRIGGER trig_d15_20 ON part_d_15_20;
--#
-- source: update.sql:339
DROP FUNCTION func_parted_mod_b();
--#
-- source: update.sql:344
ALTER TABLE range_parted ENABLE ROW LEVEL SECURITY;
--#
-- source: update.sql:345
CREATE USER regress_range_parted_user;
--#
-- source: update.sql:346
GRANT ALL ON range_parted, mintab TO regress_range_parted_user;
--#
-- source: update.sql:347
CREATE POLICY seeall ON range_parted AS PERMISSIVE FOR SELECT USING (true);
--#
-- source: update.sql:348
CREATE POLICY policy_range_parted ON range_parted for UPDATE USING (true) WITH CHECK (c % 2 = 0);
--#
-- source: update.sql:351
SET SESSION AUTHORIZATION regress_range_parted_user;
--#
-- source: update.sql:354
UPDATE range_parted set a = 'b', c = 151 WHERE a = 'a' and c = 200;
--#
-- source: update.sql:356
RESET SESSION AUTHORIZATION;
--#
-- source: update.sql:358
CREATE FUNCTION func_d_1_15() RETURNS trigger AS $$
BEGIN
   NEW.c = NEW.c + 1; -- Make even numbers odd, or vice versa
   return NEW;
END $$ LANGUAGE plpgsql;
--#
-- source: update.sql:363
CREATE TRIGGER trig_d_1_15 BEFORE INSERT ON part_d_1_15
   FOR EACH ROW EXECUTE PROCEDURE func_d_1_15();
--#
-- source: update.sql:380
UPDATE range_parted set a = 'b', c = 150 WHERE a = 'a' and c = 200;
--#
-- source: update.sql:384
DROP TRIGGER trig_d_1_15 ON part_d_1_15;
--#
-- source: update.sql:385
DROP FUNCTION func_d_1_15();
--#
-- source: update.sql:390
CREATE POLICY policy_range_parted_subplan on range_parted
    AS RESTRICTIVE for UPDATE USING (true)
    WITH CHECK ((SELECT range_parted.c <= c1 FROM mintab));
--#
-- source: update.sql:395
UPDATE range_parted set a = 'b', c = 122 WHERE a = 'a' and c = 200;
--#
-- source: update.sql:397
UPDATE range_parted set a = 'b', c = 120 WHERE a = 'a' and c = 200;
--#
-- source: update.sql:403
CREATE POLICY policy_range_parted_wholerow on range_parted AS RESTRICTIVE for UPDATE USING (true)
   WITH CHECK (range_parted = row('b', 10, 112, 1, NULL)::range_parted);
--#
-- source: update.sql:407
UPDATE range_parted set a = 'b', c = 112 WHERE a = 'a' and c = 200;
--#
-- source: update.sql:412
UPDATE range_parted set a = 'b', c = 116 WHERE a = 'a' and c = 200;
--#
-- source: update.sql:416
DROP POLICY policy_range_parted ON range_parted;
--#
-- source: update.sql:417
DROP POLICY policy_range_parted_subplan ON range_parted;
--#
-- source: update.sql:418
DROP POLICY policy_range_parted_wholerow ON range_parted;
--#
-- source: update.sql:419
REVOKE ALL ON range_parted, mintab FROM regress_range_parted_user;
--#
-- source: update.sql:420
DROP USER regress_range_parted_user;
--#
-- source: update.sql:421
DROP TABLE mintab;
--#
-- source: update.sql:429
CREATE FUNCTION trigfunc() returns trigger language plpgsql as
$$
  begin
    raise notice 'trigger = % fired on table % during %',
                 TG_NAME, TG_TABLE_NAME, TG_OP;
    return null;
  end;
$$;
--#
-- source: update.sql:438
CREATE TRIGGER parent_delete_trig
  AFTER DELETE ON range_parted for each statement execute procedure trigfunc();
--#
-- source: update.sql:440
CREATE TRIGGER parent_update_trig
  AFTER UPDATE ON range_parted for each statement execute procedure trigfunc();
--#
-- source: update.sql:442
CREATE TRIGGER parent_insert_trig
  AFTER INSERT ON range_parted for each statement execute procedure trigfunc();
--#
-- source: update.sql:446
CREATE TRIGGER c1_delete_trig
  AFTER DELETE ON part_c_1_100 for each statement execute procedure trigfunc();
--#
-- source: update.sql:448
CREATE TRIGGER c1_update_trig
  AFTER UPDATE ON part_c_1_100 for each statement execute procedure trigfunc();
--#
-- source: update.sql:450
CREATE TRIGGER c1_insert_trig
  AFTER INSERT ON part_c_1_100 for each statement execute procedure trigfunc();
--#
-- source: update.sql:454
CREATE TRIGGER d1_delete_trig
  AFTER DELETE ON part_d_1_15 for each statement execute procedure trigfunc();
--#
-- source: update.sql:456
CREATE TRIGGER d1_update_trig
  AFTER UPDATE ON part_d_1_15 for each statement execute procedure trigfunc();
--#
-- source: update.sql:458
CREATE TRIGGER d1_insert_trig
  AFTER INSERT ON part_d_1_15 for each statement execute procedure trigfunc();
--#
-- source: update.sql:461
CREATE TRIGGER d15_delete_trig
  AFTER DELETE ON part_d_15_20 for each statement execute procedure trigfunc();
--#
-- source: update.sql:463
CREATE TRIGGER d15_update_trig
  AFTER UPDATE ON part_d_15_20 for each statement execute procedure trigfunc();
--#
-- source: update.sql:465
CREATE TRIGGER d15_insert_trig
  AFTER INSERT ON part_d_15_20 for each statement execute procedure trigfunc();
--#
-- source: update.sql:470
UPDATE range_parted set c = c - 50 WHERE c > 97;
--#
-- source: update.sql:473
DROP TRIGGER parent_delete_trig ON range_parted;
--#
-- source: update.sql:474
DROP TRIGGER parent_update_trig ON range_parted;
--#
-- source: update.sql:475
DROP TRIGGER parent_insert_trig ON range_parted;
--#
-- source: update.sql:476
DROP TRIGGER c1_delete_trig ON part_c_1_100;
--#
-- source: update.sql:477
DROP TRIGGER c1_update_trig ON part_c_1_100;
--#
-- source: update.sql:478
DROP TRIGGER c1_insert_trig ON part_c_1_100;
--#
-- source: update.sql:479
DROP TRIGGER d1_delete_trig ON part_d_1_15;
--#
-- source: update.sql:480
DROP TRIGGER d1_update_trig ON part_d_1_15;
--#
-- source: update.sql:481
DROP TRIGGER d1_insert_trig ON part_d_1_15;
--#
-- source: update.sql:482
DROP TRIGGER d15_delete_trig ON part_d_15_20;
--#
-- source: update.sql:483
DROP TRIGGER d15_update_trig ON part_d_15_20;
--#
-- source: update.sql:484
DROP TRIGGER d15_insert_trig ON part_d_15_20;
--#
-- source: update.sql:491
insert into range_parted values ('c', 9);
--#
-- source: update.sql:493
update part_def set a = 'd' where a = 'c';
--#
-- source: update.sql:495
update part_def set a = 'a' where a = 'd';
--#
-- source: update.sql:501
UPDATE part_a_10_a_20 set a = 'ad' WHERE a = 'a';
--#
-- source: update.sql:503
UPDATE range_parted set a = 'ad' WHERE a = 'a';
--#
-- source: update.sql:504
UPDATE range_parted set a = 'bd' WHERE a = 'b';
--#
-- source: update.sql:508
UPDATE range_parted set a = 'a' WHERE a = 'ad';
--#
-- source: update.sql:509
UPDATE range_parted set a = 'b' WHERE a = 'bd';
--#
-- source: update.sql:513
DROP TABLE range_parted;
--#
-- source: update.sql:515
CREATE TABLE list_parted (
	a text,
	b int
) PARTITION BY list (a);
--#
-- source: update.sql:519
CREATE TABLE list_part1  PARTITION OF list_parted for VALUES in ('a', 'b');
--#
-- source: update.sql:520
CREATE TABLE list_default PARTITION OF list_parted default;
--#
-- source: update.sql:521
INSERT into list_part1 VALUES ('a', 1);
--#
-- source: update.sql:522
INSERT into list_default VALUES ('d', 10);
--#
-- source: update.sql:525
UPDATE list_default set a = 'a' WHERE a = 'd';
--#
-- source: update.sql:527
UPDATE list_default set a = 'x' WHERE a = 'd';
--#
-- source: update.sql:529
DROP TABLE list_parted;
--#
-- source: update.sql:534
create table utrtest (a int, b text) partition by list (a);
--#
-- source: update.sql:535
create table utr1 (a int check (a in (1)), q text, b text);
--#
-- source: update.sql:536
create table utr2 (a int check (a in (2)), b text);
--#
-- source: update.sql:537
alter table utr1 drop column q;
--#
-- source: update.sql:538
alter table utrtest attach partition utr1 for values in (1);
--#
-- source: update.sql:539
alter table utrtest attach partition utr2 for values in (2);
--#
-- source: update.sql:541
insert into utrtest values (1, 'foo')
  returning *, tableoid::regclass, xmin = pg_current_xact_id()::xid as xmin_ok;
--#
-- source: update.sql:543
insert into utrtest values (2, 'bar')
  returning *, tableoid::regclass, xmin = pg_current_xact_id()::xid as xmin_ok;
--#
-- source: update.sql:545
insert into utrtest values (2, 'bar')
  returning *, tableoid::regclass;
--#
-- source: update.sql:548
update utrtest set b = b || b from (values (1), (2)) s(x) where a = s.x
  returning *, tableoid::regclass, xmin = pg_current_xact_id()::xid as xmin_ok;
--#
-- source: update.sql:551
update utrtest set a = 3 - a from (values (1), (2)) s(x) where a = s.x
  returning *, tableoid::regclass, xmin = pg_current_xact_id()::xid as xmin_ok;
--#
-- source: update.sql:554
update utrtest set a = 3 - a from (values (1), (2)) s(x) where a = s.x
  returning *, tableoid::regclass;
--#
-- source: update.sql:557
delete from utrtest
  returning *, tableoid::regclass, xmax = pg_current_xact_id()::xid as xmax_ok;
--#
-- source: update.sql:560
drop table utrtest;
--#
-- source: update.sql:569
CREATE TABLE list_parted (a numeric, b int, c int8) PARTITION BY list (a);
--#
-- source: update.sql:570
CREATE TABLE sub_parted PARTITION OF list_parted for VALUES in (1) PARTITION BY list (b);
--#
-- source: update.sql:572
CREATE TABLE sub_part1(b int, c int8, a numeric);
--#
-- source: update.sql:573
ALTER TABLE sub_parted ATTACH PARTITION sub_part1 for VALUES in (1);
--#
-- source: update.sql:574
CREATE TABLE sub_part2(b int, c int8, a numeric);
--#
-- source: update.sql:575
ALTER TABLE sub_parted ATTACH PARTITION sub_part2 for VALUES in (2);
--#
-- source: update.sql:577
CREATE TABLE list_part1(a numeric, b int, c int8);
--#
-- source: update.sql:578
ALTER TABLE list_parted ATTACH PARTITION list_part1 for VALUES in (2,3);
--#
-- source: update.sql:580
INSERT into list_parted VALUES (2,5,50);
--#
-- source: update.sql:581
INSERT into list_parted VALUES (3,6,60);
--#
-- source: update.sql:582
INSERT into sub_parted VALUES (1,1,60);
--#
-- source: update.sql:583
INSERT into sub_parted VALUES (1,2,10);
--#
-- source: update.sql:587
UPDATE sub_parted set a = 2 WHERE c = 10;
--#
-- source: update.sql:591
SELECT tableoid::regclass::text, * FROM list_parted WHERE a = 2 ORDER BY 1;
--#
-- source: update.sql:592
UPDATE list_parted set b = c + a WHERE a = 2;
--#
-- source: update.sql:597
CREATE FUNCTION func_parted_mod_b() returns trigger as $$
BEGIN
   NEW.b = 2; -- This is changing partition key column.
   return NEW;
END $$ LANGUAGE plpgsql;
--#
-- source: update.sql:602
CREATE TRIGGER parted_mod_b before update on sub_part1
   for each row execute procedure func_parted_mod_b();
--#
-- source: update.sql:605
SELECT tableoid::regclass::text, * FROM list_parted ORDER BY 1, 2, 3, 4;
--#
-- source: update.sql:609
UPDATE list_parted set c = 70 WHERE b  = 1;
--#
-- source: update.sql:612
DROP TRIGGER parted_mod_b ON sub_part1;
--#
-- source: update.sql:616
CREATE OR REPLACE FUNCTION func_parted_mod_b() returns trigger as $$
BEGIN
   raise notice 'Trigger: Got OLD row %, but returning NULL', OLD;
   return NULL;
END $$ LANGUAGE plpgsql;
--#
-- source: update.sql:621
CREATE TRIGGER trig_skip_delete before delete on sub_part2
   for each row execute procedure func_parted_mod_b();
--#
-- source: update.sql:623
UPDATE list_parted set b = 1 WHERE c = 70;
--#
-- source: update.sql:626
DROP TRIGGER trig_skip_delete ON sub_part2;
--#
-- source: update.sql:634
CREATE TABLE non_parted (id int);
--#
-- source: update.sql:635
INSERT into non_parted VALUES (1), (1), (1), (2), (2), (2), (3), (3), (3);
--#
-- source: update.sql:636
UPDATE list_parted t1 set a = 2 FROM non_parted t2 WHERE t1.a = t2.id and a = 1;
--#
-- source: update.sql:638
DROP TABLE non_parted;
--#
-- source: update.sql:645
create or replace function dummy_hashint4(a int4, seed int8) returns int8 as
$$ begin return (a + seed); end; $$ language 'plpgsql' immutable;
--#
-- source: update.sql:647
create operator class custom_opclass for type int4 using hash as
operator 1 = , function 2 dummy_hashint4(int4, int8);
--#
-- source: update.sql:650
create table hash_parted (
	a int,
	b int
) partition by hash (a custom_opclass, b custom_opclass);
--#
-- source: update.sql:654
create table hpart1 partition of hash_parted for values with (modulus 2, remainder 1);
--#
-- source: update.sql:656
create table hpart3 partition of hash_parted for values with (modulus 8, remainder 0);
--#
-- source: update.sql:657
create table hpart4 partition of hash_parted for values with (modulus 8, remainder 4);
--#
-- source: update.sql:658
insert into hpart1 values (1, 1);
--#
-- source: update.sql:659
insert into hpart2 values (2, 5);
--#
-- source: update.sql:660
insert into hpart4 values (3, 4);
--#
-- source: update.sql:663
update hpart1 set a = 3, b=4 where a = 1;
--#
-- source: update.sql:665
update hash_parted set b = b - 1 where b = 1;
--#
-- source: update.sql:667
update hash_parted set b = b + 8 where b = 1;
--#
-- source: update.sql:671
drop operator class custom_opclass using hash;
--#
-- source: update.sql:672
drop function dummy_hashint4(a int4, seed int8);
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
    VALUES ('01'::varbit)
UNION
    SELECT n || '10'::varbit FROM t WHERE n < '100'::varbit
)
SELECT n FROM t;
--#
-- source: with.sql:43
CREATE RECURSIVE VIEW nums (n) AS
    VALUES (1)
UNION ALL
    SELECT n+1 FROM nums WHERE n < 5;
--#
-- source: with.sql:48
SELECT * FROM nums;
--#
-- source: with.sql:50
CREATE OR REPLACE RECURSIVE VIEW nums (n) AS
    VALUES (1)
UNION ALL
    SELECT n+1 FROM nums WHERE n < 6;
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
WITH RECURSIVE subdepartment AS
(
	
	SELECT id, parent_department, name FROM department WHERE name = 'A'

	UNION

	
	SELECT d.id, d.parent_department, d.name FROM department AS d
	INNER JOIN subdepartment AS sd ON d.parent_department = sd.id
)
SELECT * FROM subdepartment ORDER BY name;
--#
-- source: with.sql:234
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
-- source: with.sql:247
WITH q1(x,y) AS (
    SELECT hundred, sum(ten) FROM tenk1 GROUP BY hundred
  )
SELECT count(*) FROM q1 WHERE y > (SELECT sum(y)/100 FROM q1 qsub);
--#
-- source: with.sql:253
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
-- source: with.sql:265
SELECT * FROM vsubdepartment ORDER BY name;
--#
-- source: with.sql:268
SELECT pg_get_viewdef('vsubdepartment'::regclass);
--#
-- source: with.sql:269
SELECT pg_get_viewdef('vsubdepartment'::regclass, true);
--#
-- source: with.sql:272
CREATE VIEW sums_1_100 AS
WITH RECURSIVE t(n) AS (
    VALUES (1)
UNION ALL
    SELECT n+1 FROM t WHERE n < 100
)
SELECT sum(n) FROM t;
--#
-- source: with.sql:283
with recursive q as (
      select * from department
    union all
      (with x as (select * from q)
       select * from x)
    )
select * from q limit 24;
--#
-- source: with.sql:291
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
-- source: with.sql:304
WITH RECURSIVE t(i,j) AS (
	VALUES (1,2)
	UNION ALL
	SELECT t2.i, t.j+1 FROM
		(SELECT 2 AS i UNION ALL SELECT 3 AS i) AS t2
		JOIN t ON (t2.i = t.i+1))

	SELECT * FROM t;
--#
-- source: with.sql:316
CREATE TEMPORARY TABLE tree(
    id INTEGER PRIMARY KEY,
    parent_id INTEGER REFERENCES tree(id)
);
--#
-- source: with.sql:321
INSERT INTO tree
VALUES (1, NULL), (2, 1), (3,1), (4,2), (5,2), (6,2), (7,3), (8,3),
       (9,4), (10,4), (11,7), (12,7), (13,7), (14, 9), (15,11), (16,11);
--#
-- source: with.sql:328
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
SELECT t1.id, count(t2.*) FROM t AS t1 JOIN t AS t2 ON
	(t1.path[1] = t2.path[1] AND
	array_upper(t1.path,1) = 1 AND
	array_upper(t2.path,1) > 1)
	GROUP BY t1.id
	ORDER BY t1.id;
--#
-- source: with.sql:355
WITH RECURSIVE t(id, path) AS (
    VALUES(1,ARRAY[]::integer[])
UNION ALL
    SELECT tree.id, t.path || tree.id
    FROM tree JOIN t ON (tree.parent_id = t.id)
)
SELECT t1.id, t2.path, t2 FROM t AS t1 JOIN t AS t2 ON
(t1.id=t2.id);
--#
-- source: with.sql:364
CREATE TEMP TABLE duplicates (a INT NOT NULL);
--#
-- source: with.sql:365
INSERT INTO duplicates VALUES(1), (1);
--#
-- source: with.sql:369
WITH RECURSIVE cte (a) as (
	SELECT a FROM duplicates
	UNION
	SELECT a FROM cte
)
SELECT a FROM cte;
--#
-- source: with.sql:378
explain (costs off)
with x as materialized (select unique1 from tenk1 b)
select count(*) from tenk1 a
  where unique1 in (select * from x);
--#
-- source: with.sql:383
explain (costs off)
with x as materialized (insert into tenk1 default values returning unique1)
select count(*) from tenk1 a
  where unique1 in (select * from x);
--#
-- source: with.sql:390
explain (costs off)
with x as materialized (select unique1 from tenk1 b order by unique1)
select count(*) from tenk1 a
  where unique1 in (select * from x);
--#
-- source: with.sql:397
create temp table graph0( f int, t int, label text );
--#
-- source: with.sql:399
insert into graph0 values
	(1, 2, 'arc 1 -> 2'),
	(1, 3, 'arc 1 -> 3'),
	(2, 3, 'arc 2 -> 3'),
	(1, 4, 'arc 1 -> 4'),
	(4, 5, 'arc 4 -> 5');
--#
-- source: with.sql:406
explain (verbose, costs off)
with recursive search_graph(f, t, label) as (
	select * from graph0 g
	union all
	select g.*
	from graph0 g, search_graph sg
	where g.f = sg.t
) search depth first by f, t set seq
select * from search_graph order by seq;
--#
-- source: with.sql:416
with recursive search_graph(f, t, label) as (
	select * from graph0 g
	union all
	select g.*
	from graph0 g, search_graph sg
	where g.f = sg.t
) search depth first by f, t set seq
select * from search_graph order by seq;
--#
-- source: with.sql:425
with recursive search_graph(f, t, label) as (
	select * from graph0 g
	union distinct
	select g.*
	from graph0 g, search_graph sg
	where g.f = sg.t
) search depth first by f, t set seq
select * from search_graph order by seq;
--#
-- source: with.sql:434
explain (verbose, costs off)
with recursive search_graph(f, t, label) as (
	select * from graph0 g
	union all
	select g.*
	from graph0 g, search_graph sg
	where g.f = sg.t
) search breadth first by f, t set seq
select * from search_graph order by seq;
--#
-- source: with.sql:444
with recursive search_graph(f, t, label) as (
	select * from graph0 g
	union all
	select g.*
	from graph0 g, search_graph sg
	where g.f = sg.t
) search breadth first by f, t set seq
select * from search_graph order by seq;
--#
-- source: with.sql:453
with recursive search_graph(f, t, label) as (
	select * from graph0 g
	union distinct
	select g.*
	from graph0 g, search_graph sg
	where g.f = sg.t
) search breadth first by f, t set seq
select * from search_graph order by seq;
--#
-- source: with.sql:463
explain (verbose, costs off)
with recursive test as (
  select 1 as x
  union all
  select x + 1
  from test
) search depth first by x set y
select * from test limit 5;
--#
-- source: with.sql:472
with recursive test as (
  select 1 as x
  union all
  select x + 1
  from test
) search depth first by x set y
select * from test limit 5;
--#
-- source: with.sql:480
explain (verbose, costs off)
with recursive test as (
  select 1 as x
  union all
  select x + 1
  from test
) search breadth first by x set y
select * from test limit 5;
--#
-- source: with.sql:489
with recursive test as (
  select 1 as x
  union all
  select x + 1
  from test
) search breadth first by x set y
select * from test limit 5;
--#
-- source: with.sql:498
with recursive search_graph(f, t, label) as (
	select * from graph0 g
	union all
	select g.*
	from graph0 g, search_graph sg
	where g.f = sg.t
) search depth first by foo, tar set seq
select * from search_graph;
--#
-- source: with.sql:507
with recursive search_graph(f, t, label) as (
	select * from graph0 g
	union all
	select g.*
	from graph0 g, search_graph sg
	where g.f = sg.t
) search depth first by f, t set label
select * from search_graph;
--#
-- source: with.sql:516
with recursive search_graph(f, t, label) as (
	select * from graph0 g
	union all
	select g.*
	from graph0 g, search_graph sg
	where g.f = sg.t
) search depth first by f, t, f set seq
select * from search_graph;
--#
-- source: with.sql:525
with recursive search_graph(f, t, label) as (
	select * from graph0 g
	union all
	select * from graph0 g
	union all
	select g.*
	from graph0 g, search_graph sg
	where g.f = sg.t
) search depth first by f, t set seq
select * from search_graph order by seq;
--#
-- source: with.sql:536
with recursive search_graph(f, t, label) as (
	select * from graph0 g
	union all
	(select * from graph0 g
	union all
	select g.*
	from graph0 g, search_graph sg
	where g.f = sg.t)
) search depth first by f, t set seq
select * from search_graph order by seq;
--#
-- source: with.sql:549
with recursive x(col) as (
	select 1
	union
	(with x as (select * from x)
	 select * from x)
) search depth first by col set seq
select * from x;
--#
-- source: with.sql:558
create temp view v_search as
with recursive search_graph(f, t, label) as (
	select * from graph0 g
	union all
	select g.*
	from graph0 g, search_graph sg
	where g.f = sg.t
) search depth first by f, t set seq
select f, t, label from search_graph;
--#
-- source: with.sql:568
select pg_get_viewdef('v_search');
--#
-- source: with.sql:570
select * from v_search;
--#
-- source: with.sql:575
create temp table graph( f int, t int, label text );
--#
-- source: with.sql:577
insert into graph values
	(1, 2, 'arc 1 -> 2'),
	(1, 3, 'arc 1 -> 3'),
	(2, 3, 'arc 2 -> 3'),
	(1, 4, 'arc 1 -> 4'),
	(4, 5, 'arc 4 -> 5'),
	(5, 1, 'arc 5 -> 1');
--#
-- source: with.sql:585
with recursive search_graph(f, t, label, is_cycle, path) as (
	select *, false, array[row(g.f, g.t)] from graph g
	union all
	select g.*, row(g.f, g.t) = any(path), path || row(g.f, g.t)
	from graph g, search_graph sg
	where g.f = sg.t and not is_cycle
)
select * from search_graph;
--#
-- source: with.sql:595
with recursive search_graph(f, t, label, is_cycle, path) as (
	select *, false, array[row(g.f, g.t)] from graph g
	union distinct
	select g.*, row(g.f, g.t) = any(path), path || row(g.f, g.t)
	from graph g, search_graph sg
	where g.f = sg.t and not is_cycle
)
select * from search_graph;
--#
-- source: with.sql:605
with recursive search_graph(f, t, label, is_cycle, path) as (
	select *, false, array[row(g.f, g.t)] from graph g
	union all
	select g.*, row(g.f, g.t) = any(path), path || row(g.f, g.t)
	from graph g, search_graph sg
	where g.f = sg.t and not is_cycle
)
select * from search_graph order by path;
--#
-- source: with.sql:616
explain (verbose, costs off)
with recursive search_graph(f, t, label) as (
	select * from graph g
	union all
	select g.*
	from graph g, search_graph sg
	where g.f = sg.t
) cycle f, t set is_cycle using path
select * from search_graph;
--#
-- source: with.sql:626
with recursive search_graph(f, t, label) as (
	select * from graph g
	union all
	select g.*
	from graph g, search_graph sg
	where g.f = sg.t
) cycle f, t set is_cycle using path
select * from search_graph;
--#
-- source: with.sql:635
with recursive search_graph(f, t, label) as (
	select * from graph g
	union distinct
	select g.*
	from graph g, search_graph sg
	where g.f = sg.t
) cycle f, t set is_cycle to 'Y' default 'N' using path
select * from search_graph;
--#
-- source: with.sql:644
explain (verbose, costs off)
with recursive test as (
  select 0 as x
  union all
  select (x + 1) % 10
  from test
) cycle x set is_cycle using path
select * from test;
--#
-- source: with.sql:653
with recursive test as (
  select 0 as x
  union all
  select (x + 1) % 10
  from test
) cycle x set is_cycle using path
select * from test;
--#
-- source: with.sql:661
with recursive test as (
  select 0 as x
  union all
  select (x + 1) % 10
  from test
    where not is_cycle  
) cycle x set is_cycle using path
select * from test;
--#
-- source: with.sql:671
with recursive
graph(f, t, label) as (
  values (1, 2, 'arc 1 -> 2'),
         (1, 3, 'arc 1 -> 3'),
         (2, 3, 'arc 2 -> 3'),
         (1, 4, 'arc 1 -> 4'),
         (4, 5, 'arc 4 -> 5'),
         (5, 1, 'arc 5 -> 1')
),
search_graph(f, t, label) as (
        select * from graph g
        union all
        select g.*
        from graph g, search_graph sg
        where g.f = sg.t
) cycle f, t set is_cycle to true default false using path
select f, t, label from search_graph;
--#
-- source: with.sql:690
with recursive a as (
	select 1 as b
	union all
	select * from a
) cycle b set c using p
select * from a;
--#
-- source: with.sql:698
with recursive search_graph(f, t, label) as (
	select * from graph g
	union all
	select g.*
	from graph g, search_graph sg
	where g.f = sg.t
) search depth first by f, t set seq
  cycle f, t set is_cycle using path
select * from search_graph;
--#
-- source: with.sql:708
with recursive search_graph(f, t, label) as (
	select * from graph g
	union all
	select g.*
	from graph g, search_graph sg
	where g.f = sg.t
) search breadth first by f, t set seq
  cycle f, t set is_cycle using path
select * from search_graph;
--#
-- source: with.sql:719
with recursive search_graph(f, t, label) as (
	select * from graph g
	union all
	select g.*
	from graph g, search_graph sg
	where g.f = sg.t
) cycle foo, tar set is_cycle using path
select * from search_graph;
--#
-- source: with.sql:728
with recursive search_graph(f, t, label) as (
	select * from graph g
	union all
	select g.*
	from graph g, search_graph sg
	where g.f = sg.t
) cycle f, t set is_cycle to true default 55 using path
select * from search_graph;
--#
-- source: with.sql:737
with recursive search_graph(f, t, label) as (
	select * from graph g
	union all
	select g.*
	from graph g, search_graph sg
	where g.f = sg.t
) cycle f, t set is_cycle to point '(1,1)' default point '(0,0)' using path
select * from search_graph;
--#
-- source: with.sql:746
with recursive search_graph(f, t, label) as (
	select * from graph g
	union all
	select g.*
	from graph g, search_graph sg
	where g.f = sg.t
) cycle f, t set label to true default false using path
select * from search_graph;
--#
-- source: with.sql:755
with recursive search_graph(f, t, label) as (
	select * from graph g
	union all
	select g.*
	from graph g, search_graph sg
	where g.f = sg.t
) cycle f, t set is_cycle to true default false using label
select * from search_graph;
--#
-- source: with.sql:764
with recursive search_graph(f, t, label) as (
	select * from graph g
	union all
	select g.*
	from graph g, search_graph sg
	where g.f = sg.t
) cycle f, t set foo to true default false using foo
select * from search_graph;
--#
-- source: with.sql:773
with recursive search_graph(f, t, label) as (
	select * from graph g
	union all
	select g.*
	from graph g, search_graph sg
	where g.f = sg.t
) cycle f, t, f set is_cycle to true default false using path
select * from search_graph;
--#
-- source: with.sql:782
with recursive search_graph(f, t, label) as (
	select * from graph g
	union all
	select g.*
	from graph g, search_graph sg
	where g.f = sg.t
) search depth first by f, t set foo
  cycle f, t set foo to true default false using path
select * from search_graph;
--#
-- source: with.sql:792
with recursive search_graph(f, t, label) as (
	select * from graph g
	union all
	select g.*
	from graph g, search_graph sg
	where g.f = sg.t
) search depth first by f, t set foo
  cycle f, t set is_cycle to true default false using foo
select * from search_graph;
--#
-- source: with.sql:803
create temp view v_cycle1 as
with recursive search_graph(f, t, label) as (
	select * from graph g
	union all
	select g.*
	from graph g, search_graph sg
	where g.f = sg.t
) cycle f, t set is_cycle using path
select f, t, label from search_graph;
--#
-- source: with.sql:813
create temp view v_cycle2 as
with recursive search_graph(f, t, label) as (
	select * from graph g
	union all
	select g.*
	from graph g, search_graph sg
	where g.f = sg.t
) cycle f, t set is_cycle to 'Y' default 'N' using path
select f, t, label from search_graph;
--#
-- source: with.sql:823
select pg_get_viewdef('v_cycle1');
--#
-- source: with.sql:824
select pg_get_viewdef('v_cycle2');
--#
-- source: with.sql:826
select * from v_cycle1;
--#
-- source: with.sql:827
select * from v_cycle2;
--#
-- source: with.sql:832
WITH RECURSIVE
  y (id) AS (VALUES (1)),
  x (id) AS (SELECT * FROM y UNION ALL SELECT id+1 FROM x WHERE id < 5)
SELECT * FROM x;
--#
-- source: with.sql:838
WITH RECURSIVE
    x(id) AS (SELECT * FROM y UNION ALL SELECT id+1 FROM x WHERE id < 5),
    y(id) AS (values (1))
 SELECT * FROM x;
--#
-- source: with.sql:843
WITH RECURSIVE
   x(id) AS
     (VALUES (1) UNION ALL SELECT id+1 FROM x WHERE id < 5),
   y(id) AS
     (VALUES (1) UNION ALL SELECT id+1 FROM y WHERE id < 10)
 SELECT y.*, x.* FROM y LEFT JOIN x USING (id);
--#
-- source: with.sql:850
WITH RECURSIVE
   x(id) AS
     (VALUES (1) UNION ALL SELECT id+1 FROM x WHERE id < 5),
   y(id) AS
     (VALUES (1) UNION ALL SELECT id+1 FROM x WHERE id < 10)
 SELECT y.*, x.* FROM y LEFT JOIN x USING (id);
--#
-- source: with.sql:857
WITH RECURSIVE
   x(id) AS
     (SELECT 1 UNION ALL SELECT id+1 FROM x WHERE id < 3 ),
   y(id) AS
     (SELECT * FROM x UNION ALL SELECT * FROM x),
   z(id) AS
     (SELECT * FROM x UNION ALL SELECT id+1 FROM z WHERE id < 10)
 SELECT * FROM z;
--#
-- source: with.sql:866
WITH RECURSIVE
   x(id) AS
     (SELECT 1 UNION ALL SELECT id+1 FROM x WHERE id < 3 ),
   y(id) AS
     (SELECT * FROM x UNION ALL SELECT * FROM x),
   z(id) AS
     (SELECT * FROM y UNION ALL SELECT id+1 FROM z WHERE id < 10)
 SELECT * FROM z;
--#
-- source: with.sql:879
CREATE TEMPORARY TABLE y (a INTEGER);
--#
-- source: with.sql:880
INSERT INTO y SELECT generate_series(1, 10);
--#
-- source: with.sql:882
WITH t AS (
	SELECT a FROM y
)
INSERT INTO y
SELECT a+20 FROM t RETURNING *;
--#
-- source: with.sql:888
SELECT * FROM y;
--#
-- source: with.sql:890
WITH t AS (
	SELECT a FROM y
)
UPDATE y SET a = y.a-10 FROM t WHERE y.a > 20 AND t.a = y.a RETURNING y.a;
--#
-- source: with.sql:897
WITH RECURSIVE t(a) AS (
	SELECT 11
	UNION ALL
	SELECT a+1 FROM t WHERE a < 50
)
DELETE FROM y USING t WHERE t.a = y.a RETURNING y.a;
--#
-- source: with.sql:906
DROP TABLE y;
--#
-- source: with.sql:912
WITH x(n, b) AS (SELECT 1)
SELECT * FROM x;
--#
-- source: with.sql:916
WITH RECURSIVE x(n) AS (SELECT 1 INTERSECT SELECT n+1 FROM x)
	SELECT * FROM x;
--#
-- source: with.sql:919
WITH RECURSIVE x(n) AS (SELECT 1 INTERSECT ALL SELECT n+1 FROM x)
	SELECT * FROM x;
--#
-- source: with.sql:923
WITH RECURSIVE x(n) AS (SELECT 1 EXCEPT SELECT n+1 FROM x)
	SELECT * FROM x;
--#
-- source: with.sql:926
WITH RECURSIVE x(n) AS (SELECT 1 EXCEPT ALL SELECT n+1 FROM x)
	SELECT * FROM x;
--#
-- source: with.sql:930
WITH RECURSIVE x(n) AS (SELECT n FROM x)
	SELECT * FROM x;
--#
-- source: with.sql:934
WITH RECURSIVE x(n) AS (SELECT n FROM x UNION ALL SELECT 1)
	SELECT * FROM x;
--#
-- source: with.sql:938
WITH RECURSIVE x(n) AS (
  WITH x1 AS (SELECT 1 AS n)
    SELECT 0
    UNION
    SELECT * FROM x1)
	SELECT * FROM x;
--#
-- source: with.sql:946
WITH RECURSIVE x(n) AS (
  WITH x1 AS (SELECT 1 FROM x)
    SELECT 0
    UNION
    SELECT * FROM x1)
	SELECT * FROM x;
--#
-- source: with.sql:954
WITH RECURSIVE x(n) AS (
  (WITH x1 AS (SELECT 1 FROM x) SELECT * FROM x1)
  UNION
  SELECT 0)
	SELECT * FROM x;
--#
-- source: with.sql:961
WITH RECURSIVE x(n) AS (
  SELECT 0 UNION SELECT 1
  ORDER BY (SELECT n FROM x))
	SELECT * FROM x;
--#
-- source: with.sql:967
WITH RECURSIVE x(n) AS (
  WITH sub_cte AS (SELECT * FROM x)
  DELETE FROM graph RETURNING f)
	SELECT * FROM x;
--#
-- source: with.sql:978
WITH RECURSIVE x(n) AS (SELECT a FROM y WHERE a = 1
	UNION ALL
	SELECT x.n+1 FROM y LEFT JOIN x ON x.n = y.a WHERE n < 10)
SELECT * FROM x;
--#
-- source: with.sql:984
WITH RECURSIVE x(n) AS (SELECT a FROM y WHERE a = 1
	UNION ALL
	SELECT x.n+1 FROM x RIGHT JOIN y ON x.n = y.a WHERE n < 10)
SELECT * FROM x;
--#
-- source: with.sql:990
WITH RECURSIVE x(n) AS (SELECT a FROM y WHERE a = 1
	UNION ALL
	SELECT x.n+1 FROM x FULL JOIN y ON x.n = y.a WHERE n < 10)
SELECT * FROM x;
--#
-- source: with.sql:996
WITH RECURSIVE x(n) AS (SELECT 1 UNION ALL SELECT n+1 FROM x
                          WHERE n IN (SELECT * FROM x))
  SELECT * FROM x;
--#
-- source: with.sql:1001
WITH RECURSIVE x(n) AS (SELECT 1 UNION ALL SELECT count(*) FROM x)
  SELECT * FROM x;
--#
-- source: with.sql:1004
WITH RECURSIVE x(n) AS (SELECT 1 UNION ALL SELECT sum(n) FROM x)
  SELECT * FROM x;
--#
-- source: with.sql:1008
WITH RECURSIVE x(n) AS (SELECT 1 UNION ALL SELECT n+1 FROM x ORDER BY 1)
  SELECT * FROM x;
--#
-- source: with.sql:1012
WITH RECURSIVE x(n) AS (SELECT 1 UNION ALL SELECT n+1 FROM x LIMIT 10 OFFSET 1)
  SELECT * FROM x;
--#
-- source: with.sql:1016
WITH RECURSIVE x(n) AS (SELECT 1 UNION ALL SELECT n+1 FROM x FOR UPDATE)
  SELECT * FROM x;
--#
-- source: with.sql:1020
WITH RECURSIVE x(id) AS (values (1)
    UNION ALL
    SELECT (SELECT * FROM x) FROM x WHERE id < 5
) SELECT * FROM x;
--#
-- source: with.sql:1026
WITH RECURSIVE
  x (id) AS (SELECT 1 UNION ALL SELECT id+1 FROM y WHERE id < 5),
  y (id) AS (SELECT 1 UNION ALL SELECT id+1 FROM x WHERE id < 5)
SELECT * FROM x;
--#
-- source: with.sql:1032
WITH RECURSIVE foo(i) AS
    (values (1)
    UNION ALL
       (SELECT i+1 FROM foo WHERE i < 10
          UNION ALL
       SELECT i+1 FROM foo WHERE i < 5)
) SELECT * FROM foo;
--#
-- source: with.sql:1040
WITH RECURSIVE foo(i) AS
    (values (1)
    UNION ALL
	   SELECT * FROM
       (SELECT i+1 FROM foo WHERE i < 10
          UNION ALL
       SELECT i+1 FROM foo WHERE i < 5) AS t
) SELECT * FROM foo;
--#
-- source: with.sql:1049
WITH RECURSIVE foo(i) AS
    (values (1)
    UNION ALL
       (SELECT i+1 FROM foo WHERE i < 10
          EXCEPT
       SELECT i+1 FROM foo WHERE i < 5)
) SELECT * FROM foo;
--#
-- source: with.sql:1057
WITH RECURSIVE foo(i) AS
    (values (1)
    UNION ALL
       (SELECT i+1 FROM foo WHERE i < 10
          INTERSECT
       SELECT i+1 FROM foo WHERE i < 5)
) SELECT * FROM foo;
--#
-- source: with.sql:1066
WITH RECURSIVE foo(i) AS
   (SELECT i FROM (VALUES(1),(2)) t(i)
   UNION ALL
   SELECT (i+1)::numeric(10,0) FROM foo WHERE i < 10)
SELECT * FROM foo;
--#
-- source: with.sql:1073
WITH RECURSIVE foo(i) AS
   (SELECT i::numeric(3,0) FROM (VALUES(1),(2)) t(i)
   UNION ALL
   SELECT (i+1)::numeric(10,0) FROM foo WHERE i < 10)
SELECT * FROM foo;
--#
-- source: with.sql:1080
CREATE TEMPORARY TABLE x (n integer);
--#
-- source: with.sql:1081
CREATE RULE r2 AS ON UPDATE TO x DO INSTEAD
    WITH t AS (SELECT OLD.*) UPDATE y SET a = t.n FROM t;
--#
-- source: with.sql:1087
with cte(foo) as ( values(42) ) values((select foo from cte));
--#
-- source: with.sql:1088
with cte(foo) as ( select 42 ) select * from ((select foo from cte)) q;
--#
-- source: with.sql:1092
select ( with cte(foo) as ( values(f1) )
         select (select foo from cte) )
from int4_tbl;
--#
-- source: with.sql:1096
select ( with cte(foo) as ( values(f1) )
          values((select foo from cte)) )
from int4_tbl;
--#
-- source: with.sql:1107
select f1, (with cte1(x,y) as (select 1,2)
            select count((select i4.f1 from cte1))) as ss
from int4_tbl i4;
--#
-- source: with.sql:1115
explain (verbose, costs off)
with a as ( select id from (values (1), (2)) as v(id) ),
     b as ( select max((select sum(id) from a)) as agg )
select agg from b;
--#
-- source: with.sql:1120
with a as ( select id from (values (1), (2)) as v(id) ),
     b as ( select max((select sum(id) from a)) as agg )
select agg from b;
--#
-- source: with.sql:1127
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
-- source: with.sql:1143
WITH outermost(x) AS (
  SELECT 1
  UNION (WITH innermost as (SELECT 2)
         SELECT * FROM innermost
         UNION SELECT 3)
)
SELECT * FROM outermost ORDER BY 1;
--#
-- source: with.sql:1151
WITH outermost(x) AS (
  SELECT 1
  UNION (WITH innermost as (SELECT 2)
         SELECT * FROM outermost  
         UNION SELECT * FROM innermost)
)
SELECT * FROM outermost ORDER BY 1;
--#
-- source: with.sql:1159
WITH RECURSIVE outermost(x) AS (
  SELECT 1
  UNION (WITH innermost as (SELECT 2)
         SELECT * FROM outermost
         UNION SELECT * FROM innermost)
)
SELECT * FROM outermost ORDER BY 1;
--#
-- source: with.sql:1167
WITH RECURSIVE outermost(x) AS (
  WITH innermost as (SELECT 2 FROM outermost) 
    SELECT * FROM innermost
    UNION SELECT * from outermost
)
SELECT * FROM outermost ORDER BY 1;
--#
-- source: with.sql:1182
with
A as ( select q2 as id, (select q1) as x from int8_tbl ),
B as ( select id, row_number() over (partition by id) as r from A ),
C as ( select A.id, array(select B.id from B where B.id = A.id) from A )
select * from C;
--#
-- source: with.sql:1192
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
-- source: with.sql:1218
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
-- source: with.sql:1249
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
-- source: with.sql:1269
WITH t AS (
    UPDATE y
    SET a=a+1
    RETURNING *
)
SELECT * FROM t;
--#
-- source: with.sql:1279
WITH t AS (
    DELETE FROM y
    WHERE a <= 10
    RETURNING *
)
SELECT * FROM t;
--#
-- source: with.sql:1289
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
-- source: with.sql:1303
CREATE RULE y_rule AS ON DELETE TO y DO INSTEAD
  INSERT INTO y VALUES(42) RETURNING *;
--#
-- source: with.sql:1306
WITH t AS (
	DELETE FROM y RETURNING *
)
SELECT * FROM t;
--#
-- source: with.sql:1313
DROP RULE y_rule ON y;
--#
-- source: with.sql:1316
CREATE TEMP TABLE bug6051 AS
  select i from generate_series(1,3) as t(i);
--#
-- source: with.sql:1319
SELECT * FROM bug6051;
--#
-- source: with.sql:1321
WITH t1 AS ( DELETE FROM bug6051 RETURNING * )
INSERT INTO bug6051 SELECT * FROM t1;
--#
-- source: with.sql:1326
CREATE TEMP TABLE bug6051_2 (i int);
--#
-- source: with.sql:1328
CREATE RULE bug6051_ins AS ON INSERT TO bug6051 DO INSTEAD
 INSERT INTO bug6051_2
 VALUES(NEW.i);
--#
-- source: with.sql:1336
SELECT * FROM bug6051_2;
--#
-- source: with.sql:1340
CREATE OR REPLACE RULE bug6051_ins AS ON INSERT TO bug6051 DO INSTEAD
 INSERT INTO bug6051_2
 SELECT NEW.i;
--#
-- source: with.sql:1348
CREATE TEMP TABLE bug6051_3 AS
  SELECT a FROM generate_series(11,13) AS a;
--#
-- source: with.sql:1351
CREATE RULE bug6051_3_ins AS ON INSERT TO bug6051_3 DO INSTEAD
  SELECT i FROM bug6051_2;
--#
-- source: with.sql:1354
SET LOCAL debug_parallel_query = on;
--#
-- source: with.sql:1356
WITH t1 AS ( DELETE FROM bug6051_3 RETURNING * )
  INSERT INTO bug6051_3 SELECT * FROM t1;
--#
-- source: with.sql:1361
SELECT * FROM bug6051_3;
--#
-- source: with.sql:1365
CREATE TEMP TABLE id_alw1 (i int GENERATED ALWAYS AS IDENTITY);
--#
-- source: with.sql:1367
CREATE TEMP TABLE id_alw2 (i int GENERATED ALWAYS AS IDENTITY);
--#
-- source: with.sql:1368
CREATE TEMP VIEW id_alw2_view AS SELECT * FROM id_alw2;
--#
-- source: with.sql:1370
CREATE TEMP TABLE id_alw3 (i int GENERATED ALWAYS AS IDENTITY);
--#
-- source: with.sql:1371
CREATE RULE id_alw3_ins AS ON INSERT TO id_alw3 DO INSTEAD
  WITH t1 AS (INSERT INTO id_alw1 DEFAULT VALUES RETURNING i)
    INSERT INTO id_alw2_view DEFAULT VALUES RETURNING i;
--#
-- source: with.sql:1374
CREATE TEMP VIEW id_alw3_view AS SELECT * FROM id_alw3;
--#
-- source: with.sql:1376
CREATE TEMP TABLE id_alw4 (i int GENERATED ALWAYS AS IDENTITY);
--#
-- source: with.sql:1378
WITH t4 AS (INSERT INTO id_alw4 DEFAULT VALUES RETURNING i)
  INSERT INTO id_alw3_view DEFAULT VALUES RETURNING i;
--#
-- source: with.sql:1381
SELECT * from id_alw1;
--#
-- source: with.sql:1382
SELECT * from id_alw2;
--#
-- source: with.sql:1383
SELECT * from id_alw3;
--#
-- source: with.sql:1384
SELECT * from id_alw4;
--#
-- source: with.sql:1387
EXPLAIN (VERBOSE, COSTS OFF)
SELECT q1 FROM
(
  WITH t_cte AS (SELECT * FROM int8_tbl t)
  SELECT q1, (SELECT q2 FROM t_cte WHERE t_cte.q1 = i8.q1) AS t_sub
  FROM int8_tbl i8
) ss;
--#
-- source: with.sql:1395
SELECT q1 FROM
(
  WITH t_cte AS (SELECT * FROM int8_tbl t)
  SELECT q1, (SELECT q2 FROM t_cte WHERE t_cte.q1 = i8.q1) AS t_sub
  FROM int8_tbl i8
) ss;
--#
-- source: with.sql:1402
EXPLAIN (VERBOSE, COSTS OFF)
SELECT q1 FROM
(
  WITH t_cte AS MATERIALIZED (SELECT * FROM int8_tbl t)
  SELECT q1, (SELECT q2 FROM t_cte WHERE t_cte.q1 = i8.q1) AS t_sub
  FROM int8_tbl i8
) ss;
--#
-- source: with.sql:1410
SELECT q1 FROM
(
  WITH t_cte AS MATERIALIZED (SELECT * FROM int8_tbl t)
  SELECT q1, (SELECT q2 FROM t_cte WHERE t_cte.q1 = i8.q1) AS t_sub
  FROM int8_tbl i8
) ss;
--#
-- source: with.sql:1418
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
-- source: with.sql:1431
WITH t AS (
    DELETE FROM y
    WHERE a <= 10
    RETURNING *
)
INSERT INTO y SELECT -a FROM t RETURNING *;
--#
-- source: with.sql:1441
WITH t AS (
    UPDATE y SET a = a * 100 RETURNING *
)
SELECT * FROM t LIMIT 10;
--#
-- source: with.sql:1449
CREATE TABLE withz AS SELECT i AS k, (i || ' v')::text v FROM generate_series(1, 16, 3) i;
--#
-- source: with.sql:1450
ALTER TABLE withz ADD UNIQUE (k);
--#
-- source: with.sql:1452
WITH t AS (
    INSERT INTO withz SELECT i, 'insert'
    FROM generate_series(0, 16) i
    ON CONFLICT (k) DO UPDATE SET v = withz.v || ', now update'
    RETURNING *
)
SELECT * FROM t JOIN y ON t.k = y.a ORDER BY a, k;
--#
-- source: with.sql:1461
WITH aa AS (
    INSERT INTO withz VALUES(1, 5) ON CONFLICT (k) DO UPDATE SET v = EXCLUDED.v
    WHERE withz.k != EXCLUDED.k
    RETURNING *
)
SELECT * FROM aa;
--#
-- source: with.sql:1469
SELECT * FROM withz ORDER BY k;
--#
-- source: with.sql:1475
WITH aa AS (SELECT 1 a, 2 b)
INSERT INTO withz VALUES(1, 'insert')
ON CONFLICT (k) DO UPDATE SET v = (SELECT b || ' update' FROM aa WHERE a = 1 LIMIT 1);
--#
-- source: with.sql:1478
WITH aa AS (SELECT 1 a, 2 b)
INSERT INTO withz VALUES(1, 'insert')
ON CONFLICT (k) DO UPDATE SET v = ' update' WHERE withz.k = (SELECT a FROM aa);
--#
-- source: with.sql:1484
WITH aa AS (SELECT 'a' a, 'b' b UNION ALL SELECT 'a' a, 'b' b)
INSERT INTO withz VALUES(1, 'insert')
ON CONFLICT (k) DO UPDATE SET v = (SELECT b || ' update' FROM aa WHERE a = 'a' LIMIT 1);
--#
-- source: with.sql:1487
WITH aa AS (SELECT 1 a, 2 b)
INSERT INTO withz VALUES(1, (SELECT b || ' insert' FROM aa WHERE a = 1 ))
ON CONFLICT (k) DO UPDATE SET v = (SELECT b || ' update' FROM aa WHERE a = 1 LIMIT 1);
--#
-- source: with.sql:1494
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
-- source: with.sql:1504
DROP TABLE withz;
--#
-- source: with.sql:1507
CREATE TABLE m AS SELECT i AS k, (i || ' v')::text v FROM generate_series(1, 16, 3) i;
--#
-- source: with.sql:1508
ALTER TABLE m ADD UNIQUE (k);
--#
-- source: with.sql:1510
WITH RECURSIVE cte_basic AS (SELECT 1 a, 'cte_basic val' b)
MERGE INTO m USING (select 0 k, 'merge source SubPlan' v) o ON m.k=o.k
WHEN MATCHED THEN UPDATE SET v = (SELECT b || ' merge update' FROM cte_basic WHERE cte_basic.a = m.k LIMIT 1)
WHEN NOT MATCHED THEN INSERT VALUES(o.k, o.v);
--#
-- source: with.sql:1516
WITH cte_basic AS MATERIALIZED (SELECT 1 a, 'cte_basic val' b)
MERGE INTO m USING (select 0 k, 'merge source SubPlan' v offset 0) o ON m.k=o.k
WHEN MATCHED THEN UPDATE SET v = (SELECT b || ' merge update' FROM cte_basic WHERE cte_basic.a = m.k LIMIT 1)
WHEN NOT MATCHED THEN INSERT VALUES(o.k, o.v);
--#
-- source: with.sql:1521
SELECT * FROM m where k = 0;
--#
-- source: with.sql:1524
EXPLAIN (VERBOSE, COSTS OFF)
WITH cte_basic AS MATERIALIZED (SELECT 1 a, 'cte_basic val' b)
MERGE INTO m USING (select 0 k, 'merge source SubPlan' v offset 0) o ON m.k=o.k
WHEN MATCHED THEN UPDATE SET v = (SELECT b || ' merge update' FROM cte_basic WHERE cte_basic.a = m.k LIMIT 1)
WHEN NOT MATCHED THEN INSERT VALUES(o.k, o.v);
--#
-- source: with.sql:1531
WITH cte_init AS MATERIALIZED (SELECT 1 a, 'cte_init val' b)
MERGE INTO m USING (select 1 k, 'merge source InitPlan' v offset 0) o ON m.k=o.k
WHEN MATCHED THEN UPDATE SET v = (SELECT b || ' merge update' FROM cte_init WHERE a = 1 LIMIT 1)
WHEN NOT MATCHED THEN INSERT VALUES(o.k, o.v);
--#
-- source: with.sql:1536
SELECT * FROM m where k = 1;
--#
-- source: with.sql:1539
EXPLAIN (VERBOSE, COSTS OFF)
WITH cte_init AS MATERIALIZED (SELECT 1 a, 'cte_init val' b)
MERGE INTO m USING (select 1 k, 'merge source InitPlan' v offset 0) o ON m.k=o.k
WHEN MATCHED THEN UPDATE SET v = (SELECT b || ' merge update' FROM cte_init WHERE a = 1 LIMIT 1)
WHEN NOT MATCHED THEN INSERT VALUES(o.k, o.v);
--#
-- source: with.sql:1546
WITH merge_source_cte AS MATERIALIZED (SELECT 15 a, 'merge_source_cte val' b)
MERGE INTO m USING (select * from merge_source_cte) o ON m.k=o.a
WHEN MATCHED THEN UPDATE SET v = (SELECT b || merge_source_cte.*::text || ' merge update' FROM merge_source_cte WHERE a = 15)
WHEN NOT MATCHED THEN INSERT VALUES(o.a, o.b || (SELECT merge_source_cte.*::text || ' merge insert' FROM merge_source_cte));
--#
-- source: with.sql:1551
SELECT * FROM m where k = 15;
--#
-- source: with.sql:1554
EXPLAIN (VERBOSE, COSTS OFF)
WITH merge_source_cte AS MATERIALIZED (SELECT 15 a, 'merge_source_cte val' b)
MERGE INTO m USING (select * from merge_source_cte) o ON m.k=o.a
WHEN MATCHED THEN UPDATE SET v = (SELECT b || merge_source_cte.*::text || ' merge update' FROM merge_source_cte WHERE a = 15)
WHEN NOT MATCHED THEN INSERT VALUES(o.a, o.b || (SELECT merge_source_cte.*::text || ' merge insert' FROM merge_source_cte));
--#
-- source: with.sql:1560
DROP TABLE m;
--#
-- source: with.sql:1564
TRUNCATE TABLE y;
--#
-- source: with.sql:1565
INSERT INTO y SELECT generate_series(1, 3);
--#
-- source: with.sql:1566
CREATE TEMPORARY TABLE yy (a INTEGER);
--#
-- source: with.sql:1568
WITH RECURSIVE t1 AS (
  INSERT INTO y SELECT * FROM y RETURNING *
), t2 AS (
  INSERT INTO yy SELECT * FROM t1 RETURNING *
)
SELECT 1;
--#
-- source: with.sql:1576
SELECT * FROM yy;
--#
-- source: with.sql:1578
WITH RECURSIVE t1 AS (
  INSERT INTO yy SELECT * FROM t2 RETURNING *
), t2 AS (
  INSERT INTO y SELECT * FROM y RETURNING *
)
SELECT 1;
--#
-- source: with.sql:1593
CREATE FUNCTION y_trigger() RETURNS trigger AS $$
begin
  raise notice 'y_trigger: a = %', new.a;
  return new;
end;
$$ LANGUAGE plpgsql;
--#
-- source: with.sql:1600
CREATE TRIGGER y_trig BEFORE INSERT ON y FOR EACH ROW
    EXECUTE PROCEDURE y_trigger();
--#
-- source: with.sql:1603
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
-- source: with.sql:1615
DROP TRIGGER y_trig ON y;
--#
-- source: with.sql:1617
CREATE TRIGGER y_trig AFTER INSERT ON y FOR EACH ROW
    EXECUTE PROCEDURE y_trigger();
--#
-- source: with.sql:1620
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
-- source: with.sql:1634
CREATE OR REPLACE FUNCTION y_trigger() RETURNS trigger AS $$
begin
  raise notice 'y_trigger';
  return null;
end;
$$ LANGUAGE plpgsql;
--#
-- source: with.sql:1641
CREATE TRIGGER y_trig AFTER INSERT ON y FOR EACH STATEMENT
    EXECUTE PROCEDURE y_trigger();
--#
-- source: with.sql:1644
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
-- source: with.sql:1657
DROP FUNCTION y_trigger();
--#
-- source: with.sql:1661
CREATE TEMP TABLE parent ( id int, val text );
--#
-- source: with.sql:1662
CREATE TEMP TABLE child1 ( ) INHERITS ( parent );
--#
-- source: with.sql:1663
CREATE TEMP TABLE child2 ( ) INHERITS ( parent );
--#
-- source: with.sql:1665
INSERT INTO parent VALUES ( 1, 'p1' );
--#
-- source: with.sql:1666
INSERT INTO child1 VALUES ( 11, 'c11' ),( 12, 'c12' );
--#
-- source: with.sql:1667
INSERT INTO child2 VALUES ( 23, 'c21' ),( 24, 'c22' );
--#
-- source: with.sql:1669
WITH rcte AS ( SELECT sum(id) AS totalid FROM parent )
UPDATE parent SET id = id + totalid FROM rcte;
--#
-- source: with.sql:1672
SELECT * FROM parent;
--#
-- source: with.sql:1674
WITH wcte AS ( INSERT INTO child1 VALUES ( 42, 'new' ) RETURNING id AS newid )
UPDATE parent SET id = id + newid FROM wcte;
--#
-- source: with.sql:1679
WITH rcte AS ( SELECT max(id) AS maxid FROM parent )
DELETE FROM parent USING rcte WHERE id = maxid;
--#
-- source: with.sql:1684
WITH wcte AS ( INSERT INTO child2 VALUES ( 42, 'new2' ) RETURNING id AS newid )
DELETE FROM parent USING wcte WHERE id = newid;
--#
-- source: with.sql:1691
EXPLAIN (VERBOSE, COSTS OFF)
WITH wcte AS ( INSERT INTO int8_tbl VALUES ( 42, 47 ) RETURNING q2 )
DELETE FROM a_star USING wcte WHERE aa = q2;
--#
-- source: with.sql:1698
WITH RECURSIVE t AS (
	INSERT INTO y
		SELECT * FROM t
)
VALUES(FALSE);
--#
-- source: with.sql:1705
WITH t AS (
	INSERT INTO y VALUES(0)
)
SELECT * FROM t;
--#
-- source: with.sql:1711
WITH RECURSIVE t(action, a) AS (
	MERGE INTO y USING (VALUES (11)) v(a) ON y.a = v.a
		WHEN NOT MATCHED THEN INSERT VALUES (v.a)
		RETURNING merge_action(), (SELECT a FROM t)
)
SELECT * FROM t;
--#
-- source: with.sql:1719
SELECT * FROM (
	WITH t AS (UPDATE y SET a=a+1 RETURNING *)
	SELECT * FROM t
) ss;
--#
-- source: with.sql:1725
CREATE RULE y_rule AS ON INSERT TO y WHERE a=0 DO INSTEAD DELETE FROM y;
--#
-- source: with.sql:1726
WITH t AS (
	INSERT INTO y VALUES(0)
)
VALUES(FALSE);
--#
-- source: with.sql:1730
CREATE OR REPLACE RULE y_rule AS ON INSERT TO y DO INSTEAD NOTHING;
--#
-- source: with.sql:1735
CREATE OR REPLACE RULE y_rule AS ON INSERT TO y DO INSTEAD NOTIFY foo;
--#
-- source: with.sql:1740
CREATE OR REPLACE RULE y_rule AS ON INSERT TO y DO ALSO NOTIFY foo;
--#
-- source: with.sql:1745
CREATE OR REPLACE RULE y_rule AS ON INSERT TO y
  DO INSTEAD (NOTIFY foo;
--#
-- source: with.sql:1746
NOTIFY bar);
--#
-- source: with.sql:1754
create table foo (with baz);
--#
-- source: with.sql:1755
create table foo (with ordinality);
--#
-- source: with.sql:1756
with ordinality as (select 1 as x) select * from ordinality;
--#
-- source: with.sql:1759
WITH with_test AS (SELECT 42) INSERT INTO with_test VALUES (1);
--#
-- source: with.sql:1764
create temp table with_test (i int);
--#
-- source: with.sql:1765
with with_test as (select 42) insert into with_test select * from with_test;
--#
-- source: with.sql:1766
select * from with_test;
--#
-- source: with.sql:1767
drop table with_test;
--#
-- source: partition_join.sql:7
SET enable_partitionwise_join to true;
--#
-- source: partition_join.sql:12
CREATE TABLE prt1 (a int, b int, c varchar) PARTITION BY RANGE(a);
--#
-- source: partition_join.sql:13
CREATE TABLE prt1_p1 PARTITION OF prt1 FOR VALUES FROM (0) TO (250);
--#
-- source: partition_join.sql:14
CREATE TABLE prt1_p3 PARTITION OF prt1 FOR VALUES FROM (500) TO (600);
--#
-- source: partition_join.sql:15
CREATE TABLE prt1_p2 PARTITION OF prt1 FOR VALUES FROM (250) TO (500);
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
-- source: partition_join.sql:22
CREATE TABLE prt2 (a int, b int, c varchar) PARTITION BY RANGE(b);
--#
-- source: partition_join.sql:23
CREATE TABLE prt2_p1 PARTITION OF prt2 FOR VALUES FROM (0) TO (250);
--#
-- source: partition_join.sql:24
CREATE TABLE prt2_p2 PARTITION OF prt2 FOR VALUES FROM (250) TO (500);
--#
-- source: partition_join.sql:25
CREATE TABLE prt2_p3 PARTITION OF prt2 FOR VALUES FROM (500) TO (600);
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
-- source: partition_join.sql:41
SET LOCAL enable_mergejoin = false;
--#
-- source: partition_join.sql:42
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1 t1, prt2 t2 WHERE t1.a = t2.a AND t1.a = t2.b ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:44
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1 t1, prt2 t2 WHERE t1.a = t2.a AND t1.a = t2.b ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:48
EXPLAIN (COSTS OFF)
SELECT COUNT(*) FROM prt1 t1
  LEFT JOIN prt1 t2 ON t1.a = t2.a
  LEFT JOIN prt1 t3 ON t2.a = t3.a;
--#
-- source: partition_join.sql:52
SELECT COUNT(*) FROM prt1 t1
  LEFT JOIN prt1 t2 ON t1.a = t2.a
  LEFT JOIN prt1 t3 ON t2.a = t3.a;
--#
-- source: partition_join.sql:57
EXPLAIN (COSTS OFF)
SELECT t1, t2 FROM prt1 t1 LEFT JOIN prt2 t2 ON t1.a = t2.b WHERE t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:59
SELECT t1, t2 FROM prt1 t1 LEFT JOIN prt2 t2 ON t1.a = t2.b WHERE t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:62
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1 t1 RIGHT JOIN prt2 t2 ON t1.a = t2.b WHERE t2.a = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:64
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1 t1 RIGHT JOIN prt2 t2 ON t1.a = t2.b WHERE t2.a = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:67
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT 50 phv, * FROM prt1 WHERE prt1.b = 0) t1 FULL JOIN (SELECT 75 phv, * FROM prt2 WHERE prt2.a = 0) t2 ON (t1.a = t2.b) WHERE t1.phv = t1.a OR t2.phv = t2.b ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:69
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT 50 phv, * FROM prt1 WHERE prt1.b = 0) t1 FULL JOIN (SELECT 75 phv, * FROM prt2 WHERE prt2.a = 0) t2 ON (t1.a = t2.b) WHERE t1.phv = t1.a OR t2.phv = t2.b ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:72
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1 t1, prt2 t2 WHERE t1.a = t2.b AND t1.a < 450 AND t2.b > 250 AND t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:74
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1 t1, prt2 t2 WHERE t1.a = t2.b AND t1.a < 450 AND t2.b > 250 AND t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:77
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT * FROM prt1 WHERE a < 450) t1 LEFT JOIN (SELECT * FROM prt2 WHERE b > 250) t2 ON t1.a = t2.b WHERE t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:79
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT * FROM prt1 WHERE a < 450) t1 LEFT JOIN (SELECT * FROM prt2 WHERE b > 250) t2 ON t1.a = t2.b WHERE t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:82
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT * FROM prt1 WHERE a < 450) t1 FULL JOIN (SELECT * FROM prt2 WHERE b > 250) t2 ON t1.a = t2.b WHERE t1.b = 0 OR t2.a = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:84
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT * FROM prt1 WHERE a < 450) t1 FULL JOIN (SELECT * FROM prt2 WHERE b > 250) t2 ON t1.a = t2.b WHERE t1.b = 0 OR t2.a = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:87
EXPLAIN (COSTS OFF)
SELECT t1.* FROM prt1 t1 WHERE t1.a IN (SELECT t2.b FROM prt2 t2 WHERE t2.a = 0) AND t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:89
SELECT t1.* FROM prt1 t1 WHERE t1.a IN (SELECT t2.b FROM prt2 t2 WHERE t2.a = 0) AND t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:92
EXPLAIN (COSTS OFF)
SELECT sum(t1.a), avg(t1.a), sum(t1.b), avg(t1.b) FROM prt1 t1 WHERE NOT EXISTS (SELECT 1 FROM prt2 t2 WHERE t1.a = t2.b);
--#
-- source: partition_join.sql:94
SELECT sum(t1.a), avg(t1.a), sum(t1.b), avg(t1.b) FROM prt1 t1 WHERE NOT EXISTS (SELECT 1 FROM prt2 t2 WHERE t1.a = t2.b);
--#
-- source: partition_join.sql:97
EXPLAIN (COSTS OFF)
SELECT * FROM prt1 t1 LEFT JOIN LATERAL
			  (SELECT t2.a AS t2a, t3.a AS t3a, least(t1.a,t2.a,t3.b) FROM prt1 t2 JOIN prt2 t3 ON (t2.a = t3.b)) ss
			  ON t1.a = ss.t2a WHERE t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:101
SELECT * FROM prt1 t1 LEFT JOIN LATERAL
			  (SELECT t2.a AS t2a, t3.a AS t3a, least(t1.a,t2.a,t3.b) FROM prt1 t2 JOIN prt2 t3 ON (t2.a = t3.b)) ss
			  ON t1.a = ss.t2a WHERE t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:105
EXPLAIN (COSTS OFF)
SELECT t1.a, ss.t2a, ss.t2c FROM prt1 t1 LEFT JOIN LATERAL
			  (SELECT t2.a AS t2a, t3.a AS t3a, t2.b t2b, t2.c t2c, least(t1.a,t2.a,t3.b) FROM prt1 t2 JOIN prt2 t3 ON (t2.a = t3.b)) ss
			  ON t1.c = ss.t2c WHERE (t1.b + coalesce(ss.t2b, 0)) = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:109
SELECT t1.a, ss.t2a, ss.t2c FROM prt1 t1 LEFT JOIN LATERAL
			  (SELECT t2.a AS t2a, t3.a AS t3a, t2.b t2b, t2.c t2c, least(t1.a,t2.a,t3.a) FROM prt1 t2 JOIN prt2 t3 ON (t2.a = t3.b)) ss
			  ON t1.c = ss.t2c WHERE (t1.b + coalesce(ss.t2b, 0)) = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:114
EXPLAIN (COSTS OFF)
SELECT * FROM prt1 t1 JOIN LATERAL
			  (SELECT * FROM prt1 t2 TABLESAMPLE SYSTEM (t1.a) REPEATABLE(t1.b)) s
			  ON t1.a = s.a;
--#
-- source: partition_join.sql:120
EXPLAIN (COSTS OFF)
SELECT count(*) FROM prt1 t1 LEFT JOIN LATERAL
			  (SELECT t1.b AS t1b, t2.* FROM prt2 t2) s
			  ON t1.a = s.b WHERE s.t1b = s.a;
--#
-- source: partition_join.sql:124
SELECT count(*) FROM prt1 t1 LEFT JOIN LATERAL
			  (SELECT t1.b AS t1b, t2.* FROM prt2 t2) s
			  ON t1.a = s.b WHERE s.t1b = s.a;
--#
-- source: partition_join.sql:128
EXPLAIN (COSTS OFF)
SELECT count(*) FROM prt1 t1 LEFT JOIN LATERAL
			  (SELECT t1.b AS t1b, t2.* FROM prt2 t2) s
			  ON t1.a = s.b WHERE s.t1b = s.b;
--#
-- source: partition_join.sql:132
SELECT count(*) FROM prt1 t1 LEFT JOIN LATERAL
			  (SELECT t1.b AS t1b, t2.* FROM prt2 t2) s
			  ON t1.a = s.b WHERE s.t1b = s.b;
--#
-- source: partition_join.sql:137
SET enable_partitionwise_aggregate TO true;
--#
-- source: partition_join.sql:138
SET enable_hashjoin TO false;
--#
-- source: partition_join.sql:140
EXPLAIN (COSTS OFF)
SELECT a, b FROM prt1 FULL JOIN prt2 p2(b,a,c) USING(a,b)
  WHERE a BETWEEN 490 AND 510
  GROUP BY 1, 2 ORDER BY 1, 2;
--#
-- source: partition_join.sql:144
SELECT a, b FROM prt1 FULL JOIN prt2 p2(b,a,c) USING(a,b)
  WHERE a BETWEEN 490 AND 510
  GROUP BY 1, 2 ORDER BY 1, 2;
--#
-- source: partition_join.sql:148
RESET enable_partitionwise_aggregate;
--#
-- source: partition_join.sql:149
RESET enable_hashjoin;
--#
-- source: partition_join.sql:153
SET enable_mergejoin TO false;
--#
-- source: partition_join.sql:155
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1 t1 LEFT JOIN
  (SELECT b, COALESCE(c, 'x') AS c FROM prt2 WHERE a = 0) t2 ON t1.a = t2.b
  WHERE t1.c = t2.c ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:159
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1 t1 LEFT JOIN
  (SELECT b, COALESCE(c, 'x') AS c FROM prt2 WHERE a = 0) t2 ON t1.a = t2.b
  WHERE t1.c = t2.c ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:165
CREATE TABLE prt3 (a int, b int, c varchar) PARTITION BY RANGE(a);
--#
-- source: partition_join.sql:166
CREATE TABLE prt3_p1 PARTITION OF prt3 FOR VALUES FROM (0) TO (250);
--#
-- source: partition_join.sql:167
CREATE TABLE prt3_p2 PARTITION OF prt3 FOR VALUES FROM (250) TO (500);
--#
-- source: partition_join.sql:168
CREATE TABLE prt3_p3 PARTITION OF prt3 FOR VALUES FROM (500) TO (600);
--#
-- source: partition_join.sql:169
INSERT INTO prt3 SELECT lb + i / 2, i % 25, to_char(i, 'FM0000') FROM generate_series(0, 99) i, (VALUES (0), (250), (500)) v(lb);
--#
-- source: partition_join.sql:170
CREATE INDEX iprt3_a ON prt3(a);
--#
-- source: partition_join.sql:171
ANALYZE prt3;
--#
-- source: partition_join.sql:173
CREATE TABLE prt4 (a int, b int, c varchar) PARTITION BY RANGE(a);
--#
-- source: partition_join.sql:174
CREATE TABLE prt4_p1 PARTITION OF prt4 FOR VALUES FROM (0) TO (250);
--#
-- source: partition_join.sql:175
CREATE TABLE prt4_p2 PARTITION OF prt4 FOR VALUES FROM (250) TO (500);
--#
-- source: partition_join.sql:176
CREATE TABLE prt4_p3 PARTITION OF prt4 FOR VALUES FROM (500) TO (600);
--#
-- source: partition_join.sql:177
INSERT INTO prt4 SELECT lb + i / 5, i % 25, to_char(i % 5, 'FM0000') FROM generate_series(0, 249) i, (VALUES (0), (250), (500)) v(lb);
--#
-- source: partition_join.sql:178
CREATE INDEX iprt4_c_a ON prt4(c, a);
--#
-- source: partition_join.sql:179
ANALYZE prt4;
--#
-- source: partition_join.sql:181
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c FROM prt4 t1 LEFT JOIN
  (SELECT t3.a, COALESCE(t3.c, t4.c) AS c FROM prt3 t3 JOIN prt1 t4 ON t3.a = t4.a
   WHERE t4.b = 0) t2 ON t1.a = t2.a
  WHERE t1.c = t2.c AND t2.a IS NOT NULL ORDER BY t1.a, t1.c;
--#
-- source: partition_join.sql:186
SELECT t1.a, t1.c, t2.a, t2.c FROM prt4 t1 LEFT JOIN
  (SELECT t3.a, COALESCE(t3.c, t4.c) AS c FROM prt3 t3 JOIN prt1 t4 ON t3.a = t4.a
   WHERE t4.b = 0) t2 ON t1.a = t2.a
  WHERE t1.c = t2.c AND t2.a IS NOT NULL ORDER BY t1.a, t1.c;
--#
-- source: partition_join.sql:192
RESET enable_mergejoin;
--#
-- source: partition_join.sql:195
SET enable_seqscan TO false;
--#
-- source: partition_join.sql:196
EXPLAIN (COSTS OFF)
SELECT s.x + 0 FROM prt1 t0 LEFT JOIN
  (SELECT t1.a, COALESCE(t2.a, t1.b) AS x FROM prt1 t1 JOIN prt2 t2 ON t1.a = t2.b) s
  ON true WHERE s.a = s.x + 0 AND t0.a = 0 ORDER BY 1;
--#
-- source: partition_join.sql:200
SELECT s.x + 0 FROM prt1 t0 LEFT JOIN
  (SELECT t1.a, COALESCE(t2.a, t1.b) AS x FROM prt1 t1 JOIN prt2 t2 ON t1.a = t2.b) s
  ON true WHERE s.a = s.x + 0 AND t0.a = 0 ORDER BY 1;
--#
-- source: partition_join.sql:207
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t3.c, t5.f1 FROM prt4 t1 JOIN prt3 t2 ON t1.a = t2.a
  JOIN prt1 t3 ON t2.a = t3.a, int4_tbl t5
  WHERE t1.c = COALESCE(t3.c, t5.f1::text) AND t3.b = 0 ORDER BY t1.a, t5.f1;
--#
-- source: partition_join.sql:211
SELECT t1.a, t1.c, t3.c, t5.f1 FROM prt4 t1 JOIN prt3 t2 ON t1.a = t2.a
  JOIN prt1 t3 ON t2.a = t3.a, int4_tbl t5
  WHERE t1.c = COALESCE(t3.c, t5.f1::text) AND t3.b = 0 ORDER BY t1.a, t5.f1;
--#
-- source: partition_join.sql:216
SET geqo_threshold = 2;
--#
-- source: partition_join.sql:228
RESET geqo_threshold;
--#
-- source: partition_join.sql:231
EXPLAIN (COSTS OFF)
SELECT * FROM prt1 t1 JOIN prt1 t2 ON t1.a = t2.a WHERE t1.a IN (SELECT a FROM prt1 t3);
--#
-- source: partition_join.sql:237
CREATE TABLE prt1_e (a int, b int, c int) PARTITION BY RANGE(((a + b)/2));
--#
-- source: partition_join.sql:238
CREATE TABLE prt1_e_p1 PARTITION OF prt1_e FOR VALUES FROM (0) TO (250);
--#
-- source: partition_join.sql:239
CREATE TABLE prt1_e_p2 PARTITION OF prt1_e FOR VALUES FROM (250) TO (500);
--#
-- source: partition_join.sql:240
CREATE TABLE prt1_e_p3 PARTITION OF prt1_e FOR VALUES FROM (500) TO (600);
--#
-- source: partition_join.sql:241
INSERT INTO prt1_e SELECT i, i, i % 25 FROM generate_series(0, 599, 2) i;
--#
-- source: partition_join.sql:242
CREATE INDEX iprt1_e_p1_ab2 on prt1_e_p1(((a+b)/2));
--#
-- source: partition_join.sql:243
CREATE INDEX iprt1_e_p2_ab2 on prt1_e_p2(((a+b)/2));
--#
-- source: partition_join.sql:244
CREATE INDEX iprt1_e_p3_ab2 on prt1_e_p3(((a+b)/2));
--#
-- source: partition_join.sql:245
ANALYZE prt1_e;
--#
-- source: partition_join.sql:247
CREATE TABLE prt2_e (a int, b int, c int) PARTITION BY RANGE(((b + a)/2));
--#
-- source: partition_join.sql:248
CREATE TABLE prt2_e_p1 PARTITION OF prt2_e FOR VALUES FROM (0) TO (250);
--#
-- source: partition_join.sql:249
CREATE TABLE prt2_e_p2 PARTITION OF prt2_e FOR VALUES FROM (250) TO (500);
--#
-- source: partition_join.sql:250
CREATE TABLE prt2_e_p3 PARTITION OF prt2_e FOR VALUES FROM (500) TO (600);
--#
-- source: partition_join.sql:251
INSERT INTO prt2_e SELECT i, i, i % 25 FROM generate_series(0, 599, 3) i;
--#
-- source: partition_join.sql:252
ANALYZE prt2_e;
--#
-- source: partition_join.sql:254
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_e t1, prt2_e t2 WHERE (t1.a + t1.b)/2 = (t2.b + t2.a)/2 AND t1.c = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:256
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_e t1, prt2_e t2 WHERE (t1.a + t1.b)/2 = (t2.b + t2.a)/2 AND t1.c = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:261
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c, t3.a + t3.b, t3.c FROM prt1 t1, prt2 t2, prt1_e t3 WHERE t1.a = t2.b AND t1.a = (t3.a + t3.b)/2 AND t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:263
SELECT t1.a, t1.c, t2.b, t2.c, t3.a + t3.b, t3.c FROM prt1 t1, prt2 t2, prt1_e t3 WHERE t1.a = t2.b AND t1.a = (t3.a + t3.b)/2 AND t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:265
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c, t3.a + t3.b, t3.c FROM (prt1 t1 LEFT JOIN prt2 t2 ON t1.a = t2.b) LEFT JOIN prt1_e t3 ON (t1.a = (t3.a + t3.b)/2) WHERE t1.b = 0 ORDER BY t1.a, t2.b, t3.a + t3.b;
--#
-- source: partition_join.sql:267
SELECT t1.a, t1.c, t2.b, t2.c, t3.a + t3.b, t3.c FROM (prt1 t1 LEFT JOIN prt2 t2 ON t1.a = t2.b) LEFT JOIN prt1_e t3 ON (t1.a = (t3.a + t3.b)/2) WHERE t1.b = 0 ORDER BY t1.a, t2.b, t3.a + t3.b;
--#
-- source: partition_join.sql:269
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c, t3.a + t3.b, t3.c FROM (prt1 t1 LEFT JOIN prt2 t2 ON t1.a = t2.b) RIGHT JOIN prt1_e t3 ON (t1.a = (t3.a + t3.b)/2) WHERE t3.c = 0 ORDER BY t1.a, t2.b, t3.a + t3.b;
--#
-- source: partition_join.sql:271
SELECT t1.a, t1.c, t2.b, t2.c, t3.a + t3.b, t3.c FROM (prt1 t1 LEFT JOIN prt2 t2 ON t1.a = t2.b) RIGHT JOIN prt1_e t3 ON (t1.a = (t3.a + t3.b)/2) WHERE t3.c = 0 ORDER BY t1.a, t2.b, t3.a + t3.b;
--#
-- source: partition_join.sql:276
EXPLAIN (COSTS OFF)
SELECT COUNT(*) FROM prt1 FULL JOIN prt2 p2(b,a,c) USING(a,b) FULL JOIN prt2 p3(b,a,c) USING (a, b)
  WHERE a BETWEEN 490 AND 510;
--#
-- source: partition_join.sql:279
SELECT COUNT(*) FROM prt1 FULL JOIN prt2 p2(b,a,c) USING(a,b) FULL JOIN prt2 p3(b,a,c) USING (a, b)
  WHERE a BETWEEN 490 AND 510;
--#
-- source: partition_join.sql:285
EXPLAIN (COSTS OFF)
SELECT COUNT(*) FROM prt1 FULL JOIN prt2 p2(b,a,c) USING(a,b) FULL JOIN prt2 p3(b,a,c) USING (a, b) FULL JOIN prt1 p4 (a,b,c) USING (a, b)
  WHERE a BETWEEN 490 AND 510;
--#
-- source: partition_join.sql:288
SELECT COUNT(*) FROM prt1 FULL JOIN prt2 p2(b,a,c) USING(a,b) FULL JOIN prt2 p3(b,a,c) USING (a, b) FULL JOIN prt1 p4 (a,b,c) USING (a, b)
  WHERE a BETWEEN 490 AND 510;
--#
-- source: partition_join.sql:293
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.phv, t2.b, t2.phv, t3.a + t3.b, t3.phv FROM ((SELECT 50 phv, * FROM prt1 WHERE prt1.b = 0) t1 FULL JOIN (SELECT 75 phv, * FROM prt2 WHERE prt2.a = 0) t2 ON (t1.a = t2.b)) FULL JOIN (SELECT 50 phv, * FROM prt1_e WHERE prt1_e.c = 0) t3 ON (t1.a = (t3.a + t3.b)/2) WHERE t1.a = t1.phv OR t2.b = t2.phv OR (t3.a + t3.b)/2 = t3.phv ORDER BY t1.a, t2.b, t3.a + t3.b;
--#
-- source: partition_join.sql:295
SELECT t1.a, t1.phv, t2.b, t2.phv, t3.a + t3.b, t3.phv FROM ((SELECT 50 phv, * FROM prt1 WHERE prt1.b = 0) t1 FULL JOIN (SELECT 75 phv, * FROM prt2 WHERE prt2.a = 0) t2 ON (t1.a = t2.b)) FULL JOIN (SELECT 50 phv, * FROM prt1_e WHERE prt1_e.c = 0) t3 ON (t1.a = (t3.a + t3.b)/2) WHERE t1.a = t1.phv OR t2.b = t2.phv OR (t3.a + t3.b)/2 = t3.phv ORDER BY t1.a, t2.b, t3.a + t3.b;
--#
-- source: partition_join.sql:298
EXPLAIN (COSTS OFF)
SELECT t1.* FROM prt1 t1 WHERE t1.a IN (SELECT t1.b FROM prt2 t1, prt1_e t2 WHERE t1.a = 0 AND t1.b = (t2.a + t2.b)/2) AND t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:300
SELECT t1.* FROM prt1 t1 WHERE t1.a IN (SELECT t1.b FROM prt2 t1, prt1_e t2 WHERE t1.a = 0 AND t1.b = (t2.a + t2.b)/2) AND t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:302
EXPLAIN (COSTS OFF)
SELECT t1.* FROM prt1 t1 WHERE t1.a IN (SELECT t1.b FROM prt2 t1 WHERE t1.b IN (SELECT (t1.a + t1.b)/2 FROM prt1_e t1 WHERE t1.c = 0)) AND t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:304
SELECT t1.* FROM prt1 t1 WHERE t1.a IN (SELECT t1.b FROM prt2 t1 WHERE t1.b IN (SELECT (t1.a + t1.b)/2 FROM prt1_e t1 WHERE t1.c = 0)) AND t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:308
SET enable_hashjoin TO off;
--#
-- source: partition_join.sql:309
SET enable_nestloop TO off;
--#
-- source: partition_join.sql:311
EXPLAIN (COSTS OFF)
SELECT t1.* FROM prt1 t1 WHERE t1.a IN (SELECT t1.b FROM prt2 t1 WHERE t1.b IN (SELECT (t1.a + t1.b)/2 FROM prt1_e t1 WHERE t1.c = 0)) ORDER BY t1.a;
--#
-- source: partition_join.sql:313
SELECT t1.* FROM prt1 t1 WHERE t1.a IN (SELECT t1.b FROM prt2 t1 WHERE t1.b IN (SELECT (t1.a + t1.b)/2 FROM prt1_e t1 WHERE t1.c = 0)) ORDER BY t1.a;
--#
-- source: partition_join.sql:321
EXPLAIN (COSTS OFF)
SELECT t1.a, t2.b FROM (SELECT * FROM prt1 WHERE a < 450) t1 LEFT JOIN (SELECT * FROM prt2 WHERE b > 250) t2 ON t1.a = t2.b WHERE t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:323
SELECT t1.a, t2.b FROM (SELECT * FROM prt1 WHERE a < 450) t1 LEFT JOIN (SELECT * FROM prt2 WHERE b > 250) t2 ON t1.a = t2.b WHERE t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:327
EXPLAIN (COSTS OFF)
SELECT t1.a, t2.b FROM prt1 t1, prt2 t2 WHERE t1::text = t2::text AND t1.a = t2.b ORDER BY t1.a;
--#
-- source: partition_join.sql:329
SELECT t1.a, t2.b FROM prt1 t1, prt2 t2 WHERE t1::text = t2::text AND t1.a = t2.b ORDER BY t1.a;
--#
-- source: partition_join.sql:332
RESET enable_nestloop;
--#
-- source: partition_join.sql:337
CREATE TABLE prt1_m (a int, b int, c int) PARTITION BY RANGE(a, ((a + b)/2));
--#
-- source: partition_join.sql:338
CREATE TABLE prt1_m_p1 PARTITION OF prt1_m FOR VALUES FROM (0, 0) TO (250, 250);
--#
-- source: partition_join.sql:339
CREATE TABLE prt1_m_p2 PARTITION OF prt1_m FOR VALUES FROM (250, 250) TO (500, 500);
--#
-- source: partition_join.sql:340
CREATE TABLE prt1_m_p3 PARTITION OF prt1_m FOR VALUES FROM (500, 500) TO (600, 600);
--#
-- source: partition_join.sql:341
INSERT INTO prt1_m SELECT i, i, i % 25 FROM generate_series(0, 599, 2) i;
--#
-- source: partition_join.sql:342
ANALYZE prt1_m;
--#
-- source: partition_join.sql:344
CREATE TABLE prt2_m (a int, b int, c int) PARTITION BY RANGE(((b + a)/2), b);
--#
-- source: partition_join.sql:345
CREATE TABLE prt2_m_p1 PARTITION OF prt2_m FOR VALUES FROM (0, 0) TO (250, 250);
--#
-- source: partition_join.sql:346
CREATE TABLE prt2_m_p2 PARTITION OF prt2_m FOR VALUES FROM (250, 250) TO (500, 500);
--#
-- source: partition_join.sql:347
CREATE TABLE prt2_m_p3 PARTITION OF prt2_m FOR VALUES FROM (500, 500) TO (600, 600);
--#
-- source: partition_join.sql:348
INSERT INTO prt2_m SELECT i, i, i % 25 FROM generate_series(0, 599, 3) i;
--#
-- source: partition_join.sql:349
ANALYZE prt2_m;
--#
-- source: partition_join.sql:351
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT * FROM prt1_m WHERE prt1_m.c = 0) t1 FULL JOIN (SELECT * FROM prt2_m WHERE prt2_m.c = 0) t2 ON (t1.a = (t2.b + t2.a)/2 AND t2.b = (t1.a + t1.b)/2) ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:353
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT * FROM prt1_m WHERE prt1_m.c = 0) t1 FULL JOIN (SELECT * FROM prt2_m WHERE prt2_m.c = 0) t2 ON (t1.a = (t2.b + t2.a)/2 AND t2.b = (t1.a + t1.b)/2) ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:358
CREATE TABLE plt1 (a int, b int, c text) PARTITION BY LIST(c);
--#
-- source: partition_join.sql:359
CREATE TABLE plt1_p1 PARTITION OF plt1 FOR VALUES IN ('0000', '0003', '0004', '0010');
--#
-- source: partition_join.sql:360
CREATE TABLE plt1_p2 PARTITION OF plt1 FOR VALUES IN ('0001', '0005', '0002', '0009');
--#
-- source: partition_join.sql:361
CREATE TABLE plt1_p3 PARTITION OF plt1 FOR VALUES IN ('0006', '0007', '0008', '0011');
--#
-- source: partition_join.sql:362
INSERT INTO plt1 SELECT i, i, to_char(i/50, 'FM0000') FROM generate_series(0, 599, 2) i;
--#
-- source: partition_join.sql:363
ANALYZE plt1;
--#
-- source: partition_join.sql:365
CREATE TABLE plt2 (a int, b int, c text) PARTITION BY LIST(c);
--#
-- source: partition_join.sql:366
CREATE TABLE plt2_p1 PARTITION OF plt2 FOR VALUES IN ('0000', '0003', '0004', '0010');
--#
-- source: partition_join.sql:367
CREATE TABLE plt2_p2 PARTITION OF plt2 FOR VALUES IN ('0001', '0005', '0002', '0009');
--#
-- source: partition_join.sql:368
CREATE TABLE plt2_p3 PARTITION OF plt2 FOR VALUES IN ('0006', '0007', '0008', '0011');
--#
-- source: partition_join.sql:369
INSERT INTO plt2 SELECT i, i, to_char(i/50, 'FM0000') FROM generate_series(0, 599, 3) i;
--#
-- source: partition_join.sql:370
ANALYZE plt2;
--#
-- source: partition_join.sql:375
CREATE TABLE plt1_e (a int, b int, c text) PARTITION BY LIST(ltrim(c, 'A'));
--#
-- source: partition_join.sql:376
CREATE TABLE plt1_e_p1 PARTITION OF plt1_e FOR VALUES IN ('0000', '0003', '0004', '0010');
--#
-- source: partition_join.sql:377
CREATE TABLE plt1_e_p2 PARTITION OF plt1_e FOR VALUES IN ('0001', '0005', '0002', '0009');
--#
-- source: partition_join.sql:378
CREATE TABLE plt1_e_p3 PARTITION OF plt1_e FOR VALUES IN ('0006', '0007', '0008', '0011');
--#
-- source: partition_join.sql:379
INSERT INTO plt1_e SELECT i, i, 'A' || to_char(i/50, 'FM0000') FROM generate_series(0, 599, 2) i;
--#
-- source: partition_join.sql:380
ANALYZE plt1_e;
--#
-- source: partition_join.sql:383
EXPLAIN (COSTS OFF)
SELECT avg(t1.a), avg(t2.b), avg(t3.a + t3.b), t1.c, t2.c, t3.c FROM plt1 t1, plt2 t2, plt1_e t3 WHERE t1.b = t2.b AND t1.c = t2.c AND ltrim(t3.c, 'A') = t1.c GROUP BY t1.c, t2.c, t3.c ORDER BY t1.c, t2.c, t3.c;
--#
-- source: partition_join.sql:385
SELECT avg(t1.a), avg(t2.b), avg(t3.a + t3.b), t1.c, t2.c, t3.c FROM plt1 t1, plt2 t2, plt1_e t3 WHERE t1.b = t2.b AND t1.c = t2.c AND ltrim(t3.c, 'A') = t1.c GROUP BY t1.c, t2.c, t3.c ORDER BY t1.c, t2.c, t3.c;
--#
-- source: partition_join.sql:388
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1 t1, prt2 t2 WHERE t1.a = t2.b AND t1.a = 1 AND t1.a = 2;
--#
-- source: partition_join.sql:391
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT * FROM prt1 WHERE a = 1 AND a = 2) t1 LEFT JOIN prt2 t2 ON t1.a = t2.b;
--#
-- source: partition_join.sql:394
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT * FROM prt1 WHERE a = 1 AND a = 2) t1 RIGHT JOIN prt2 t2 ON t1.a = t2.b, prt1 t3 WHERE t2.b = t3.a;
--#
-- source: partition_join.sql:397
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT * FROM prt1 WHERE a = 1 AND a = 2) t1 FULL JOIN prt2 t2 ON t1.a = t2.b WHERE t2.a = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:403
CREATE TABLE pht1 (a int, b int, c text) PARTITION BY HASH(c);
--#
-- source: partition_join.sql:404
CREATE TABLE pht1_p1 PARTITION OF pht1 FOR VALUES WITH (MODULUS 3, REMAINDER 0);
--#
-- source: partition_join.sql:405
CREATE TABLE pht1_p2 PARTITION OF pht1 FOR VALUES WITH (MODULUS 3, REMAINDER 1);
--#
-- source: partition_join.sql:406
CREATE TABLE pht1_p3 PARTITION OF pht1 FOR VALUES WITH (MODULUS 3, REMAINDER 2);
--#
-- source: partition_join.sql:407
INSERT INTO pht1 SELECT i, i, to_char(i/50, 'FM0000') FROM generate_series(0, 599, 2) i;
--#
-- source: partition_join.sql:408
ANALYZE pht1;
--#
-- source: partition_join.sql:410
CREATE TABLE pht2 (a int, b int, c text) PARTITION BY HASH(c);
--#
-- source: partition_join.sql:411
CREATE TABLE pht2_p1 PARTITION OF pht2 FOR VALUES WITH (MODULUS 3, REMAINDER 0);
--#
-- source: partition_join.sql:412
CREATE TABLE pht2_p2 PARTITION OF pht2 FOR VALUES WITH (MODULUS 3, REMAINDER 1);
--#
-- source: partition_join.sql:413
CREATE TABLE pht2_p3 PARTITION OF pht2 FOR VALUES WITH (MODULUS 3, REMAINDER 2);
--#
-- source: partition_join.sql:414
INSERT INTO pht2 SELECT i, i, to_char(i/50, 'FM0000') FROM generate_series(0, 599, 3) i;
--#
-- source: partition_join.sql:415
ANALYZE pht2;
--#
-- source: partition_join.sql:420
CREATE TABLE pht1_e (a int, b int, c text) PARTITION BY HASH(ltrim(c, 'A'));
--#
-- source: partition_join.sql:421
CREATE TABLE pht1_e_p1 PARTITION OF pht1_e FOR VALUES WITH (MODULUS 3, REMAINDER 0);
--#
-- source: partition_join.sql:422
CREATE TABLE pht1_e_p2 PARTITION OF pht1_e FOR VALUES WITH (MODULUS 3, REMAINDER 1);
--#
-- source: partition_join.sql:423
CREATE TABLE pht1_e_p3 PARTITION OF pht1_e FOR VALUES WITH (MODULUS 3, REMAINDER 2);
--#
-- source: partition_join.sql:424
INSERT INTO pht1_e SELECT i, i, 'A' || to_char(i/50, 'FM0000') FROM generate_series(0, 299, 2) i;
--#
-- source: partition_join.sql:425
ANALYZE pht1_e;
--#
-- source: partition_join.sql:428
EXPLAIN (COSTS OFF)
SELECT avg(t1.a), avg(t2.b), avg(t3.a + t3.b), t1.c, t2.c, t3.c FROM pht1 t1, pht2 t2, pht1_e t3 WHERE t1.b = t2.b AND t1.c = t2.c AND ltrim(t3.c, 'A') = t1.c GROUP BY t1.c, t2.c, t3.c ORDER BY t1.c, t2.c, t3.c;
--#
-- source: partition_join.sql:430
SELECT avg(t1.a), avg(t2.b), avg(t3.a + t3.b), t1.c, t2.c, t3.c FROM pht1 t1, pht2 t2, pht1_e t3 WHERE t1.b = t2.b AND t1.c = t2.c AND ltrim(t3.c, 'A') = t1.c GROUP BY t1.c, t2.c, t3.c ORDER BY t1.c, t2.c, t3.c;
--#
-- source: partition_join.sql:433
ALTER TABLE prt1 DETACH PARTITION prt1_p3;
--#
-- source: partition_join.sql:434
ALTER TABLE prt1 ATTACH PARTITION prt1_p3 DEFAULT;
--#
-- source: partition_join.sql:436
ALTER TABLE prt2 DETACH PARTITION prt2_p3;
--#
-- source: partition_join.sql:437
ALTER TABLE prt2 ATTACH PARTITION prt2_p3 DEFAULT;
--#
-- source: partition_join.sql:444
ALTER TABLE plt1 DETACH PARTITION plt1_p3;
--#
-- source: partition_join.sql:445
ALTER TABLE plt1 ATTACH PARTITION plt1_p3 DEFAULT;
--#
-- source: partition_join.sql:447
ALTER TABLE plt2 DETACH PARTITION plt2_p3;
--#
-- source: partition_join.sql:448
ALTER TABLE plt2 ATTACH PARTITION plt2_p3 DEFAULT;
--#
-- source: partition_join.sql:451
EXPLAIN (COSTS OFF)
SELECT avg(t1.a), avg(t2.b), t1.c, t2.c FROM plt1 t1 RIGHT JOIN plt2 t2 ON t1.c = t2.c WHERE t1.a % 25 = 0 GROUP BY t1.c, t2.c ORDER BY t1.c, t2.c;
--#
-- source: partition_join.sql:456
CREATE TABLE prt1_l (a int, b int, c varchar) PARTITION BY RANGE(a);
--#
-- source: partition_join.sql:457
CREATE TABLE prt1_l_p1 PARTITION OF prt1_l FOR VALUES FROM (0) TO (250);
--#
-- source: partition_join.sql:458
CREATE TABLE prt1_l_p2 PARTITION OF prt1_l FOR VALUES FROM (250) TO (500) PARTITION BY LIST (c);
--#
-- source: partition_join.sql:459
CREATE TABLE prt1_l_p2_p1 PARTITION OF prt1_l_p2 FOR VALUES IN ('0000', '0001');
--#
-- source: partition_join.sql:460
CREATE TABLE prt1_l_p2_p2 PARTITION OF prt1_l_p2 FOR VALUES IN ('0002', '0003');
--#
-- source: partition_join.sql:461
CREATE TABLE prt1_l_p3 PARTITION OF prt1_l FOR VALUES FROM (500) TO (600) PARTITION BY RANGE (b);
--#
-- source: partition_join.sql:462
CREATE TABLE prt1_l_p3_p1 PARTITION OF prt1_l_p3 FOR VALUES FROM (0) TO (13);
--#
-- source: partition_join.sql:463
CREATE TABLE prt1_l_p3_p2 PARTITION OF prt1_l_p3 FOR VALUES FROM (13) TO (25);
--#
-- source: partition_join.sql:464
INSERT INTO prt1_l SELECT i, i % 25, to_char(i % 4, 'FM0000') FROM generate_series(0, 599, 2) i;
--#
-- source: partition_join.sql:465
ANALYZE prt1_l;
--#
-- source: partition_join.sql:467
CREATE TABLE prt2_l (a int, b int, c varchar) PARTITION BY RANGE(b);
--#
-- source: partition_join.sql:468
CREATE TABLE prt2_l_p1 PARTITION OF prt2_l FOR VALUES FROM (0) TO (250);
--#
-- source: partition_join.sql:469
CREATE TABLE prt2_l_p2 PARTITION OF prt2_l FOR VALUES FROM (250) TO (500) PARTITION BY LIST (c);
--#
-- source: partition_join.sql:470
CREATE TABLE prt2_l_p2_p1 PARTITION OF prt2_l_p2 FOR VALUES IN ('0000', '0001');
--#
-- source: partition_join.sql:471
CREATE TABLE prt2_l_p2_p2 PARTITION OF prt2_l_p2 FOR VALUES IN ('0002', '0003');
--#
-- source: partition_join.sql:472
CREATE TABLE prt2_l_p3 PARTITION OF prt2_l FOR VALUES FROM (500) TO (600) PARTITION BY RANGE (a);
--#
-- source: partition_join.sql:473
CREATE TABLE prt2_l_p3_p1 PARTITION OF prt2_l_p3 FOR VALUES FROM (0) TO (13);
--#
-- source: partition_join.sql:474
CREATE TABLE prt2_l_p3_p2 PARTITION OF prt2_l_p3 FOR VALUES FROM (13) TO (25);
--#
-- source: partition_join.sql:475
INSERT INTO prt2_l SELECT i % 25, i, to_char(i % 4, 'FM0000') FROM generate_series(0, 599, 3) i;
--#
-- source: partition_join.sql:476
ANALYZE prt2_l;
--#
-- source: partition_join.sql:479
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_l t1, prt2_l t2 WHERE t1.a = t2.b AND t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:481
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_l t1, prt2_l t2 WHERE t1.a = t2.b AND t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:484
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_l t1, prt2_l t2 WHERE t1.a = t2.a AND t1.a = t2.b AND t1.c = t2.c ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:486
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_l t1, prt2_l t2 WHERE t1.a = t2.a AND t1.a = t2.b AND t1.c = t2.c ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:489
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_l t1 LEFT JOIN prt2_l t2 ON t1.a = t2.b AND t1.c = t2.c WHERE t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:491
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_l t1 LEFT JOIN prt2_l t2 ON t1.a = t2.b AND t1.c = t2.c WHERE t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:494
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_l t1 RIGHT JOIN prt2_l t2 ON t1.a = t2.b AND t1.c = t2.c WHERE t2.a = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:496
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_l t1 RIGHT JOIN prt2_l t2 ON t1.a = t2.b AND t1.c = t2.c WHERE t2.a = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:499
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT * FROM prt1_l WHERE prt1_l.b = 0) t1 FULL JOIN (SELECT * FROM prt2_l WHERE prt2_l.a = 0) t2 ON (t1.a = t2.b AND t1.c = t2.c) ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:501
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT * FROM prt1_l WHERE prt1_l.b = 0) t1 FULL JOIN (SELECT * FROM prt2_l WHERE prt2_l.a = 0) t2 ON (t1.a = t2.b AND t1.c = t2.c) ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:504
EXPLAIN (COSTS OFF)
SELECT * FROM prt1_l t1 LEFT JOIN LATERAL
			  (SELECT t2.a AS t2a, t2.c AS t2c, t2.b AS t2b, t3.b AS t3b, least(t1.a,t2.a,t3.b) FROM prt1_l t2 JOIN prt2_l t3 ON (t2.a = t3.b AND t2.c = t3.c)) ss
			  ON t1.a = ss.t2a AND t1.c = ss.t2c WHERE t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:508
SELECT * FROM prt1_l t1 LEFT JOIN LATERAL
			  (SELECT t2.a AS t2a, t2.c AS t2c, t2.b AS t2b, t3.b AS t3b, least(t1.a,t2.a,t3.b) FROM prt1_l t2 JOIN prt2_l t3 ON (t2.a = t3.b AND t2.c = t3.c)) ss
			  ON t1.a = ss.t2a AND t1.c = ss.t2c WHERE t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:513
EXPLAIN (COSTS OFF)
SELECT * FROM prt1_l t1 JOIN LATERAL
			  (SELECT * FROM prt1_l t2 TABLESAMPLE SYSTEM (t1.a) REPEATABLE(t1.b)) s
			  ON t1.a = s.a AND t1.b = s.b AND t1.c = s.c;
--#
-- source: partition_join.sql:519
EXPLAIN (COSTS OFF)
SELECT COUNT(*) FROM prt1_l t1 LEFT JOIN LATERAL
			  (SELECT t1.b AS t1b, t2.* FROM prt2_l t2) s
			  ON t1.a = s.b AND t1.b = s.a AND t1.c = s.c
			  WHERE s.t1b = s.a;
--#
-- source: partition_join.sql:524
SELECT COUNT(*) FROM prt1_l t1 LEFT JOIN LATERAL
			  (SELECT t1.b AS t1b, t2.* FROM prt2_l t2) s
			  ON t1.a = s.b AND t1.b = s.a AND t1.c = s.c
			  WHERE s.t1b = s.a;
--#
-- source: partition_join.sql:530
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT * FROM prt1_l WHERE a = 1 AND a = 2) t1 RIGHT JOIN prt2_l t2 ON t1.a = t2.b AND t1.b = t2.a AND t1.c = t2.c;
--#
-- source: partition_join.sql:537
EXPLAIN (COSTS OFF)
DELETE FROM prt1_l
WHERE EXISTS (
  SELECT 1
    FROM int4_tbl,
         LATERAL (SELECT int4_tbl.f1 FROM int8_tbl LIMIT 2) ss
    WHERE prt1_l.c IS NULL);
--#
-- source: partition_join.sql:548
CREATE TABLE prt1_n (a int, b int, c varchar) PARTITION BY RANGE(c);
--#
-- source: partition_join.sql:549
CREATE TABLE prt1_n_p1 PARTITION OF prt1_n FOR VALUES FROM ('0000') TO ('0250');
--#
-- source: partition_join.sql:550
CREATE TABLE prt1_n_p2 PARTITION OF prt1_n FOR VALUES FROM ('0250') TO ('0500');
--#
-- source: partition_join.sql:551
INSERT INTO prt1_n SELECT i, i, to_char(i, 'FM0000') FROM generate_series(0, 499, 2) i;
--#
-- source: partition_join.sql:552
ANALYZE prt1_n;
--#
-- source: partition_join.sql:554
CREATE TABLE prt2_n (a int, b int, c text) PARTITION BY LIST(c);
--#
-- source: partition_join.sql:555
CREATE TABLE prt2_n_p1 PARTITION OF prt2_n FOR VALUES IN ('0000', '0003', '0004', '0010', '0006', '0007');
--#
-- source: partition_join.sql:556
CREATE TABLE prt2_n_p2 PARTITION OF prt2_n FOR VALUES IN ('0001', '0005', '0002', '0009', '0008', '0011');
--#
-- source: partition_join.sql:557
INSERT INTO prt2_n SELECT i, i, to_char(i/50, 'FM0000') FROM generate_series(0, 599, 2) i;
--#
-- source: partition_join.sql:558
ANALYZE prt2_n;
--#
-- source: partition_join.sql:560
CREATE TABLE prt3_n (a int, b int, c text) PARTITION BY LIST(c);
--#
-- source: partition_join.sql:561
CREATE TABLE prt3_n_p1 PARTITION OF prt3_n FOR VALUES IN ('0000', '0004', '0006', '0007');
--#
-- source: partition_join.sql:562
CREATE TABLE prt3_n_p2 PARTITION OF prt3_n FOR VALUES IN ('0001', '0002', '0008', '0010');
--#
-- source: partition_join.sql:563
CREATE TABLE prt3_n_p3 PARTITION OF prt3_n FOR VALUES IN ('0003', '0005', '0009', '0011');
--#
-- source: partition_join.sql:565
ANALYZE prt3_n;
--#
-- source: partition_join.sql:567
CREATE TABLE prt4_n (a int, b int, c text) PARTITION BY RANGE(a);
--#
-- source: partition_join.sql:568
CREATE TABLE prt4_n_p1 PARTITION OF prt4_n FOR VALUES FROM (0) TO (300);
--#
-- source: partition_join.sql:569
CREATE TABLE prt4_n_p2 PARTITION OF prt4_n FOR VALUES FROM (300) TO (500);
--#
-- source: partition_join.sql:570
CREATE TABLE prt4_n_p3 PARTITION OF prt4_n FOR VALUES FROM (500) TO (600);
--#
-- source: partition_join.sql:571
INSERT INTO prt4_n SELECT i, i, to_char(i, 'FM0000') FROM generate_series(0, 599, 2) i;
--#
-- source: partition_join.sql:572
ANALYZE prt4_n;
--#
-- source: partition_join.sql:575
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1 t1, prt4_n t2 WHERE t1.a = t2.a;
--#
-- source: partition_join.sql:577
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1 t1, prt4_n t2, prt2 t3 WHERE t1.a = t2.a and t1.a = t3.b;
--#
-- source: partition_join.sql:582
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1 t1 LEFT JOIN prt2 t2 ON (t1.a < t2.b);
--#
-- source: partition_join.sql:587
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_m t1, prt2_m t2 WHERE t1.a = (t2.b + t2.a)/2;
--#
-- source: partition_join.sql:592
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_m t1 LEFT JOIN prt2_m t2 ON t1.a = t2.b;
--#
-- source: partition_join.sql:596
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_m t1 LEFT JOIN prt2_m t2 ON t1.c = t2.c;
--#
-- source: partition_join.sql:601
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_n t1 LEFT JOIN prt2_n t2 ON (t1.c = t2.c);
--#
-- source: partition_join.sql:606
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_n t1 JOIN prt2_n t2 ON (t1.c = t2.c) JOIN plt1 t3 ON (t1.c = t3.c);
--#
-- source: partition_join.sql:611
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_n t1 FULL JOIN prt1 t2 ON (t1.c = t2.c);
--#
-- source: partition_join.sql:618
create temp table prtx1 (a integer, b integer, c integer)
  partition by range (a);
--#
-- source: partition_join.sql:620
create temp table prtx1_1 partition of prtx1 for values from (1) to (11);
--#
-- source: partition_join.sql:621
create temp table prtx1_2 partition of prtx1 for values from (11) to (21);
--#
-- source: partition_join.sql:622
create temp table prtx1_3 partition of prtx1 for values from (21) to (31);
--#
-- source: partition_join.sql:623
create temp table prtx2 (a integer, b integer, c integer)
  partition by range (a);
--#
-- source: partition_join.sql:625
create temp table prtx2_1 partition of prtx2 for values from (1) to (11);
--#
-- source: partition_join.sql:626
create temp table prtx2_2 partition of prtx2 for values from (11) to (21);
--#
-- source: partition_join.sql:627
create temp table prtx2_3 partition of prtx2 for values from (21) to (31);
--#
-- source: partition_join.sql:628
insert into prtx1 select 1 + i%30, i, i
  from generate_series(1,1000) i;
--#
-- source: partition_join.sql:630
insert into prtx2 select 1 + i%30, i, i
  from generate_series(1,500) i, generate_series(1,10) j;
--#
-- source: partition_join.sql:632
create index on prtx2 (b);
--#
-- source: partition_join.sql:633
create index on prtx2 (c);
--#
-- source: partition_join.sql:634
analyze prtx1;
--#
-- source: partition_join.sql:635
analyze prtx2;
--#
-- source: partition_join.sql:637
explain (costs off)
select * from prtx1
where not exists (select 1 from prtx2
                  where prtx2.a=prtx1.a and prtx2.b=prtx1.b and prtx2.c=123)
  and a<20 and c=120;
--#
-- source: partition_join.sql:643
select * from prtx1
where not exists (select 1 from prtx2
                  where prtx2.a=prtx1.a and prtx2.b=prtx1.b and prtx2.c=123)
  and a<20 and c=120;
--#
-- source: partition_join.sql:648
explain (costs off)
select * from prtx1
where not exists (select 1 from prtx2
                  where prtx2.a=prtx1.a and (prtx2.b=prtx1.b+1 or prtx2.c=99))
  and a<20 and c=91;
--#
-- source: partition_join.sql:654
select * from prtx1
where not exists (select 1 from prtx2
                  where prtx2.a=prtx1.a and (prtx2.b=prtx1.b+1 or prtx2.c=99))
  and a<20 and c=91;
--#
-- source: partition_join.sql:664
CREATE TABLE prt1_adv (a int, b int, c varchar) PARTITION BY RANGE (a);
--#
-- source: partition_join.sql:665
CREATE TABLE prt1_adv_p1 PARTITION OF prt1_adv FOR VALUES FROM (100) TO (200);
--#
-- source: partition_join.sql:666
CREATE TABLE prt1_adv_p2 PARTITION OF prt1_adv FOR VALUES FROM (200) TO (300);
--#
-- source: partition_join.sql:667
CREATE TABLE prt1_adv_p3 PARTITION OF prt1_adv FOR VALUES FROM (300) TO (400);
--#
-- source: partition_join.sql:668
CREATE INDEX prt1_adv_a_idx ON prt1_adv (a);
--#
-- source: partition_join.sql:669
INSERT INTO prt1_adv SELECT i, i % 25, to_char(i, 'FM0000') FROM generate_series(100, 399) i;
--#
-- source: partition_join.sql:670
ANALYZE prt1_adv;
--#
-- source: partition_join.sql:672
CREATE TABLE prt2_adv (a int, b int, c varchar) PARTITION BY RANGE (b);
--#
-- source: partition_join.sql:673
CREATE TABLE prt2_adv_p1 PARTITION OF prt2_adv FOR VALUES FROM (100) TO (150);
--#
-- source: partition_join.sql:674
CREATE TABLE prt2_adv_p2 PARTITION OF prt2_adv FOR VALUES FROM (200) TO (300);
--#
-- source: partition_join.sql:675
CREATE TABLE prt2_adv_p3 PARTITION OF prt2_adv FOR VALUES FROM (350) TO (500);
--#
-- source: partition_join.sql:676
CREATE INDEX prt2_adv_b_idx ON prt2_adv (b);
--#
-- source: partition_join.sql:677
INSERT INTO prt2_adv_p1 SELECT i % 25, i, to_char(i, 'FM0000') FROM generate_series(100, 149) i;
--#
-- source: partition_join.sql:678
INSERT INTO prt2_adv_p2 SELECT i % 25, i, to_char(i, 'FM0000') FROM generate_series(200, 299) i;
--#
-- source: partition_join.sql:679
INSERT INTO prt2_adv_p3 SELECT i % 25, i, to_char(i, 'FM0000') FROM generate_series(350, 499) i;
--#
-- source: partition_join.sql:680
ANALYZE prt2_adv;
--#
-- source: partition_join.sql:683
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_adv t1 INNER JOIN prt2_adv t2 ON (t1.a = t2.b) WHERE t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:685
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_adv t1 INNER JOIN prt2_adv t2 ON (t1.a = t2.b) WHERE t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:688
EXPLAIN (COSTS OFF)
SELECT t1.* FROM prt1_adv t1 WHERE EXISTS (SELECT 1 FROM prt2_adv t2 WHERE t1.a = t2.b) AND t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:690
SELECT t1.* FROM prt1_adv t1 WHERE EXISTS (SELECT 1 FROM prt2_adv t2 WHERE t1.a = t2.b) AND t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:693
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_adv t1 LEFT JOIN prt2_adv t2 ON (t1.a = t2.b) WHERE t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:695
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_adv t1 LEFT JOIN prt2_adv t2 ON (t1.a = t2.b) WHERE t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:698
EXPLAIN (COSTS OFF)
SELECT t1.* FROM prt1_adv t1 WHERE NOT EXISTS (SELECT 1 FROM prt2_adv t2 WHERE t1.a = t2.b) AND t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:700
SELECT t1.* FROM prt1_adv t1 WHERE NOT EXISTS (SELECT 1 FROM prt2_adv t2 WHERE t1.a = t2.b) AND t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:703
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT 175 phv, * FROM prt1_adv WHERE prt1_adv.b = 0) t1 FULL JOIN (SELECT 425 phv, * FROM prt2_adv WHERE prt2_adv.a = 0) t2 ON (t1.a = t2.b) WHERE t1.phv = t1.a OR t2.phv = t2.b ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:705
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT 175 phv, * FROM prt1_adv WHERE prt1_adv.b = 0) t1 FULL JOIN (SELECT 425 phv, * FROM prt2_adv WHERE prt2_adv.a = 0) t2 ON (t1.a = t2.b) WHERE t1.phv = t1.a OR t2.phv = t2.b ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:708
CREATE TABLE prt2_adv_extra PARTITION OF prt2_adv FOR VALUES FROM (500) TO (MAXVALUE);
--#
-- source: partition_join.sql:709
INSERT INTO prt2_adv SELECT i % 25, i, to_char(i, 'FM0000') FROM generate_series(500, 599) i;
--#
-- source: partition_join.sql:729
EXPLAIN (COSTS OFF)
SELECT t1.b, t1.c, t2.a, t2.c FROM prt2_adv t1 LEFT JOIN prt1_adv t2 ON (t1.b = t2.a) WHERE t1.a = 0 ORDER BY t1.b, t2.a;
--#
-- source: partition_join.sql:739
EXPLAIN (COSTS OFF)
SELECT t1.* FROM prt2_adv t1 WHERE NOT EXISTS (SELECT 1 FROM prt1_adv t2 WHERE t1.b = t2.a) AND t1.a = 0 ORDER BY t1.b;
--#
-- source: partition_join.sql:748
EXPLAIN (COSTS OFF)
SELECT t1.b, t1.c, t2.a, t2.c, t3.a, t3.c FROM prt2_adv t1 LEFT JOIN prt1_adv t2 ON (t1.b = t2.a) INNER JOIN prt1_adv t3 ON (t1.b = t3.a) WHERE t1.a = 0 ORDER BY t1.b, t2.a, t3.a;
--#
-- source: partition_join.sql:750
SELECT t1.b, t1.c, t2.a, t2.c, t3.a, t3.c FROM prt2_adv t1 LEFT JOIN prt1_adv t2 ON (t1.b = t2.a) INNER JOIN prt1_adv t3 ON (t1.b = t3.a) WHERE t1.a = 0 ORDER BY t1.b, t2.a, t3.a;
--#
-- source: partition_join.sql:752
DROP TABLE prt2_adv_extra;
--#
-- source: partition_join.sql:756
ALTER TABLE prt2_adv DETACH PARTITION prt2_adv_p3;
--#
-- source: partition_join.sql:758
CREATE TABLE prt2_adv_p3_1 PARTITION OF prt2_adv FOR VALUES FROM (350) TO (375);
--#
-- source: partition_join.sql:759
CREATE TABLE prt2_adv_p3_2 PARTITION OF prt2_adv FOR VALUES FROM (375) TO (500);
--#
-- source: partition_join.sql:760
INSERT INTO prt2_adv SELECT i % 25, i, to_char(i, 'FM0000') FROM generate_series(350, 499) i;
--#
-- source: partition_join.sql:783
DROP TABLE prt2_adv_p3_1;
--#
-- source: partition_join.sql:784
DROP TABLE prt2_adv_p3_2;
--#
-- source: partition_join.sql:788
ALTER TABLE prt1_adv DETACH PARTITION prt1_adv_p1;
--#
-- source: partition_join.sql:790
ALTER TABLE prt1_adv ATTACH PARTITION prt1_adv_p1 DEFAULT;
--#
-- source: partition_join.sql:791
ALTER TABLE prt1_adv DETACH PARTITION prt1_adv_p3;
--#
-- source: partition_join.sql:801
ALTER TABLE prt1_adv ATTACH PARTITION prt1_adv_p3 FOR VALUES FROM (300) TO (400);
--#
-- source: partition_join.sql:805
ALTER TABLE prt2_adv ATTACH PARTITION prt2_adv_p3 FOR VALUES FROM (350) TO (500);
--#
-- source: partition_join.sql:815
ALTER TABLE prt2_adv ATTACH PARTITION prt2_adv_p3 DEFAULT;
--#
-- source: partition_join.sql:823
DROP TABLE prt1_adv_p3;
--#
-- source: partition_join.sql:826
DROP TABLE prt2_adv_p3;
--#
-- source: partition_join.sql:829
CREATE TABLE prt3_adv (a int, b int, c varchar) PARTITION BY RANGE (a);
--#
-- source: partition_join.sql:830
CREATE TABLE prt3_adv_p1 PARTITION OF prt3_adv FOR VALUES FROM (200) TO (300);
--#
-- source: partition_join.sql:831
CREATE TABLE prt3_adv_p2 PARTITION OF prt3_adv FOR VALUES FROM (300) TO (400);
--#
-- source: partition_join.sql:832
CREATE INDEX prt3_adv_a_idx ON prt3_adv (a);
--#
-- source: partition_join.sql:833
INSERT INTO prt3_adv SELECT i, i % 25, to_char(i, 'FM0000') FROM generate_series(200, 399) i;
--#
-- source: partition_join.sql:834
ANALYZE prt3_adv;
--#
-- source: partition_join.sql:837
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c, t3.a, t3.c FROM prt1_adv t1 LEFT JOIN prt2_adv t2 ON (t1.a = t2.b) LEFT JOIN prt3_adv t3 ON (t1.a = t3.a) WHERE t1.b = 0 ORDER BY t1.a, t2.b, t3.a;
--#
-- source: partition_join.sql:839
SELECT t1.a, t1.c, t2.b, t2.c, t3.a, t3.c FROM prt1_adv t1 LEFT JOIN prt2_adv t2 ON (t1.a = t2.b) LEFT JOIN prt3_adv t3 ON (t1.a = t3.a) WHERE t1.b = 0 ORDER BY t1.a, t2.b, t3.a;
--#
-- source: partition_join.sql:841
DROP TABLE prt1_adv;
--#
-- source: partition_join.sql:842
DROP TABLE prt2_adv;
--#
-- source: partition_join.sql:843
DROP TABLE prt3_adv;
--#
-- source: partition_join.sql:855
CREATE TABLE prt2_adv_p1 PARTITION OF prt2_adv FOR VALUES FROM (100) TO (200);
--#
-- source: partition_join.sql:856
CREATE TABLE prt2_adv_p2 PARTITION OF prt2_adv FOR VALUES FROM (200) TO (400);
--#
-- source: partition_join.sql:858
INSERT INTO prt2_adv SELECT i % 25, i, to_char(i, 'FM0000') FROM generate_series(100, 399) i;
--#
-- source: partition_join.sql:861
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_adv t1 INNER JOIN prt2_adv t2 ON (t1.a = t2.b) WHERE t1.a < 300 AND t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:863
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_adv t1 INNER JOIN prt2_adv t2 ON (t1.a = t2.b) WHERE t1.a < 300 AND t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:866
CREATE TABLE prt1_adv_default PARTITION OF prt1_adv DEFAULT;
--#
-- source: partition_join.sql:869
CREATE TABLE prt2_adv_default PARTITION OF prt2_adv DEFAULT;
--#
-- source: partition_join.sql:872
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_adv t1 INNER JOIN prt2_adv t2 ON (t1.a = t2.b) WHERE t1.a >= 100 AND t1.a < 300 AND t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:874
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_adv t1 INNER JOIN prt2_adv t2 ON (t1.a = t2.b) WHERE t1.a >= 100 AND t1.a < 300 AND t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:881
CREATE TABLE plt1_adv (a int, b int, c text) PARTITION BY LIST (c);
--#
-- source: partition_join.sql:882
CREATE TABLE plt1_adv_p1 PARTITION OF plt1_adv FOR VALUES IN ('0001', '0003');
--#
-- source: partition_join.sql:883
CREATE TABLE plt1_adv_p2 PARTITION OF plt1_adv FOR VALUES IN ('0004', '0006');
--#
-- source: partition_join.sql:884
CREATE TABLE plt1_adv_p3 PARTITION OF plt1_adv FOR VALUES IN ('0008', '0009');
--#
-- source: partition_join.sql:885
INSERT INTO plt1_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (1, 3, 4, 6, 8, 9);
--#
-- source: partition_join.sql:886
ANALYZE plt1_adv;
--#
-- source: partition_join.sql:888
CREATE TABLE plt2_adv (a int, b int, c text) PARTITION BY LIST (c);
--#
-- source: partition_join.sql:889
CREATE TABLE plt2_adv_p1 PARTITION OF plt2_adv FOR VALUES IN ('0002', '0003');
--#
-- source: partition_join.sql:890
CREATE TABLE plt2_adv_p2 PARTITION OF plt2_adv FOR VALUES IN ('0004', '0006');
--#
-- source: partition_join.sql:891
CREATE TABLE plt2_adv_p3 PARTITION OF plt2_adv FOR VALUES IN ('0007', '0009');
--#
-- source: partition_join.sql:892
INSERT INTO plt2_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (2, 3, 4, 6, 7, 9);
--#
-- source: partition_join.sql:893
ANALYZE plt2_adv;
--#
-- source: partition_join.sql:896
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 INNER JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:898
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 INNER JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:901
EXPLAIN (COSTS OFF)
SELECT t1.* FROM plt1_adv t1 WHERE EXISTS (SELECT 1 FROM plt2_adv t2 WHERE t1.a = t2.a AND t1.c = t2.c) AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:903
SELECT t1.* FROM plt1_adv t1 WHERE EXISTS (SELECT 1 FROM plt2_adv t2 WHERE t1.a = t2.a AND t1.c = t2.c) AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:906
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:908
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:911
EXPLAIN (COSTS OFF)
SELECT t1.* FROM plt1_adv t1 WHERE NOT EXISTS (SELECT 1 FROM plt2_adv t2 WHERE t1.a = t2.a AND t1.c = t2.c) AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:913
SELECT t1.* FROM plt1_adv t1 WHERE NOT EXISTS (SELECT 1 FROM plt2_adv t2 WHERE t1.a = t2.a AND t1.c = t2.c) AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:916
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 FULL JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE coalesce(t1.b, 0) < 10 AND coalesce(t2.b, 0) < 10 ORDER BY t1.a, t2.a;
--#
-- source: partition_join.sql:918
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 FULL JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE coalesce(t1.b, 0) < 10 AND coalesce(t2.b, 0) < 10 ORDER BY t1.a, t2.a;
--#
-- source: partition_join.sql:921
CREATE TABLE plt2_adv_extra PARTITION OF plt2_adv FOR VALUES IN ('0000');
--#
-- source: partition_join.sql:922
INSERT INTO plt2_adv_extra VALUES (0, 0, '0000');
--#
-- source: partition_join.sql:942
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c FROM plt2_adv t1 LEFT JOIN plt1_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:952
EXPLAIN (COSTS OFF)
SELECT t1.* FROM plt2_adv t1 WHERE NOT EXISTS (SELECT 1 FROM plt1_adv t2 WHERE t1.a = t2.a AND t1.c = t2.c) AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:960
DROP TABLE plt2_adv_extra;
--#
-- source: partition_join.sql:964
ALTER TABLE plt2_adv DETACH PARTITION plt2_adv_p2;
--#
-- source: partition_join.sql:966
CREATE TABLE plt2_adv_p2_1 PARTITION OF plt2_adv FOR VALUES IN ('0004');
--#
-- source: partition_join.sql:967
CREATE TABLE plt2_adv_p2_2 PARTITION OF plt2_adv FOR VALUES IN ('0006');
--#
-- source: partition_join.sql:968
INSERT INTO plt2_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (4, 6);
--#
-- source: partition_join.sql:991
DROP TABLE plt2_adv_p2_1;
--#
-- source: partition_join.sql:992
DROP TABLE plt2_adv_p2_2;
--#
-- source: partition_join.sql:994
ALTER TABLE plt2_adv ATTACH PARTITION plt2_adv_p2 FOR VALUES IN ('0004', '0006');
--#
-- source: partition_join.sql:997
ALTER TABLE plt1_adv DETACH PARTITION plt1_adv_p1;
--#
-- source: partition_join.sql:999
CREATE TABLE plt1_adv_p1_null PARTITION OF plt1_adv FOR VALUES IN (NULL, '0001', '0003');
--#
-- source: partition_join.sql:1000
INSERT INTO plt1_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (1, 3);
--#
-- source: partition_join.sql:1001
INSERT INTO plt1_adv VALUES (-1, -1, NULL);
--#
-- source: partition_join.sql:1004
ALTER TABLE plt2_adv DETACH PARTITION plt2_adv_p3;
--#
-- source: partition_join.sql:1006
CREATE TABLE plt2_adv_p3_null PARTITION OF plt2_adv FOR VALUES IN (NULL, '0007', '0009');
--#
-- source: partition_join.sql:1007
INSERT INTO plt2_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (7, 9);
--#
-- source: partition_join.sql:1008
INSERT INTO plt2_adv VALUES (-1, -1, NULL);
--#
-- source: partition_join.sql:1036
DROP TABLE plt1_adv_p1_null;
--#
-- source: partition_join.sql:1038
ALTER TABLE plt1_adv ATTACH PARTITION plt1_adv_p1 FOR VALUES IN ('0001', '0003');
--#
-- source: partition_join.sql:1041
CREATE TABLE plt1_adv_extra PARTITION OF plt1_adv FOR VALUES IN (NULL);
--#
-- source: partition_join.sql:1045
DROP TABLE plt2_adv_p3_null;
--#
-- source: partition_join.sql:1047
ALTER TABLE plt2_adv ATTACH PARTITION plt2_adv_p3 FOR VALUES IN ('0007', '0009');
--#
-- source: partition_join.sql:1067
CREATE TABLE plt2_adv_extra PARTITION OF plt2_adv FOR VALUES IN (NULL);
--#
-- source: partition_join.sql:1087
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c, t3.a, t3.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) LEFT JOIN plt1_adv t3 ON (t1.a = t3.a AND t1.c = t3.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1089
SELECT t1.a, t1.c, t2.a, t2.c, t3.a, t3.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) LEFT JOIN plt1_adv t3 ON (t1.a = t3.a AND t1.c = t3.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1091
DROP TABLE plt1_adv_extra;
--#
-- source: partition_join.sql:1097
ALTER TABLE plt1_adv ATTACH PARTITION plt1_adv_p1 DEFAULT;
--#
-- source: partition_join.sql:1098
DROP TABLE plt1_adv_p3;
--#
-- source: partition_join.sql:1101
DROP TABLE plt2_adv_p3;
--#
-- source: partition_join.sql:1113
CREATE TABLE plt2_adv_p2_ext PARTITION OF plt2_adv FOR VALUES IN ('0004', '0005', '0006');
--#
-- source: partition_join.sql:1114
INSERT INTO plt2_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (4, 5, 6);
--#
-- source: partition_join.sql:1122
ALTER TABLE plt2_adv DETACH PARTITION plt2_adv_p2_ext;
--#
-- source: partition_join.sql:1124
ALTER TABLE plt2_adv ATTACH PARTITION plt2_adv_p2_ext DEFAULT;
--#
-- source: partition_join.sql:1132
DROP TABLE plt2_adv_p2_ext;
--#
-- source: partition_join.sql:1137
CREATE TABLE plt3_adv (a int, b int, c text) PARTITION BY LIST (c);
--#
-- source: partition_join.sql:1138
CREATE TABLE plt3_adv_p1 PARTITION OF plt3_adv FOR VALUES IN ('0004', '0006');
--#
-- source: partition_join.sql:1139
CREATE TABLE plt3_adv_p2 PARTITION OF plt3_adv FOR VALUES IN ('0007', '0009');
--#
-- source: partition_join.sql:1140
INSERT INTO plt3_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (4, 6, 7, 9);
--#
-- source: partition_join.sql:1141
ANALYZE plt3_adv;
--#
-- source: partition_join.sql:1144
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c, t3.a, t3.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) LEFT JOIN plt3_adv t3 ON (t1.a = t3.a AND t1.c = t3.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1146
SELECT t1.a, t1.c, t2.a, t2.c, t3.a, t3.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) LEFT JOIN plt3_adv t3 ON (t1.a = t3.a AND t1.c = t3.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1150
DROP TABLE plt2_adv_p1;
--#
-- source: partition_join.sql:1152
CREATE TABLE plt2_adv_p1_null PARTITION OF plt2_adv FOR VALUES IN (NULL, '0001', '0003');
--#
-- source: partition_join.sql:1153
INSERT INTO plt2_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (1, 3);
--#
-- source: partition_join.sql:1161
DROP TABLE plt2_adv_p1_null;
--#
-- source: partition_join.sql:1163
CREATE TABLE plt2_adv_p1_null PARTITION OF plt2_adv FOR VALUES IN (NULL);
--#
-- source: partition_join.sql:1171
DROP TABLE plt1_adv;
--#
-- source: partition_join.sql:1172
DROP TABLE plt2_adv;
--#
-- source: partition_join.sql:1173
DROP TABLE plt3_adv;
--#
-- source: partition_join.sql:1177
CREATE TABLE plt1_adv_p1 PARTITION OF plt1_adv FOR VALUES IN ('0001');
--#
-- source: partition_join.sql:1178
CREATE TABLE plt1_adv_p2 PARTITION OF plt1_adv FOR VALUES IN ('0002');
--#
-- source: partition_join.sql:1179
CREATE TABLE plt1_adv_p3 PARTITION OF plt1_adv FOR VALUES IN ('0003');
--#
-- source: partition_join.sql:1180
CREATE TABLE plt1_adv_p4 PARTITION OF plt1_adv FOR VALUES IN (NULL, '0004', '0005');
--#
-- source: partition_join.sql:1181
INSERT INTO plt1_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (1, 2, 3, 4, 5);
--#
-- source: partition_join.sql:1186
CREATE TABLE plt2_adv_p1 PARTITION OF plt2_adv FOR VALUES IN ('0001', '0002');
--#
-- source: partition_join.sql:1187
CREATE TABLE plt2_adv_p2 PARTITION OF plt2_adv FOR VALUES IN (NULL);
--#
-- source: partition_join.sql:1188
CREATE TABLE plt2_adv_p3 PARTITION OF plt2_adv FOR VALUES IN ('0003');
--#
-- source: partition_join.sql:1189
CREATE TABLE plt2_adv_p4 PARTITION OF plt2_adv FOR VALUES IN ('0004', '0005');
--#
-- source: partition_join.sql:1190
INSERT INTO plt2_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (1, 2, 3, 4, 5);
--#
-- source: partition_join.sql:1194
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 INNER JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.c IN ('0003', '0004', '0005') AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1196
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 INNER JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.c IN ('0003', '0004', '0005') AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1198
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.c IS NULL AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1200
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.c IS NULL AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1202
CREATE TABLE plt1_adv_default PARTITION OF plt1_adv DEFAULT;
--#
-- source: partition_join.sql:1205
CREATE TABLE plt2_adv_default PARTITION OF plt2_adv DEFAULT;
--#
-- source: partition_join.sql:1221
CREATE TABLE plt1_adv_p1 PARTITION OF plt1_adv FOR VALUES IN ('0000', '0001', '0002');
--#
-- source: partition_join.sql:1222
CREATE TABLE plt1_adv_p2 PARTITION OF plt1_adv FOR VALUES IN ('0003', '0004');
--#
-- source: partition_join.sql:1223
INSERT INTO plt1_adv SELECT i, i, to_char(i % 5, 'FM0000') FROM generate_series(0, 24) i;
--#
-- source: partition_join.sql:1227
CREATE TABLE plt2_adv_p1 PARTITION OF plt2_adv FOR VALUES IN ('0002');
--#
-- source: partition_join.sql:1228
CREATE TABLE plt2_adv_p2 PARTITION OF plt2_adv FOR VALUES IN ('0003', '0004');
--#
-- source: partition_join.sql:1229
INSERT INTO plt2_adv SELECT i, i, to_char(i % 5, 'FM0000') FROM generate_series(0, 24) i WHERE i % 5 IN (2, 3, 4);
--#
-- source: partition_join.sql:1233
CREATE TABLE plt3_adv_p1 PARTITION OF plt3_adv FOR VALUES IN ('0001');
--#
-- source: partition_join.sql:1234
CREATE TABLE plt3_adv_p2 PARTITION OF plt3_adv FOR VALUES IN ('0003', '0004');
--#
-- source: partition_join.sql:1235
INSERT INTO plt3_adv SELECT i, i, to_char(i % 5, 'FM0000') FROM generate_series(0, 24) i WHERE i % 5 IN (1, 3, 4);
--#
-- source: partition_join.sql:1242
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c, t3.a, t3.c FROM (plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c)) FULL JOIN plt3_adv t3 ON (t1.a = t3.a AND t1.c = t3.c) WHERE coalesce(t1.a, 0) % 5 != 3 AND coalesce(t1.a, 0) % 5 != 4 ORDER BY t1.c, t1.a, t2.a, t3.a;
--#
-- source: partition_join.sql:1244
SELECT t1.a, t1.c, t2.a, t2.c, t3.a, t3.c FROM (plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c)) FULL JOIN plt3_adv t3 ON (t1.a = t3.a AND t1.c = t3.c) WHERE coalesce(t1.a, 0) % 5 != 3 AND coalesce(t1.a, 0) % 5 != 4 ORDER BY t1.c, t1.a, t2.a, t3.a;
--#
-- source: partition_join.sql:1252
CREATE TABLE alpha (a double precision, b int, c text) PARTITION BY RANGE (a);
--#
-- source: partition_join.sql:1253
CREATE TABLE alpha_neg PARTITION OF alpha FOR VALUES FROM ('-Infinity') TO (0) PARTITION BY RANGE (b);
--#
-- source: partition_join.sql:1254
CREATE TABLE alpha_pos PARTITION OF alpha FOR VALUES FROM (0) TO (10.0) PARTITION BY LIST (c);
--#
-- source: partition_join.sql:1255
CREATE TABLE alpha_neg_p1 PARTITION OF alpha_neg FOR VALUES FROM (100) TO (200);
--#
-- source: partition_join.sql:1256
CREATE TABLE alpha_neg_p2 PARTITION OF alpha_neg FOR VALUES FROM (200) TO (300);
--#
-- source: partition_join.sql:1257
CREATE TABLE alpha_neg_p3 PARTITION OF alpha_neg FOR VALUES FROM (300) TO (400);
--#
-- source: partition_join.sql:1258
CREATE TABLE alpha_pos_p1 PARTITION OF alpha_pos FOR VALUES IN ('0001', '0003');
--#
-- source: partition_join.sql:1259
CREATE TABLE alpha_pos_p2 PARTITION OF alpha_pos FOR VALUES IN ('0004', '0006');
--#
-- source: partition_join.sql:1260
CREATE TABLE alpha_pos_p3 PARTITION OF alpha_pos FOR VALUES IN ('0008', '0009');
--#
-- source: partition_join.sql:1261
INSERT INTO alpha_neg SELECT -1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(100, 399) i WHERE i % 10 IN (1, 3, 4, 6, 8, 9);
--#
-- source: partition_join.sql:1262
INSERT INTO alpha_pos SELECT  1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(100, 399) i WHERE i % 10 IN (1, 3, 4, 6, 8, 9);
--#
-- source: partition_join.sql:1263
ANALYZE alpha;
--#
-- source: partition_join.sql:1265
CREATE TABLE beta (a double precision, b int, c text) PARTITION BY RANGE (a);
--#
-- source: partition_join.sql:1266
CREATE TABLE beta_neg PARTITION OF beta FOR VALUES FROM (-10.0) TO (0) PARTITION BY RANGE (b);
--#
-- source: partition_join.sql:1267
CREATE TABLE beta_pos PARTITION OF beta FOR VALUES FROM (0) TO ('Infinity') PARTITION BY LIST (c);
--#
-- source: partition_join.sql:1268
CREATE TABLE beta_neg_p1 PARTITION OF beta_neg FOR VALUES FROM (100) TO (150);
--#
-- source: partition_join.sql:1269
CREATE TABLE beta_neg_p2 PARTITION OF beta_neg FOR VALUES FROM (200) TO (300);
--#
-- source: partition_join.sql:1270
CREATE TABLE beta_neg_p3 PARTITION OF beta_neg FOR VALUES FROM (350) TO (500);
--#
-- source: partition_join.sql:1271
CREATE TABLE beta_pos_p1 PARTITION OF beta_pos FOR VALUES IN ('0002', '0003');
--#
-- source: partition_join.sql:1272
CREATE TABLE beta_pos_p2 PARTITION OF beta_pos FOR VALUES IN ('0004', '0006');
--#
-- source: partition_join.sql:1273
CREATE TABLE beta_pos_p3 PARTITION OF beta_pos FOR VALUES IN ('0007', '0009');
--#
-- source: partition_join.sql:1274
INSERT INTO beta_neg SELECT -1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(100, 149) i WHERE i % 10 IN (2, 3, 4, 6, 7, 9);
--#
-- source: partition_join.sql:1275
INSERT INTO beta_neg SELECT -1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(200, 299) i WHERE i % 10 IN (2, 3, 4, 6, 7, 9);
--#
-- source: partition_join.sql:1276
INSERT INTO beta_neg SELECT -1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(350, 499) i WHERE i % 10 IN (2, 3, 4, 6, 7, 9);
--#
-- source: partition_join.sql:1277
INSERT INTO beta_pos SELECT  1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(100, 149) i WHERE i % 10 IN (2, 3, 4, 6, 7, 9);
--#
-- source: partition_join.sql:1278
INSERT INTO beta_pos SELECT  1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(200, 299) i WHERE i % 10 IN (2, 3, 4, 6, 7, 9);
--#
-- source: partition_join.sql:1279
INSERT INTO beta_pos SELECT  1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(350, 499) i WHERE i % 10 IN (2, 3, 4, 6, 7, 9);
--#
-- source: partition_join.sql:1280
ANALYZE beta;
--#
-- source: partition_join.sql:1282
EXPLAIN (COSTS OFF)
SELECT t1.*, t2.* FROM alpha t1 INNER JOIN beta t2 ON (t1.a = t2.a AND t1.b = t2.b) WHERE t1.b >= 125 AND t1.b < 225 ORDER BY t1.a, t1.b;
--#
-- source: partition_join.sql:1284
SELECT t1.*, t2.* FROM alpha t1 INNER JOIN beta t2 ON (t1.a = t2.a AND t1.b = t2.b) WHERE t1.b >= 125 AND t1.b < 225 ORDER BY t1.a, t1.b;
--#
-- source: partition_join.sql:1286
EXPLAIN (COSTS OFF)
SELECT t1.*, t2.* FROM alpha t1 INNER JOIN beta t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE ((t1.b >= 100 AND t1.b < 110) OR (t1.b >= 200 AND t1.b < 210)) AND ((t2.b >= 100 AND t2.b < 110) OR (t2.b >= 200 AND t2.b < 210)) AND t1.c IN ('0004', '0009') ORDER BY t1.a, t1.b, t2.b;
--#
-- source: partition_join.sql:1288
SELECT t1.*, t2.* FROM alpha t1 INNER JOIN beta t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE ((t1.b >= 100 AND t1.b < 110) OR (t1.b >= 200 AND t1.b < 210)) AND ((t2.b >= 100 AND t2.b < 110) OR (t2.b >= 200 AND t2.b < 210)) AND t1.c IN ('0004', '0009') ORDER BY t1.a, t1.b, t2.b;
--#
-- source: partition_join.sql:1290
EXPLAIN (COSTS OFF)
SELECT t1.*, t2.* FROM alpha t1 INNER JOIN beta t2 ON (t1.a = t2.a AND t1.b = t2.b AND t1.c = t2.c) WHERE ((t1.b >= 100 AND t1.b < 110) OR (t1.b >= 200 AND t1.b < 210)) AND ((t2.b >= 100 AND t2.b < 110) OR (t2.b >= 200 AND t2.b < 210)) AND t1.c IN ('0004', '0009') ORDER BY t1.a, t1.b;
--#
-- source: partition_join.sql:1292
SELECT t1.*, t2.* FROM alpha t1 INNER JOIN beta t2 ON (t1.a = t2.a AND t1.b = t2.b AND t1.c = t2.c) WHERE ((t1.b >= 100 AND t1.b < 110) OR (t1.b >= 200 AND t1.b < 210)) AND ((t2.b >= 100 AND t2.b < 110) OR (t2.b >= 200 AND t2.b < 210)) AND t1.c IN ('0004', '0009') ORDER BY t1.a, t1.b;
--#
-- source: partition_join.sql:1295
CREATE TABLE fract_t (id BIGINT, PRIMARY KEY (id)) PARTITION BY RANGE (id);
--#
-- source: partition_join.sql:1296
CREATE TABLE fract_t0 PARTITION OF fract_t FOR VALUES FROM ('0') TO ('1000');
--#
-- source: partition_join.sql:1297
CREATE TABLE fract_t1 PARTITION OF fract_t FOR VALUES FROM ('1000') TO ('2000');
--#
-- source: partition_join.sql:1300
INSERT INTO fract_t (id) (SELECT generate_series(0, 1999));
--#
-- source: partition_join.sql:1301
ANALYZE fract_t;
--#
-- source: partition_join.sql:1306
SET max_parallel_workers_per_gather = 0;
--#
-- source: partition_join.sql:1307
SET enable_mergejoin = off;
--#
-- source: partition_join.sql:1309
EXPLAIN (COSTS OFF)
SELECT x.id, y.id FROM fract_t x LEFT JOIN fract_t y USING (id) ORDER BY x.id ASC LIMIT 10;
--#
-- source: partition_join.sql:1312
EXPLAIN (COSTS OFF)
SELECT x.id, y.id FROM fract_t x LEFT JOIN fract_t y USING (id) ORDER BY x.id DESC LIMIT 10;
--#
-- source: partition_join.sql:1314
EXPLAIN (COSTS OFF) 
SELECT x.id, y.id FROM fract_t x LEFT JOIN fract_t y USING (id)
ORDER BY x.id DESC LIMIT 2;
--#
-- source: partition_join.sql:1322
CREATE INDEX pht1_c_idx ON pht1(c);
--#
-- source: partition_join.sql:1324
EXPLAIN (COSTS OFF) SELECT * FROM pht1 p1 JOIN pht1 p2 USING (c) LIMIT 1;
--#
-- source: partition_join.sql:1326
EXPLAIN (COSTS OFF) SELECT * FROM pht1 p1 JOIN pht1 p2 USING (c) LIMIT 100;
--#
-- source: partition_join.sql:1328
EXPLAIN (COSTS OFF) SELECT * FROM pht1 p1 JOIN pht1 p2 USING (c) LIMIT 1000;
--#
-- source: partition_join.sql:1331
SET max_parallel_workers_per_gather = 1;
--#
-- source: partition_join.sql:1332
SET debug_parallel_query = on;
--#
-- source: partition_join.sql:1335
RESET debug_parallel_query;
--#
-- source: partition_join.sql:1338
DROP INDEX pht1_c_idx CASCADE;
--#
-- source: partition_join.sql:1341
DROP TABLE fract_t;
--#
-- source: partition_join.sql:1343
RESET max_parallel_workers_per_gather;
--#
-- source: partition_join.sql:1344
RESET enable_partitionwise_join;
--#
-- source: identity.sql:2
SELECT attrelid, attname, attidentity FROM pg_attribute WHERE attidentity NOT IN ('', 'a', 'd');
--#
-- source: identity.sql:5
CREATE TABLE itest1 (a int generated by default as identity, b text);
--#
-- source: identity.sql:6
CREATE TABLE itest2 (a bigint generated always as identity, b text);
--#
-- source: identity.sql:7
CREATE TABLE itest3 (a smallint generated by default as identity (start with 7 increment by 5), b text);
--#
-- source: identity.sql:8
ALTER TABLE itest3 ALTER COLUMN a ADD GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:10
SELECT table_name, column_name, column_default, is_nullable, is_identity, identity_generation, identity_start, identity_increment, identity_maximum, identity_minimum, identity_cycle FROM information_schema.columns WHERE table_name LIKE 'itest_' ORDER BY 1, 2;
--#
-- source: identity.sql:13
SELECT sequence_name FROM information_schema.sequences WHERE sequence_name LIKE 'itest%';
--#
-- source: identity.sql:15
SELECT pg_get_serial_sequence('itest1', 'a');
--#
-- source: identity.sql:19
CREATE TABLE itest4 (a int, b text);
--#
-- source: identity.sql:20
ALTER TABLE itest4 ALTER COLUMN a ADD GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:21
ALTER TABLE itest4 ALTER COLUMN a SET NOT NULL;
--#
-- source: identity.sql:22
ALTER TABLE itest4 ALTER COLUMN c ADD GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:24
ALTER TABLE itest4 ALTER COLUMN a DROP NOT NULL;
--#
-- source: identity.sql:26
ALTER TABLE itest4 ALTER COLUMN b ADD GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:29
ALTER TABLE itest4 ALTER COLUMN b SET DEFAULT '';
--#
-- source: identity.sql:32
CREATE TABLE itest_err_1 (a text generated by default as identity);
--#
-- source: identity.sql:35
CREATE TABLE itest_err_2 (a int generated always as identity generated by default as identity);
--#
-- source: identity.sql:38
CREATE TABLE itest_err_3 (a int default 5 generated by default as identity);
--#
-- source: identity.sql:41
CREATE TABLE itest_err_4 (a serial generated by default as identity);
--#
-- source: identity.sql:43
INSERT INTO itest1 DEFAULT VALUES;
--#
-- source: identity.sql:45
INSERT INTO itest2 DEFAULT VALUES;
--#
-- source: identity.sql:47
INSERT INTO itest3 DEFAULT VALUES;
--#
-- source: identity.sql:49
INSERT INTO itest4 DEFAULT VALUES;
--#
-- source: identity.sql:52
SELECT * FROM itest1;
--#
-- source: identity.sql:53
SELECT * FROM itest2;
--#
-- source: identity.sql:54
SELECT * FROM itest3;
--#
-- source: identity.sql:55
SELECT * FROM itest4;
--#
-- source: identity.sql:60
CREATE TABLE itest5 (a int generated always as identity, b text);
--#
-- source: identity.sql:61
INSERT INTO itest5 VALUES (1, 'a');
--#
-- source: identity.sql:62
INSERT INTO itest5 VALUES (DEFAULT, 'a');
--#
-- source: identity.sql:63
INSERT INTO itest5 VALUES (2, 'b'), (3, 'c');
--#
-- source: identity.sql:64
INSERT INTO itest5 VALUES (DEFAULT, 'b'), (3, 'c');
--#
-- source: identity.sql:65
INSERT INTO itest5 VALUES (2, 'b'), (DEFAULT, 'c');
--#
-- source: identity.sql:66
INSERT INTO itest5 VALUES (DEFAULT, 'b'), (DEFAULT, 'c');
--#
-- source: identity.sql:68
INSERT INTO itest5 OVERRIDING SYSTEM VALUE VALUES (-1, 'aa');
--#
-- source: identity.sql:69
INSERT INTO itest5 OVERRIDING SYSTEM VALUE VALUES (-2, 'bb'), (-3, 'cc');
--#
-- source: identity.sql:70
INSERT INTO itest5 OVERRIDING SYSTEM VALUE VALUES (DEFAULT, 'dd'), (-4, 'ee');
--#
-- source: identity.sql:71
INSERT INTO itest5 OVERRIDING SYSTEM VALUE VALUES (-5, 'ff'), (DEFAULT, 'gg');
--#
-- source: identity.sql:72
INSERT INTO itest5 OVERRIDING SYSTEM VALUE VALUES (DEFAULT, 'hh'), (DEFAULT, 'ii');
--#
-- source: identity.sql:74
INSERT INTO itest5 OVERRIDING USER VALUE VALUES (-1, 'aaa');
--#
-- source: identity.sql:75
INSERT INTO itest5 OVERRIDING USER VALUE VALUES (-2, 'bbb'), (-3, 'ccc');
--#
-- source: identity.sql:76
INSERT INTO itest5 OVERRIDING USER VALUE VALUES (DEFAULT, 'ddd'), (-4, 'eee');
--#
-- source: identity.sql:77
INSERT INTO itest5 OVERRIDING USER VALUE VALUES (-5, 'fff'), (DEFAULT, 'ggg');
--#
-- source: identity.sql:78
INSERT INTO itest5 OVERRIDING USER VALUE VALUES (DEFAULT, 'hhh'), (DEFAULT, 'iii');
--#
-- source: identity.sql:80
SELECT * FROM itest5;
--#
-- source: identity.sql:81
DROP TABLE itest5;
--#
-- source: identity.sql:83
INSERT INTO itest3 VALUES (DEFAULT, 'a');
--#
-- source: identity.sql:84
INSERT INTO itest3 VALUES (DEFAULT, 'b'), (DEFAULT, 'c');
--#
-- source: identity.sql:94
INSERT INTO itest1 VALUES (10, 'xyz');
--#
-- source: identity.sql:99
INSERT INTO itest1 OVERRIDING SYSTEM VALUE VALUES (20, 'xyz');
--#
-- source: identity.sql:101
INSERT INTO itest1 OVERRIDING USER VALUE VALUES (30, 'xyz');
--#
-- source: identity.sql:108
INSERT INTO itest2 VALUES (10, 'xyz');
--#
-- source: identity.sql:110
INSERT INTO itest2 OVERRIDING SYSTEM VALUE VALUES (20, 'xyz');
--#
-- source: identity.sql:112
INSERT INTO itest2 OVERRIDING USER VALUE VALUES (30, 'xyz');
--#
-- source: identity.sql:120
UPDATE itest1 SET a = 101 WHERE a = 1;
--#
-- source: identity.sql:121
UPDATE itest1 SET a = DEFAULT WHERE a = 2;
--#
-- source: identity.sql:125
UPDATE itest2 SET a = 101 WHERE a = 1;
--#
-- source: identity.sql:126
UPDATE itest2 SET a = DEFAULT WHERE a = 2;
--#
-- source: identity.sql:132
CREATE TABLE itest9 (a int GENERATED ALWAYS AS IDENTITY, b text, c bigint);
--#
-- source: identity.sql:144
SELECT * FROM itest9 ORDER BY c;
--#
-- source: identity.sql:149
ALTER TABLE itest4 ALTER COLUMN a DROP IDENTITY;
--#
-- source: identity.sql:151
ALTER TABLE itest4 ALTER COLUMN a DROP IDENTITY IF EXISTS;
--#
-- source: identity.sql:159
SELECT sequence_name FROM itest4_a_seq;
--#
-- source: identity.sql:164
CREATE TABLE itest10 (a int generated by default as identity, b text);
--#
-- source: identity.sql:165
CREATE TABLE itest11 (a int generated always as identity, b text);
--#
-- source: identity.sql:167
CREATE VIEW itestv10 AS SELECT * FROM itest10;
--#
-- source: identity.sql:168
CREATE VIEW itestv11 AS SELECT * FROM itest11;
--#
-- source: identity.sql:170
INSERT INTO itestv10 DEFAULT VALUES;
--#
-- source: identity.sql:173
INSERT INTO itestv11 DEFAULT VALUES;
--#
-- source: identity.sql:176
SELECT * FROM itestv10;
--#
-- source: identity.sql:177
SELECT * FROM itestv11;
--#
-- source: identity.sql:179
INSERT INTO itestv10 VALUES (10, 'xyz');
--#
-- source: identity.sql:180
INSERT INTO itestv10 OVERRIDING USER VALUE VALUES (11, 'xyz');
--#
-- source: identity.sql:184
INSERT INTO itestv11 VALUES (10, 'xyz');
--#
-- source: identity.sql:185
INSERT INTO itestv11 OVERRIDING SYSTEM VALUE VALUES (11, 'xyz');
--#
-- source: identity.sql:189
DROP VIEW itestv10, itestv11;
--#
-- source: identity.sql:194
CREATE TABLE itest13 (a int);
--#
-- source: identity.sql:196
ALTER TABLE itest13 ADD COLUMN b int GENERATED BY DEFAULT AS IDENTITY;
--#
-- source: identity.sql:197
INSERT INTO itest13 VALUES (1), (2), (3);
--#
-- source: identity.sql:199
ALTER TABLE itest13 ADD COLUMN c int GENERATED BY DEFAULT AS IDENTITY;
--#
-- source: identity.sql:200
SELECT * FROM itest13;
--#
-- source: identity.sql:206
ALTER TABLE itest1 ALTER COLUMN a SET DEFAULT 1;
--#
-- source: identity.sql:209
CREATE TABLE itest5 (a serial, b text);
--#
-- source: identity.sql:210
ALTER TABLE itest5 ALTER COLUMN a ADD GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:212
ALTER TABLE itest3 ALTER COLUMN a TYPE int;
--#
-- source: identity.sql:213
SELECT seqtypid::regtype FROM pg_sequence WHERE seqrelid = 'itest3_a_seq'::regclass;
--#
-- source: identity.sql:216
ALTER TABLE itest3 ALTER COLUMN a TYPE text;
--#
-- source: identity.sql:219
CREATE UNLOGGED TABLE itest17 (a int NOT NULL, b text);
--#
-- source: identity.sql:220
ALTER TABLE itest17 ALTER COLUMN a ADD GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:221
ALTER TABLE itest17 ADD COLUMN c int GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:225
CREATE TABLE itest18 (a int NOT NULL, b text);
--#
-- source: identity.sql:226
ALTER TABLE itest18 SET UNLOGGED, ALTER COLUMN a ADD GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:229
ALTER TABLE itest18 SET LOGGED;
--#
-- source: identity.sql:232
ALTER TABLE itest18 SET UNLOGGED;
--#
-- source: identity.sql:237
ALTER TABLE itest3
  ADD COLUMN c int GENERATED BY DEFAULT AS IDENTITY,
  ALTER COLUMN c SET GENERATED ALWAYS;
--#
-- source: identity.sql:245
CREATE TABLE itest6 (a int GENERATED ALWAYS AS IDENTITY, b text);
--#
-- source: identity.sql:246
INSERT INTO itest6 DEFAULT VALUES;
--#
-- source: identity.sql:248
ALTER TABLE itest6 ALTER COLUMN a SET GENERATED BY DEFAULT SET INCREMENT BY 2 SET START WITH 100 RESTART;
--#
-- source: identity.sql:251
SELECT * FROM itest6;
--#
-- source: identity.sql:253
SELECT table_name, column_name, is_identity, identity_generation FROM information_schema.columns WHERE table_name = 'itest6' ORDER BY 1, 2;
--#
-- source: identity.sql:255
ALTER TABLE itest6 ALTER COLUMN b SET INCREMENT BY 2;
--#
-- source: identity.sql:260
ALTER SEQUENCE itest6_a_seq OWNED BY NONE;
--#
-- source: identity.sql:265
CREATE TABLE itest7 (a int GENERATED ALWAYS AS IDENTITY);
--#
-- source: identity.sql:266
INSERT INTO itest7 DEFAULT VALUES;
--#
-- source: identity.sql:267
SELECT * FROM itest7;
--#
-- source: identity.sql:270
CREATE TABLE itest7a (b text) INHERITS (itest7);
--#
-- source: identity.sql:273
CREATE TABLE itest7b (a int);
--#
-- source: identity.sql:274
CREATE TABLE itest7c (a int GENERATED ALWAYS AS IDENTITY) INHERITS (itest7b);
--#
-- source: identity.sql:275
INSERT INTO itest7c DEFAULT VALUES;
--#
-- source: identity.sql:276
SELECT * FROM itest7c;
--#
-- source: identity.sql:278
CREATE TABLE itest7d (a int not null);
--#
-- source: identity.sql:279
CREATE TABLE itest7e () INHERITS (itest7d);
--#
-- source: identity.sql:280
ALTER TABLE itest7d ALTER COLUMN a ADD GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:281
ALTER TABLE itest7d ADD COLUMN b int GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:283
SELECT table_name, column_name, is_nullable, is_identity, identity_generation FROM information_schema.columns WHERE table_name LIKE 'itest7%' ORDER BY 1, 2;
--#
-- source: identity.sql:286
ALTER TABLE itest7 ALTER COLUMN a SET GENERATED BY DEFAULT;
--#
-- source: identity.sql:287
ALTER TABLE itest7 ALTER COLUMN a RESTART;
--#
-- source: identity.sql:288
ALTER TABLE itest7 ALTER COLUMN a DROP IDENTITY;
--#
-- source: identity.sql:291
CREATE USER regress_identity_user1;
--#
-- source: identity.sql:292
CREATE TABLE itest8 (a int GENERATED ALWAYS AS IDENTITY, b text);
--#
-- source: identity.sql:293
GRANT SELECT, INSERT ON itest8 TO regress_identity_user1;
--#
-- source: identity.sql:294
SET ROLE regress_identity_user1;
--#
-- source: identity.sql:295
INSERT INTO itest8 DEFAULT VALUES;
--#
-- source: identity.sql:296
SELECT * FROM itest8;
--#
-- source: identity.sql:297
RESET ROLE;
--#
-- source: identity.sql:298
DROP TABLE itest8;
--#
-- source: identity.sql:299
DROP USER regress_identity_user1;
--#
-- source: identity.sql:302
CREATE TABLE itest8 (f1 int);
--#
-- source: identity.sql:304
ALTER TABLE itest8
  ADD COLUMN f2 int NOT NULL,
  ALTER COLUMN f2 ADD GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:308
ALTER TABLE itest8
  ADD COLUMN f3 int NOT NULL,
  ALTER COLUMN f3 ADD GENERATED ALWAYS AS IDENTITY,
  ALTER COLUMN f3 SET GENERATED BY DEFAULT SET INCREMENT 10;
--#
-- source: identity.sql:313
ALTER TABLE itest8
  ADD COLUMN f4 int;
--#
-- source: identity.sql:316
ALTER TABLE itest8
  ALTER COLUMN f4 SET NOT NULL,
  ALTER COLUMN f4 ADD GENERATED ALWAYS AS IDENTITY,
  ALTER COLUMN f4 SET DATA TYPE bigint;
--#
-- source: identity.sql:321
ALTER TABLE itest8
  ADD COLUMN f5 int GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:324
ALTER TABLE itest8
  ALTER COLUMN f5 DROP IDENTITY,
  ALTER COLUMN f5 DROP NOT NULL,
  ALTER COLUMN f5 SET DATA TYPE bigint;
--#
-- source: identity.sql:329
INSERT INTO itest8 VALUES(0), (1);
--#
-- source: identity.sql:333
ALTER TABLE itest8
  ADD COLUMN f22 int NOT NULL,
  ALTER COLUMN f22 ADD GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:337
TABLE itest8;
--#
-- source: identity.sql:348
CREATE TYPE itest_type AS (f1 integer, f2 text, f3 bigint);
--#
-- source: identity.sql:349
CREATE TABLE itest12 OF itest_type (f1 WITH OPTIONS GENERATED ALWAYS AS IDENTITY);
--#
-- source: identity.sql:350
DROP TYPE itest_type CASCADE;
--#
-- source: identity.sql:356
CREATE TABLE pitest1 (f1 date NOT NULL, f2 text, f3 bigint generated always as identity) PARTITION BY RANGE (f1);
--#
-- source: identity.sql:358
CREATE TABLE pitest1_p1 PARTITION OF pitest1 FOR VALUES FROM ('2016-07-01') TO ('2016-08-01');
--#
-- source: identity.sql:359
INSERT into pitest1(f1, f2) VALUES ('2016-07-2', 'from pitest1');
--#
-- source: identity.sql:360
INSERT into pitest1_p1 (f1, f2) VALUES ('2016-07-3', 'from pitest1_p1');
--#
-- source: identity.sql:362
CREATE TABLE pitest1_p2 (f3 bigint, f2 text, f1 date NOT NULL);
--#
-- source: identity.sql:363
INSERT INTO pitest1_p2 (f1, f2, f3) VALUES ('2016-08-2', 'before attaching', 100);
--#
-- source: identity.sql:364
ALTER TABLE pitest1 ATTACH PARTITION pitest1_p2 FOR VALUES FROM ('2016-08-01') TO ('2016-09-01');
--#
-- source: identity.sql:365
ALTER TABLE pitest1_p2 ALTER COLUMN f3 SET NOT NULL;
--#
-- source: identity.sql:367
INSERT INTO pitest1_p2 (f1, f2) VALUES ('2016-08-3', 'from pitest1_p2');
--#
-- source: identity.sql:368
INSERT INTO pitest1 (f1, f2) VALUES ('2016-08-4', 'from pitest1');
--#
-- source: identity.sql:370
CREATE TABLE pitest1_p1_like (LIKE pitest1_p1 INCLUDING IDENTITY);
--#
-- source: identity.sql:371
INSERT into pitest1_p1_like(f1, f2) VALUES ('2016-07-2', 'from pitest1_p1_like');
--#
-- source: identity.sql:372
SELECT tableoid::regclass, f1, f2, f3 FROM pitest1;
--#
-- source: identity.sql:373
SELECT tableoid::regclass, f1, f2, f3 FROM pitest1_p1_like;
--#
-- source: identity.sql:374
ALTER TABLE pitest1 ALTER COLUMN f3 SET DATA TYPE bigint;
--#
-- source: identity.sql:375
SELECT tableoid::regclass, f1, f2, f3, pg_typeof(f3) FROM pitest1;
--#
-- source: identity.sql:376
SELECT tableoid::regclass, f1, f2, f3, pg_typeof(f3) FROM pitest1_p2;
--#
-- source: identity.sql:379
CREATE TABLE pitest2 (f1 date NOT NULL, f2 text) PARTITION BY RANGE (f1);
--#
-- source: identity.sql:380
CREATE TABLE pitest2_p1 PARTITION OF pitest2 FOR VALUES FROM ('2016-07-01') TO ('2016-08-01');
--#
-- source: identity.sql:381
CREATE TABLE pitest2_p2 PARTITION OF pitest2 FOR VALUES FROM ('2016-08-01') TO ('2016-09-01');
--#
-- source: identity.sql:382
INSERT into pitest2(f1, f2) VALUES ('2016-07-2', 'from pitest2');
--#
-- source: identity.sql:383
INSERT INTO pitest2 (f1, f2) VALUES ('2016-08-2', 'from pitest2');
--#
-- source: identity.sql:384
ALTER TABLE pitest2 ADD COLUMN f3 int GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:385
INSERT into pitest2_p1 (f1, f2) VALUES ('2016-07-3', 'from pitest2_p1');
--#
-- source: identity.sql:386
INSERT INTO pitest2_p2 (f1, f2) VALUES ('2016-08-3', 'from pitest2_p2');
--#
-- source: identity.sql:387
INSERT into pitest2(f1, f2) VALUES ('2016-07-4', 'from pitest2');
--#
-- source: identity.sql:388
INSERT INTO pitest2 (f1, f2) VALUES ('2016-08-4', 'from pitest2');
--#
-- source: identity.sql:389
SELECT tableoid::regclass, f1, f2, f3 FROM pitest2;
--#
-- source: identity.sql:392
ALTER TABLE pitest2_p1 ALTER COLUMN f3 SET GENERATED BY DEFAULT;
--#
-- source: identity.sql:393
ALTER TABLE pitest2_p1 ALTER COLUMN f3 SET INCREMENT BY 2;
--#
-- source: identity.sql:394
ALTER TABLE ONLY pitest2 ALTER COLUMN f3 SET GENERATED BY DEFAULT SET INCREMENT BY 2 SET START WITH 1000 RESTART;
--#
-- source: identity.sql:395
ALTER TABLE pitest2 ALTER COLUMN f3 SET GENERATED BY DEFAULT SET INCREMENT BY 2 SET START WITH 1000 RESTART;
--#
-- source: identity.sql:396
INSERT into pitest2(f1, f2, f3) VALUES ('2016-07-5', 'from pitest2', 200);
--#
-- source: identity.sql:397
INSERT INTO pitest2(f1, f2) VALUES ('2016-08-5', 'from pitest2');
--#
-- source: identity.sql:398
INSERT into pitest2_p1 (f1, f2) VALUES ('2016-07-6', 'from pitest2_p1');
--#
-- source: identity.sql:399
INSERT INTO pitest2_p2 (f1, f2, f3) VALUES ('2016-08-6', 'from pitest2_p2', 300);
--#
-- source: identity.sql:403
ALTER TABLE pitest2 DETACH PARTITION pitest2_p1;
--#
-- source: identity.sql:404
INSERT into pitest2(f1, f2) VALUES ('2016-08-7', 'from pitest2');
--#
-- source: identity.sql:405
INSERT into pitest2_p1 (f1, f2) VALUES ('2016-07-7', 'from pitest2_p1');
--#
-- source: identity.sql:406
INSERT into pitest2_p1 (f1, f2, f3) VALUES ('2016-07-7', 'from pitest2_p1', 2000);
--#
-- source: identity.sql:408
SELECT tableoid::regclass, f1, f2, f3 FROM pitest2_p1;
--#
-- source: identity.sql:410
DROP TABLE pitest2_p1;
--#
-- source: identity.sql:413
CREATE TABLE pitest3 (f1 date NOT NULL, f2 text, f3 int) PARTITION BY RANGE (f1);
--#
-- source: identity.sql:414
CREATE TABLE pitest3_p1 PARTITION OF pitest3 FOR VALUES FROM ('2016-07-01') TO ('2016-08-01');
--#
-- source: identity.sql:415
INSERT into pitest3 VALUES ('2016-07-2', 'from pitest3', 1);
--#
-- source: identity.sql:416
INSERT into pitest3_p1 VALUES ('2016-07-3', 'from pitest3_p1', 2);
--#
-- source: identity.sql:418
ALTER TABLE pitest3_p1
            ALTER COLUMN f3 SET NOT NULL,
            ALTER COLUMN f3 ADD GENERATED ALWAYS AS IDENTITY (START WITH 3);
--#
-- source: identity.sql:423
ALTER TABLE pitest3_p1 ALTER COLUMN f3 SET NOT NULL;
--#
-- source: identity.sql:424
ALTER TABLE ONLY pitest3
            ALTER COLUMN f3 ADD GENERATED ALWAYS AS IDENTITY (START WITH 3);
--#
-- source: identity.sql:426
ROLLBACK;
--#
-- source: identity.sql:427
ALTER TABLE pitest3
            ALTER COLUMN f3 SET NOT NULL,
            ALTER COLUMN f3 ADD GENERATED ALWAYS AS IDENTITY (START WITH 3);
--#
-- source: identity.sql:430
INSERT into pitest3(f1, f2) VALUES ('2016-07-4', 'from pitest3');
--#
-- source: identity.sql:431
INSERT into pitest3_p1 (f1, f2) VALUES ('2016-07-5', 'from pitest3_p1');
--#
-- source: identity.sql:432
SELECT tableoid::regclass, f1, f2, f3 FROM pitest3;
--#
-- source: identity.sql:435
ALTER TABLE pitest3_p1 ALTER COLUMN f3 DROP IDENTITY;
--#
-- source: identity.sql:436
ALTER TABLE ONLY pitest3 ALTER COLUMN f3 DROP IDENTITY;
--#
-- source: identity.sql:437
ALTER TABLE pitest3 ALTER COLUMN f3 DROP IDENTITY;
--#
-- source: identity.sql:440
INSERT into pitest3(f1, f2, f3) VALUES ('2016-07-6', 'from pitest3', 5);
--#
-- source: identity.sql:441
INSERT into pitest3_p1 (f1, f2, f3) VALUES ('2016-07-7', 'from pitest3_p1', 6);
--#
-- source: identity.sql:445
ALTER TABLE pitest1_p1 ALTER COLUMN f3 DROP NOT NULL;
--#
-- source: identity.sql:446
ALTER TABLE pitest1 ALTER COLUMN f3 DROP NOT NULL;
--#
-- source: identity.sql:448
ALTER TABLE pitest1_p2 ALTER COLUMN f3 SET DEFAULT 10000;
--#
-- source: identity.sql:449
ALTER TABLE pitest1 ALTER COLUMN f3 SET DEFAULT 10000;
--#
-- source: identity.sql:451
ALTER TABLE pitest1_p2 ALTER COLUMN f3 ADD GENERATED BY DEFAULT AS IDENTITY;
--#
-- source: identity.sql:452
ALTER TABLE pitest1 ALTER COLUMN f3 ADD GENERATED BY DEFAULT AS IDENTITY;
--#
-- source: identity.sql:456
CREATE TABLE pitest1_pfail PARTITION OF pitest1 (
    f3 WITH OPTIONS GENERATED ALWAYS AS IDENTITY
) FOR VALUES FROM ('2016-11-01') TO ('2016-12-01');
--#
-- source: identity.sql:460
CREATE TABLE pitest_pfail PARTITION OF pitest3 (
    f3 WITH OPTIONS GENERATED ALWAYS AS IDENTITY
) FOR VALUES FROM ('2016-07-01') TO ('2016-08-01');
--#
-- source: identity.sql:464
CREATE TABLE pitest1_pfail (f1 date NOT NULL, f2 text, f3 bigint GENERATED ALWAYS AS IDENTITY);
--#
-- source: identity.sql:465
ALTER TABLE pitest1 ATTACH PARTITION pitest1_pfail FOR VALUES FROM ('2016-11-01') TO ('2016-12-01');
--#
-- source: identity.sql:466
ALTER TABLE pitest3 ATTACH PARTITION pitest1_pfail FOR VALUES FROM ('2016-11-01') TO ('2016-12-01');
--#
-- source: identity.sql:468
DROP TABLE pitest1_pfail;
--#
-- source: identity.sql:469
DROP TABLE pitest3;
--#
-- source: identity.sql:473
CREATE TABLE itest14 (id serial);
--#
-- source: identity.sql:474
ALTER TABLE itest14 ALTER id DROP DEFAULT;
--#
-- source: identity.sql:475
ALTER TABLE itest14 ALTER id ADD GENERATED BY DEFAULT AS IDENTITY;
--#
-- source: identity.sql:476
INSERT INTO itest14 (id) VALUES (DEFAULT);
--#
-- source: identity.sql:480
CREATE TABLE itest15 (id integer GENERATED ALWAYS AS IDENTITY NULL);
--#
-- source: identity.sql:481
CREATE TABLE itest15 (id integer NULL GENERATED ALWAYS AS IDENTITY);
--#
-- source: identity.sql:482
CREATE TABLE itest15 (id integer GENERATED ALWAYS AS IDENTITY NOT NULL);
--#
-- source: identity.sql:483
DROP TABLE itest15;
--#
-- source: identity.sql:484
CREATE TABLE itest15 (id integer NOT NULL GENERATED ALWAYS AS IDENTITY);
--#
-- source: identity.sql:488
CREATE TABLE itest15 (a int GENERATED ALWAYS AS IDENTITY, b text);
--#
-- source: identity.sql:489
CREATE TABLE itest16 (a int GENERATED BY DEFAULT AS IDENTITY, b text);
--#
-- source: identity.sql:491
MERGE INTO itest15 t
USING (SELECT 10 AS s_a, 'inserted by merge' AS s_b) s
ON t.a = s.s_a
WHEN NOT MATCHED THEN
	INSERT (a, b) VALUES (s.s_a, s.s_b);
--#
-- source: identity.sql:498
MERGE INTO itest15 t
USING (SELECT 20 AS s_a, 'inserted by merge' AS s_b) s
ON t.a = s.s_a
WHEN NOT MATCHED THEN
	INSERT (a, b) OVERRIDING USER VALUE VALUES (s.s_a, s.s_b);
--#
-- source: identity.sql:504
MERGE INTO itest15 t
USING (SELECT 30 AS s_a, 'inserted by merge' AS s_b) s
ON t.a = s.s_a
WHEN NOT MATCHED THEN
	INSERT (a, b) OVERRIDING SYSTEM VALUE VALUES (s.s_a, s.s_b);
--#
-- source: identity.sql:510
MERGE INTO itest16 t
USING (SELECT 10 AS s_a, 'inserted by merge' AS s_b) s
ON t.a = s.s_a
WHEN NOT MATCHED THEN
	INSERT (a, b) VALUES (s.s_a, s.s_b);
--#
-- source: identity.sql:516
MERGE INTO itest16 t
USING (SELECT 20 AS s_a, 'inserted by merge' AS s_b) s
ON t.a = s.s_a
WHEN NOT MATCHED THEN
	INSERT (a, b) OVERRIDING USER VALUE VALUES (s.s_a, s.s_b);
--#
-- source: identity.sql:522
MERGE INTO itest16 t
USING (SELECT 30 AS s_a, 'inserted by merge' AS s_b) s
ON t.a = s.s_a
WHEN NOT MATCHED THEN
	INSERT (a, b) OVERRIDING SYSTEM VALUE VALUES (s.s_a, s.s_b);
--#
-- source: identity.sql:528
SELECT * FROM itest15;
--#
-- source: identity.sql:529
SELECT * FROM itest16;
--#
-- source: identity.sql:531
DROP TABLE itest16;
--#
-- source: identity.sql:535
CREATE TABLE identity_dump_logged (a INT GENERATED ALWAYS AS IDENTITY);
--#
-- source: identity.sql:536
ALTER SEQUENCE identity_dump_logged_a_seq SET UNLOGGED;
--#
-- source: identity.sql:537
CREATE UNLOGGED TABLE identity_dump_unlogged (a INT GENERATED ALWAYS AS IDENTITY);
--#
-- source: identity.sql:538
ALTER SEQUENCE identity_dump_unlogged_a_seq SET LOGGED;
--#
-- source: identity.sql:539
SELECT relname, relpersistence FROM pg_class
  WHERE relname ~ '^identity_dump_' ORDER BY 1;
--#
-- source: merge.sql:5
CREATE USER regress_merge_privs;
--#
-- source: merge.sql:6
CREATE USER regress_merge_no_privs;
--#
-- source: merge.sql:7
CREATE USER regress_merge_none;
--#
-- source: merge.sql:9
DROP TABLE IF EXISTS target;
--#
-- source: merge.sql:10
DROP TABLE IF EXISTS source;
--#
-- source: merge.sql:11
CREATE TABLE target (tid integer, balance integer)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:13
CREATE TABLE source (sid integer, delta integer) 
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:15
INSERT INTO target VALUES (1, 10);
--#
-- source: merge.sql:16
INSERT INTO target VALUES (2, 20);
--#
-- source: merge.sql:17
INSERT INTO target VALUES (3, 30);
--#
-- source: merge.sql:18
SELECT t.ctid is not null as matched, t.*, s.* FROM source s FULL OUTER JOIN target t ON s.sid = t.tid ORDER BY t.tid, s.sid;
--#
-- source: merge.sql:20
ALTER TABLE target OWNER TO regress_merge_privs;
--#
-- source: merge.sql:21
ALTER TABLE source OWNER TO regress_merge_privs;
--#
-- source: merge.sql:23
CREATE TABLE target2 (tid integer, balance integer)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:25
CREATE TABLE source2 (sid integer, delta integer)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:28
ALTER TABLE target2 OWNER TO regress_merge_no_privs;
--#
-- source: merge.sql:29
ALTER TABLE source2 OWNER TO regress_merge_no_privs;
--#
-- source: merge.sql:31
GRANT INSERT ON target TO regress_merge_no_privs;
--#
-- source: merge.sql:33
SET SESSION AUTHORIZATION regress_merge_privs;
--#
-- source: merge.sql:35
EXPLAIN (COSTS OFF)
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	DELETE;
--#
-- source: merge.sql:45
MERGE INTO target t RANDOMWORD
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	UPDATE SET balance = 0;
--#
-- source: merge.sql:51
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	INSERT DEFAULT VALUES;
--#
-- source: merge.sql:57
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED BY SOURCE THEN
	INSERT DEFAULT VALUES;
--#
-- source: merge.sql:63
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT INTO target DEFAULT VALUES;
--#
-- source: merge.sql:69
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT VALUES (1,1), (2,2);
--#
-- source: merge.sql:75
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT SELECT (1, 1);
--#
-- source: merge.sql:81
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	UPDATE SET balance = 0;
--#
-- source: merge.sql:87
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED BY TARGET THEN
	UPDATE SET balance = 0;
--#
-- source: merge.sql:93
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	UPDATE target SET balance = 0;
--#
-- source: merge.sql:99
MERGE INTO target
USING target
ON tid = tid
WHEN MATCHED THEN DO NOTHING;
--#
-- source: merge.sql:104
WITH foo AS (
  MERGE INTO target USING source ON (true)
  WHEN MATCHED THEN DELETE
) SELECT * FROM foo;
--#
-- source: merge.sql:116
CREATE MATERIALIZED VIEW mv AS SELECT * FROM target;
--#
-- source: merge.sql:117
MERGE INTO mv t
USING source s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT DEFAULT VALUES;
--#
-- source: merge.sql:122
DROP MATERIALIZED VIEW mv;
--#
-- source: merge.sql:126
SET SESSION AUTHORIZATION regress_merge_none;
--#
-- source: merge.sql:127
MERGE INTO target
USING (SELECT 1)
ON true
WHEN MATCHED THEN
	DO NOTHING;
--#
-- source: merge.sql:134
MERGE INTO target
USING source2
ON target.tid = source2.sid
WHEN MATCHED THEN
	UPDATE SET balance = 0;
--#
-- source: merge.sql:141
SET SESSION AUTHORIZATION regress_merge_no_privs;
--#
-- source: merge.sql:149
GRANT UPDATE ON target2 TO regress_merge_privs;
--#
-- source: merge.sql:152
MERGE INTO target2
USING source
ON target2.tid = source.sid
WHEN MATCHED THEN
	DELETE;
--#
-- source: merge.sql:158
MERGE INTO target2
USING source
ON target2.tid = source.sid
WHEN NOT MATCHED THEN
	INSERT DEFAULT VALUES;
--#
-- source: merge.sql:166
MERGE INTO target t
USING (SELECT * FROM source WHERE t.tid > sid) s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT DEFAULT VALUES;
--#
-- source: merge.sql:176
MERGE INTO target
USING source
ON target.tid = source.sid
WHEN MATCHED THEN
	UPDATE SET balance = 0;
--#
-- source: merge.sql:182
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	UPDATE SET balance = 0;
--#
-- source: merge.sql:187
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	DELETE;
--#
-- source: merge.sql:193
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT DEFAULT VALUES;
--#
-- source: merge.sql:201
INSERT INTO source VALUES (4, 40);
--#
-- source: merge.sql:202
SELECT * FROM source ORDER BY sid;
--#
-- source: merge.sql:203
SELECT * FROM target ORDER BY tid;
--#
-- source: merge.sql:205
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	DO NOTHING;
--#
-- source: merge.sql:231
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED BY SOURCE THEN
	DELETE
WHEN NOT MATCHED BY TARGET THEN
	INSERT VALUES (s.sid, s.delta)
RETURNING merge_action(), old, new, t.*;
--#
-- source: merge.sql:243
INSERT INTO target SELECT generate_series(1000,2500), 0;
--#
-- source: merge.sql:244
ALTER TABLE target ADD PRIMARY KEY (tid);
--#
-- source: merge.sql:245
ANALYZE target;
--#
-- source: merge.sql:247
EXPLAIN (COSTS OFF)
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	UPDATE SET balance = 0;
--#
-- source: merge.sql:259
EXPLAIN (COSTS OFF)
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT VALUES (4, NULL);
--#
-- source: merge.sql:265
DELETE FROM target WHERE tid > 100;
--#
-- source: merge.sql:269
INSERT INTO source VALUES (2, 5);
--#
-- source: merge.sql:270
INSERT INTO source VALUES (3, 20);
--#
-- source: merge.sql:295
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	DO NOTHING;
--#
-- source: merge.sql:304
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT VALUES (4, NULL);
--#
-- source: merge.sql:333
DELETE FROM source WHERE sid = 2;
--#
-- source: merge.sql:350
DELETE FROM source WHERE sid = 4;
--#
-- source: merge.sql:356
alter table target drop CONSTRAINT target_pkey;
--#
-- source: merge.sql:357
alter table target alter column tid drop not null;
--#
-- source: merge.sql:361
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT VALUES (4, 4)
WHEN MATCHED THEN
	UPDATE SET balance = 0;
--#
-- source: merge.sql:373
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	UPDATE SET balance = 0
WHEN NOT MATCHED THEN
	INSERT VALUES (4, 4);
--#
-- source: merge.sql:386
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	UPDATE SET balance = t.balance + s.delta;
--#
-- source: merge.sql:396
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT VALUES (s.sid, s.delta);
--#
-- source: merge.sql:405
INSERT INTO source VALUES (5, 50);
--#
-- source: merge.sql:419
DELETE FROM source WHERE sid = 5;
--#
-- source: merge.sql:423
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT (tid, balance) VALUES (s.sid, s.delta);
--#
-- source: merge.sql:432
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT (tid, balance) VALUES (t.tid, s.delta);
--#
-- source: merge.sql:440
MERGE INTO target t
USING source AS s
ON (SELECT true)
WHEN NOT MATCHED THEN
	INSERT (tid, balance) VALUES (t.tid, s.delta);
--#
-- source: merge.sql:450
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	UPDATE SET balance = t.balance + s.delta
WHEN NOT MATCHED THEN
	INSERT VALUES (s.sid, s.delta);
--#
-- source: merge.sql:462
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN  
	DELETE
WHEN MATCHED THEN
	UPDATE SET balance = t.balance - s.delta;
--#
-- source: merge.sql:472
CREATE TABLE wq_target (tid integer not null, balance integer DEFAULT -1)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:474
CREATE TABLE wq_source (balance integer, sid integer)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:477
INSERT INTO wq_source (sid, balance) VALUES (1, 100);
--#
-- source: merge.sql:481
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT (tid) VALUES (s.sid);
--#
-- source: merge.sql:485
SELECT * FROM wq_target;
--#
-- source: merge.sql:489
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN NOT MATCHED AND FALSE THEN
	INSERT (tid) VALUES (s.sid);
--#
-- source: merge.sql:496
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN NOT MATCHED AND s.balance <> 100 THEN
	INSERT (tid) VALUES (s.sid);
--#
-- source: merge.sql:504
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN NOT MATCHED AND s.balance = 100 THEN
	INSERT (tid) VALUES (s.sid);
--#
-- source: merge.sql:513
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN NOT MATCHED AND t.balance = 100 THEN
	INSERT (tid) VALUES (s.sid);
--#
-- source: merge.sql:527
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN NOT MATCHED BY SOURCE AND s.balance = 100 THEN
	DELETE;
--#
-- source: merge.sql:532
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN NOT MATCHED BY SOURCE AND t.balance = 100 THEN
    DELETE;
--#
-- source: merge.sql:538
SELECT * FROM wq_source;
--#
-- source: merge.sql:539
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN MATCHED AND s.balance = 100 THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:545
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN MATCHED AND t.balance = 100 THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:552
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN MATCHED AND t.balance = 99 AND s.balance > 100 THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:558
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN MATCHED AND t.balance = 99 AND s.balance = 100 THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:565
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN MATCHED AND t.balance = 99 OR s.balance > 100 THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:571
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN MATCHED AND t.balance = 199 OR s.balance > 100 THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:579
MERGE INTO wq_target t
USING wq_source s ON (t.tid = s.sid)
WHEN matched and t = s or t.tid = s.sid THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:587
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN MATCHED AND t.balance > (SELECT max(balance) FROM target) THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:593
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN MATCHED AND t.xmin = t.xmax THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:598
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN MATCHED AND t.tableoid >= 0 THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:604
DROP TABLE wq_target, wq_source;
--#
-- source: merge.sql:607
create or replace function merge_trigfunc () returns trigger
language plpgsql as
$$
DECLARE
	line text;
BEGIN
	SELECT INTO line format('%s %s %s trigger%s',
		TG_WHEN, TG_OP, TG_LEVEL, CASE
		WHEN TG_OP = 'INSERT' AND TG_LEVEL = 'ROW'
			THEN format(' row: %s', NEW)
		WHEN TG_OP = 'UPDATE' AND TG_LEVEL = 'ROW'
			THEN format(' row: %s -> %s', OLD, NEW)
		WHEN TG_OP = 'DELETE' AND TG_LEVEL = 'ROW'
			THEN format(' row: %s', OLD)
		END);

	RAISE NOTICE '%', line;
	IF (TG_WHEN = 'BEFORE' AND TG_LEVEL = 'ROW') THEN
		IF (TG_OP = 'DELETE') THEN
			RETURN OLD;
		ELSE
			RETURN NEW;
		END IF;
	ELSE
		RETURN NULL;
	END IF;
END;
$$;
--#
-- source: merge.sql:635
CREATE TRIGGER merge_bsi BEFORE INSERT ON target FOR EACH STATEMENT EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:636
CREATE TRIGGER merge_bsu BEFORE UPDATE ON target FOR EACH STATEMENT EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:637
CREATE TRIGGER merge_bsd BEFORE DELETE ON target FOR EACH STATEMENT EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:638
CREATE TRIGGER merge_asi AFTER INSERT ON target FOR EACH STATEMENT EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:639
CREATE TRIGGER merge_asu AFTER UPDATE ON target FOR EACH STATEMENT EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:640
CREATE TRIGGER merge_asd AFTER DELETE ON target FOR EACH STATEMENT EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:641
CREATE TRIGGER merge_bri BEFORE INSERT ON target FOR EACH ROW EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:642
CREATE TRIGGER merge_bru BEFORE UPDATE ON target FOR EACH ROW EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:643
CREATE TRIGGER merge_brd BEFORE DELETE ON target FOR EACH ROW EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:644
CREATE TRIGGER merge_ari AFTER INSERT ON target FOR EACH ROW EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:645
CREATE TRIGGER merge_aru AFTER UPDATE ON target FOR EACH ROW EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:646
CREATE TRIGGER merge_ard AFTER DELETE ON target FOR EACH ROW EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:650
UPDATE target SET balance = 0 WHERE tid = 3;
--#
-- source: merge.sql:652
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED AND t.balance > s.delta THEN
	UPDATE SET balance = t.balance - s.delta
WHEN MATCHED THEN
	DELETE
WHEN NOT MATCHED THEN
	INSERT VALUES (s.sid, s.delta);
--#
-- source: merge.sql:666
DELETE FROM SOURCE WHERE sid = 2;
--#
-- source: merge.sql:667
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED AND t.balance > s.delta THEN
    UPDATE SET balance = t.balance - s.delta
WHEN MATCHED THEN
	UPDATE SET balance = 0
WHEN NOT MATCHED THEN
    INSERT VALUES (s.sid, s.delta)
WHEN NOT MATCHED BY SOURCE AND tid = 1 THEN
	UPDATE SET balance = 0
WHEN NOT MATCHED BY SOURCE THEN
	DELETE
RETURNING merge_action(), old, new, t.*;
--#
-- source: merge.sql:685
create or replace function skip_merge_op() returns trigger
language plpgsql as
$$
BEGIN
	RETURN NULL;
END;
$$;
--#
-- source: merge.sql:693
SELECT * FROM target full outer join source on (sid = tid);
--#
-- source: merge.sql:694
create trigger merge_skip BEFORE INSERT OR UPDATE or DELETE
  ON target FOR EACH ROW EXECUTE FUNCTION skip_merge_op();
--#
-- source: merge.sql:715
SELECT * FROM target FULL OUTER JOIN source ON (sid = tid);
--#
-- source: merge.sql:716
DROP TRIGGER merge_skip ON target;
--#
-- source: merge.sql:717
DROP FUNCTION skip_merge_op();
--#
-- source: merge.sql:735
MERGE INTO target t
USING (SELECT 9 AS sid, 57 AS delta) AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT (tid, balance) VALUES (s.sid, s.delta);
--#
-- source: merge.sql:745
MERGE INTO target t
USING (SELECT sid, delta FROM source WHERE delta > 0) AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT (tid, balance) VALUES (s.sid, s.delta);
--#
-- source: merge.sql:754
MERGE INTO target t
USING (SELECT sid, delta as newname FROM source WHERE delta > 0) AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT (tid, balance) VALUES (s.sid, s.newname);
--#
-- source: merge.sql:764
MERGE INTO target t1
USING target t2
ON t1.tid = t2.tid
WHEN MATCHED THEN
	UPDATE SET balance = t1.balance + t2.balance
WHEN NOT MATCHED THEN
	INSERT VALUES (t2.tid, t2.balance);
--#
-- source: merge.sql:775
MERGE INTO target t
USING (SELECT tid as sid, balance as delta FROM target WHERE balance > 0) AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT (tid, balance) VALUES (s.sid, s.delta);
--#
-- source: merge.sql:784
MERGE INTO target t
USING
(SELECT sid, max(delta) AS delta
 FROM source
 GROUP BY sid
 HAVING count(*) = 1
 ORDER BY sid ASC) AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT (tid, balance) VALUES (s.sid, s.delta);
--#
-- source: merge.sql:799
CREATE FUNCTION merge_func (p_id integer, p_bal integer)
RETURNS INTEGER
LANGUAGE plpgsql
AS $$
DECLARE
 result integer;
BEGIN
MERGE INTO target t
USING (SELECT p_id AS sid) AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	UPDATE SET balance = t.balance - p_bal;
IF FOUND THEN
	GET DIAGNOSTICS result := ROW_COUNT;
END IF;
RETURN result;
END;
$$;
--#
-- source: merge.sql:817
SELECT merge_func(3, 4);
--#
-- source: merge.sql:823
prepare foom as merge into target t using (select 1 as sid) s on (t.tid = s.sid) when matched then update set balance = 1;
--#
-- source: merge.sql:824
execute foom;
--#
-- source: merge.sql:829
PREPARE foom2 (integer, integer) AS
MERGE INTO target t
USING (SELECT 1) s
ON t.tid = $1
WHEN MATCHED THEN
UPDATE SET balance = $2;
--#
-- source: merge.sql:836
execute foom2 (1, 1);
--#
-- source: merge.sql:842
CREATE TABLE sq_target (tid integer NOT NULL, balance integer)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:844
CREATE TABLE sq_source (delta integer, sid integer, balance integer DEFAULT 0)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:847
INSERT INTO sq_target(tid, balance) VALUES (1,100), (2,200), (3,300);
--#
-- source: merge.sql:848
INSERT INTO sq_source(sid, delta) VALUES (1,10), (2,20), (4,40);
--#
-- source: merge.sql:851
MERGE INTO sq_target t
USING (SELECT * FROM sq_source) s
ON tid = sid
WHEN MATCHED AND t.balance > delta THEN
	UPDATE SET balance = t.balance + delta;
--#
-- source: merge.sql:856
SELECT * FROM sq_target;
--#
-- source: merge.sql:860
CREATE VIEW v AS SELECT * FROM sq_source WHERE sid < 2;
--#
-- source: merge.sql:863
MERGE INTO sq_target
USING v
ON tid = sid
WHEN MATCHED THEN
    UPDATE SET balance = v.balance + delta;
--#
-- source: merge.sql:873
MERGE INTO sq_target
USING v
ON tid = sid
WHEN MATCHED AND tid >= 2 THEN
    UPDATE SET balance = balance + delta
WHEN NOT MATCHED THEN
	INSERT (balance, tid) VALUES (balance + delta, sid)
WHEN MATCHED AND tid < 2 THEN
	DELETE;
--#
-- source: merge.sql:885
INSERT INTO sq_source (sid, balance, delta) VALUES (-1, -1, -10);
--#
-- source: merge.sql:886
MERGE INTO sq_target t
USING v
ON tid = sid
WHEN MATCHED AND tid >= 2 THEN
    UPDATE SET balance = t.balance + delta
WHEN NOT MATCHED THEN
	INSERT (balance, tid) VALUES (balance + delta, sid)
WHEN MATCHED AND tid < 2 THEN
	DELETE;
--#
-- source: merge.sql:901
WITH targq AS (
	SELECT * FROM v
)
MERGE INTO sq_target t
USING v
ON tid = sid
WHEN MATCHED AND tid >= 2 THEN
    UPDATE SET balance = t.balance + delta
WHEN NOT MATCHED THEN
	INSERT (balance, tid) VALUES (balance + delta, sid)
WHEN MATCHED AND tid < 2 THEN
	DELETE;
--#
-- source: merge.sql:916
SELECT * FROM sq_source ORDER BY sid;
--#
-- source: merge.sql:917
SELECT * FROM sq_target ORDER BY tid;
--#
-- source: merge.sql:920
CREATE TABLE merge_actions(action text, abbrev text);
--#
-- source: merge.sql:921
INSERT INTO merge_actions VALUES ('INSERT', 'ins'), ('UPDATE', 'upd'), ('DELETE', 'del');
--#
-- source: merge.sql:922
MERGE INTO sq_target t
USING sq_source s
ON tid = sid
WHEN MATCHED AND tid >= 2 THEN
    UPDATE SET balance = t.balance + delta
WHEN NOT MATCHED THEN
    INSERT (balance, tid) VALUES (balance + delta, sid)
WHEN MATCHED AND tid < 2 THEN
    DELETE
RETURNING (SELECT abbrev FROM merge_actions
            WHERE action = merge_action()) AS action,
          old.tid AS old_tid, old.balance AS old_balance,
          new.tid AS new_tid, new.balance AS new_balance,
          (SELECT new.balance - old.balance AS delta_balance), t.*,
          CASE merge_action()
              WHEN 'INSERT' THEN 'Inserted '||t
              WHEN 'UPDATE' THEN 'Added '||delta||' to balance'
              WHEN 'DELETE' THEN 'Removed '||t
          END AS description;
--#
-- source: merge.sql:944
SELECT merge_action() FROM sq_target;
--#
-- source: merge.sql:945
UPDATE sq_target SET balance = balance + 1 RETURNING merge_action();
--#
-- source: merge.sql:948
CREATE TABLE sq_target_merge_log (tid integer NOT NULL, last_change text);
--#
-- source: merge.sql:949
INSERT INTO sq_target_merge_log VALUES (1, 'Original value');
--#
-- source: merge.sql:951
WITH m AS (
    MERGE INTO sq_target t
    USING sq_source s
    ON tid = sid
    WHEN MATCHED AND tid >= 2 THEN
        UPDATE SET balance = t.balance + delta
    WHEN NOT MATCHED THEN
        INSERT (balance, tid) VALUES (balance + delta, sid)
    WHEN MATCHED AND tid < 2 THEN
        DELETE
    RETURNING merge_action() AS action, old AS old_data, new AS new_data, t.*,
              CASE merge_action()
                  WHEN 'INSERT' THEN 'Inserted '||t
                  WHEN 'UPDATE' THEN 'Added '||delta||' to balance'
                  WHEN 'DELETE' THEN 'Removed '||t
              END AS description
), m2 AS (
    MERGE INTO sq_target_merge_log l
    USING m
    ON l.tid = m.tid
    WHEN MATCHED THEN
        UPDATE SET last_change = description
    WHEN NOT MATCHED THEN
        INSERT VALUES (m.tid, description)
    RETURNING m.*, merge_action() AS log_action, old AS old_log, new AS new_log, l.*
)
SELECT * FROM m2;
--#
-- source: merge.sql:978
SELECT * FROM sq_target_merge_log ORDER BY tid;
--#
-- source: merge.sql:999
CREATE FUNCTION merge_into_sq_target(sid int, balance int, delta int,
                                     OUT action text, OUT tid int, OUT new_balance int)
LANGUAGE sql AS
$$
    MERGE INTO sq_target t
    USING (VALUES ($1, $2, $3)) AS v(sid, balance, delta)
    ON tid = v.sid
    WHEN MATCHED AND tid >= 2 THEN
        UPDATE SET balance = t.balance + v.delta
    WHEN NOT MATCHED THEN
        INSERT (balance, tid) VALUES (v.balance + v.delta, v.sid)
    WHEN MATCHED AND tid < 2 THEN
        DELETE
    RETURNING merge_action(), t.*;
$$;
--#
-- source: merge.sql:1014
SELECT m.*
FROM (VALUES (1, 0, 0), (3, 0, 20), (4, 100, 10)) AS v(sid, balance, delta),
LATERAL (SELECT action, tid, new_balance FROM merge_into_sq_target(sid, balance, delta)) m;
--#
-- source: merge.sql:1021
CREATE FUNCTION merge_sq_source_into_sq_target()
RETURNS TABLE (action text, tid int, balance int)
LANGUAGE sql AS
$$
    MERGE INTO sq_target t
    USING sq_source s
    ON tid = sid
    WHEN MATCHED AND tid >= 2 THEN
        UPDATE SET balance = t.balance + delta
    WHEN NOT MATCHED THEN
        INSERT (balance, tid) VALUES (balance + delta, sid)
    WHEN MATCHED AND tid < 2 THEN
        DELETE
    RETURNING merge_action(), t.*;
$$;
--#
-- source: merge.sql:1036
SELECT * FROM merge_sq_source_into_sq_target();
--#
-- source: merge.sql:1041
CREATE FUNCTION merge_into_sq_target(sid int, balance int, delta int,
                                     OUT r_action text, OUT r_tid int, OUT r_balance int)
LANGUAGE plpgsql AS
$$
BEGIN
    MERGE INTO sq_target t
    USING (VALUES ($1, $2, $3)) AS v(sid, balance, delta)
    ON tid = v.sid
    WHEN MATCHED AND tid >= 2 THEN
        UPDATE SET balance = t.balance + v.delta
    WHEN NOT MATCHED THEN
        INSERT (balance, tid) VALUES (v.balance + v.delta, v.sid)
    WHEN MATCHED AND tid < 2 THEN
        DELETE
    RETURNING merge_action(), t.* INTO r_action, r_tid, r_balance;
END;
$$;
--#
-- source: merge.sql:1058
SELECT m.*
FROM (VALUES (1, 0, 0), (3, 0, 20), (4, 100, 10)) AS v(sid, balance, delta),
LATERAL (SELECT r_action, r_tid, r_balance FROM merge_into_sq_target(sid, balance, delta)) m;
--#
-- source: merge.sql:1064
CREATE TABLE ex_mtarget (a int, b int)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1066
CREATE TABLE ex_msource (a int, b int)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1068
INSERT INTO ex_mtarget SELECT i, i*10 FROM generate_series(1,100,2) i;
--#
-- source: merge.sql:1069
INSERT INTO ex_msource SELECT i, i*10 FROM generate_series(1,100,1) i;
--#
-- source: merge.sql:1071
CREATE FUNCTION explain_merge(query text) RETURNS SETOF text
LANGUAGE plpgsql AS
$$
DECLARE ln text;
BEGIN
    FOR ln IN
        EXECUTE 'explain (analyze, timing off, summary off, costs off, buffers off) ' ||
		  query
    LOOP
        ln := regexp_replace(ln, '(Memory( Usage)?|Buckets|Batches): \S*',  '\1: xxx', 'g');
        RETURN NEXT ln;
    END LOOP;
END;
$$;
--#
-- source: merge.sql:1087
SELECT explain_merge('
MERGE INTO ex_mtarget t USING ex_msource s ON t.a = s.a
WHEN MATCHED THEN
	UPDATE SET b = t.b + 1');
--#
-- source: merge.sql:1093
SELECT explain_merge('
MERGE INTO ex_mtarget t USING ex_msource s ON t.a = s.a
WHEN MATCHED AND t.a < 10 THEN
	UPDATE SET b = t.b + 1');
--#
-- source: merge.sql:1099
SELECT explain_merge('
MERGE INTO ex_mtarget t USING ex_msource s ON t.a = s.a
WHEN MATCHED AND t.a < 10 THEN
	UPDATE SET b = t.b + 1
WHEN MATCHED AND t.a >= 10 AND t.a <= 20 THEN
	DELETE');
--#
-- source: merge.sql:1107
SELECT explain_merge('
MERGE INTO ex_mtarget t USING ex_msource s ON t.a = s.a
WHEN NOT MATCHED AND s.a < 10 THEN
	INSERT VALUES (a, b)');
--#
-- source: merge.sql:1113
SELECT explain_merge('
MERGE INTO ex_mtarget t USING ex_msource s ON t.a = s.a
WHEN MATCHED AND t.a < 10 THEN
	UPDATE SET b = t.b + 1
WHEN MATCHED AND t.a >= 30 AND t.a <= 40 THEN
	DELETE
WHEN NOT MATCHED AND s.a < 20 THEN
	INSERT VALUES (a, b)');
--#
-- source: merge.sql:1123
SELECT explain_merge('
MERGE INTO ex_mtarget t USING ex_msource s ON t.a = s.a
WHEN NOT MATCHED BY SOURCE and t.a < 10 THEN
	DELETE');
--#
-- source: merge.sql:1129
SELECT explain_merge('
MERGE INTO ex_mtarget t USING ex_msource s ON t.a = s.a
WHEN NOT MATCHED BY SOURCE AND t.a < 10 THEN
	DELETE
WHEN NOT MATCHED BY TARGET AND s.a < 20 THEN
	INSERT VALUES (a, b)');
--#
-- source: merge.sql:1137
SELECT explain_merge('
MERGE INTO ex_mtarget t USING ex_msource s ON t.a = s.a AND t.a < -1000
WHEN MATCHED AND t.a < 10 THEN
	DO NOTHING');
--#
-- source: merge.sql:1142
DROP TABLE ex_msource, ex_mtarget;
--#
-- source: merge.sql:1143
DROP FUNCTION explain_merge(text);
--#
-- source: merge.sql:1146
CREATE TABLE src (a int, b int, c int, d int);
--#
-- source: merge.sql:1147
CREATE TABLE tgt (a int, b int, c int, d int);
--#
-- source: merge.sql:1148
CREATE TABLE ref (ab int, cd int);
--#
-- source: merge.sql:1150
EXPLAIN (verbose, costs off)
MERGE INTO tgt t
USING (SELECT *, (SELECT count(*) FROM ref r
                   WHERE r.ab = s.a + s.b
                     AND r.cd = s.c - s.d) cnt
         FROM src s) s
ON t.a = s.a AND t.b < s.cnt
WHEN MATCHED AND t.c > s.cnt THEN
  UPDATE SET (b, c) = (SELECT s.b, s.cnt);
--#
-- source: merge.sql:1160
DROP TABLE src, tgt, ref;
--#
-- source: merge.sql:1164
MERGE INTO sq_target t
USING v
ON tid = sid
WHEN MATCHED THEN
    UPDATE SET balance = (SELECT count(*) FROM sq_target);
--#
-- source: merge.sql:1169
SELECT * FROM sq_target WHERE tid = 1;
--#
-- source: merge.sql:1173
MERGE INTO sq_target t
USING v
ON tid = sid
WHEN MATCHED AND (SELECT count(*) > 0 FROM sq_target) THEN
    UPDATE SET balance = 42;
--#
-- source: merge.sql:1182
MERGE INTO sq_target t
USING v
ON tid = sid AND (SELECT count(*) > 0 FROM sq_target)
WHEN MATCHED THEN
    UPDATE SET balance = 42;
--#
-- source: merge.sql:1190
DROP TABLE sq_target, sq_target_merge_log, sq_source CASCADE;
--#
-- source: merge.sql:1192
CREATE TABLE pa_target (tid integer, balance float, val text)
	PARTITION BY LIST (tid);
--#
-- source: merge.sql:1195
CREATE TABLE part1 PARTITION OF pa_target FOR VALUES IN (1,4)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1197
CREATE TABLE part2 PARTITION OF pa_target FOR VALUES IN (2,5,6)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1199
CREATE TABLE part3 PARTITION OF pa_target FOR VALUES IN (3,8,9)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1201
CREATE TABLE part4 PARTITION OF pa_target DEFAULT
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1204
CREATE TABLE pa_source (sid integer, delta float);
--#
-- source: merge.sql:1206
INSERT INTO pa_source SELECT id, id * 10  FROM generate_series(1,14) AS id;
--#
-- source: merge.sql:1208
INSERT INTO pa_target SELECT id, id * 100, 'initial' FROM generate_series(1,15,2) AS id;
--#
-- source: merge.sql:1212
MERGE INTO pa_target t
  USING pa_source s
  ON t.tid = s.sid
  WHEN MATCHED THEN
    UPDATE SET balance = balance + delta, val = val || ' updated by merge'
  WHEN NOT MATCHED THEN
    INSERT VALUES (sid, delta, 'inserted by merge')
  WHEN NOT MATCHED BY SOURCE THEN
    UPDATE SET val = val || ' not matched by source';
--#
-- source: merge.sql:1221
SELECT * FROM pa_target ORDER BY tid, val;
--#
-- source: merge.sql:1226
MERGE INTO pa_target t
  USING pa_source s
  ON t.tid = s.sid AND tid = 1
  WHEN MATCHED THEN
    UPDATE SET balance = balance + delta, val = val || ' updated by merge'
  WHEN NOT MATCHED THEN
    INSERT VALUES (sid, delta, 'inserted by merge')
  WHEN NOT MATCHED BY SOURCE THEN
    UPDATE SET val = val || ' not matched by source';
--#
-- source: merge.sql:1240
CREATE FUNCTION merge_func() RETURNS integer LANGUAGE plpgsql AS $$
DECLARE
  result integer;
BEGIN
MERGE INTO pa_target t
  USING pa_source s
  ON t.tid = s.sid
  WHEN MATCHED THEN
    UPDATE SET tid = tid + 1, balance = balance + delta, val = val || ' updated by merge'
  WHEN NOT MATCHED THEN
    INSERT VALUES (sid, delta, 'inserted by merge')
  WHEN NOT MATCHED BY SOURCE THEN
    UPDATE SET tid = 1, val = val || ' not matched by source';
IF FOUND THEN
  GET DIAGNOSTICS result := ROW_COUNT;
END IF;
RETURN result;
END;
$$;
--#
-- source: merge.sql:1259
SELECT merge_func();
--#
-- source: merge.sql:1265
MERGE INTO pa_target t
  USING pa_source s
  ON t.tid = s.sid AND t.tid = 1
  WHEN MATCHED THEN
    UPDATE SET tid = tid + 1, balance = balance + delta, val = val || ' updated by merge'
  RETURNING merge_action(), old, new, t.*;
--#
-- source: merge.sql:1271
SELECT * FROM pa_target ORDER BY tid;
--#
-- source: merge.sql:1276
TRUNCATE pa_target;
--#
-- source: merge.sql:1277
MERGE INTO pa_target t
  USING (VALUES (10, 100)) AS s(sid, delta)
  ON t.tid = s.sid
  WHEN NOT MATCHED THEN
    INSERT VALUES (1, 10, 'inserted by merge')
  WHEN MATCHED THEN
    DO NOTHING;
--#
-- source: merge.sql:1287
DROP TABLE pa_target CASCADE;
--#
-- source: merge.sql:1294
CREATE TABLE part1 (tid integer, balance float, val text)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1296
CREATE TABLE part2 (balance float, tid integer, val text)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1298
CREATE TABLE part3 (tid integer, balance float, val text)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1300
CREATE TABLE part4 (extraid text, tid integer, balance float, val text)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1302
ALTER TABLE part4 DROP COLUMN extraid;
--#
-- source: merge.sql:1304
ALTER TABLE pa_target ATTACH PARTITION part1 FOR VALUES IN (1,4);
--#
-- source: merge.sql:1305
ALTER TABLE pa_target ATTACH PARTITION part2 FOR VALUES IN (2,5,6);
--#
-- source: merge.sql:1306
ALTER TABLE pa_target ATTACH PARTITION part3 FOR VALUES IN (3,8,9);
--#
-- source: merge.sql:1307
ALTER TABLE pa_target ATTACH PARTITION part4 DEFAULT;
--#
-- source: merge.sql:1336
MERGE INTO pa_target t
  USING pa_source s
  ON t.tid = s.sid AND tid IN (1, 5)
  WHEN MATCHED AND tid % 5 = 0 THEN DELETE
  WHEN MATCHED THEN
    UPDATE SET balance = balance + delta, val = val || ' updated by merge'
  WHEN NOT MATCHED THEN
    INSERT VALUES (sid, delta, 'inserted by merge')
  WHEN NOT MATCHED BY SOURCE THEN
    UPDATE SET val = val || ' not matched by source';
--#
-- source: merge.sql:1373
CREATE FUNCTION trig_fn() RETURNS trigger LANGUAGE plpgsql AS
  $$ BEGIN RETURN NULL; END; $$;
--#
-- source: merge.sql:1375
CREATE TRIGGER del_trig BEFORE DELETE ON pa_target
  FOR EACH ROW EXECUTE PROCEDURE trig_fn();
--#
-- source: merge.sql:1401
CREATE TRIGGER ins_trig BEFORE INSERT ON pa_target
  FOR EACH ROW EXECUTE PROCEDURE trig_fn();
--#
-- source: merge.sql:1425
ALTER TABLE pa_target ENABLE ROW LEVEL SECURITY;
--#
-- source: merge.sql:1426
ALTER TABLE pa_target FORCE ROW LEVEL SECURITY;
--#
-- source: merge.sql:1427
CREATE POLICY pa_target_pol ON pa_target USING (tid != 0);
--#
-- source: merge.sql:1428
MERGE INTO pa_target t
  USING pa_source s
  ON t.tid = s.sid AND t.tid IN (1,2,3,4)
  WHEN MATCHED THEN
    UPDATE SET tid = tid - 1;
--#
-- source: merge.sql:1437
MERGE INTO pa_target t
  USING (SELECT true AS c OFFSET 0) s ON t.tid IS NULL
  WHEN MATCHED THEN
    UPDATE SET val = (SELECT NULL WHERE s.c)
  WHEN NOT MATCHED THEN
    INSERT VALUES (1, 0, 'subplan test');
--#
-- source: merge.sql:1443
SELECT * FROM pa_target WHERE val = 'subplan test';
--#
-- source: merge.sql:1446
DROP TABLE pa_source;
--#
-- source: merge.sql:1450
CREATE TABLE pa_target (logts timestamp, tid integer, balance float, val text)
	PARTITION BY RANGE (logts);
--#
-- source: merge.sql:1453
CREATE TABLE part_m01 PARTITION OF pa_target
	FOR VALUES FROM ('2017-01-01') TO ('2017-02-01')
	PARTITION BY LIST (tid);
--#
-- source: merge.sql:1456
CREATE TABLE part_m01_odd PARTITION OF part_m01
	FOR VALUES IN (1,3,5,7,9) WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1458
CREATE TABLE part_m01_even PARTITION OF part_m01
	FOR VALUES IN (2,4,6,8) WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1460
CREATE TABLE part_m02 PARTITION OF pa_target
	FOR VALUES FROM ('2017-02-01') TO ('2017-03-01')
	PARTITION BY LIST (tid);
--#
-- source: merge.sql:1463
CREATE TABLE part_m02_odd PARTITION OF part_m02
	FOR VALUES IN (1,3,5,7,9) WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1465
CREATE TABLE part_m02_even PARTITION OF part_m02
	FOR VALUES IN (2,4,6,8) WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1468
CREATE TABLE pa_source (sid integer, delta float)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1473
INSERT INTO pa_target SELECT '2017-01-31', id, id * 100, 'initial' FROM generate_series(1,9,3) AS id;
--#
-- source: merge.sql:1474
INSERT INTO pa_target SELECT '2017-02-28', id, id * 100, 'initial' FROM generate_series(2,9,3) AS id;
--#
-- source: merge.sql:1478
MERGE INTO pa_target t
  USING (SELECT '2017-01-15' AS slogts, * FROM pa_source WHERE sid < 10) s
  ON t.tid = s.sid
  WHEN MATCHED THEN
    UPDATE SET balance = balance + delta, val = val || ' updated by merge'
  WHEN NOT MATCHED THEN
    INSERT VALUES (slogts::timestamp, sid, delta, 'inserted by merge')
  RETURNING merge_action(), old, new, t.*;
--#
-- source: merge.sql:1494
CREATE TABLE pa_target (tid integer PRIMARY KEY) PARTITION BY LIST (tid);
--#
-- source: merge.sql:1495
CREATE TABLE pa_targetp PARTITION OF pa_target DEFAULT;
--#
-- source: merge.sql:1496
CREATE TABLE pa_source (sid integer);
--#
-- source: merge.sql:1498
INSERT INTO pa_source VALUES (1), (2);
--#
-- source: merge.sql:1500
EXPLAIN (VERBOSE, COSTS OFF)
MERGE INTO pa_target t USING pa_source s ON t.tid = s.sid
  WHEN NOT MATCHED THEN INSERT VALUES (s.sid);
--#
-- source: merge.sql:1504
MERGE INTO pa_target t USING pa_source s ON t.tid = s.sid
  WHEN NOT MATCHED THEN INSERT VALUES (s.sid);
--#
-- source: merge.sql:1507
TABLE pa_target;
--#
-- source: merge.sql:1512
DROP TABLE pa_targetp;
--#
-- source: merge.sql:1526
CREATE TABLE cj_target (tid integer, balance float, val text)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1528
CREATE TABLE cj_source1 (sid1 integer, scat integer, delta integer)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1530
CREATE TABLE cj_source2 (sid2 integer, sval text)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1532
INSERT INTO cj_source1 VALUES (1, 10, 100);
--#
-- source: merge.sql:1533
INSERT INTO cj_source1 VALUES (1, 20, 200);
--#
-- source: merge.sql:1534
INSERT INTO cj_source1 VALUES (2, 20, 300);
--#
-- source: merge.sql:1535
INSERT INTO cj_source1 VALUES (3, 10, 400);
--#
-- source: merge.sql:1536
INSERT INTO cj_source2 VALUES (1, 'initial source2');
--#
-- source: merge.sql:1537
INSERT INTO cj_source2 VALUES (2, 'initial source2');
--#
-- source: merge.sql:1538
INSERT INTO cj_source2 VALUES (3, 'initial source2');
--#
-- source: merge.sql:1541
MERGE INTO cj_target t
USING cj_source1 s1
	INNER JOIN cj_source2 s2 ON sid1 = sid2
ON t.tid = sid1
WHEN NOT MATCHED THEN
	INSERT VALUES (sid1, delta, sval);
--#
-- source: merge.sql:1549
MERGE INTO cj_target t
USING cj_source2 s2
	INNER JOIN cj_source1 s1 ON sid1 = sid2 AND scat = 20
ON t.tid = sid1
WHEN NOT MATCHED THEN
	INSERT VALUES (sid2, delta, sval)
WHEN MATCHED THEN
	DELETE;
--#
-- source: merge.sql:1559
MERGE INTO cj_target t
USING cj_source2 s2
	INNER JOIN cj_source1 s1 ON sid1 = sid2
ON t.tid = sid1
WHEN NOT MATCHED THEN
	INSERT VALUES (sid2, delta + scat, sval)
WHEN MATCHED THEN
	UPDATE SET val = val || ' updated by merge';
--#
-- source: merge.sql:1568
MERGE INTO cj_target t
USING cj_source2 s2
	INNER JOIN cj_source1 s1 ON sid1 = sid2 AND scat = 20
ON t.tid = sid1
WHEN MATCHED THEN
	UPDATE SET val = val || ' ' || delta::text;
--#
-- source: merge.sql:1575
SELECT * FROM cj_target;
--#
-- source: merge.sql:1578
MERGE INTO cj_target t
USING (SELECT *, 'join input'::text AS phv FROM cj_source1) fj
	FULL JOIN cj_source2 fj2 ON fj.scat = fj2.sid2 * 10
ON t.tid = fj.scat
WHEN NOT MATCHED THEN
	INSERT (tid, balance, val) VALUES (fj.scat, fj.delta, fj.phv);
--#
-- source: merge.sql:1587
ALTER TABLE cj_source1 RENAME COLUMN sid1 TO sid;
--#
-- source: merge.sql:1588
ALTER TABLE cj_source2 RENAME COLUMN sid2 TO sid;
--#
-- source: merge.sql:1590
TRUNCATE cj_target;
--#
-- source: merge.sql:1592
MERGE INTO cj_target t
USING cj_source1 s1
	INNER JOIN cj_source2 s2 ON s1.sid = s2.sid
ON t.tid = s1.sid
WHEN NOT MATCHED THEN
	INSERT VALUES (s2.sid, delta, sval);
--#
-- source: merge.sql:1599
DROP TABLE cj_source2, cj_source1, cj_target;
--#
-- source: merge.sql:1602
CREATE TABLE fs_target (a int, b int, c text)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1604
MERGE INTO fs_target t
USING generate_series(1,100,1) AS id
ON t.a = id
WHEN MATCHED THEN
	UPDATE SET b = b + id
WHEN NOT MATCHED THEN
	INSERT VALUES (id, -1);
--#
-- source: merge.sql:1612
MERGE INTO fs_target t
USING generate_series(1,100,2) AS id
ON t.a = id
WHEN MATCHED THEN
	UPDATE SET b = b + id, c = 'updated '|| id.*::text
WHEN NOT MATCHED THEN
	INSERT VALUES (id, -1, 'inserted ' || id.*::text);
--#
-- source: merge.sql:1620
SELECT count(*) FROM fs_target;
--#
-- source: merge.sql:1621
DROP TABLE fs_target;
--#
-- source: merge.sql:1627
CREATE TABLE measurement (
    city_id         int not null,
    logdate         date not null,
    peaktemp        int,
    unitsales       int
) WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1633
CREATE TABLE measurement_y2006m02 (
    CHECK ( logdate >= DATE '2006-02-01' AND logdate < DATE '2006-03-01' )
) INHERITS (measurement) WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1636
CREATE TABLE measurement_y2006m03 (
    CHECK ( logdate >= DATE '2006-03-01' AND logdate < DATE '2006-04-01' )
) INHERITS (measurement) WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1639
CREATE TABLE measurement_y2007m01 (
    filler          text,
    peaktemp        int,
    logdate         date not null,
    city_id         int not null,
    unitsales       int
    CHECK ( logdate >= DATE '2007-01-01' AND logdate < DATE '2007-02-01')
) WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1647
ALTER TABLE measurement_y2007m01 DROP COLUMN filler;
--#
-- source: merge.sql:1648
ALTER TABLE measurement_y2007m01 INHERIT measurement;
--#
-- source: merge.sql:1649
INSERT INTO measurement VALUES (0, '2005-07-21', 5, 15);
--#
-- source: merge.sql:1651
CREATE OR REPLACE FUNCTION measurement_insert_trigger()
RETURNS TRIGGER AS $$
BEGIN
    IF ( NEW.logdate >= DATE '2006-02-01' AND
         NEW.logdate < DATE '2006-03-01' ) THEN
        INSERT INTO measurement_y2006m02 VALUES (NEW.*);
    ELSIF ( NEW.logdate >= DATE '2006-03-01' AND
            NEW.logdate < DATE '2006-04-01' ) THEN
        INSERT INTO measurement_y2006m03 VALUES (NEW.*);
    ELSIF ( NEW.logdate >= DATE '2007-01-01' AND
            NEW.logdate < DATE '2007-02-01' ) THEN
        INSERT INTO measurement_y2007m01 (city_id, logdate, peaktemp, unitsales)
            VALUES (NEW.*);
    ELSE
        RAISE EXCEPTION 'Date out of range.  Fix the measurement_insert_trigger() function!';
    END IF;
    RETURN NULL;
END;
$$ LANGUAGE plpgsql ;
--#
-- source: merge.sql:1670
CREATE TRIGGER insert_measurement_trigger
    BEFORE INSERT ON measurement
    FOR EACH ROW EXECUTE PROCEDURE measurement_insert_trigger();
--#
-- source: merge.sql:1673
INSERT INTO measurement VALUES (1, '2006-02-10', 35, 10);
--#
-- source: merge.sql:1674
INSERT INTO measurement VALUES (1, '2006-02-16', 45, 20);
--#
-- source: merge.sql:1675
INSERT INTO measurement VALUES (1, '2006-03-17', 25, 10);
--#
-- source: merge.sql:1676
INSERT INTO measurement VALUES (1, '2006-03-27', 15, 40);
--#
-- source: merge.sql:1677
INSERT INTO measurement VALUES (1, '2007-01-15', 10, 10);
--#
-- source: merge.sql:1678
INSERT INTO measurement VALUES (1, '2007-01-17', 10, 10);
--#
-- source: merge.sql:1680
SELECT tableoid::regclass, * FROM measurement ORDER BY city_id, logdate;
--#
-- source: merge.sql:1682
CREATE TABLE new_measurement (LIKE measurement) WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1683
INSERT INTO new_measurement VALUES (0, '2005-07-21', 25, 20);
--#
-- source: merge.sql:1684
INSERT INTO new_measurement VALUES (1, '2006-03-01', 20, 10);
--#
-- source: merge.sql:1685
INSERT INTO new_measurement VALUES (1, '2006-02-16', 50, 10);
--#
-- source: merge.sql:1686
INSERT INTO new_measurement VALUES (2, '2006-02-10', 20, 20);
--#
-- source: merge.sql:1687
INSERT INTO new_measurement VALUES (1, '2006-03-27', NULL, NULL);
--#
-- source: merge.sql:1688
INSERT INTO new_measurement VALUES (1, '2007-01-17', NULL, NULL);
--#
-- source: merge.sql:1689
INSERT INTO new_measurement VALUES (1, '2007-01-15', 5, NULL);
--#
-- source: merge.sql:1690
INSERT INTO new_measurement VALUES (1, '2007-01-16', 10, 10);
--#
-- source: merge.sql:1693
MERGE INTO ONLY measurement m
 USING new_measurement nm ON
      (m.city_id = nm.city_id and m.logdate=nm.logdate)
WHEN MATCHED AND nm.peaktemp IS NULL THEN DELETE
WHEN MATCHED THEN UPDATE
     SET peaktemp = greatest(m.peaktemp, nm.peaktemp),
        unitsales = m.unitsales + coalesce(nm.unitsales, 0)
WHEN NOT MATCHED THEN INSERT
     (city_id, logdate, peaktemp, unitsales)
   VALUES (city_id, logdate, peaktemp, unitsales);
--#
-- source: merge.sql:1704
SELECT tableoid::regclass, * FROM measurement ORDER BY city_id, logdate, peaktemp;
--#
-- source: merge.sql:1707
MERGE into measurement m
 USING new_measurement nm ON
      (m.city_id = nm.city_id and m.logdate=nm.logdate)
WHEN MATCHED AND nm.peaktemp IS NULL THEN DELETE
WHEN MATCHED THEN UPDATE
     SET peaktemp = greatest(m.peaktemp, nm.peaktemp),
        unitsales = m.unitsales + coalesce(nm.unitsales, 0)
WHEN NOT MATCHED THEN INSERT
     (city_id, logdate, peaktemp, unitsales)
   VALUES (city_id, logdate, peaktemp, unitsales);
--#
-- source: merge.sql:1721
MERGE INTO new_measurement nm
 USING ONLY measurement m ON
      (nm.city_id = m.city_id and nm.logdate=m.logdate)
WHEN MATCHED THEN DELETE;
--#
-- source: merge.sql:1726
SELECT * FROM new_measurement ORDER BY city_id, logdate;
--#
-- source: merge.sql:1729
MERGE INTO new_measurement nm
 USING measurement m ON
      (nm.city_id = m.city_id and nm.logdate=m.logdate)
WHEN MATCHED THEN DELETE;
--#
-- source: merge.sql:1737
DROP TRIGGER insert_measurement_trigger ON measurement;
--#
-- source: merge.sql:1738
ALTER TABLE measurement ADD CONSTRAINT mcheck CHECK (city_id = 0) NO INHERIT;
--#
-- source: merge.sql:1740
EXPLAIN (COSTS OFF)
MERGE INTO measurement m
 USING (VALUES (1, '01-17-2007'::date)) nm(city_id, logdate) ON
      (m.city_id = nm.city_id and m.logdate=nm.logdate)
WHEN NOT MATCHED THEN INSERT
     (city_id, logdate, peaktemp, unitsales)
   VALUES (city_id - 1, logdate, 25, 100);
--#
-- source: merge.sql:1749
MERGE INTO measurement m
 USING (VALUES (1, '01-17-2007'::date)) nm(city_id, logdate) ON
      (m.city_id = nm.city_id and m.logdate=nm.logdate)
WHEN NOT MATCHED THEN INSERT
     (city_id, logdate, peaktemp, unitsales)
   VALUES (city_id - 1, logdate, 25, 100);
--#
-- source: merge.sql:1755
SELECT * FROM ONLY measurement ORDER BY city_id, logdate;
--#
-- source: merge.sql:1758
ALTER TABLE measurement ENABLE ROW LEVEL SECURITY;
--#
-- source: merge.sql:1759
ALTER TABLE measurement FORCE ROW LEVEL SECURITY;
--#
-- source: merge.sql:1760
CREATE POLICY measurement_p ON measurement USING (peaktemp IS NOT NULL);
--#
-- source: merge.sql:1762
MERGE INTO measurement m
 USING (VALUES (1, '01-17-2007'::date)) nm(city_id, logdate) ON
      (m.city_id = nm.city_id and m.logdate=nm.logdate)
WHEN NOT MATCHED THEN INSERT
     (city_id, logdate, peaktemp, unitsales)
   VALUES (city_id - 1, logdate, NULL, 100);
--#
-- source: merge.sql:1777
MERGE INTO measurement m
 USING (VALUES (1, '01-18-2007'::date)) nm(city_id, logdate) ON
      (m.city_id = nm.city_id and m.logdate=nm.logdate)
WHEN NOT MATCHED THEN INSERT
     (city_id, logdate, peaktemp, unitsales)
   VALUES (city_id - 1, logdate, 25, 200)
RETURNING merge_action(), m.*;
--#
-- source: merge.sql:1786
ALTER TABLE measurement_y2007m01 ADD COLUMN extra integer;
--#
-- source: merge.sql:1789
SET LOCAL constraint_exclusion = on;
--#
-- source: merge.sql:1790
MERGE INTO measurement m
 USING (VALUES (1, '2007-01-19'::date)) nm(city_id, logdate) ON
      (m.city_id = nm.city_id AND m.logdate = nm.logdate)
WHEN NOT MATCHED THEN INSERT
     (city_id, logdate, peaktemp, unitsales)
   VALUES (0, nm.logdate, 25, 100);
--#
-- source: merge.sql:1797
MERGE INTO measurement m
 USING (VALUES (1, '2007-01-19'::date)) nm(city_id, logdate) ON
      (m.city_id = nm.city_id AND m.logdate = nm.logdate)
WHEN NOT MATCHED THEN INSERT
     (city_id, logdate, peaktemp, unitsales)
   VALUES (0, nm.logdate, NULL, 100);
--#
-- source: merge.sql:1807
ALTER TABLE measurement DISABLE ROW LEVEL SECURITY;
--#
-- source: merge.sql:1808
MERGE INTO measurement m
 USING (VALUES (1, '2007-01-19'::date)) nm(city_id, logdate) ON
      (m.city_id = nm.city_id AND m.logdate = nm.logdate)
WHEN NOT MATCHED THEN INSERT
     (city_id, logdate, peaktemp, unitsales)
   VALUES (0, nm.logdate, 25, 100)
RETURNING m.city_id, m.peaktemp, m;
--#
-- source: merge.sql:1817
DROP TABLE measurement, new_measurement CASCADE;
--#
-- source: merge.sql:1818
DROP FUNCTION measurement_insert_trigger();
--#
-- source: merge.sql:1823
CREATE TABLE src (a int, b text);
--#
-- source: merge.sql:1824
INSERT INTO src VALUES (1, 'src row');
--#
-- source: merge.sql:1826
CREATE TABLE tgt (a int, b text);
--#
-- source: merge.sql:1827
INSERT INTO tgt VALUES (NULL, 'tgt row');
--#
-- source: merge.sql:1829
MERGE INTO tgt USING src ON tgt.a IS NOT DISTINCT FROM src.a
  WHEN MATCHED THEN UPDATE SET a = src.a, b = src.b
  WHEN NOT MATCHED BY SOURCE THEN DELETE
  RETURNING merge_action(), src.*, tgt.*;
--#
-- source: merge.sql:1834
SELECT * FROM tgt;
--#
-- source: merge.sql:1836
DROP TABLE src, tgt;
--#
-- source: merge.sql:1841
CREATE TABLE bug18634t (a int, b int, c text);
--#
-- source: merge.sql:1842
INSERT INTO bug18634t VALUES(1, 10, 'tgt1'), (2, 20, 'tgt2');
--#
-- source: merge.sql:1843
CREATE VIEW bug18634v AS
  SELECT * FROM bug18634t WHERE EXISTS (SELECT 1 FROM bug18634t);
--#
-- source: merge.sql:1846
CREATE TABLE bug18634s (a int, b int, c text);
--#
-- source: merge.sql:1847
INSERT INTO bug18634s VALUES (1, 2, 'src1');
--#
-- source: merge.sql:1850
MERGE INTO bug18634v t USING bug18634s s ON s.a = t.a
  WHEN MATCHED THEN UPDATE SET b = s.b
  WHEN NOT MATCHED BY SOURCE THEN DELETE
  RETURNING merge_action(), s.c, t.*;
--#
-- source: merge.sql:1855
SELECT * FROM bug18634t;
--#
-- source: merge.sql:1859
CREATE TABLE bug18634s2 (a int, b int, c text NOT NULL);
--#
-- source: merge.sql:1860
INSERT INTO bug18634s2 VALUES (1, 2, 'src2');
--#
-- source: merge.sql:1863
MERGE INTO bug18634t t
  USING (bug18634s s JOIN bug18634s2 s2 ON s.a = s2.a) ON s.a = t.a
  WHEN MATCHED THEN UPDATE SET b = s.b
  WHEN NOT MATCHED BY SOURCE THEN DELETE
  RETURNING merge_action(), s.c, s2.c AS c2,
            s.c IS NULL AS c_null, s2.c IS NULL c2_null, t.*;
--#
-- source: merge.sql:1873
MERGE INTO bug18634v t
  USING (bug18634s s JOIN bug18634s2 s2 ON s.a = s2.a) ON s.a = t.a
  WHEN MATCHED THEN UPDATE SET b = s.b
  WHEN NOT MATCHED BY SOURCE THEN DELETE
  RETURNING merge_action(), s.c, s2.c AS c2,
            s.c IS NULL AS c_null, s2.c IS NULL c2_null, t.*;
--#
-- source: merge.sql:1882
DROP TABLE bug18634t CASCADE;
--#
-- source: merge.sql:1883
DROP TABLE bug18634s, bug18634s2;
--#
-- source: merge.sql:1890
MERGE INTO pg_class c
USING (SELECT 'pg_depend'::regclass AS oid) AS j
ON j.oid = c.oid
WHEN MATCHED THEN
	UPDATE SET reltuples = reltuples + 1
RETURNING j.oid;
--#
-- source: merge.sql:1897
CREATE VIEW classv AS SELECT * FROM pg_class;
--#
-- source: merge.sql:1898
MERGE INTO classv c
USING pg_namespace n
ON n.oid = c.relnamespace
WHEN MATCHED AND c.oid = 'pg_depend'::regclass THEN
	UPDATE SET reltuples = reltuples - 1
RETURNING c.oid;
--#
-- source: merge.sql:1905
DROP TABLE target, target2;
--#
-- source: merge.sql:1906
DROP TABLE source, source2;
--#
-- source: merge.sql:1907
DROP FUNCTION merge_trigfunc();
--#
-- source: merge.sql:1908
DROP USER regress_merge_privs;
--#
-- source: merge.sql:1909
DROP USER regress_merge_no_privs;
--#
-- source: merge.sql:1910
DROP USER regress_merge_none;
--#
-- source: returning.sql:7
CREATE TEMP TABLE foo (f1 serial, f2 text, f3 int default 42);
--#
-- source: returning.sql:9
INSERT INTO foo (f2,f3)
  VALUES ('test', DEFAULT), ('More', 11), (upper('more'), 7+9)
  RETURNING *, f1+f3 AS sum;
--#
-- source: returning.sql:13
SELECT * FROM foo;
--#
-- source: returning.sql:15
UPDATE foo SET f2 = lower(f2), f3 = DEFAULT RETURNING foo.*, f1+f3 AS sum13;
--#
-- source: returning.sql:19
DELETE FROM foo WHERE f1 > 2 RETURNING f3, f2, f1, least(f1,f3);
--#
-- source: returning.sql:25
INSERT INTO foo SELECT f1+10, f2, f3+99 FROM foo
  RETURNING *, f1+112 IN (SELECT q1 FROM int8_tbl) AS subplan,
    EXISTS(SELECT * FROM int4_tbl) AS initplan;
--#
-- source: returning.sql:29
UPDATE foo SET f3 = f3 * 2
  WHERE f1 > 10
  RETURNING *, f1+112 IN (SELECT q1 FROM int8_tbl) AS subplan,
    EXISTS(SELECT * FROM int4_tbl) AS initplan;
--#
-- source: returning.sql:34
DELETE FROM foo
  WHERE f1 > 10
  RETURNING *, f1+112 IN (SELECT q1 FROM int8_tbl) AS subplan,
    EXISTS(SELECT * FROM int4_tbl) AS initplan;
--#
-- source: returning.sql:41
UPDATE foo SET f3 = f3*2
  FROM int4_tbl i
  WHERE foo.f1 + 123455 = i.f1
  RETURNING foo.*, i.f1 as "i.f1";
--#
-- source: returning.sql:48
DELETE FROM foo
  USING int4_tbl i
  WHERE foo.f1 + 123455 = i.f1
  RETURNING foo.*, i.f1 as "i.f1";
--#
-- source: returning.sql:57
CREATE TEMP TABLE foochild (fc int) INHERITS (foo);
--#
-- source: returning.sql:59
INSERT INTO foochild VALUES(123,'child',999,-123);
--#
-- source: returning.sql:61
ALTER TABLE foo ADD COLUMN f4 int8 DEFAULT 99;
--#
-- source: returning.sql:64
SELECT * FROM foochild;
--#
-- source: returning.sql:66
UPDATE foo SET f4 = f4 + f3 WHERE f4 = 99 RETURNING *;
--#
-- source: returning.sql:71
UPDATE foo SET f3 = f3*2
  FROM int8_tbl i
  WHERE foo.f1 = i.q2
  RETURNING *;
--#
-- source: returning.sql:79
DELETE FROM foo
  USING int8_tbl i
  WHERE foo.f1 = i.q2
  RETURNING *;
--#
-- source: returning.sql:87
DROP TABLE foochild;
--#
-- source: returning.sql:91
CREATE TEMP VIEW voo AS SELECT f1, f2 FROM foo;
--#
-- source: returning.sql:93
CREATE RULE voo_i AS ON INSERT TO voo DO INSTEAD
  INSERT INTO foo VALUES(new.*, 57);
--#
-- source: returning.sql:96
INSERT INTO voo VALUES(11,'zit');
--#
-- source: returning.sql:98
INSERT INTO voo VALUES(12,'zoo') RETURNING *, f1*2;
--#
-- source: returning.sql:101
CREATE OR REPLACE RULE voo_i AS ON INSERT TO voo DO INSTEAD
  INSERT INTO foo VALUES(new.*, 57) RETURNING *;
--#
-- source: returning.sql:104
CREATE OR REPLACE RULE voo_i AS ON INSERT TO voo DO INSTEAD
  INSERT INTO foo VALUES(new.*, 57) RETURNING f1, f2;
--#
-- source: returning.sql:108
INSERT INTO voo VALUES(13,'zit2');
--#
-- source: returning.sql:110
INSERT INTO voo VALUES(14,'zoo2') RETURNING *;
--#
-- source: returning.sql:113
SELECT * FROM voo;
--#
-- source: returning.sql:115
CREATE OR REPLACE RULE voo_u AS ON UPDATE TO voo DO INSTEAD
  UPDATE foo SET f1 = new.f1, f2 = new.f2 WHERE f1 = old.f1
  RETURNING f1, f2;
--#
-- source: returning.sql:119
update voo set f1 = f1 + 1 where f2 = 'zoo2';
--#
-- source: returning.sql:120
update voo set f1 = f1 + 1 where f2 = 'zoo2' RETURNING *, f1*2;
--#
-- source: returning.sql:125
CREATE OR REPLACE RULE voo_d AS ON DELETE TO voo DO INSTEAD
  DELETE FROM foo WHERE f1 = old.f1
  RETURNING f1, f2;
--#
-- source: returning.sql:129
DELETE FROM foo WHERE f1 = 13;
--#
-- source: returning.sql:130
DELETE FROM foo WHERE f2 = 'zit' RETURNING *;
--#
-- source: returning.sql:136
CREATE TEMP VIEW foo_v AS SELECT * FROM foo OFFSET 0;
--#
-- source: returning.sql:137
UPDATE foo SET f2 = foo_v.f2 FROM foo_v WHERE foo_v.f1 = foo.f1
  RETURNING foo_v;
--#
-- source: returning.sql:142
CREATE FUNCTION foo_f() RETURNS SETOF foo AS
  $$ SELECT * FROM foo OFFSET 0 $$ LANGUAGE sql STABLE;
--#
-- source: returning.sql:144
UPDATE foo SET f2 = foo_f.f2 FROM foo_f() WHERE foo_f.f1 = foo.f1
  RETURNING foo_f;
--#
-- source: returning.sql:147
DROP FUNCTION foo_f();
--#
-- source: returning.sql:150
CREATE TYPE foo_t AS (f1 int, f2 text, f3 int, f4 int8);
--#
-- source: returning.sql:151
CREATE FUNCTION foo_f() RETURNS SETOF foo_t AS
  $$ SELECT * FROM foo OFFSET 0 $$ LANGUAGE sql STABLE;
--#
-- source: returning.sql:157
DROP TYPE foo_t;
--#
-- source: returning.sql:161
CREATE TEMP TABLE joinme (f2j text, other int);
--#
-- source: returning.sql:162
INSERT INTO joinme VALUES('more', 12345);
--#
-- source: returning.sql:163
INSERT INTO joinme VALUES('zoo2', 54321);
--#
-- source: returning.sql:164
INSERT INTO joinme VALUES('other', 0);
--#
-- source: returning.sql:166
CREATE TEMP VIEW joinview AS
  SELECT foo.*, other FROM foo JOIN joinme ON (f2 = f2j);
--#
-- source: returning.sql:169
SELECT * FROM joinview;
--#
-- source: returning.sql:171
CREATE RULE joinview_u AS ON UPDATE TO joinview DO INSTEAD
  UPDATE foo SET f1 = new.f1, f3 = new.f3
    FROM joinme WHERE f2 = f2j AND f2 = old.f2
    RETURNING foo.*, other;
--#
-- source: returning.sql:176
UPDATE joinview SET f1 = f1 + 1 WHERE f3 = 57 RETURNING *, other + 1;
--#
-- source: returning.sql:183
INSERT INTO foo AS bar DEFAULT VALUES RETURNING *;
--#
-- source: returning.sql:184
INSERT INTO foo AS bar DEFAULT VALUES RETURNING foo.*;
--#
-- source: returning.sql:185
INSERT INTO foo AS bar DEFAULT VALUES RETURNING bar.*;
--#
-- source: returning.sql:186
INSERT INTO foo AS bar DEFAULT VALUES RETURNING bar.f3;
--#
-- source: returning.sql:193
TRUNCATE foo;
--#
-- source: returning.sql:194
INSERT INTO foo VALUES (1, 'xxx', 10, 20), (2, 'more', 42, 141), (3, 'zoo2', 57, 99);
--#
-- source: returning.sql:197
INSERT INTO foo DEFAULT VALUES RETURNING WITH (nonsuch AS something) *;
--#
-- source: returning.sql:198
INSERT INTO foo DEFAULT VALUES RETURNING WITH (new AS foo) *;
--#
-- source: returning.sql:199
INSERT INTO foo DEFAULT VALUES RETURNING WITH (old AS o, new AS n, old AS o) *;
--#
-- source: returning.sql:200
INSERT INTO foo DEFAULT VALUES RETURNING WITH (old AS o, new AS n, new AS n) *;
--#
-- source: returning.sql:201
INSERT INTO foo DEFAULT VALUES RETURNING WITH (old AS x, new AS x) *;
--#
-- source: returning.sql:204
EXPLAIN (verbose, costs off)
INSERT INTO foo VALUES (4)
  RETURNING old.tableoid::regclass, old.ctid, old.*,
            new.tableoid::regclass, new.ctid, new.*, *;
--#
-- source: returning.sql:208
INSERT INTO foo VALUES (4)
  RETURNING old.tableoid::regclass, old.ctid, old.*,
            new.tableoid::regclass, new.ctid, new.*, *;
--#
-- source: returning.sql:213
CREATE UNIQUE INDEX foo_f1_idx ON foo (f1);
--#
-- source: returning.sql:214
EXPLAIN (verbose, costs off)
INSERT INTO foo VALUES (4, 'conflict'), (5, 'ok')
  ON CONFLICT (f1) DO UPDATE SET f2 = excluded.f2||'ed', f3 = -1
  RETURNING WITH (OLD AS o, NEW AS n)
            o.tableoid::regclass, o.ctid, o.*,
            n.tableoid::regclass, n.ctid, n.*, *;
--#
-- source: returning.sql:220
INSERT INTO foo VALUES (4, 'conflict'), (5, 'ok')
  ON CONFLICT (f1) DO UPDATE SET f2 = excluded.f2||'ed', f3 = -1
  RETURNING WITH (OLD AS o, NEW AS n)
            o.tableoid::regclass, o.ctid, o.*,
            n.tableoid::regclass, n.ctid, n.*, *;
--#
-- source: returning.sql:227
EXPLAIN (verbose, costs off)
UPDATE foo SET f4 = 100 WHERE f1 = 5
  RETURNING old.tableoid::regclass, old.ctid, old.*, old,
            new.tableoid::regclass, new.ctid, new.*, new,
            old.f4::text||'->'||new.f4::text AS change;
--#
-- source: returning.sql:232
UPDATE foo SET f4 = 100 WHERE f1 = 5
  RETURNING old.tableoid::regclass, old.ctid, old.*, old,
            new.tableoid::regclass, new.ctid, new.*, new,
            old.f4::text||'->'||new.f4::text AS change;
--#
-- source: returning.sql:238
EXPLAIN (verbose, costs off)
DELETE FROM foo WHERE f1 = 5
  RETURNING old.tableoid::regclass, old.ctid, old.*,
            new.tableoid::regclass, new.ctid, new.*, *;
--#
-- source: returning.sql:242
DELETE FROM foo WHERE f1 = 5
  RETURNING old.tableoid::regclass, old.ctid, old.*,
            new.tableoid::regclass, new.ctid, new.*, *;
--#
-- source: returning.sql:247
INSERT INTO foo VALUES (6, 'paren-test', 60, 600)
  RETURNING old, (old).f4, (old).*,
            new, (new).f4, (new).*;
--#
-- source: returning.sql:250
UPDATE foo SET f4 = 700 WHERE f1 = 6
  RETURNING old, (old).f4, (old).*,
            new, (new).f4, (new).*;
--#
-- source: returning.sql:253
DELETE FROM foo WHERE f1 = 6
  RETURNING old, (old).f4, (old).*,
            new, (new).f4, (new).*;
--#
-- source: returning.sql:258
EXPLAIN (verbose, costs off)
INSERT INTO foo VALUES (5, 'subquery test')
  RETURNING (SELECT max(old.f4 + x) FROM generate_series(1, 10) x) old_max,
            (SELECT max(new.f4 + x) FROM generate_series(1, 10) x) new_max;
--#
-- source: returning.sql:262
INSERT INTO foo VALUES (5, 'subquery test')
  RETURNING (SELECT max(old.f4 + x) FROM generate_series(1, 10) x) old_max,
            (SELECT max(new.f4 + x) FROM generate_series(1, 10) x) new_max;
--#
-- source: returning.sql:266
EXPLAIN (verbose, costs off)
UPDATE foo SET f4 = 100 WHERE f1 = 5
  RETURNING (SELECT old.f4 = new.f4),
            (SELECT max(old.f4 + x) FROM generate_series(1, 10) x) old_max,
            (SELECT max(new.f4 + x) FROM generate_series(1, 10) x) new_max;
--#
-- source: returning.sql:271
UPDATE foo SET f4 = 100 WHERE f1 = 5
  RETURNING (SELECT old.f4 = new.f4),
            (SELECT max(old.f4 + x) FROM generate_series(1, 10) x) old_max,
            (SELECT max(new.f4 + x) FROM generate_series(1, 10) x) new_max;
--#
-- source: returning.sql:276
EXPLAIN (verbose, costs off)
DELETE FROM foo WHERE f1 = 5
  RETURNING (SELECT max(old.f4 + x) FROM generate_series(1, 10) x) old_max,
            (SELECT max(new.f4 + x) FROM generate_series(1, 10) x) new_max;
--#
-- source: returning.sql:280
DELETE FROM foo WHERE f1 = 5
  RETURNING (SELECT max(old.f4 + x) FROM generate_series(1, 10) x) old_max,
            (SELECT max(new.f4 + x) FROM generate_series(1, 10) x) new_max;
--#
-- source: returning.sql:285
CREATE RULE foo_del_rule AS ON DELETE TO foo DO INSTEAD
  UPDATE foo SET f2 = f2||' (deleted)', f3 = -1, f4 = -1 WHERE f1 = OLD.f1
  RETURNING *;
--#
-- source: returning.sql:288
EXPLAIN (verbose, costs off)
DELETE FROM foo WHERE f1 = 4 RETURNING old.*,new.*, *;
--#
-- source: returning.sql:290
DELETE FROM foo WHERE f1 = 4 RETURNING old.*,new.*, *;
--#
-- source: returning.sql:293
EXPLAIN (verbose, costs off)
UPDATE joinview SET f3 = f3 + 1 WHERE f3 = 57
  RETURNING old.*, new.*, *, new.f3 - old.f3 AS delta_f3;
--#
-- source: returning.sql:296
UPDATE joinview SET f3 = f3 + 1 WHERE f3 = 57
  RETURNING old.*, new.*, *, new.f3 - old.f3 AS delta_f3;
--#
-- source: returning.sql:300
CREATE FUNCTION joinview_upd_trig_fn() RETURNS trigger
LANGUAGE plpgsql AS
$$
BEGIN
  RAISE NOTICE 'UPDATE: % -> %', old, new;
  UPDATE foo SET f1 = new.f1, f3 = new.f3, f4 = new.f4 * 10
    FROM joinme WHERE f2 = f2j AND f2 = old.f2
    RETURNING new.f1, new.f4 INTO new.f1, new.f4;  -- should fail
  RETURN NEW;
END;
$$;
--#
-- source: returning.sql:311
CREATE TRIGGER joinview_upd_trig INSTEAD OF UPDATE ON joinview
  FOR EACH ROW EXECUTE FUNCTION joinview_upd_trig_fn();
--#
-- source: returning.sql:313
DROP RULE joinview_u ON joinview;
--#
-- source: returning.sql:314
UPDATE joinview SET f3 = f3 + 1, f4 = 7 WHERE f3 = 58
  RETURNING old.*, new.*, *, new.f3 - old.f3 AS delta_f3;
--#
-- source: returning.sql:317
CREATE OR REPLACE FUNCTION joinview_upd_trig_fn() RETURNS trigger
LANGUAGE plpgsql AS
$$
BEGIN
  RAISE NOTICE 'UPDATE: % -> %', old, new;
  UPDATE foo SET f1 = new.f1, f3 = new.f3, f4 = new.f4 * 10
    FROM joinme WHERE f2 = f2j AND f2 = old.f2
    RETURNING WITH (new AS n) new.f1, n.f4 INTO new.f1, new.f4;  -- now ok
  RETURN NEW;
END;
$$;
--#
-- source: returning.sql:328
EXPLAIN (verbose, costs off)
UPDATE joinview SET f3 = f3 + 1, f4 = 7 WHERE f3 = 58
  RETURNING old.*, new.*, *, new.f3 - old.f3 AS delta_f3;
--#
-- source: returning.sql:335
ALTER TABLE foo DROP COLUMN f3 CASCADE;
--#
-- source: returning.sql:336
UPDATE foo SET f4 = f4 + 1 RETURNING old.f3;
--#
-- source: returning.sql:337
UPDATE foo SET f4 = f4 + 1 RETURNING old, new;
--#
-- source: returning.sql:340
CREATE TABLE zerocol();
--#
-- source: returning.sql:341
INSERT INTO zerocol SELECT RETURNING old.*, new.*, *;
--#
-- source: returning.sql:342
INSERT INTO zerocol SELECT
  RETURNING old.tableoid::regclass, old.ctid,
            new.tableoid::regclass, new.ctid, ctid, *;
--#
-- source: returning.sql:345
DELETE FROM zerocol
  RETURNING old.tableoid::regclass, old.ctid,
            new.tableoid::regclass, new.ctid, ctid, *;
--#
-- source: returning.sql:348
DROP TABLE zerocol;
--#
-- source: returning.sql:351
CREATE TABLE public.tt(a int, b int);
--#
-- source: returning.sql:352
INSERT INTO public.tt VALUES (1, 10);
--#
-- source: returning.sql:353
UPDATE public.tt SET b = b * 2 RETURNING a, b, old.b, new.b, tt.b, public.tt.b;
--#
-- source: returning.sql:354
DROP TABLE public.tt;
--#
-- source: returning.sql:357
CREATE TABLE foo_parted (a int, b float8, c text) PARTITION BY LIST (a);
--#
-- source: returning.sql:358
CREATE TABLE foo_part_s1 PARTITION OF foo_parted FOR VALUES IN (1);
--#
-- source: returning.sql:359
CREATE TABLE foo_part_s2 PARTITION OF foo_parted FOR VALUES IN (2);
--#
-- source: returning.sql:360
CREATE TABLE foo_part_d1 (c text, a int, b float8);
--#
-- source: returning.sql:361
ALTER TABLE foo_parted ATTACH PARTITION foo_part_d1 FOR VALUES IN (3);
--#
-- source: returning.sql:362
CREATE TABLE foo_part_d2 (b float8, c text, a int);
--#
-- source: returning.sql:363
ALTER TABLE foo_parted ATTACH PARTITION foo_part_d2 FOR VALUES IN (4);
--#
-- source: returning.sql:365
INSERT INTO foo_parted
  VALUES (1, 17.1, 'P1'), (2, 17.2, 'P2'), (3, 17.3, 'P3'), (4, 17.4, 'P4')
  RETURNING old.tableoid::regclass, old.ctid, old.*,
            new.tableoid::regclass, new.ctid, new.*, *;
--#
-- source: returning.sql:370
UPDATE foo_parted SET a = 2, b = b + 1, c = c || '->P2' WHERE a = 1
  RETURNING old.tableoid::regclass, old.ctid, old.*,
            new.tableoid::regclass, new.ctid, new.*, *;
--#
-- source: returning.sql:374
UPDATE foo_parted SET a = 1, b = b + 1, c = c || '->P1' WHERE a = 3
  RETURNING old.tableoid::regclass, old.ctid, old.*,
            new.tableoid::regclass, new.ctid, new.*, *;
--#
-- source: returning.sql:378
UPDATE foo_parted SET a = 3, b = b + 1, c = c || '->P3' WHERE a = 1
  RETURNING old.tableoid::regclass, old.ctid, old.*,
            new.tableoid::regclass, new.ctid, new.*, *;
--#
-- source: returning.sql:382
UPDATE foo_parted SET a = 4, b = b + 1, c = c || '->P4' WHERE a = 3
  RETURNING old.tableoid::regclass, old.ctid, old.*,
            new.tableoid::regclass, new.ctid, new.*, *;
--#
-- source: returning.sql:388
CREATE VIEW foo_parted_v AS SELECT *, 'xxx' AS dummy FROM foo_parted;
--#
-- source: returning.sql:389
UPDATE foo_parted_v SET a = 1, c = c || '->P1' WHERE a = 2 AND c = 'P2'
  RETURNING 'P2:'||old.dummy, 'P1:'||new.dummy;
--#
-- source: returning.sql:392
DELETE FROM foo_parted
  RETURNING old.tableoid::regclass, old.ctid, old.*,
            new.tableoid::regclass, new.ctid, new.*, *;
--#
-- source: returning.sql:396
DROP TABLE foo_parted CASCADE;
--#
-- source: returning.sql:399
CREATE FUNCTION foo_update()
  RETURNS void
  LANGUAGE sql
BEGIN ATOMIC
  WITH u1 AS (
    UPDATE foo SET f1 = f1 + 1 RETURNING old.*, new.*
  ), u2 AS (
    UPDATE foo SET f1 = f1 + 1 RETURNING WITH (OLD AS "old foo") "old foo".*, new.*
  ), u3 AS (
    UPDATE foo SET f1 = f1 + 1 RETURNING WITH (NEW AS "new foo") old.*, "new foo".*
  )
  UPDATE foo SET f1 = f1 + 1
    RETURNING WITH (OLD AS o, NEW AS n)
              o.*, n.*, o, n, o.f1 = n.f1, o = n,
              (SELECT o.f2 = n.f2),
              (SELECT count(*) FROM foo WHERE foo.f1 = o.f4),
              (SELECT count(*) FROM foo WHERE foo.f4 = n.f4),
              (SELECT count(*) FROM foo WHERE foo = o),
              (SELECT count(*) FROM foo WHERE foo = n);
--#
-- source: returning.sql:418
END;
--#
-- source: returning.sql:421
DROP FUNCTION foo_update;
--#
-- source: returning.sql:426
CREATE TABLE returning_e1 (k int, c int);
--#
-- source: returning.sql:427
CREATE TABLE returning_e2 (k int, c int);
--#
-- source: returning.sql:429
EXPLAIN (VERBOSE, COSTS OFF)
WITH x AS (UPDATE returning_e2 SET c = c + 1
           RETURNING WITH (OLD AS o, NEW AS n) o.k)
UPDATE returning_e1 SET c = c + 1
  RETURNING WITH (OLD AS p, NEW AS q) p.c,
    (SELECT count(*) FROM returning_e2 WHERE returning_e2.c = p.c) AS m,
    (SELECT count(*) FROM returning_e2 WHERE returning_e2.c = q.c) AS m2;
--#
-- source: returning.sql:438
EXPLAIN (VERBOSE, COSTS OFF)
WITH x AS (UPDATE returning_e2 SET c = c + 1
           RETURNING WITH (OLD AS o, NEW AS n) n.k, o.c AS oc)
UPDATE returning_e1 SET c = c + 1
  RETURNING WITH (OLD AS p) p.c,
    (SELECT count(*) FROM x WHERE x.oc = p.c) AS m;
--#
-- source: returning.sql:445
DROP TABLE returning_e1, returning_e2;
--#
-- source: returning.sql:450
CREATE TEMP TABLE ret_nn (a int NOT NULL);
--#
-- source: returning.sql:453
INSERT INTO ret_nn VALUES (1) RETURNING old.a IS NULL;
--#
-- source: returning.sql:456
DELETE FROM ret_nn WHERE a = 1 RETURNING new.a IS NULL;
--#
-- source: returning.sql:459
INSERT INTO ret_nn VALUES (2);
--#
-- source: returning.sql:460
MERGE INTO ret_nn USING (VALUES (2), (3)) AS src(a) ON ret_nn.a = src.a
  WHEN MATCHED THEN DELETE
  WHEN NOT MATCHED THEN INSERT VALUES (src.a)
  RETURNING merge_action(), old.a IS NULL, new.a IS NULL;
--#
-- source: returning.sql:465
DROP TABLE ret_nn;
--#
-- source: sqljson.sql:2
SELECT JSON();
--#
-- source: sqljson.sql:3
SELECT JSON(NULL);
--#
-- source: sqljson.sql:4
SELECT JSON('{ "a" : 1 } ');
--#
-- source: sqljson.sql:5
SELECT JSON('{ "a" : 1 } ' FORMAT JSON);
--#
-- source: sqljson.sql:6
SELECT JSON('{ "a" : 1 } ' FORMAT JSON ENCODING UTF8);
--#
-- source: sqljson.sql:7
SELECT JSON('{ "a" : 1 } '::bytea FORMAT JSON ENCODING UTF8);
--#
-- source: sqljson.sql:8
SELECT pg_typeof(JSON('{ "a" : 1 } '));
--#
-- source: sqljson.sql:10
SELECT JSON('   1   '::json);
--#
-- source: sqljson.sql:11
SELECT JSON('   1   '::jsonb);
--#
-- source: sqljson.sql:12
SELECT JSON('   1   '::json WITH UNIQUE KEYS);
--#
-- source: sqljson.sql:13
SELECT JSON(123);
--#
-- source: sqljson.sql:15
SELECT JSON('{"a": 1, "a": 2}');
--#
-- source: sqljson.sql:16
SELECT JSON('{"a": 1, "a": 2}' WITH UNIQUE KEYS);
--#
-- source: sqljson.sql:17
SELECT JSON('{"a": 1, "a": 2}' WITHOUT UNIQUE KEYS);
--#
-- source: sqljson.sql:19
EXPLAIN (VERBOSE, COSTS OFF) SELECT JSON('123');
--#
-- source: sqljson.sql:20
EXPLAIN (VERBOSE, COSTS OFF) SELECT JSON('123' FORMAT JSON);
--#
-- source: sqljson.sql:21
EXPLAIN (VERBOSE, COSTS OFF) SELECT JSON('123'::bytea FORMAT JSON);
--#
-- source: sqljson.sql:22
EXPLAIN (VERBOSE, COSTS OFF) SELECT JSON('123'::bytea FORMAT JSON ENCODING UTF8);
--#
-- source: sqljson.sql:23
EXPLAIN (VERBOSE, COSTS OFF) SELECT JSON('123' WITH UNIQUE KEYS);
--#
-- source: sqljson.sql:24
EXPLAIN (VERBOSE, COSTS OFF) SELECT JSON('123' WITHOUT UNIQUE KEYS);
--#
-- source: sqljson.sql:27
SELECT pg_typeof(JSON('123'));
--#
-- source: sqljson.sql:30
SELECT JSON_SCALAR();
--#
-- source: sqljson.sql:31
SELECT JSON_SCALAR(NULL);
--#
-- source: sqljson.sql:32
SELECT JSON_SCALAR(NULL::int);
--#
-- source: sqljson.sql:33
SELECT JSON_SCALAR(123);
--#
-- source: sqljson.sql:34
SELECT JSON_SCALAR(123.45);
--#
-- source: sqljson.sql:35
SELECT JSON_SCALAR(123.45::numeric);
--#
-- source: sqljson.sql:36
SELECT JSON_SCALAR(true);
--#
-- source: sqljson.sql:37
SELECT JSON_SCALAR(false);
--#
-- source: sqljson.sql:38
SELECT JSON_SCALAR(' 123.45');
--#
-- source: sqljson.sql:39
SELECT JSON_SCALAR('2020-06-07'::date);
--#
-- source: sqljson.sql:40
SELECT JSON_SCALAR('2020-06-07 01:02:03'::timestamp);
--#
-- source: sqljson.sql:41
SELECT JSON_SCALAR('{}'::json);
--#
-- source: sqljson.sql:42
SELECT JSON_SCALAR('{}'::jsonb);
--#
-- source: sqljson.sql:44
EXPLAIN (VERBOSE, COSTS OFF) SELECT JSON_SCALAR(123);
--#
-- source: sqljson.sql:45
EXPLAIN (VERBOSE, COSTS OFF) SELECT JSON_SCALAR('123');
--#
-- source: sqljson.sql:48
SELECT JSON_SERIALIZE();
--#
-- source: sqljson.sql:49
SELECT JSON_SERIALIZE(NULL);
--#
-- source: sqljson.sql:50
SELECT JSON_SERIALIZE(JSON('{ "a" : 1 } '));
--#
-- source: sqljson.sql:51
SELECT JSON_SERIALIZE('{ "a" : 1 } ');
--#
-- source: sqljson.sql:52
SELECT JSON_SERIALIZE('1');
--#
-- source: sqljson.sql:53
SELECT JSON_SERIALIZE('1' FORMAT JSON);
--#
-- source: sqljson.sql:54
SELECT JSON_SERIALIZE('{ "a" : 1 } ' RETURNING bytea);
--#
-- source: sqljson.sql:55
SELECT JSON_SERIALIZE('{ "a" : 1 } ' RETURNING varchar);
--#
-- source: sqljson.sql:56
SELECT pg_typeof(JSON_SERIALIZE(NULL));
--#
-- source: sqljson.sql:59
SELECT JSON_SERIALIZE('{ "a" : 1 } ' RETURNING jsonb);
--#
-- source: sqljson.sql:62
EXPLAIN (VERBOSE, COSTS OFF) SELECT JSON_SERIALIZE('{}');
--#
-- source: sqljson.sql:63
EXPLAIN (VERBOSE, COSTS OFF) SELECT JSON_SERIALIZE('{}' RETURNING bytea);
--#
-- source: sqljson.sql:66
SELECT JSON_OBJECT();
--#
-- source: sqljson.sql:67
SELECT JSON_OBJECT(RETURNING json);
--#
-- source: sqljson.sql:68
SELECT JSON_OBJECT(RETURNING json FORMAT JSON);
--#
-- source: sqljson.sql:69
SELECT JSON_OBJECT(RETURNING jsonb);
--#
-- source: sqljson.sql:70
SELECT JSON_OBJECT(RETURNING jsonb FORMAT JSON);
--#
-- source: sqljson.sql:71
SELECT JSON_OBJECT(RETURNING text);
--#
-- source: sqljson.sql:72
SELECT JSON_OBJECT(RETURNING text FORMAT JSON);
--#
-- source: sqljson.sql:73
SELECT JSON_OBJECT(RETURNING text FORMAT JSON ENCODING UTF8);
--#
-- source: sqljson.sql:74
SELECT JSON_OBJECT(RETURNING text FORMAT JSON ENCODING INVALID_ENCODING);
--#
-- source: sqljson.sql:75
SELECT JSON_OBJECT(RETURNING bytea);
--#
-- source: sqljson.sql:76
SELECT JSON_OBJECT(RETURNING bytea FORMAT JSON);
--#
-- source: sqljson.sql:77
SELECT JSON_OBJECT(RETURNING bytea FORMAT JSON ENCODING UTF8);
--#
-- source: sqljson.sql:78
SELECT JSON_OBJECT(RETURNING bytea FORMAT JSON ENCODING UTF16);
--#
-- source: sqljson.sql:79
SELECT JSON_OBJECT(RETURNING bytea FORMAT JSON ENCODING UTF32);
--#
-- source: sqljson.sql:81
SELECT JSON_OBJECT('foo': NULL::int FORMAT JSON);
--#
-- source: sqljson.sql:82
SELECT JSON_OBJECT('foo': NULL::int FORMAT JSON ENCODING UTF8);
--#
-- source: sqljson.sql:83
SELECT JSON_OBJECT('foo': NULL::json FORMAT JSON);
--#
-- source: sqljson.sql:84
SELECT JSON_OBJECT('foo': NULL::json FORMAT JSON ENCODING UTF8);
--#
-- source: sqljson.sql:85
SELECT JSON_OBJECT('foo': NULL::jsonb FORMAT JSON);
--#
-- source: sqljson.sql:86
SELECT JSON_OBJECT('foo': NULL::jsonb FORMAT JSON ENCODING UTF8);
--#
-- source: sqljson.sql:88
SELECT JSON_OBJECT(NULL: 1);
--#
-- source: sqljson.sql:89
SELECT JSON_OBJECT('a': 2 + 3);
--#
-- source: sqljson.sql:90
SELECT JSON_OBJECT('a' VALUE 2 + 3);
--#
-- source: sqljson.sql:92
SELECT JSON_OBJECT('a' || 2: 1);
--#
-- source: sqljson.sql:93
SELECT JSON_OBJECT(('a' || 2) VALUE 1);
--#
-- source: sqljson.sql:96
SELECT JSON_OBJECT('a': 2::text);
--#
-- source: sqljson.sql:97
SELECT JSON_OBJECT('a' VALUE 2::text);
--#
-- source: sqljson.sql:99
SELECT JSON_OBJECT(1::text: 2);
--#
-- source: sqljson.sql:100
SELECT JSON_OBJECT((1::text) VALUE 2);
--#
-- source: sqljson.sql:103
SELECT JSON_OBJECT(json '[1]': 123);
--#
-- source: sqljson.sql:104
SELECT JSON_OBJECT(ARRAY[1,2,3]: 'aaa');
--#
-- source: sqljson.sql:106
SELECT JSON_OBJECT(
	'a': '123',
	1.23: 123,
	'c': json '[ 1,true,{ } ]',
	'd': jsonb '{ "x" : 123.45 }'
);
--#
-- source: sqljson.sql:113
SELECT JSON_OBJECT(
	'a': '123',
	1.23: 123,
	'c': json '[ 1,true,{ } ]',
	'd': jsonb '{ "x" : 123.45 }'
	RETURNING jsonb
);
--#
-- source: sqljson.sql:129
SELECT JSON_OBJECT('a': '123', 'b': JSON_OBJECT('a': 111, 'b': 'aaa'));
--#
-- source: sqljson.sql:130
SELECT JSON_OBJECT('a': '123', 'b': JSON_OBJECT('a': 111, 'b': 'aaa' RETURNING jsonb));
--#
-- source: sqljson.sql:132
SELECT JSON_OBJECT('a': JSON_OBJECT('b': 1 RETURNING text));
--#
-- source: sqljson.sql:133
SELECT JSON_OBJECT('a': JSON_OBJECT('b': 1 RETURNING text) FORMAT JSON);
--#
-- source: sqljson.sql:134
SELECT JSON_OBJECT('a': JSON_OBJECT('b': 1 RETURNING bytea));
--#
-- source: sqljson.sql:135
SELECT JSON_OBJECT('a': JSON_OBJECT('b': 1 RETURNING bytea) FORMAT JSON);
--#
-- source: sqljson.sql:137
SELECT JSON_OBJECT('a': '1', 'b': NULL, 'c': 2);
--#
-- source: sqljson.sql:138
SELECT JSON_OBJECT('a': '1', 'b': NULL, 'c': 2 NULL ON NULL);
--#
-- source: sqljson.sql:139
SELECT JSON_OBJECT('a': '1', 'b': NULL, 'c': 2 ABSENT ON NULL);
--#
-- source: sqljson.sql:141
SELECT JSON_OBJECT(1: 1, '2': NULL, '3': 1, repeat('x', 1000): 1, 2: repeat('a', 100) WITH UNIQUE);
--#
-- source: sqljson.sql:143
SELECT JSON_OBJECT(1: 1, '1': NULL WITH UNIQUE);
--#
-- source: sqljson.sql:144
SELECT JSON_OBJECT(1: 1, '1': NULL ABSENT ON NULL WITH UNIQUE);
--#
-- source: sqljson.sql:145
SELECT JSON_OBJECT(1: 1, '1': NULL NULL ON NULL WITH UNIQUE RETURNING jsonb);
--#
-- source: sqljson.sql:146
SELECT JSON_OBJECT(1: 1, '1': NULL ABSENT ON NULL WITH UNIQUE RETURNING jsonb);
--#
-- source: sqljson.sql:148
SELECT JSON_OBJECT(1: 1, '2': NULL, '1': 1 NULL ON NULL WITH UNIQUE);
--#
-- source: sqljson.sql:149
SELECT JSON_OBJECT(1: 1, '2': NULL, '1': 1 ABSENT ON NULL WITH UNIQUE);
--#
-- source: sqljson.sql:150
SELECT JSON_OBJECT(1: 1, '2': NULL, '1': 1 ABSENT ON NULL WITHOUT UNIQUE);
--#
-- source: sqljson.sql:151
SELECT JSON_OBJECT(1: 1, '2': NULL, '1': 1 ABSENT ON NULL WITH UNIQUE RETURNING jsonb);
--#
-- source: sqljson.sql:152
SELECT JSON_OBJECT(1: 1, '2': NULL, '1': 1 ABSENT ON NULL WITHOUT UNIQUE RETURNING jsonb);
--#
-- source: sqljson.sql:153
SELECT JSON_OBJECT(1: 1, '2': NULL, '3': 1, 4: NULL, '5': 'a' ABSENT ON NULL WITH UNIQUE RETURNING jsonb);
--#
-- source: sqljson.sql:156
SELECT CASE 'x' WHEN JSON_OBJECT('a': 'b' RETURNING text) THEN 1 ELSE 0 END;
--#
-- source: sqljson.sql:159
CREATE FUNCTION json_object_inline_test(text) RETURNS text
LANGUAGE sql IMMUTABLE AS $$ SELECT $1 || '!' $$;
--#
-- source: sqljson.sql:161
EXPLAIN (VERBOSE, COSTS OFF)
SELECT json_object_inline_test(JSON_OBJECT('a': 'b' RETURNING text));
--#
-- source: sqljson.sql:163
SELECT json_object_inline_test(JSON_OBJECT('a': 'b' RETURNING text));
--#
-- source: sqljson.sql:164
DROP FUNCTION json_object_inline_test(text);
--#
-- source: sqljson.sql:168
CREATE TYPE mood AS ENUM ('happy', 'sad', 'neutral');
--#
-- source: sqljson.sql:169
CREATE FUNCTION mood_to_json(mood) RETURNS json AS $$
  SELECT to_json($1::text);
$$ LANGUAGE sql IMMUTABLE;
--#
-- source: sqljson.sql:172
CREATE CAST (mood AS json) WITH FUNCTION mood_to_json(mood) AS IMPLICIT;
--#
-- source: sqljson.sql:173
SELECT JSON_OBJECT('happy'::mood: '123'::jsonb);
--#
-- source: sqljson.sql:174
DROP CAST (mood AS json);
--#
-- source: sqljson.sql:175
DROP FUNCTION mood_to_json;
--#
-- source: sqljson.sql:176
DROP TYPE mood;
--#
-- source: sqljson.sql:179
SELECT JSON_ARRAY();
--#
-- source: sqljson.sql:180
SELECT JSON_ARRAY(RETURNING json);
--#
-- source: sqljson.sql:181
SELECT JSON_ARRAY(RETURNING json FORMAT JSON);
--#
-- source: sqljson.sql:182
SELECT JSON_ARRAY(RETURNING jsonb);
--#
-- source: sqljson.sql:183
SELECT JSON_ARRAY(RETURNING jsonb FORMAT JSON);
--#
-- source: sqljson.sql:184
SELECT JSON_ARRAY(RETURNING text);
--#
-- source: sqljson.sql:185
SELECT JSON_ARRAY(RETURNING text FORMAT JSON);
--#
-- source: sqljson.sql:186
SELECT JSON_ARRAY(RETURNING text FORMAT JSON ENCODING UTF8);
--#
-- source: sqljson.sql:187
SELECT JSON_ARRAY(RETURNING text FORMAT JSON ENCODING INVALID_ENCODING);
--#
-- source: sqljson.sql:188
SELECT JSON_ARRAY(RETURNING bytea);
--#
-- source: sqljson.sql:189
SELECT JSON_ARRAY(RETURNING bytea FORMAT JSON);
--#
-- source: sqljson.sql:190
SELECT JSON_ARRAY(RETURNING bytea FORMAT JSON ENCODING UTF8);
--#
-- source: sqljson.sql:191
SELECT JSON_ARRAY(RETURNING bytea FORMAT JSON ENCODING UTF16);
--#
-- source: sqljson.sql:192
SELECT JSON_ARRAY(RETURNING bytea FORMAT JSON ENCODING UTF32);
--#
-- source: sqljson.sql:194
SELECT JSON_ARRAY('aaa', 111, true, array[1,2,3], NULL, json '{"a": [1]}', jsonb '["a",3]');
--#
-- source: sqljson.sql:196
SELECT JSON_ARRAY('a',  NULL, 'b' NULL   ON NULL);
--#
-- source: sqljson.sql:197
SELECT JSON_ARRAY('a',  NULL, 'b' ABSENT ON NULL);
--#
-- source: sqljson.sql:198
SELECT JSON_ARRAY(NULL, NULL, 'b' ABSENT ON NULL);
--#
-- source: sqljson.sql:199
SELECT JSON_ARRAY('a',  NULL, 'b' NULL   ON NULL RETURNING jsonb);
--#
-- source: sqljson.sql:200
SELECT JSON_ARRAY('a',  NULL, 'b' ABSENT ON NULL RETURNING jsonb);
--#
-- source: sqljson.sql:201
SELECT JSON_ARRAY(NULL, NULL, 'b' ABSENT ON NULL RETURNING jsonb);
--#
-- source: sqljson.sql:203
SELECT JSON_ARRAY(JSON_ARRAY('{ "a" : 123 }' RETURNING text));
--#
-- source: sqljson.sql:204
SELECT JSON_ARRAY(JSON_ARRAY('{ "a" : 123 }' FORMAT JSON RETURNING text));
--#
-- source: sqljson.sql:205
SELECT JSON_ARRAY(JSON_ARRAY('{ "a" : 123 }' FORMAT JSON RETURNING text) FORMAT JSON);
--#
-- source: sqljson.sql:208
SELECT JSON_ARRAY(SELECT i FROM (VALUES (1), (2), (NULL), (4)) foo(i));
--#
-- source: sqljson.sql:209
SELECT JSON_ARRAY(SELECT i FROM (VALUES (NULL::int[]), ('{1,2}'), (NULL), (NULL), ('{3,4}'), (NULL)) foo(i));
--#
-- source: sqljson.sql:210
SELECT JSON_ARRAY(SELECT i FROM (VALUES (NULL::int[]), ('{1,2}'), (NULL), (NULL), ('{3,4}'), (NULL)) foo(i) RETURNING jsonb);
--#
-- source: sqljson.sql:213
SELECT JSON_ARRAY(SELECT i FROM (VALUES (3), (1), (NULL), (2)) foo(i) ORDER BY i);
--#
-- source: sqljson.sql:214
SELECT JSON_ARRAY(WITH x AS (SELECT 1) VALUES (TRUE));
--#
-- source: sqljson.sql:217
SELECT JSON_ARRAY(SELECT 1 WHERE FALSE);
--#
-- source: sqljson.sql:218
SELECT JSON_ARRAY(SELECT i FROM (VALUES (1), (2), (NULL), (4)) foo(i) WHERE i > 4);
--#
-- source: sqljson.sql:221
SELECT * FROM (VALUES (1), (2), (NULL), (4)) t1(a)
WHERE JSON_ARRAY(
    SELECT b FROM (VALUES (1), (2), (3)) t2(b) WHERE b = t1.a
    RETURNING jsonb
) = '[]'::jsonb;
--#
-- source: sqljson.sql:229
SELECT JSON_ARRAY(SELECT 1 RETURNING varchar(1));
--#
-- source: sqljson.sql:230
SELECT JSON_ARRAY(SELECT 1 WHERE FALSE RETURNING varchar(1));
--#
-- source: sqljson.sql:232
SELECT JSON_ARRAY(SELECT 1 RETURNING varchar(3));
--#
-- source: sqljson.sql:233
SELECT JSON_ARRAY(SELECT 1 WHERE FALSE RETURNING varchar(2));
--#
-- source: sqljson.sql:236
SELECT JSON_ARRAY(SELECT FROM (VALUES (1)) foo(i));
--#
-- source: sqljson.sql:237
SELECT JSON_ARRAY(SELECT i, i FROM (VALUES (1)) foo(i));
--#
-- source: sqljson.sql:238
SELECT JSON_ARRAY(SELECT * FROM (VALUES (1, 2)) foo(i, j));
--#
-- source: sqljson.sql:241
SELECT	JSON_ARRAYAGG(i) IS NULL,
		JSON_ARRAYAGG(i RETURNING jsonb) IS NULL
FROM generate_series(1, 0) i;
--#
-- source: sqljson.sql:245
SELECT	JSON_ARRAYAGG(i),
		JSON_ARRAYAGG(i RETURNING jsonb)
FROM generate_series(1, 5) i;
--#
-- source: sqljson.sql:249
SELECT JSON_ARRAYAGG(i ORDER BY i DESC)
FROM generate_series(1, 5) i;
--#
-- source: sqljson.sql:252
SELECT JSON_ARRAYAGG(i::text::json)
FROM generate_series(1, 5) i;
--#
-- source: sqljson.sql:255
SELECT JSON_ARRAYAGG(JSON_ARRAY(i, i + 1 RETURNING text) FORMAT JSON)
FROM generate_series(1, 5) i;
--#
-- source: sqljson.sql:258
SELECT	JSON_ARRAYAGG(NULL),
		JSON_ARRAYAGG(NULL RETURNING jsonb)
FROM generate_series(1, 5);
--#
-- source: sqljson.sql:262
SELECT	JSON_ARRAYAGG(NULL NULL ON NULL),
		JSON_ARRAYAGG(NULL NULL ON NULL RETURNING jsonb)
FROM generate_series(1, 5);
--#
-- source: sqljson.sql:267
SELECT
	JSON_ARRAYAGG(bar) as no_options,
	JSON_ARRAYAGG(bar RETURNING jsonb) as returning_jsonb,
	JSON_ARRAYAGG(bar ABSENT ON NULL) as absent_on_null,
	JSON_ARRAYAGG(bar ABSENT ON NULL RETURNING jsonb) as absentonnull_returning_jsonb,
	JSON_ARRAYAGG(bar NULL ON NULL) as null_on_null,
	JSON_ARRAYAGG(bar NULL ON NULL RETURNING jsonb) as nullonnull_returning_jsonb,
	JSON_ARRAYAGG(foo) as row_no_options,
	JSON_ARRAYAGG(foo RETURNING jsonb) as row_returning_jsonb,
	JSON_ARRAYAGG(foo ORDER BY bar) FILTER (WHERE bar > 2) as row_filtered_agg,
	JSON_ARRAYAGG(foo ORDER BY bar RETURNING jsonb) FILTER (WHERE bar > 2) as row_filtered_agg_returning_jsonb
FROM
	(VALUES (NULL), (3), (1), (NULL), (NULL), (5), (2), (4), (NULL)) foo(bar);
--#
-- source: sqljson.sql:282
SELECT
	bar, JSON_ARRAYAGG(bar) FILTER (WHERE bar > 2) OVER (PARTITION BY foo.bar % 2)
FROM
	(VALUES (NULL), (3), (1), (NULL), (NULL), (5), (2), (4), (NULL), (5), (4)) foo(bar);
--#
-- source: sqljson.sql:288
SELECT	JSON_OBJECTAGG('key': 1) IS NULL,
		JSON_OBJECTAGG('key': 1 RETURNING jsonb) IS NULL
WHERE FALSE;
--#
-- source: sqljson.sql:292
SELECT JSON_OBJECTAGG(NULL: 1);
--#
-- source: sqljson.sql:294
SELECT JSON_OBJECTAGG(NULL: 1 RETURNING jsonb);
--#
-- source: sqljson.sql:296
SELECT
	JSON_OBJECTAGG(i: i),


	JSON_OBJECTAGG(i: i RETURNING jsonb)
FROM
	generate_series(1, 5) i;
--#
-- source: sqljson.sql:304
SELECT
	JSON_OBJECTAGG(k: v),
	JSON_OBJECTAGG(k: v NULL ON NULL),
	JSON_OBJECTAGG(k: v ABSENT ON NULL),
	JSON_OBJECTAGG(k: v RETURNING jsonb),
	JSON_OBJECTAGG(k: v NULL ON NULL RETURNING jsonb),
	JSON_OBJECTAGG(k: v ABSENT ON NULL RETURNING jsonb)
FROM
	(VALUES (1, 1), (1, NULL), (2, NULL), (3, 3)) foo(k, v);
--#
-- source: sqljson.sql:314
SELECT JSON_OBJECTAGG(k: v WITH UNIQUE KEYS)
FROM (VALUES (1, 1), (1, NULL), (2, 2)) foo(k, v);
--#
-- source: sqljson.sql:317
SELECT JSON_OBJECTAGG(k: v ABSENT ON NULL WITH UNIQUE KEYS)
FROM (VALUES (1, 1), (1, NULL), (2, 2)) foo(k, v);
--#
-- source: sqljson.sql:320
SELECT JSON_OBJECTAGG(k: v ABSENT ON NULL WITH UNIQUE KEYS)
FROM (VALUES (1, 1), (0, NULL), (3, NULL), (2, 2), (4, NULL)) foo(k, v);
--#
-- source: sqljson.sql:323
SELECT JSON_OBJECTAGG(k: v WITH UNIQUE KEYS RETURNING jsonb)
FROM (VALUES (1, 1), (1, NULL), (2, 2)) foo(k, v);
--#
-- source: sqljson.sql:326
SELECT JSON_OBJECTAGG(k: v ABSENT ON NULL WITH UNIQUE KEYS RETURNING jsonb)
FROM (VALUES (1, 1), (1, NULL), (2, 2)) foo(k, v);
--#
-- source: sqljson.sql:329
SELECT JSON_OBJECTAGG(k: v ABSENT ON NULL WITH UNIQUE KEYS RETURNING jsonb)
FROM (VALUES (1, 1), (0, NULL),(4, null), (5, null),(6, null),(2, 2)) foo(k, v);
--#
-- source: sqljson.sql:332
SELECT JSON_OBJECTAGG(mod(i,100): (i)::text FORMAT JSON WITH UNIQUE)
FROM generate_series(0, 199) i;
--#
-- source: sqljson.sql:336
EXPLAIN (VERBOSE, COSTS OFF)
SELECT JSON_OBJECT('foo' : '1' FORMAT JSON, 'bar' : 'baz' RETURNING json);
--#
-- source: sqljson.sql:339
CREATE VIEW json_object_view AS
SELECT JSON_OBJECT('foo' : '1' FORMAT JSON, 'bar' : 'baz' RETURNING json);
--#
-- source: sqljson.sql:344
DROP VIEW json_object_view;
--#
-- source: sqljson.sql:346
SELECT to_json(a) AS a, JSON_OBJECTAGG(k : v WITH UNIQUE KEYS) OVER (ORDER BY k)
FROM (VALUES (1,1), (2,2)) a(k,v);
--#
-- source: sqljson.sql:349
SELECT to_json(a) AS a, JSON_OBJECTAGG(k : v WITH UNIQUE KEYS) OVER (ORDER BY k)
FROM (VALUES (1,1), (1,2), (2,2)) a(k,v);
--#
-- source: sqljson.sql:352
SELECT to_json(a) AS a, JSON_OBJECTAGG(k : v ABSENT ON NULL WITH UNIQUE KEYS)
   OVER (ORDER BY k)
FROM (VALUES (1,1), (1,null), (2,2)) a(k,v);
--#
-- source: sqljson.sql:356
SELECT to_json(a) AS a, JSON_OBJECTAGG(k : v ABSENT ON NULL)
OVER (ORDER BY k)
FROM (VALUES (1,1), (1,null), (2,2)) a(k,v);
--#
-- source: sqljson.sql:360
SELECT to_json(a) AS a, JSON_OBJECTAGG(k : v ABSENT ON NULL)
OVER (ORDER BY k RANGE BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING)
FROM (VALUES (1,1), (1,null), (2,2)) a(k,v);
--#
-- source: sqljson.sql:365
EXPLAIN (VERBOSE, COSTS OFF)
SELECT JSON_ARRAY('1' FORMAT JSON, 2 RETURNING json);
--#
-- source: sqljson.sql:368
CREATE VIEW json_array_view AS
SELECT JSON_ARRAY('1' FORMAT JSON, 2 RETURNING json);
--#
-- source: sqljson.sql:373
DROP VIEW json_array_view;
--#
-- source: sqljson.sql:376
EXPLAIN (VERBOSE, COSTS OFF)
SELECT JSON_OBJECTAGG(i: ('111' || i)::bytea FORMAT JSON WITH UNIQUE RETURNING text) FILTER (WHERE i > 3)
FROM generate_series(1,5) i;
--#
-- source: sqljson.sql:380
EXPLAIN (VERBOSE, COSTS OFF)
SELECT JSON_OBJECTAGG(i: ('111' || i)::bytea FORMAT JSON WITH UNIQUE RETURNING text) OVER (PARTITION BY i % 2)
FROM generate_series(1,5) i;
--#
-- source: sqljson.sql:384
CREATE VIEW json_objectagg_view AS
SELECT JSON_OBJECTAGG(i: ('111' || i)::bytea FORMAT JSON WITH UNIQUE RETURNING text) FILTER (WHERE i > 3)
FROM generate_series(1,5) i;
--#
-- source: sqljson.sql:390
DROP VIEW json_objectagg_view;
--#
-- source: sqljson.sql:393
EXPLAIN (VERBOSE, COSTS OFF)
SELECT JSON_ARRAYAGG(('111' || i)::bytea FORMAT JSON NULL ON NULL RETURNING text) FILTER (WHERE i > 3)
FROM generate_series(1,5) i;
--#
-- source: sqljson.sql:397
EXPLAIN (VERBOSE, COSTS OFF)
SELECT JSON_ARRAYAGG(('111' || i)::bytea FORMAT JSON NULL ON NULL RETURNING text) OVER (PARTITION BY i % 2)
FROM generate_series(1,5) i;
--#
-- source: sqljson.sql:401
CREATE VIEW json_arrayagg_view AS
SELECT JSON_ARRAYAGG(('111' || i)::bytea FORMAT JSON NULL ON NULL RETURNING text) FILTER (WHERE i > 3)
FROM generate_series(1,5) i;
--#
-- source: sqljson.sql:407
DROP VIEW json_arrayagg_view;
--#
-- source: sqljson.sql:410
EXPLAIN (VERBOSE, COSTS OFF)
SELECT JSON_ARRAY(SELECT i FROM (VALUES (1), (2), (NULL), (4)) foo(i) RETURNING jsonb);
--#
-- source: sqljson.sql:413
CREATE VIEW json_array_subquery_view AS
SELECT JSON_ARRAY(SELECT i FROM (VALUES (1), (2), (NULL), (4)) foo(i) RETURNING jsonb);
--#
-- source: sqljson.sql:418
EXPLAIN (VERBOSE, COSTS OFF)
SELECT JSON_ARRAY(SELECT i FROM (VALUES (1), (2), (NULL), (4)) foo(i) ORDER BY i LIMIT 3 RETURNING jsonb);
--#
-- source: sqljson.sql:421
CREATE OR REPLACE VIEW json_array_subquery_view AS
SELECT JSON_ARRAY(SELECT i FROM (VALUES (1), (2), (NULL), (4)) foo(i) ORDER BY i LIMIT 3 RETURNING jsonb);
--#
-- source: sqljson.sql:426
DROP VIEW json_array_subquery_view;
--#
-- source: sqljson.sql:428
EXPLAIN (VERBOSE, COSTS OFF)
SELECT * FROM (VALUES (1), (2), (NULL), (4)) t1(a)
WHERE JSON_ARRAY(
    SELECT b FROM (VALUES (1), (2), (3)) t2(b) WHERE b = t1.a
    RETURNING jsonb
) = '[]'::jsonb;
--#
-- source: sqljson.sql:435
CREATE VIEW json_array_subquery_view AS
SELECT * FROM (VALUES (1), (2), (NULL), (4)) t1(a)
WHERE JSON_ARRAY(
    SELECT b FROM (VALUES (1), (2), (3)) t2(b) WHERE b = t1.a
    RETURNING jsonb
) = '[]'::jsonb;
--#
-- source: sqljson.sql:447
EXPLAIN (VERBOSE, COSTS OFF)
SELECT JSON_ARRAY(SELECT i FROM (VALUES (1), (2), (NULL), (4)) foo(i) RETURNING text);
--#
-- source: sqljson.sql:450
CREATE VIEW json_array_subquery_view AS
SELECT JSON_ARRAY(SELECT i FROM (VALUES (1), (2), (NULL), (4)) foo(i) RETURNING text);
--#
-- source: sqljson.sql:458
CREATE VIEW json_array_subquery_view AS
SELECT JSON_ARRAY(SELECT '{"a": 1}'::text FORMAT JSON);
--#
-- source: sqljson.sql:466
SELECT NULL IS JSON;
--#
-- source: sqljson.sql:467
SELECT NULL IS NOT JSON;
--#
-- source: sqljson.sql:468
SELECT NULL::json IS JSON;
--#
-- source: sqljson.sql:469
SELECT NULL::jsonb IS JSON;
--#
-- source: sqljson.sql:470
SELECT NULL::text IS JSON;
--#
-- source: sqljson.sql:471
SELECT NULL::bytea IS JSON;
--#
-- source: sqljson.sql:472
SELECT NULL::int IS JSON;
--#
-- source: sqljson.sql:475
CREATE DOMAIN jd1 AS json CHECK ((VALUE ->'a')::text <> '3');
--#
-- source: sqljson.sql:476
CREATE DOMAIN jd2 AS jsonb CHECK ((VALUE ->'a') = '1'::jsonb);
--#
-- source: sqljson.sql:477
CREATE DOMAIN jd3 AS text CHECK (VALUE <> 'a');
--#
-- source: sqljson.sql:478
CREATE DOMAIN jd4 AS bytea CHECK (VALUE <> '\x61');
--#
-- source: sqljson.sql:479
CREATE DOMAIN jd5 AS date CHECK (VALUE <> NULL);
--#
-- source: sqljson.sql:482
SELECT NULL::jd1 IS JSON, NULL::jd2 IS JSON, NULL::jd3 IS JSON, NULL::jd4 IS JSON;
--#
-- source: sqljson.sql:483
SELECT NULL::jd1 IS NOT JSON;
--#
-- source: sqljson.sql:486
SELECT NULL::jd5 IS JSON;
--#
-- source: sqljson.sql:487
SELECT NULL::jd5 IS JSON WITH UNIQUE KEYS;
--#
-- source: sqljson.sql:490
SELECT a::jd2 IS JSON WITH UNIQUE KEYS as col1 FROM (VALUES('{"a": 1, "a": 2}')) s(a);
--#
-- source: sqljson.sql:495
CREATE FUNCTION sqljson_mystr_in(cstring) RETURNS sqljson_mystr
	AS 'textin' LANGUAGE internal IMMUTABLE STRICT;
--#
-- source: sqljson.sql:497
CREATE FUNCTION sqljson_mystr_out(sqljson_mystr) RETURNS cstring
	AS 'textout' LANGUAGE internal IMMUTABLE STRICT;
--#
-- source: sqljson.sql:499
CREATE TYPE sqljson_mystr (
	INPUT = sqljson_mystr_in,
	OUTPUT = sqljson_mystr_out,
	LIKE = text,
	CATEGORY = 'S'
);
--#
-- source: sqljson.sql:505
SELECT '{"a":1}'::sqljson_mystr IS JSON;
--#
-- source: sqljson.sql:506
SELECT JSON('{"a":1}'::sqljson_mystr WITH UNIQUE KEYS);
--#
-- source: sqljson.sql:508
CREATE CAST (sqljson_mystr AS text) WITHOUT FUNCTION AS IMPLICIT;
--#
-- source: sqljson.sql:511
DROP TYPE sqljson_mystr CASCADE;
--#
-- source: sqljson.sql:515
CREATE VIEW domain_isjson AS
WITH cte(a) AS (VALUES('{"a": 1, "a": 2}'))
SELECT	a::jd1 IS JSON WITH UNIQUE KEYS as jd1,
		a::jd3 IS JSON WITH UNIQUE KEYS as jd3,
		a::jd4 IS JSON WITH UNIQUE KEYS as jd4
FROM cte;
--#
-- source: sqljson.sql:522
SELECT * FROM domain_isjson;
--#
-- source: sqljson.sql:524
DROP VIEW domain_isjson;
--#
-- source: sqljson.sql:525
DROP DOMAIN jd5, jd4, jd3, jd2, jd1;
--#
-- source: sqljson.sql:527
SELECT '' IS JSON;
--#
-- source: sqljson.sql:529
SELECT bytea '\x00' IS JSON;
--#
-- source: sqljson.sql:531
CREATE TABLE test_is_json (js text);
--#
-- source: sqljson.sql:533
INSERT INTO test_is_json VALUES
 (NULL),
 (''),
 ('123'),
 ('"aaa "'),
 ('true'),
 ('null'),
 ('[]'),
 ('[1, "2", {}]'),
 ('{}'),
 ('{ "a": 1, "b": null }'),
 ('{ "a": 1, "a": null }'),
 ('{ "a": 1, "b": [{ "a": 1 }, { "a": 2 }] }'),
 ('{ "a": 1, "b": [{ "a": 1, "b": 0, "a": 2 }] }'),
 ('aaa'),
 ('{a:1}'),
 ('["a",]');
--#
-- source: sqljson.sql:551
SELECT
	js,
	js IS JSON "IS JSON",
	js IS NOT JSON "IS NOT JSON",
	js IS JSON VALUE "IS VALUE",
	js IS JSON OBJECT "IS OBJECT",
	js IS JSON ARRAY "IS ARRAY",
	js IS JSON SCALAR "IS SCALAR",
	js IS JSON WITHOUT UNIQUE KEYS "WITHOUT UNIQUE",
	js IS JSON WITH UNIQUE KEYS "WITH UNIQUE"
FROM
	test_is_json;
--#
-- source: sqljson.sql:564
SELECT
	js,
	js IS JSON "IS JSON",
	js IS NOT JSON "IS NOT JSON",
	js IS JSON VALUE "IS VALUE",
	js IS JSON OBJECT "IS OBJECT",
	js IS JSON ARRAY "IS ARRAY",
	js IS JSON SCALAR "IS SCALAR",
	js IS JSON WITHOUT UNIQUE KEYS "WITHOUT UNIQUE",
	js IS JSON WITH UNIQUE KEYS "WITH UNIQUE"
FROM
	(SELECT js::json FROM test_is_json WHERE js IS JSON) foo(js);
--#
-- source: sqljson.sql:577
SELECT
	js0,
	js IS JSON "IS JSON",
	js IS NOT JSON "IS NOT JSON",
	js IS JSON VALUE "IS VALUE",
	js IS JSON OBJECT "IS OBJECT",
	js IS JSON ARRAY "IS ARRAY",
	js IS JSON SCALAR "IS SCALAR",
	js IS JSON WITHOUT UNIQUE KEYS "WITHOUT UNIQUE",
	js IS JSON WITH UNIQUE KEYS "WITH UNIQUE"
FROM
	(SELECT js, js::bytea FROM test_is_json WHERE js IS JSON) foo(js0, js);
--#
-- source: sqljson.sql:590
SELECT
	js,
	js IS JSON "IS JSON",
	js IS NOT JSON "IS NOT JSON",
	js IS JSON VALUE "IS VALUE",
	js IS JSON OBJECT "IS OBJECT",
	js IS JSON ARRAY "IS ARRAY",
	js IS JSON SCALAR "IS SCALAR",
	js IS JSON WITHOUT UNIQUE KEYS "WITHOUT UNIQUE",
	js IS JSON WITH UNIQUE KEYS "WITH UNIQUE"
FROM
	(SELECT js::jsonb FROM test_is_json WHERE js IS JSON) foo(js);
--#
-- source: sqljson.sql:604
EXPLAIN (VERBOSE, COSTS OFF)
SELECT '1' IS JSON AS "any", ('1' || i) IS JSON SCALAR AS "scalar", '[]' IS NOT JSON ARRAY AS "array", '{}' IS JSON OBJECT WITH UNIQUE AS "object" FROM generate_series(1, 3) i;
--#
-- source: sqljson.sql:607
CREATE VIEW is_json_view AS
SELECT '1' IS JSON AS "any", ('1' || i) IS JSON SCALAR AS "scalar", '[]' IS NOT JSON ARRAY AS "array", '{}' IS JSON OBJECT WITH UNIQUE AS "object" FROM generate_series(1, 3) i;
--#
-- source: sqljson.sql:612
DROP VIEW is_json_view;
--#
-- source: sqljson.sql:615
SELECT JSON_SERIALIZE('{ "a" : 1 } ' RETURNING varchar(2));
--#
-- source: sqljson.sql:616
SELECT JSON_OBJECT('a': JSON_OBJECT('b': 1 RETURNING varchar(2)));
--#
-- source: sqljson.sql:617
SELECT JSON_ARRAY(JSON_ARRAY('{ "a" : 123 }' RETURNING varchar(2)));
--#
-- source: sqljson.sql:618
SELECT JSON_ARRAYAGG(('111' || i)::bytea FORMAT JSON NULL ON NULL RETURNING varchar(2)) FROM generate_series(1,1) i;
--#
-- source: sqljson.sql:619
SELECT JSON_OBJECTAGG(i: ('111' || i)::bytea FORMAT JSON WITH UNIQUE RETURNING varchar(2)) FROM generate_series(1, 1) i;
--#
-- source: sqljson.sql:622
CREATE DOMAIN sqljson_char2 AS char(2) CHECK (VALUE NOT IN ('12'));
--#
-- source: sqljson.sql:623
SELECT JSON_SERIALIZE('123' RETURNING sqljson_char2);
--#
-- source: sqljson.sql:624
SELECT JSON_SERIALIZE('12' RETURNING sqljson_char2);
--#
-- source: sqljson.sql:630
CREATE FUNCTION volatile_one() RETURNS int AS $$ BEGIN RETURN 1; END; $$ LANGUAGE plpgsql VOLATILE;
--#
-- source: sqljson.sql:631
CREATE FUNCTION stable_one() RETURNS int AS $$ BEGIN RETURN 1; END; $$ LANGUAGE plpgsql STABLE;
--#
-- source: sqljson.sql:632
EXPLAIN (VERBOSE, COSTS OFF) SELECT JSON_OBJECT('a': JSON_OBJECTAGG('b': volatile_one() RETURNING text) FORMAT JSON);
--#
-- source: sqljson.sql:633
SELECT JSON_OBJECT('a': JSON_OBJECTAGG('b': volatile_one() RETURNING text) FORMAT JSON);
--#
-- source: sqljson.sql:634
EXPLAIN (VERBOSE, COSTS OFF) SELECT JSON_OBJECT('a': JSON_OBJECTAGG('b': stable_one() RETURNING text) FORMAT JSON);
--#
-- source: sqljson.sql:635
SELECT JSON_OBJECT('a': JSON_OBJECTAGG('b': stable_one() RETURNING text) FORMAT JSON);
--#
-- source: sqljson.sql:636
EXPLAIN (VERBOSE, COSTS OFF) SELECT JSON_OBJECT('a': JSON_OBJECTAGG('b': 1 RETURNING text) FORMAT JSON);
--#
-- source: sqljson.sql:637
SELECT JSON_OBJECT('a': JSON_OBJECTAGG('b': 1 RETURNING text) FORMAT JSON);
--#
-- source: sqljson.sql:638
DROP FUNCTION volatile_one, stable_one;
--#
-- source: sqljson.sql:642
EXPLAIN (VERBOSE, COSTS OFF)
SELECT i % 2 AS g,
	JSON_ARRAYAGG(i ORDER BY i RETURNING jsonb) AS ja,
	JSON_ARRAYAGG(i ORDER BY i RETURNING text) AS ja_text,
	JSON_ARRAYAGG(i ORDER BY i NULL ON NULL RETURNING jsonb) AS ja_null,
	JSON_OBJECTAGG(i: i ABSENT ON NULL RETURNING jsonb) AS jo_absent,
	JSON_OBJECTAGG(i: i WITH UNIQUE RETURNING jsonb) AS jo_unique,
	row_number() OVER (ORDER BY i % 2) AS rn
FROM generate_series(1, 3) i
GROUP BY i % 2;
--#
-- source: sqljson.sql:652
SELECT i % 2 AS g,
	JSON_ARRAYAGG(i ORDER BY i RETURNING jsonb) AS ja,
	JSON_ARRAYAGG(i ORDER BY i RETURNING text) AS ja_text,
	JSON_ARRAYAGG(i ORDER BY i NULL ON NULL RETURNING jsonb) AS ja_null,
	JSON_OBJECTAGG(i: i ABSENT ON NULL RETURNING jsonb) AS jo_absent,
	JSON_OBJECTAGG(i: i WITH UNIQUE RETURNING jsonb) AS jo_unique,
	row_number() OVER (ORDER BY i % 2) AS rn
FROM generate_series(1, 3) i
GROUP BY i % 2;
--#
-- source: sqljson.sql:664
EXPLAIN (VERBOSE, COSTS OFF)
SELECT JSON_ARRAYAGG(i NULL ON NULL RETURNING jsonb) OVER (ORDER BY i DESC) AS ja,
	row_number() OVER (ORDER BY i) AS rn
FROM generate_series(1, 3) i;
--#
-- source: sqljson.sql:668
SELECT JSON_ARRAYAGG(i NULL ON NULL RETURNING jsonb) OVER (ORDER BY i DESC) AS ja,
	row_number() OVER (ORDER BY i) AS rn
FROM generate_series(1, 3) i;
--#
-- source: sqljson.sql:674
EXPLAIN (VERBOSE, COSTS OFF)
SELECT i % 2 AS g,
	   JSON_ARRAYAGG(i RETURNING text) || random()::text AS ja
FROM generate_series(1, 3) i
GROUP BY i % 2
ORDER BY count(*);
