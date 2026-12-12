-- PostgreSQL regression full harvest.
-- Statements extracted from the PostgreSQL 16.2
-- regression suite (src/test/regress/sql, tag
-- REL_16_2) by tools/extract_pg_regress.py.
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
-- source: select.sql:224
RESET enable_indexscan;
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
-- source: select.sql:245
create function sillysrf(int) returns setof int as
  'values (1),(10),(2),($1)' language sql immutable;
--#
-- source: select.sql:248
select sillysrf(42);
--#
-- source: select.sql:249
select sillysrf(-1) order by 1;
--#
-- source: select.sql:251
drop function sillysrf(int);
--#
-- source: select.sql:255
select * from (values (2),(null),(1)) v(k) where k = k order by k;
--#
-- source: select.sql:256
select * from (values (2),(null),(1)) v(k) where k = k;
--#
-- source: select.sql:260
create table list_parted_tbl (a int,b int) partition by list (a);
--#
-- source: select.sql:261
create table list_parted_tbl1 partition of list_parted_tbl
  for values in (1) partition by list(b);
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
CREATE TABLE as_select1 AS SELECT * FROM pg_class WHERE relkind = 'r';
--#
-- source: create_table.sql:35
CREATE TABLE IF NOT EXISTS as_select1 AS SELECT * FROM pg_class WHERE relkind = 'r';
--#
-- source: create_table.sql:36
DROP TABLE as_select1;
--#
-- source: create_table.sql:38
PREPARE select1 AS SELECT 1 as a;
--#
-- source: create_table.sql:39
CREATE TABLE as_select1 AS EXECUTE select1;
--#
-- source: create_table.sql:41
SELECT * FROM as_select1;
--#
-- source: create_table.sql:42
CREATE TABLE IF NOT EXISTS as_select1 AS EXECUTE select1;
--#
-- source: create_table.sql:44
DEALLOCATE select1;
--#
-- source: create_table.sql:54
SELECT firstc, lastc FROM extra_wide_table;
--#
-- source: create_table.sql:57
CREATE TABLE withoid() WITH OIDS;
--#
-- source: create_table.sql:58
CREATE TABLE withoid() WITH (oids);
--#
-- source: create_table.sql:59
CREATE TABLE withoid() WITH (oids = true);
--#
-- source: create_table.sql:62
CREATE TEMP TABLE withoutoid() WITHOUT OIDS;
--#
-- source: create_table.sql:62
DROP TABLE withoutoid;
--#
-- source: create_table.sql:63
CREATE TEMP TABLE withoutoid() WITH (oids = false);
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
-- source: create_table.sql:75
CREATE TABLE default_expr_agg (a int DEFAULT (select 1));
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
-- source: create_table.sql:99
CREATE TABLE partitioned (
	a int
) INHERITS (some_table) PARTITION BY LIST (a);
--#
-- source: create_table.sql:104
CREATE TABLE partitioned (
	a1 int,
	a2 int
) PARTITION BY LIST (a1, a2);
--#
-- source: create_table.sql:110
CREATE TABLE partitioned (
	a int,
	EXCLUDE USING gist (a WITH &&)
) PARTITION BY RANGE (a);
--#
-- source: create_table.sql:116
CREATE FUNCTION retset (a int) RETURNS SETOF int AS $$ SELECT 1; $$ LANGUAGE SQL IMMUTABLE;
--#
-- source: create_table.sql:117
CREATE TABLE partitioned (
	a int
) PARTITION BY RANGE (retset(a));
--#
-- source: create_table.sql:120
DROP FUNCTION retset(int);
--#
-- source: create_table.sql:122
CREATE TABLE partitioned (
	a int
) PARTITION BY RANGE ((avg(a)));
--#
-- source: create_table.sql:126
CREATE TABLE partitioned (
	a int,
	b int
) PARTITION BY RANGE ((avg(a) OVER (PARTITION BY b)));
--#
-- source: create_table.sql:131
CREATE TABLE partitioned (
	a int
) PARTITION BY LIST ((a LIKE (SELECT 1)));
--#
-- source: create_table.sql:135
CREATE TABLE partitioned (
	a int
) PARTITION BY RANGE ((42));
--#
-- source: create_table.sql:139
CREATE FUNCTION const_func () RETURNS int AS $$ SELECT 1; $$ LANGUAGE SQL IMMUTABLE;
--#
-- source: create_table.sql:140
CREATE TABLE partitioned (
	a int
) PARTITION BY RANGE (const_func());
--#
-- source: create_table.sql:143
DROP FUNCTION const_func();
--#
-- source: create_table.sql:146
CREATE TABLE partitioned (
    a int
) PARTITION BY MAGIC (a);
--#
-- source: create_table.sql:151
CREATE TABLE partitioned (
	a int
) PARTITION BY RANGE (b);
--#
-- source: create_table.sql:156
CREATE TABLE partitioned (
	a int
) PARTITION BY RANGE (xmin);
--#
-- source: create_table.sql:161
CREATE TABLE partitioned (
	a int,
	b int
) PARTITION BY RANGE (((a, b)));
--#
-- source: create_table.sql:165
CREATE TABLE partitioned (
	a int,
	b int
) PARTITION BY RANGE (a, ('unknown'));
--#
-- source: create_table.sql:171
CREATE FUNCTION immut_func (a int) RETURNS int AS $$ SELECT a + random()::int; $$ LANGUAGE SQL;
--#
-- source: create_table.sql:172
CREATE TABLE partitioned (
	a int
) PARTITION BY RANGE (immut_func(a));
--#
-- source: create_table.sql:175
DROP FUNCTION immut_func(int);
--#
-- source: create_table.sql:178
CREATE TABLE partitioned (
	a point
) PARTITION BY LIST (a);
--#
-- source: create_table.sql:181
CREATE TABLE partitioned (
	a point
) PARTITION BY LIST (a point_ops);
--#
-- source: create_table.sql:184
CREATE TABLE partitioned (
	a point
) PARTITION BY RANGE (a);
--#
-- source: create_table.sql:187
CREATE TABLE partitioned (
	a point
) PARTITION BY RANGE (a point_ops);
--#
-- source: create_table.sql:192
CREATE TABLE partitioned (
	a int,
	CONSTRAINT check_a CHECK (a > 0) NO INHERIT
) PARTITION BY RANGE (a);
--#
-- source: create_table.sql:198
CREATE FUNCTION plusone(a int) RETURNS INT AS $$ SELECT a+1; $$ LANGUAGE SQL;
--#
-- source: create_table.sql:200
CREATE TABLE partitioned (
	a int,
	b int,
	c text,
	d text
) PARTITION BY RANGE (a oid_ops, plusone(b), c collate "default", d collate "C");
--#
-- source: create_table.sql:208
SELECT relkind FROM pg_class WHERE relname = 'partitioned';
--#
-- source: create_table.sql:211
DROP FUNCTION plusone(int);
--#
-- source: create_table.sql:214
CREATE TABLE partitioned2 (
	a int,
	b text
) PARTITION BY RANGE ((a+1), substr(b, 1, 5));
--#
-- source: create_table.sql:218
CREATE TABLE fail () INHERITS (partitioned2);
--#
-- source: create_table.sql:224
INSERT INTO partitioned2 VALUES (1, 'hello');
--#
-- source: create_table.sql:225
CREATE TABLE part2_1 PARTITION OF partitioned2 FOR VALUES FROM (-1, 'aaaaa') TO (100, 'ccccc');
--#
-- source: create_table.sql:228
DROP TABLE partitioned, partitioned2;
--#
-- source: create_table.sql:231
create table partitioned (a int, b int)
  partition by list ((row(a, b)::partitioned));
--#
-- source: create_table.sql:233
create table partitioned1
  partition of partitioned for values in ('(1,2)'::partitioned);
--#
-- source: create_table.sql:235
create table partitioned2
  partition of partitioned for values in ('(2,4)'::partitioned);
--#
-- source: create_table.sql:237
explain (costs off)
select * from partitioned where row(a,b)::partitioned = '(1,2)'::partitioned;
--#
-- source: create_table.sql:239
drop table partitioned;
--#
-- source: create_table.sql:242
create table partitioned (a int, b int)
  partition by list ((partitioned));
--#
-- source: create_table.sql:244
create table partitioned1
  partition of partitioned for values in ('(1,2)');
--#
-- source: create_table.sql:246
create table partitioned2
  partition of partitioned for values in ('(2,4)');
--#
-- source: create_table.sql:248
explain (costs off)
select * from partitioned where partitioned = '(1,2)'::partitioned;
--#
-- source: create_table.sql:254
create domain intdom1 as int;
--#
-- source: create_table.sql:256
create table partitioned (
	a intdom1,
	b text
) partition by range (a);
--#
-- source: create_table.sql:261
alter table partitioned drop column a;
--#
-- source: create_table.sql:263
drop domain intdom1;
--#
-- source: create_table.sql:265
drop domain intdom1 cascade;
--#
-- source: create_table.sql:267
table partitioned;
--#
-- source: create_table.sql:272
create table partitioned (
	a intdom1,
	b text
) partition by range (plusone(a));
--#
-- source: create_table.sql:292
CREATE TABLE list_parted (
	a int
) PARTITION BY LIST (a);
--#
-- source: create_table.sql:295
CREATE TABLE part_p1 PARTITION OF list_parted FOR VALUES IN ('1');
--#
-- source: create_table.sql:296
CREATE TABLE part_p2 PARTITION OF list_parted FOR VALUES IN (2);
--#
-- source: create_table.sql:297
CREATE TABLE part_p3 PARTITION OF list_parted FOR VALUES IN ((2+1));
--#
-- source: create_table.sql:298
CREATE TABLE part_null PARTITION OF list_parted FOR VALUES IN (null);
--#
-- source: create_table.sql:302
CREATE TABLE part_bogus_expr_fail PARTITION OF list_parted FOR VALUES IN (somename);
--#
-- source: create_table.sql:303
CREATE TABLE part_bogus_expr_fail PARTITION OF list_parted FOR VALUES IN (somename.somename);
--#
-- source: create_table.sql:304
CREATE TABLE part_bogus_expr_fail PARTITION OF list_parted FOR VALUES IN (a);
--#
-- source: create_table.sql:305
CREATE TABLE part_bogus_expr_fail PARTITION OF list_parted FOR VALUES IN (sum(a));
--#
-- source: create_table.sql:306
CREATE TABLE part_bogus_expr_fail PARTITION OF list_parted FOR VALUES IN (sum(somename));
--#
-- source: create_table.sql:307
CREATE TABLE part_bogus_expr_fail PARTITION OF list_parted FOR VALUES IN (sum(1));
--#
-- source: create_table.sql:308
CREATE TABLE part_bogus_expr_fail PARTITION OF list_parted FOR VALUES IN ((select 1));
--#
-- source: create_table.sql:309
CREATE TABLE part_bogus_expr_fail PARTITION OF list_parted FOR VALUES IN (generate_series(4, 6));
--#
-- source: create_table.sql:310
CREATE TABLE part_bogus_expr_fail PARTITION OF list_parted FOR VALUES IN ((1+1) collate "POSIX");
--#
-- source: create_table.sql:313
CREATE TABLE fail_part PARTITION OF list_parted FOR VALUES IN ();
--#
-- source: create_table.sql:315
CREATE TABLE fail_part PARTITION OF list_parted FOR VALUES FROM (1) TO (2);
--#
-- source: create_table.sql:317
CREATE TABLE fail_part PARTITION OF list_parted FOR VALUES WITH (MODULUS 10, REMAINDER 1);
--#
-- source: create_table.sql:320
CREATE TABLE part_default PARTITION OF list_parted DEFAULT;
--#
-- source: create_table.sql:321
CREATE TABLE fail_default_part PARTITION OF list_parted DEFAULT;
--#
-- source: create_table.sql:324
CREATE TABLE bools (
	a bool
) PARTITION BY LIST (a);
--#
-- source: create_table.sql:327
CREATE TABLE bools_true PARTITION OF bools FOR VALUES IN (1);
--#
-- source: create_table.sql:328
DROP TABLE bools;
--#
-- source: create_table.sql:331
CREATE TABLE moneyp (
	a money
) PARTITION BY LIST (a);
--#
-- source: create_table.sql:334
CREATE TABLE moneyp_10 PARTITION OF moneyp FOR VALUES IN (10);
--#
-- source: create_table.sql:335
CREATE TABLE moneyp_11 PARTITION OF moneyp FOR VALUES IN ('11');
--#
-- source: create_table.sql:336
CREATE TABLE moneyp_12 PARTITION OF moneyp FOR VALUES IN (to_char(12, '99')::int);
--#
-- source: create_table.sql:337
DROP TABLE moneyp;
--#
-- source: create_table.sql:340
CREATE TABLE bigintp (
	a bigint
) PARTITION BY LIST (a);
--#
-- source: create_table.sql:343
CREATE TABLE bigintp_10 PARTITION OF bigintp FOR VALUES IN (10);
--#
-- source: create_table.sql:345
CREATE TABLE bigintp_10_2 PARTITION OF bigintp FOR VALUES IN ('10');
--#
-- source: create_table.sql:346
DROP TABLE bigintp;
--#
-- source: create_table.sql:348
CREATE TABLE range_parted (
	a date
) PARTITION BY RANGE (a);
--#
-- source: create_table.sql:353
CREATE TABLE part_bogus_expr_fail PARTITION OF range_parted
  FOR VALUES FROM (somename) TO ('2019-01-01');
--#
-- source: create_table.sql:355
CREATE TABLE part_bogus_expr_fail PARTITION OF range_parted
  FOR VALUES FROM (somename.somename) TO ('2019-01-01');
--#
-- source: create_table.sql:357
CREATE TABLE part_bogus_expr_fail PARTITION OF range_parted
  FOR VALUES FROM (a) TO ('2019-01-01');
--#
-- source: create_table.sql:359
CREATE TABLE part_bogus_expr_fail PARTITION OF range_parted
  FOR VALUES FROM (max(a)) TO ('2019-01-01');
--#
-- source: create_table.sql:361
CREATE TABLE part_bogus_expr_fail PARTITION OF range_parted
  FOR VALUES FROM (max(somename)) TO ('2019-01-01');
--#
-- source: create_table.sql:363
CREATE TABLE part_bogus_expr_fail PARTITION OF range_parted
  FOR VALUES FROM (max('2019-02-01'::date)) TO ('2019-01-01');
--#
-- source: create_table.sql:365
CREATE TABLE part_bogus_expr_fail PARTITION OF range_parted
  FOR VALUES FROM ((select 1)) TO ('2019-01-01');
--#
-- source: create_table.sql:367
CREATE TABLE part_bogus_expr_fail PARTITION OF range_parted
  FOR VALUES FROM (generate_series(1, 3)) TO ('2019-01-01');
--#
-- source: create_table.sql:371
CREATE TABLE fail_part PARTITION OF range_parted FOR VALUES IN ('a');
--#
-- source: create_table.sql:373
CREATE TABLE fail_part PARTITION OF range_parted FOR VALUES WITH (MODULUS 10, REMAINDER 1);
--#
-- source: create_table.sql:376
CREATE TABLE fail_part PARTITION OF range_parted FOR VALUES FROM ('a', 1) TO ('z');
--#
-- source: create_table.sql:377
CREATE TABLE fail_part PARTITION OF range_parted FOR VALUES FROM ('a') TO ('z', 1);
--#
-- source: create_table.sql:380
CREATE TABLE fail_part PARTITION OF range_parted FOR VALUES FROM (null) TO (maxvalue);
--#
-- source: create_table.sql:386
CREATE TABLE hash_parted (
	a int
) PARTITION BY HASH (a);
--#
-- source: create_table.sql:389
CREATE TABLE hpart_1 PARTITION OF hash_parted FOR VALUES WITH (MODULUS 10, REMAINDER 0);
--#
-- source: create_table.sql:390
CREATE TABLE hpart_2 PARTITION OF hash_parted FOR VALUES WITH (MODULUS 50, REMAINDER 1);
--#
-- source: create_table.sql:391
CREATE TABLE hpart_3 PARTITION OF hash_parted FOR VALUES WITH (MODULUS 200, REMAINDER 2);
--#
-- source: create_table.sql:392
CREATE TABLE hpart_4 PARTITION OF hash_parted FOR VALUES WITH (MODULUS 10, REMAINDER 3);
--#
-- source: create_table.sql:394
CREATE TABLE fail_part PARTITION OF hash_parted FOR VALUES WITH (MODULUS 25, REMAINDER 3);
--#
-- source: create_table.sql:396
CREATE TABLE fail_part PARTITION OF hash_parted FOR VALUES WITH (MODULUS 150, REMAINDER 3);
--#
-- source: create_table.sql:398
CREATE TABLE fail_part PARTITION OF hash_parted FOR VALUES WITH (MODULUS 100, REMAINDER 3);
--#
-- source: create_table.sql:400
CREATE TABLE fail_part PARTITION OF hash_parted FOR VALUES FROM ('a', 1) TO ('z');
--#
-- source: create_table.sql:402
CREATE TABLE fail_part PARTITION OF hash_parted FOR VALUES IN (1000);
--#
-- source: create_table.sql:405
CREATE TABLE fail_default_part PARTITION OF hash_parted DEFAULT;
--#
-- source: create_table.sql:410
CREATE TABLE unparted (
	a int
);
--#
-- source: create_table.sql:413
CREATE TABLE fail_part PARTITION OF unparted FOR VALUES IN ('a');
--#
-- source: create_table.sql:414
CREATE TABLE fail_part PARTITION OF unparted FOR VALUES WITH (MODULUS 2, REMAINDER 1);
--#
-- source: create_table.sql:415
DROP TABLE unparted;
--#
-- source: create_table.sql:418
CREATE TEMP TABLE temp_parted (
	a int
) PARTITION BY LIST (a);
--#
-- source: create_table.sql:421
CREATE TABLE fail_part PARTITION OF temp_parted FOR VALUES IN ('a');
--#
-- source: create_table.sql:422
DROP TABLE temp_parted;
--#
-- source: create_table.sql:426
CREATE TABLE list_parted2 (
	a varchar
) PARTITION BY LIST (a);
--#
-- source: create_table.sql:429
CREATE TABLE part_null_z PARTITION OF list_parted2 FOR VALUES IN (null, 'z');
--#
-- source: create_table.sql:430
CREATE TABLE part_ab PARTITION OF list_parted2 FOR VALUES IN ('a', 'b');
--#
-- source: create_table.sql:431
CREATE TABLE list_parted2_def PARTITION OF list_parted2 DEFAULT;
--#
-- source: create_table.sql:433
CREATE TABLE fail_part PARTITION OF list_parted2 FOR VALUES IN (null);
--#
-- source: create_table.sql:434
CREATE TABLE fail_part PARTITION OF list_parted2 FOR VALUES IN ('b', 'c');
--#
-- source: create_table.sql:436
INSERT INTO list_parted2 VALUES('X');
--#
-- source: create_table.sql:437
CREATE TABLE fail_part PARTITION OF list_parted2 FOR VALUES IN ('W', 'X', 'Y');
--#
-- source: create_table.sql:439
CREATE TABLE range_parted2 (
	a int
) PARTITION BY RANGE (a);
--#
-- source: create_table.sql:444
CREATE TABLE fail_part PARTITION OF range_parted2 FOR VALUES FROM (1) TO (0);
--#
-- source: create_table.sql:446
CREATE TABLE fail_part PARTITION OF range_parted2 FOR VALUES FROM (1) TO (1);
--#
-- source: create_table.sql:448
CREATE TABLE part0 PARTITION OF range_parted2 FOR VALUES FROM (minvalue) TO (1);
--#
-- source: create_table.sql:449
CREATE TABLE fail_part PARTITION OF range_parted2 FOR VALUES FROM (minvalue) TO (2);
--#
-- source: create_table.sql:450
CREATE TABLE part1 PARTITION OF range_parted2 FOR VALUES FROM (1) TO (10);
--#
-- source: create_table.sql:451
CREATE TABLE fail_part PARTITION OF range_parted2 FOR VALUES FROM (-1) TO (1);
--#
-- source: create_table.sql:452
CREATE TABLE fail_part PARTITION OF range_parted2 FOR VALUES FROM (9) TO (maxvalue);
--#
-- source: create_table.sql:453
CREATE TABLE part2 PARTITION OF range_parted2 FOR VALUES FROM (20) TO (30);
--#
-- source: create_table.sql:454
CREATE TABLE part3 PARTITION OF range_parted2 FOR VALUES FROM (30) TO (40);
--#
-- source: create_table.sql:455
CREATE TABLE fail_part PARTITION OF range_parted2 FOR VALUES FROM (10) TO (30);
--#
-- source: create_table.sql:456
CREATE TABLE fail_part PARTITION OF range_parted2 FOR VALUES FROM (10) TO (50);
--#
-- source: create_table.sql:459
CREATE TABLE range2_default PARTITION OF range_parted2 DEFAULT;
--#
-- source: create_table.sql:462
CREATE TABLE fail_default_part PARTITION OF range_parted2 DEFAULT;
--#
-- source: create_table.sql:465
INSERT INTO range_parted2 VALUES (85);
--#
-- source: create_table.sql:466
CREATE TABLE fail_part PARTITION OF range_parted2 FOR VALUES FROM (80) TO (90);
--#
-- source: create_table.sql:467
CREATE TABLE part4 PARTITION OF range_parted2 FOR VALUES FROM (90) TO (100);
--#
-- source: create_table.sql:470
CREATE TABLE range_parted3 (
	a int,
	b int
) PARTITION BY RANGE (a, (b+1));
--#
-- source: create_table.sql:475
CREATE TABLE part00 PARTITION OF range_parted3 FOR VALUES FROM (0, minvalue) TO (0, maxvalue);
--#
-- source: create_table.sql:476
CREATE TABLE fail_part PARTITION OF range_parted3 FOR VALUES FROM (0, minvalue) TO (0, 1);
--#
-- source: create_table.sql:478
CREATE TABLE part10 PARTITION OF range_parted3 FOR VALUES FROM (1, minvalue) TO (1, 1);
--#
-- source: create_table.sql:479
CREATE TABLE part11 PARTITION OF range_parted3 FOR VALUES FROM (1, 1) TO (1, 10);
--#
-- source: create_table.sql:480
CREATE TABLE part12 PARTITION OF range_parted3 FOR VALUES FROM (1, 10) TO (1, maxvalue);
--#
-- source: create_table.sql:481
CREATE TABLE fail_part PARTITION OF range_parted3 FOR VALUES FROM (1, 10) TO (1, 20);
--#
-- source: create_table.sql:482
CREATE TABLE range3_default PARTITION OF range_parted3 DEFAULT;
--#
-- source: create_table.sql:487
CREATE TABLE fail_part PARTITION OF range_parted3 FOR VALUES FROM (1, minvalue) TO (1, maxvalue);
--#
-- source: create_table.sql:490
CREATE TABLE hash_parted2 (
	a varchar
) PARTITION BY HASH (a);
--#
-- source: create_table.sql:493
CREATE TABLE h2part_1 PARTITION OF hash_parted2 FOR VALUES WITH (MODULUS 4, REMAINDER 2);
--#
-- source: create_table.sql:494
CREATE TABLE h2part_2 PARTITION OF hash_parted2 FOR VALUES WITH (MODULUS 8, REMAINDER 0);
--#
-- source: create_table.sql:495
CREATE TABLE h2part_3 PARTITION OF hash_parted2 FOR VALUES WITH (MODULUS 8, REMAINDER 4);
--#
-- source: create_table.sql:496
CREATE TABLE h2part_4 PARTITION OF hash_parted2 FOR VALUES WITH (MODULUS 8, REMAINDER 5);
--#
-- source: create_table.sql:498
CREATE TABLE fail_part PARTITION OF hash_parted2 FOR VALUES WITH (MODULUS 2, REMAINDER 1);
--#
-- source: create_table.sql:500
CREATE TABLE fail_part PARTITION OF hash_parted2 FOR VALUES WITH (MODULUS 0, REMAINDER 1);
--#
-- source: create_table.sql:502
CREATE TABLE fail_part PARTITION OF hash_parted2 FOR VALUES WITH (MODULUS 8, REMAINDER 8);
--#
-- source: create_table.sql:506
CREATE TABLE parted (
	a text,
	b int NOT NULL DEFAULT 0,
	CONSTRAINT check_a CHECK (length(a) > 0)
) PARTITION BY LIST (a);
--#
-- source: create_table.sql:512
CREATE TABLE part_a PARTITION OF parted FOR VALUES IN ('a');
--#
-- source: create_table.sql:515
SELECT attname, attislocal, attinhcount FROM pg_attribute
  WHERE attrelid = 'part_a'::regclass and attnum > 0
  ORDER BY attnum;
--#
-- source: create_table.sql:522
CREATE TABLE part_b PARTITION OF parted (
	b NOT NULL,
	b DEFAULT 1,
	b CHECK (b >= 0),
	CONSTRAINT check_a CHECK (length(a) > 0)
) FOR VALUES IN ('b');
--#
-- source: create_table.sql:529
CREATE TABLE part_b PARTITION OF parted (
	b NOT NULL DEFAULT 1,
	CONSTRAINT check_a CHECK (length(a) > 0),
	CONSTRAINT check_b CHECK (b >= 0)
) FOR VALUES IN ('b');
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
-- source: create_table.sql:552
CREATE TABLE fail_part_col_not_found PARTITION OF parted FOR VALUES IN ('c') PARTITION BY RANGE (c);
--#
-- source: create_table.sql:553
CREATE TABLE part_c PARTITION OF parted (b WITH OPTIONS NOT NULL DEFAULT 0) FOR VALUES IN ('c') PARTITION BY RANGE ((b));
--#
-- source: create_table.sql:556
CREATE TABLE part_c_1_10 PARTITION OF part_c FOR VALUES FROM (1) TO (10);
--#
-- source: create_table.sql:559
create table parted_notnull_inh_test (a int default 1, b int not null default 0) partition by list (a);
--#
-- source: create_table.sql:560
create table parted_notnull_inh_test1 partition of parted_notnull_inh_test (a not null, b default 1) for values in (1);
--#
-- source: create_table.sql:561
insert into parted_notnull_inh_test (b) values (null);
--#
-- source: create_table.sql:564
drop table parted_notnull_inh_test;
--#
-- source: create_table.sql:567
create table parted_boolean_col (a bool, b text) partition by list(a);
--#
-- source: create_table.sql:568
create table parted_boolean_less partition of parted_boolean_col
  for values in ('foo' < 'bar');
--#
-- source: create_table.sql:570
create table parted_boolean_greater partition of parted_boolean_col
  for values in ('foo' > 'bar');
--#
-- source: create_table.sql:572
drop table parted_boolean_col;
--#
-- source: create_table.sql:575
create table parted_collate_must_match (a text collate "C", b text collate "C")
  partition by range (a);
--#
-- source: create_table.sql:578
create table parted_collate_must_match1 partition of parted_collate_must_match
  (a collate "POSIX") for values from ('a') to ('m');
--#
-- source: create_table.sql:581
create table parted_collate_must_match2 partition of parted_collate_must_match
  (b collate "POSIX") for values from ('m') to ('z');
--#
-- source: create_table.sql:583
drop table parted_collate_must_match;
--#
-- source: create_table.sql:588
create table test_part_coll_posix (a text) partition by range (a collate "POSIX");
--#
-- source: create_table.sql:590
create table test_part_coll partition of test_part_coll_posix for values from ('a' collate "C") to ('g');
--#
-- source: create_table.sql:592
create table test_part_coll2 partition of test_part_coll_posix for values from ('g') to ('m');
--#
-- source: create_table.sql:594
create table test_part_coll_cast partition of test_part_coll_posix for values from (name 'm' collate "C") to ('s');
--#
-- source: create_table.sql:596
create table test_part_coll_cast2 partition of test_part_coll_posix for values from (name 's') to ('z');
--#
-- source: create_table.sql:598
drop table test_part_coll_posix;
--#
-- source: create_table.sql:617
CREATE TABLE range_parted4 (a int, b int, c int) PARTITION BY RANGE (abs(a), abs(b), c);
--#
-- source: create_table.sql:618
CREATE TABLE unbounded_range_part PARTITION OF range_parted4 FOR VALUES FROM (MINVALUE, MINVALUE, MINVALUE) TO (MAXVALUE, MAXVALUE, MAXVALUE);
--#
-- source: create_table.sql:620
DROP TABLE unbounded_range_part;
--#
-- source: create_table.sql:621
CREATE TABLE range_parted4_1 PARTITION OF range_parted4 FOR VALUES FROM (MINVALUE, MINVALUE, MINVALUE) TO (1, MAXVALUE, MAXVALUE);
--#
-- source: create_table.sql:623
CREATE TABLE range_parted4_2 PARTITION OF range_parted4 FOR VALUES FROM (3, 4, 5) TO (6, 7, MAXVALUE);
--#
-- source: create_table.sql:625
CREATE TABLE range_parted4_3 PARTITION OF range_parted4 FOR VALUES FROM (6, 8, MINVALUE) TO (9, MAXVALUE, MAXVALUE);
--#
-- source: create_table.sql:627
DROP TABLE range_parted4;
--#
-- source: create_table.sql:630
CREATE FUNCTION my_int4_sort(int4,int4) RETURNS int LANGUAGE sql
  AS $$ SELECT CASE WHEN $1 = $2 THEN 0 WHEN $1 > $2 THEN 1 ELSE -1 END; $$;
--#
-- source: create_table.sql:632
CREATE OPERATOR CLASS test_int4_ops FOR TYPE int4 USING btree AS
  OPERATOR 1 < (int4,int4), OPERATOR 2 <= (int4,int4),
  OPERATOR 3 = (int4,int4), OPERATOR 4 >= (int4,int4),
  OPERATOR 5 > (int4,int4), FUNCTION 1 my_int4_sort(int4,int4);
--#
-- source: create_table.sql:636
CREATE TABLE partkey_t (a int4) PARTITION BY RANGE (a test_int4_ops);
--#
-- source: create_table.sql:637
CREATE TABLE partkey_t_1 PARTITION OF partkey_t FOR VALUES FROM (0) TO (1000);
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
-- source: create_table.sql:644
DROP OPERATOR CLASS test_int4_ops USING btree;
--#
-- source: create_table.sql:645
DROP FUNCTION my_int4_sort(int4,int4);
--#
-- source: create_table.sql:648
CREATE TABLE parted_col_comment (a int, b text) PARTITION BY LIST (a);
--#
-- source: create_table.sql:649
COMMENT ON TABLE parted_col_comment IS 'Am partitioned table';
--#
-- source: create_table.sql:650
COMMENT ON COLUMN parted_col_comment.a IS 'Partition key';
--#
-- source: create_table.sql:651
SELECT obj_description('parted_col_comment'::regclass);
--#
-- source: create_table.sql:653
DROP TABLE parted_col_comment;
--#
-- source: create_table.sql:656
CREATE TABLE parted_col_comment (a int, b text) PARTITION BY LIST (a) WITH (fillfactor=100);
--#
-- source: create_table.sql:659
CREATE TABLE arrlp (a int[]) PARTITION BY LIST (a);
--#
-- source: create_table.sql:660
CREATE TABLE arrlp12 PARTITION OF arrlp FOR VALUES IN ('{1}', '{2}');
--#
-- source: create_table.sql:662
DROP TABLE arrlp;
--#
-- source: create_table.sql:665
create table boolspart (a bool) partition by list (a);
--#
-- source: create_table.sql:666
create table boolspart_t partition of boolspart for values in (true);
--#
-- source: create_table.sql:667
create table boolspart_f partition of boolspart for values in (false);
--#
-- source: create_table.sql:669
drop table boolspart;
--#
-- source: create_table.sql:672
create table perm_parted (a int) partition by list (a);
--#
-- source: create_table.sql:673
create temporary table temp_parted (a int) partition by list (a);
--#
-- source: create_table.sql:674
create table perm_part partition of temp_parted default;
--#
-- source: create_table.sql:675
create temp table temp_part partition of perm_parted default;
--#
-- source: create_table.sql:676
create temp table temp_part partition of temp_parted default;
--#
-- source: create_table.sql:677
drop table perm_parted cascade;
--#
-- source: create_table.sql:678
drop table temp_parted cascade;
--#
-- source: create_table.sql:681
create table tab_part_create (a int) partition by list (a);
--#
-- source: create_table.sql:682
create or replace function func_part_create() returns trigger
  language plpgsql as $$
  begin
    execute 'create table tab_part_create_1 partition of tab_part_create for values in (1)';
    return null;
  end $$;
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
-- source: create_table.sql:692
drop function func_part_create();
--#
-- source: create_table.sql:695
create table volatile_partbound_test (partkey timestamp) partition by range (partkey);
--#
-- source: create_table.sql:696
create table volatile_partbound_test1 partition of volatile_partbound_test for values from (minvalue) to (current_timestamp);
--#
-- source: create_table.sql:697
create table volatile_partbound_test2 partition of volatile_partbound_test for values from (current_timestamp) to (maxvalue);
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
-- source: create_table.sql:705
create table defcheck (a int, b int) partition by list (b);
--#
-- source: create_table.sql:706
create table defcheck_def (a int, c int, b int);
--#
-- source: create_table.sql:707
alter table defcheck_def drop c;
--#
-- source: create_table.sql:708
alter table defcheck attach partition defcheck_def default;
--#
-- source: create_table.sql:709
alter table defcheck_def add check (b <= 0 and b is not null);
--#
-- source: create_table.sql:710
create table defcheck_1 partition of defcheck for values in (1, null);
--#
-- source: create_table.sql:713
insert into defcheck_def values (0, 0);
--#
-- source: create_table.sql:714
create table defcheck_0 partition of defcheck for values in (0);
--#
-- source: create_table.sql:715
drop table defcheck;
--#
-- source: create_table.sql:719
create table part_column_drop (
  useless_1 int,
  id int,
  useless_2 int,
  d int,
  b int,
  useless_3 int
) partition by range (id);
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
-- source: create_table.sql:734
create table part_column_drop_1_10 partition of
  part_column_drop for values from (1) to (10);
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
-- source: insert.sql:78
insert into inserttest (f3.if1, f3.if2) values (1,array['foo']);
--#
-- source: insert.sql:79
insert into inserttest (f3.if1, f3.if2) values (1,'{foo}'), (2,'{bar}');
--#
-- source: insert.sql:80
insert into inserttest (f3.if1, f3.if2) select 3, '{baz,quux}';
--#
-- source: insert.sql:81
insert into inserttest (f3.if1, f3.if2) values (1,default);
--#
-- source: insert.sql:83
insert into inserttest (f3.if2[1], f3.if2[2]) values ('foo', 'bar');
--#
-- source: insert.sql:84
insert into inserttest (f3.if2[1], f3.if2[2]) values ('foo', 'bar'), ('baz', 'quux');
--#
-- source: insert.sql:85
insert into inserttest (f3.if2[1], f3.if2[2]) select 'bear', 'beer';
--#
-- source: insert.sql:87
insert into inserttest (f4[1].if2[1], f4[1].if2[2]) values ('foo', 'bar');
--#
-- source: insert.sql:88
insert into inserttest (f4[1].if2[1], f4[1].if2[2]) values ('foo', 'bar'), ('baz', 'quux');
--#
-- source: insert.sql:89
insert into inserttest (f4[1].if2[1], f4[1].if2[2]) select 'bear', 'beer';
--#
-- source: insert.sql:94
create table inserttest2 (f1 bigint, f2 text);
--#
-- source: insert.sql:95
create rule irule1 as on insert to inserttest2 do also
  insert into inserttest (f3.if2[1], f3.if2[2])
  values (new.f1,new.f2);
--#
-- source: insert.sql:98
create rule irule2 as on insert to inserttest2 do also
  insert into inserttest (f4[1].if1, f4[1].if2[2])
  values (1,'fool'),(new.f1,new.f2);
--#
-- source: insert.sql:101
create rule irule3 as on insert to inserttest2 do also
  insert into inserttest (f4[1].if1, f4[1].if2[2])
  select new.f1, new.f2;
--#
-- source: insert.sql:106
drop table inserttest2;
--#
-- source: insert.sql:108
drop type insert_test_type;
--#
-- source: insert.sql:111
create table range_parted (
	a text,
	b int
) partition by range (a, (b+0));
--#
-- source: insert.sql:117
insert into range_parted values ('a', 11);
--#
-- source: insert.sql:119
create table part1 partition of range_parted for values from ('a', 1) to ('a', 10);
--#
-- source: insert.sql:120
create table part2 partition of range_parted for values from ('a', 10) to ('a', 20);
--#
-- source: insert.sql:121
create table part3 partition of range_parted for values from ('b', 1) to ('b', 10);
--#
-- source: insert.sql:122
create table part4 partition of range_parted for values from ('b', 10) to ('b', 20);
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
-- source: insert.sql:140
create table list_parted (
	a text,
	b int
) partition by list (lower(a));
--#
-- source: insert.sql:144
create table part_aa_bb partition of list_parted FOR VALUES IN ('aa', 'bb');
--#
-- source: insert.sql:145
create table part_cc_dd partition of list_parted FOR VALUES IN ('cc', 'dd');
--#
-- source: insert.sql:146
create table part_null partition of list_parted FOR VALUES IN (null);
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
-- source: insert.sql:157
create table part_ee_ff partition of list_parted for values in ('ee', 'ff') partition by range (b);
--#
-- source: insert.sql:158
create table part_ee_ff1 partition of part_ee_ff for values from (1) to (10);
--#
-- source: insert.sql:159
create table part_ee_ff2 partition of part_ee_ff for values from (10) to (20);
--#
-- source: insert.sql:162
create table part_default partition of list_parted default;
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
-- source: insert.sql:172
create table part_xx_yy partition of list_parted for values in ('xx', 'yy') partition by list (a);
--#
-- source: insert.sql:173
create table part_xx_yy_p1 partition of part_xx_yy for values in ('xx');
--#
-- source: insert.sql:174
create table part_xx_yy_defpart partition of part_xx_yy default;
--#
-- source: insert.sql:175
create table part_default partition of list_parted default partition by range(b);
--#
-- source: insert.sql:176
create table part_default_p1 partition of part_default for values from (20) to (30);
--#
-- source: insert.sql:177
create table part_default_p2 partition of part_default for values from (30) to (40);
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
-- source: insert.sql:211
create table part_def partition of range_parted default;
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
-- source: insert.sql:234
create table part_gg partition of list_parted for values in ('gg') partition by range (b);
--#
-- source: insert.sql:235
create table part_gg1 partition of part_gg for values from (minvalue) to (1);
--#
-- source: insert.sql:236
create table part_gg2 partition of part_gg for values from (1) to (10) partition by range (b);
--#
-- source: insert.sql:237
create table part_gg2_1 partition of part_gg2 for values from (1) to (5);
--#
-- source: insert.sql:238
create table part_gg2_2 partition of part_gg2 for values from (5) to (10);
--#
-- source: insert.sql:240
create table part_ee_ff3 partition of part_ee_ff for values from (20) to (30) partition by range (b);
--#
-- source: insert.sql:241
create table part_ee_ff3_1 partition of part_ee_ff3 for values from (20) to (25);
--#
-- source: insert.sql:242
create table part_ee_ff3_2 partition of part_ee_ff3 for values from (25) to (30);
--#
-- source: insert.sql:244
truncate list_parted;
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
-- source: insert.sql:253
create table hash_parted (
	a int
) partition by hash (a part_test_int4_ops);
--#
-- source: insert.sql:256
create table hpart0 partition of hash_parted for values with (modulus 4, remainder 0);
--#
-- source: insert.sql:257
create table hpart1 partition of hash_parted for values with (modulus 4, remainder 1);
--#
-- source: insert.sql:258
create table hpart2 partition of hash_parted for values with (modulus 4, remainder 2);
--#
-- source: insert.sql:259
create table hpart3 partition of hash_parted for values with (modulus 4, remainder 3);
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
-- source: insert.sql:284
create table list_parted (a int) partition by list (a);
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
-- source: insert.sql:295
create table mlparted (a int, b int) partition by range (a, b);
--#
-- source: insert.sql:296
create table mlparted1 (b int not null, a int not null) partition by range ((b+0));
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
-- source: insert.sql:311
alter table mlparted1 attach partition mlparted11 for values from (2) to (5);
--#
-- source: insert.sql:312
alter table mlparted attach partition mlparted1 for values from (1, 2) to (1, 10);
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
-- source: insert.sql:321
truncate mlparted;
--#
-- source: insert.sql:322
alter table mlparted add constraint check_b check (b = 3);
--#
-- source: insert.sql:325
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
-- source: insert.sql:334
create trigger mlparted11_trig before insert ON mlparted11
  for each row execute procedure mlparted11_trig_fn();
--#
-- source: insert.sql:341
drop trigger mlparted11_trig on mlparted11;
--#
-- source: insert.sql:342
drop function mlparted11_trig_fn();
--#
-- source: insert.sql:347
insert into mlparted1 (a, b) values (2, 3);
--#
-- source: insert.sql:350
create table lparted_nonullpart (a int, b char) partition by list (b);
--#
-- source: insert.sql:351
create table lparted_nonullpart_a partition of lparted_nonullpart for values in ('a');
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
-- source: insert.sql:357
create table mlparted12 partition of mlparted1 for values from (5) to (10);
--#
-- source: insert.sql:358
create table mlparted2 (b int not null, a int not null);
--#
-- source: insert.sql:359
alter table mlparted attach partition mlparted2 for values from (1, 10) to (1, 20);
--#
-- source: insert.sql:360
create table mlparted3 partition of mlparted for values from (1, 20) to (1, 30);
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
-- source: insert.sql:364
alter table mlparted attach partition mlparted4 for values from (1, 30) to (1, 40);
--#
-- source: insert.sql:365
with ins (a, b, c) as
  (insert into mlparted (b, a) select s.a, 1 from generate_series(2, 39) s(a) returning tableoid::regclass, *)
  select a, b, min(c), max(c) from ins group by a, b order by 1;
--#
-- source: insert.sql:369
alter table mlparted add c text;
--#
-- source: insert.sql:370
create table mlparted5 (c text, a int not null, b int not null) partition by list (c);
--#
-- source: insert.sql:371
create table mlparted5a (a int not null, c text, b int not null);
--#
-- source: insert.sql:372
alter table mlparted5 attach partition mlparted5a for values in ('a');
--#
-- source: insert.sql:373
alter table mlparted attach partition mlparted5 for values from (1, 40) to (1, 50);
--#
-- source: insert.sql:374
alter table mlparted add constraint check_b check (a = 1 and b < 45);
--#
-- source: insert.sql:375
insert into mlparted values (1, 45, 'a');
--#
-- source: insert.sql:376
create function mlparted5abrtrig_func() returns trigger as $$ begin new.c = 'b'; return new; end; $$ language plpgsql;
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
-- source: insert.sql:383
create table mlparted_def partition of mlparted default partition by range(a);
--#
-- source: insert.sql:384
create table mlparted_def1 partition of mlparted_def for values from (40) to (50);
--#
-- source: insert.sql:385
create table mlparted_def2 partition of mlparted_def for values from (50) to (60);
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
-- source: insert.sql:394
create table mlparted_defd partition of mlparted_def default;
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
-- source: insert.sql:403
create table mlparted5 partition of mlparted
  for values from (1, 40) to (1, 50) partition by range (c);
--#
-- source: insert.sql:405
create table mlparted5_ab partition of mlparted5
  for values from ('a') to ('c') partition by list (c);
--#
-- source: insert.sql:408
create table mlparted5_cd partition of mlparted5
  for values from ('c') to ('e') partition by list (c);
--#
-- source: insert.sql:410
create table mlparted5_a partition of mlparted5_ab for values in ('a');
--#
-- source: insert.sql:411
create table mlparted5_b (d int, b int, c text, a int);
--#
-- source: insert.sql:412
alter table mlparted5_ab attach partition mlparted5_b for values in ('b');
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
-- source: insert.sql:436
create table key_desc (a int, b int) partition by list ((a+0));
--#
-- source: insert.sql:437
create table key_desc_1 partition of key_desc for values in (1) partition by range (b);
--#
-- source: insert.sql:439
create user regress_insert_other_user;
--#
-- source: insert.sql:440
grant select (a) on key_desc_1 to regress_insert_other_user;
--#
-- source: insert.sql:441
grant insert on key_desc to regress_insert_other_user;
--#
-- source: insert.sql:443
set role regress_insert_other_user;
--#
-- source: insert.sql:445
insert into key_desc values (1, 1);
--#
-- source: insert.sql:447
reset role;
--#
-- source: insert.sql:448
grant select (b) on key_desc_1 to regress_insert_other_user;
--#
-- source: insert.sql:454
insert into key_desc values (2, 1);
--#
-- source: insert.sql:456
revoke all on key_desc from regress_insert_other_user;
--#
-- source: insert.sql:457
revoke all on key_desc_1 from regress_insert_other_user;
--#
-- source: insert.sql:458
drop role regress_insert_other_user;
--#
-- source: insert.sql:459
drop table key_desc, key_desc_1;
--#
-- source: insert.sql:462
create table mcrparted (a int, b int, c int) partition by range (a, abs(b), c);
--#
-- source: insert.sql:463
create table mcrparted0 partition of mcrparted for values from (minvalue, 0, 0) to (1, maxvalue, maxvalue);
--#
-- source: insert.sql:464
create table mcrparted2 partition of mcrparted for values from (10, 6, minvalue) to (10, maxvalue, minvalue);
--#
-- source: insert.sql:465
create table mcrparted4 partition of mcrparted for values from (21, minvalue, 0) to (30, 20, minvalue);
--#
-- source: insert.sql:469
create table mcrparted0 partition of mcrparted for values from (minvalue, minvalue, minvalue) to (1, maxvalue, maxvalue);
--#
-- source: insert.sql:470
create table mcrparted1 partition of mcrparted for values from (2, 1, minvalue) to (10, 5, 10);
--#
-- source: insert.sql:471
create table mcrparted2 partition of mcrparted for values from (10, 6, minvalue) to (10, maxvalue, maxvalue);
--#
-- source: insert.sql:472
create table mcrparted3 partition of mcrparted for values from (11, 1, 1) to (20, 10, 10);
--#
-- source: insert.sql:473
create table mcrparted4 partition of mcrparted for values from (21, minvalue, minvalue) to (30, 20, maxvalue);
--#
-- source: insert.sql:474
create table mcrparted5 partition of mcrparted for values from (30, 21, 20) to (maxvalue, maxvalue, maxvalue);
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
-- source: insert.sql:513
create table brtrigpartcon (a int, b text) partition by list (a);
--#
-- source: insert.sql:514
create table brtrigpartcon1 partition of brtrigpartcon for values in (1);
--#
-- source: insert.sql:515
create or replace function brtrigpartcon1trigf() returns trigger as $$begin new.a := 2; return new; end$$ language plpgsql;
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
-- source: insert.sql:523
create role regress_coldesc_role;
--#
-- source: insert.sql:524
grant insert on inserttest3 to regress_coldesc_role;
--#
-- source: insert.sql:525
grant insert on brtrigpartcon to regress_coldesc_role;
--#
-- source: insert.sql:526
revoke select on brtrigpartcon from regress_coldesc_role;
--#
-- source: insert.sql:527
set role regress_coldesc_role;
--#
-- source: insert.sql:528
with result as (insert into brtrigpartcon values (1, 'hi there') returning 1)
  insert into inserttest3 (f3) select * from result;
--#
-- source: insert.sql:533
revoke all on inserttest3 from regress_coldesc_role;
--#
-- source: insert.sql:534
revoke all on brtrigpartcon from regress_coldesc_role;
--#
-- source: insert.sql:535
drop role regress_coldesc_role;
--#
-- source: insert.sql:536
drop table inserttest3;
--#
-- source: insert.sql:537
drop table brtrigpartcon;
--#
-- source: insert.sql:538
drop function brtrigpartcon1trigf();
--#
-- source: insert.sql:541
create table donothingbrtrig_test (a int, b text) partition by list (a);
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
-- source: insert.sql:545
create or replace function donothingbrtrig_func() returns trigger as $$begin raise notice 'b: %', new.b; return NULL; end$$ language plpgsql;
--#
-- source: insert.sql:546
create trigger donothingbrtrig1 before insert on donothingbrtrig_test1 for each row execute procedure donothingbrtrig_func();
--#
-- source: insert.sql:547
create trigger donothingbrtrig2 before insert on donothingbrtrig_test2 for each row execute procedure donothingbrtrig_func();
--#
-- source: insert.sql:548
alter table donothingbrtrig_test attach partition donothingbrtrig_test1 for values in (1);
--#
-- source: insert.sql:549
alter table donothingbrtrig_test attach partition donothingbrtrig_test2 for values in (2);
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
-- source: insert.sql:559
drop function donothingbrtrig_func();
--#
-- source: insert.sql:562
create table mcrparted (a text, b int) partition by range(a, b);
--#
-- source: insert.sql:563
create table mcrparted1_lt_b partition of mcrparted for values from (minvalue, minvalue) to ('b', minvalue);
--#
-- source: insert.sql:564
create table mcrparted2_b partition of mcrparted for values from ('b', minvalue) to ('c', minvalue);
--#
-- source: insert.sql:565
create table mcrparted3_c_to_common partition of mcrparted for values from ('c', minvalue) to ('common', minvalue);
--#
-- source: insert.sql:566
create table mcrparted4_common_lt_0 partition of mcrparted for values from ('common', minvalue) to ('common', 0);
--#
-- source: insert.sql:567
create table mcrparted5_common_0_to_10 partition of mcrparted for values from ('common', 0) to ('common', 10);
--#
-- source: insert.sql:568
create table mcrparted6_common_ge_10 partition of mcrparted for values from ('common', 10) to ('common', maxvalue);
--#
-- source: insert.sql:569
create table mcrparted7_gt_common_lt_d partition of mcrparted for values from ('common', maxvalue) to ('d', minvalue);
--#
-- source: insert.sql:570
create table mcrparted8_ge_d partition of mcrparted for values from ('d', minvalue) to (maxvalue, maxvalue);
--#
-- source: insert.sql:582
insert into mcrparted values ('aaa', 0), ('b', 0), ('bz', 10), ('c', -10),
    ('comm', -10), ('common', -10), ('common', 0), ('common', 10),
    ('commons', 0), ('d', -10), ('e', 0);
--#
-- source: insert.sql:585
select tableoid::regclass, * from mcrparted order by a, b;
--#
-- source: insert.sql:589
create table returningwrtest (a int) partition by list (a);
--#
-- source: insert.sql:590
create table returningwrtest1 partition of returningwrtest for values in (1);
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
-- source: insert.sql:597
alter table returningwrtest attach partition returningwrtest2 for values in (2);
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
-- source: update.sql:44
UPDATE update_test SET a = v.* FROM (VALUES(100, 20)) AS v(i, j)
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
-- source: update.sql:78
UPDATE update_test SET (a,b) = ROW(v.*) FROM (VALUES(21, 100)) AS v(i, j)
  WHERE update_test.a = v.i;
--#
-- source: update.sql:81
UPDATE update_test SET (a,b) = (v.*) FROM (VALUES(21, 101)) AS v(i, j)
  WHERE update_test.a = v.i;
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
-- source: update.sql:135
CREATE TABLE upsert_test (
    a   INT PRIMARY KEY,
    b   TEXT
) PARTITION BY LIST (a);
--#
-- source: update.sql:140
CREATE TABLE upsert_test_1 PARTITION OF upsert_test FOR VALUES IN (1);
--#
-- source: update.sql:141
CREATE TABLE upsert_test_2 (b TEXT, a INT PRIMARY KEY);
--#
-- source: update.sql:142
ALTER TABLE upsert_test ATTACH PARTITION upsert_test_2 FOR VALUES IN (2);
--#
-- source: update.sql:144
INSERT INTO upsert_test VALUES(1, 'Boo'), (2, 'Zoo');
--#
-- source: update.sql:150
WITH aaa AS (SELECT 1 AS ctea, ' Foo' AS cteb) INSERT INTO upsert_test
  VALUES (1, 'Bar'), (2, 'Baz') ON CONFLICT(a)
  DO UPDATE SET (b, a) = (SELECT upsert_test.b||cteb, upsert_test.a FROM aaa) RETURNING *;
--#
-- source: update.sql:169
CREATE TABLE range_parted (
	a text,
	b bigint,
	c numeric,
	d int,
	e varchar
) PARTITION BY RANGE (a, b);
--#
-- source: update.sql:179
CREATE TABLE part_b_20_b_30 (e varchar, c numeric, a text, b bigint, d int);
--#
-- source: update.sql:180
ALTER TABLE range_parted ATTACH PARTITION part_b_20_b_30 FOR VALUES FROM ('b', 20) TO ('b', 30);
--#
-- source: update.sql:181
CREATE TABLE part_b_10_b_20 (e varchar, c numeric, a text, b bigint, d int) PARTITION BY RANGE (c);
--#
-- source: update.sql:182
CREATE TABLE part_b_1_b_10 PARTITION OF range_parted FOR VALUES FROM ('b', 1) TO ('b', 10);
--#
-- source: update.sql:183
ALTER TABLE range_parted ATTACH PARTITION part_b_10_b_20 FOR VALUES FROM ('b', 10) TO ('b', 20);
--#
-- source: update.sql:184
CREATE TABLE part_a_10_a_20 PARTITION OF range_parted FOR VALUES FROM ('a', 10) TO ('a', 20);
--#
-- source: update.sql:185
CREATE TABLE part_a_1_a_10 PARTITION OF range_parted FOR VALUES FROM ('a', 1) TO ('a', 10);
--#
-- source: update.sql:189
UPDATE part_b_10_b_20 set b = b - 6;
--#
-- source: update.sql:194
CREATE TABLE part_c_100_200 (e varchar, c numeric, a text, b bigint, d int) PARTITION BY range (abs(d));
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
-- source: update.sql:199
CREATE TABLE part_d_1_15 PARTITION OF part_c_100_200 FOR VALUES FROM (1) TO (15);
--#
-- source: update.sql:200
CREATE TABLE part_d_15_20 PARTITION OF part_c_100_200 FOR VALUES FROM (15) TO (20);
--#
-- source: update.sql:202
ALTER TABLE part_b_10_b_20 ATTACH PARTITION part_c_100_200 FOR VALUES FROM (100) TO (200);
--#
-- source: update.sql:204
CREATE TABLE part_c_1_100 (e varchar, d int, c numeric, b bigint, a text);
--#
-- source: update.sql:205
ALTER TABLE part_b_10_b_20 ATTACH PARTITION part_c_1_100 FOR VALUES FROM (1) TO (100);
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
-- source: update.sql:242
CREATE VIEW upview AS SELECT * FROM range_parted WHERE (select c > c1 FROM mintab) WITH CHECK OPTION;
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
-- source: update.sql:266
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
-- source: update.sql:277
CREATE TRIGGER trans_updatetrig
  AFTER UPDATE ON range_parted REFERENCING OLD TABLE AS old_table NEW TABLE AS new_table
  FOR EACH STATEMENT EXECUTE PROCEDURE trans_updatetrigfunc();
--#
-- source: update.sql:281
UPDATE range_parted set c = (case when c = 96 then 110 else c + 1 end ) WHERE a = 'b' and b > 10 and c >= 96;
--#
-- source: update.sql:288
CREATE TRIGGER trans_deletetrig
  AFTER DELETE ON range_parted REFERENCING OLD TABLE AS old_table
  FOR EACH STATEMENT EXECUTE PROCEDURE trans_updatetrigfunc();
--#
-- source: update.sql:291
CREATE TRIGGER trans_inserttrig
  AFTER INSERT ON range_parted REFERENCING NEW TABLE AS new_table
  FOR EACH STATEMENT EXECUTE PROCEDURE trans_updatetrigfunc();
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
-- source: update.sql:307
CREATE FUNCTION func_parted_mod_b() RETURNS trigger AS $$
BEGIN
   NEW.b = NEW.b + 1;
   return NEW;
END $$ language plpgsql;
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
-- source: update.sql:336
DROP FUNCTION func_parted_mod_b();
--#
-- source: update.sql:341
ALTER TABLE range_parted ENABLE ROW LEVEL SECURITY;
--#
-- source: update.sql:342
CREATE USER regress_range_parted_user;
--#
-- source: update.sql:343
GRANT ALL ON range_parted, mintab TO regress_range_parted_user;
--#
-- source: update.sql:344
CREATE POLICY seeall ON range_parted AS PERMISSIVE FOR SELECT USING (true);
--#
-- source: update.sql:345
CREATE POLICY policy_range_parted ON range_parted for UPDATE USING (true) WITH CHECK (c % 2 = 0);
--#
-- source: update.sql:348
SET SESSION AUTHORIZATION regress_range_parted_user;
--#
-- source: update.sql:351
UPDATE range_parted set a = 'b', c = 151 WHERE a = 'a' and c = 200;
--#
-- source: update.sql:353
RESET SESSION AUTHORIZATION;
--#
-- source: update.sql:355
CREATE FUNCTION func_d_1_15() RETURNS trigger AS $$
BEGIN
   NEW.c = NEW.c + 1; -- Make even numbers odd, or vice versa
   return NEW;
END $$ LANGUAGE plpgsql;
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
-- source: update.sql:382
DROP FUNCTION func_d_1_15();
--#
-- source: update.sql:387
CREATE POLICY policy_range_parted_subplan on range_parted
    AS RESTRICTIVE for UPDATE USING (true)
    WITH CHECK ((SELECT range_parted.c <= c1 FROM mintab));
--#
-- source: update.sql:392
UPDATE range_parted set a = 'b', c = 122 WHERE a = 'a' and c = 200;
--#
-- source: update.sql:394
UPDATE range_parted set a = 'b', c = 120 WHERE a = 'a' and c = 200;
--#
-- source: update.sql:400
CREATE POLICY policy_range_parted_wholerow on range_parted AS RESTRICTIVE for UPDATE USING (true)
   WITH CHECK (range_parted = row('b', 10, 112, 1, NULL)::range_parted);
--#
-- source: update.sql:404
UPDATE range_parted set a = 'b', c = 112 WHERE a = 'a' and c = 200;
--#
-- source: update.sql:409
UPDATE range_parted set a = 'b', c = 116 WHERE a = 'a' and c = 200;
--#
-- source: update.sql:413
DROP POLICY policy_range_parted ON range_parted;
--#
-- source: update.sql:414
DROP POLICY policy_range_parted_subplan ON range_parted;
--#
-- source: update.sql:415
DROP POLICY policy_range_parted_wholerow ON range_parted;
--#
-- source: update.sql:416
REVOKE ALL ON range_parted, mintab FROM regress_range_parted_user;
--#
-- source: update.sql:417
DROP USER regress_range_parted_user;
--#
-- source: update.sql:418
DROP TABLE mintab;
--#
-- source: update.sql:426
CREATE FUNCTION trigfunc() returns trigger language plpgsql as
$$
  begin
    raise notice 'trigger = % fired on table % during %',
                 TG_NAME, TG_TABLE_NAME, TG_OP;
    return null;
  end;
$$;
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
-- source: update.sql:512
CREATE TABLE list_parted (
	a text,
	b int
) PARTITION BY list (a);
--#
-- source: update.sql:516
CREATE TABLE list_part1  PARTITION OF list_parted for VALUES in ('a', 'b');
--#
-- source: update.sql:517
CREATE TABLE list_default PARTITION OF list_parted default;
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
-- source: update.sql:531
create table utrtest (a int, b text) partition by list (a);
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
-- source: update.sql:535
alter table utrtest attach partition utr1 for values in (1);
--#
-- source: update.sql:536
alter table utrtest attach partition utr2 for values in (2);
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
-- source: update.sql:566
CREATE TABLE list_parted (a numeric, b int, c int8) PARTITION BY list (a);
--#
-- source: update.sql:567
CREATE TABLE sub_parted PARTITION OF list_parted for VALUES in (1) PARTITION BY list (b);
--#
-- source: update.sql:569
CREATE TABLE sub_part1(b int, c int8, a numeric);
--#
-- source: update.sql:570
ALTER TABLE sub_parted ATTACH PARTITION sub_part1 for VALUES in (1);
--#
-- source: update.sql:571
CREATE TABLE sub_part2(b int, c int8, a numeric);
--#
-- source: update.sql:572
ALTER TABLE sub_parted ATTACH PARTITION sub_part2 for VALUES in (2);
--#
-- source: update.sql:574
CREATE TABLE list_part1(a numeric, b int, c int8);
--#
-- source: update.sql:575
ALTER TABLE list_parted ATTACH PARTITION list_part1 for VALUES in (2,3);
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
-- source: update.sql:594
CREATE FUNCTION func_parted_mod_b() returns trigger as $$
BEGIN
   NEW.b = 2; -- This is changing partition key column.
   return NEW;
END $$ LANGUAGE plpgsql;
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
-- source: update.sql:613
CREATE OR REPLACE FUNCTION func_parted_mod_b() returns trigger as $$
BEGIN
   raise notice 'Trigger: Got OLD row %, but returning NULL', OLD;
   return NULL;
END $$ LANGUAGE plpgsql;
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
-- source: update.sql:642
create or replace function dummy_hashint4(a int4, seed int8) returns int8 as
$$ begin return (a + seed); end; $$ language 'plpgsql' immutable;
--#
-- source: update.sql:644
create operator class custom_opclass for type int4 using hash as
operator 1 = , function 2 dummy_hashint4(int4, int8);
--#
-- source: update.sql:647
create table hash_parted (
	a int,
	b int
) partition by hash (a custom_opclass, b custom_opclass);
--#
-- source: update.sql:651
create table hpart1 partition of hash_parted for values with (modulus 2, remainder 1);
--#
-- source: update.sql:653
create table hpart3 partition of hash_parted for values with (modulus 8, remainder 0);
--#
-- source: update.sql:654
create table hpart4 partition of hash_parted for values with (modulus 8, remainder 4);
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
-- source: update.sql:668
drop operator class custom_opclass using hash;
--#
-- source: update.sql:669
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
    VALUES (1::money)
UNION
    SELECT n+1::money FROM t WHERE n < 100::money
)
SELECT sum(n) FROM t;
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
-- source: with.sql:327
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
-- source: with.sql:361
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
-- source: with.sql:371
with recursive search_graph(f, t, label) as (
	select * from graph0 g
	union all
	select g.*
	from graph0 g, search_graph sg
	where g.f = sg.t
) search depth first by f, t set seq
select * from search_graph order by seq;
--#
-- source: with.sql:380
with recursive search_graph(f, t, label) as (
	select * from graph0 g
	union distinct
	select g.*
	from graph0 g, search_graph sg
	where g.f = sg.t
) search depth first by f, t set seq
select * from search_graph order by seq;
--#
-- source: with.sql:389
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
-- source: with.sql:399
with recursive search_graph(f, t, label) as (
	select * from graph0 g
	union all
	select g.*
	from graph0 g, search_graph sg
	where g.f = sg.t
) search breadth first by f, t set seq
select * from search_graph order by seq;
--#
-- source: with.sql:408
with recursive search_graph(f, t, label) as (
	select * from graph0 g
	union distinct
	select g.*
	from graph0 g, search_graph sg
	where g.f = sg.t
) search breadth first by f, t set seq
select * from search_graph order by seq;
--#
-- source: with.sql:418
explain (verbose, costs off)
with recursive test as (
  select 1 as x
  union all
  select x + 1
  from test
) search depth first by x set y
select * from test limit 5;
--#
-- source: with.sql:427
with recursive test as (
  select 1 as x
  union all
  select x + 1
  from test
) search depth first by x set y
select * from test limit 5;
--#
-- source: with.sql:435
explain (verbose, costs off)
with recursive test as (
  select 1 as x
  union all
  select x + 1
  from test
) search breadth first by x set y
select * from test limit 5;
--#
-- source: with.sql:444
with recursive test as (
  select 1 as x
  union all
  select x + 1
  from test
) search breadth first by x set y
select * from test limit 5;
--#
-- source: with.sql:453
with recursive search_graph(f, t, label) as (
	select * from graph0 g
	union all
	select g.*
	from graph0 g, search_graph sg
	where g.f = sg.t
) search depth first by foo, tar set seq
select * from search_graph;
--#
-- source: with.sql:462
with recursive search_graph(f, t, label) as (
	select * from graph0 g
	union all
	select g.*
	from graph0 g, search_graph sg
	where g.f = sg.t
) search depth first by f, t set label
select * from search_graph;
--#
-- source: with.sql:471
with recursive search_graph(f, t, label) as (
	select * from graph0 g
	union all
	select g.*
	from graph0 g, search_graph sg
	where g.f = sg.t
) search depth first by f, t, f set seq
select * from search_graph;
--#
-- source: with.sql:480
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
-- source: with.sql:491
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
-- source: with.sql:504
with recursive x(col) as (
	select 1
	union
	(with x as (select * from x)
	 select * from x)
) search depth first by col set seq
select * from x;
--#
-- source: with.sql:513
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
-- source: with.sql:571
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
-- source: with.sql:581
with recursive search_graph(f, t, label) as (
	select * from graph g
	union all
	select g.*
	from graph g, search_graph sg
	where g.f = sg.t
) cycle f, t set is_cycle using path
select * from search_graph;
--#
-- source: with.sql:590
with recursive search_graph(f, t, label) as (
	select * from graph g
	union distinct
	select g.*
	from graph g, search_graph sg
	where g.f = sg.t
) cycle f, t set is_cycle to 'Y' default 'N' using path
select * from search_graph;
--#
-- source: with.sql:599
explain (verbose, costs off)
with recursive test as (
  select 0 as x
  union all
  select (x + 1) % 10
  from test
) cycle x set is_cycle using path
select * from test;
--#
-- source: with.sql:608
with recursive test as (
  select 0 as x
  union all
  select (x + 1) % 10
  from test
) cycle x set is_cycle using path
select * from test;
--#
-- source: with.sql:616
with recursive test as (
  select 0 as x
  union all
  select (x + 1) % 10
  from test
    where not is_cycle  
) cycle x set is_cycle using path
select * from test;
--#
-- source: with.sql:626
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
-- source: with.sql:645
with recursive a as (
	select 1 as b
	union all
	select * from a
) cycle b set c using p
select * from a;
--#
-- source: with.sql:653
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
-- source: with.sql:663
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
-- source: with.sql:674
with recursive search_graph(f, t, label) as (
	select * from graph g
	union all
	select g.*
	from graph g, search_graph sg
	where g.f = sg.t
) cycle foo, tar set is_cycle using path
select * from search_graph;
--#
-- source: with.sql:683
with recursive search_graph(f, t, label) as (
	select * from graph g
	union all
	select g.*
	from graph g, search_graph sg
	where g.f = sg.t
) cycle f, t set is_cycle to true default 55 using path
select * from search_graph;
--#
-- source: with.sql:692
with recursive search_graph(f, t, label) as (
	select * from graph g
	union all
	select g.*
	from graph g, search_graph sg
	where g.f = sg.t
) cycle f, t set is_cycle to point '(1,1)' default point '(0,0)' using path
select * from search_graph;
--#
-- source: with.sql:701
with recursive search_graph(f, t, label) as (
	select * from graph g
	union all
	select g.*
	from graph g, search_graph sg
	where g.f = sg.t
) cycle f, t set label to true default false using path
select * from search_graph;
--#
-- source: with.sql:710
with recursive search_graph(f, t, label) as (
	select * from graph g
	union all
	select g.*
	from graph g, search_graph sg
	where g.f = sg.t
) cycle f, t set is_cycle to true default false using label
select * from search_graph;
--#
-- source: with.sql:719
with recursive search_graph(f, t, label) as (
	select * from graph g
	union all
	select g.*
	from graph g, search_graph sg
	where g.f = sg.t
) cycle f, t set foo to true default false using foo
select * from search_graph;
--#
-- source: with.sql:728
with recursive search_graph(f, t, label) as (
	select * from graph g
	union all
	select g.*
	from graph g, search_graph sg
	where g.f = sg.t
) cycle f, t, f set is_cycle to true default false using path
select * from search_graph;
--#
-- source: with.sql:737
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
-- source: with.sql:747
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
-- source: with.sql:758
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
-- source: with.sql:768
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
-- source: with.sql:935
WITH RECURSIVE x(n) AS (SELECT 1 UNION ALL SELECT n+1 FROM x FOR UPDATE)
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
-- source: with.sql:1000
CREATE RULE r2 AS ON UPDATE TO x DO INSTEAD
    WITH t AS (SELECT OLD.*) UPDATE y SET a = t.n FROM t;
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
-- source: with.sql:1198
CREATE RULE y_rule AS ON DELETE TO y DO INSTEAD
  INSERT INTO y VALUES(42) RETURNING *;
--#
-- source: with.sql:1201
WITH t AS (
	DELETE FROM y RETURNING *
)
SELECT * FROM t;
--#
-- source: with.sql:1208
DROP RULE y_rule ON y;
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
-- source: with.sql:1223
CREATE RULE bug6051_ins AS ON INSERT TO bug6051 DO INSTEAD
 INSERT INTO bug6051_2
 VALUES(NEW.i);
--#
-- source: with.sql:1231
SELECT * FROM bug6051_2;
--#
-- source: with.sql:1235
CREATE OR REPLACE RULE bug6051_ins AS ON INSERT TO bug6051 DO INSTEAD
 INSERT INTO bug6051_2
 SELECT NEW.i;
--#
-- source: with.sql:1243
CREATE TEMP TABLE bug6051_3 AS
  SELECT a FROM generate_series(11,13) AS a;
--#
-- source: with.sql:1246
CREATE RULE bug6051_3_ins AS ON INSERT TO bug6051_3 DO INSTEAD
  SELECT i FROM bug6051_2;
--#
-- source: with.sql:1249
SET LOCAL debug_parallel_query = on;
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
-- source: with.sql:1324
WITH t AS (
    INSERT INTO withz SELECT i, 'insert'
    FROM generate_series(0, 16) i
    ON CONFLICT (k) DO UPDATE SET v = withz.v || ', now update'
    RETURNING *
)
SELECT * FROM t JOIN y ON t.k = y.a ORDER BY a, k;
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
-- source: with.sql:1388
WITH cte_basic AS MATERIALIZED (SELECT 1 a, 'cte_basic val' b)
MERGE INTO m USING (select 0 k, 'merge source SubPlan' v offset 0) o ON m.k=o.k
WHEN MATCHED THEN UPDATE SET v = (SELECT b || ' merge update' FROM cte_basic WHERE cte_basic.a = m.k LIMIT 1)
WHEN NOT MATCHED THEN INSERT VALUES(o.k, o.v);
--#
-- source: with.sql:1393
SELECT * FROM m where k = 0;
--#
-- source: with.sql:1396
EXPLAIN (VERBOSE, COSTS OFF)
WITH cte_basic AS MATERIALIZED (SELECT 1 a, 'cte_basic val' b)
MERGE INTO m USING (select 0 k, 'merge source SubPlan' v offset 0) o ON m.k=o.k
WHEN MATCHED THEN UPDATE SET v = (SELECT b || ' merge update' FROM cte_basic WHERE cte_basic.a = m.k LIMIT 1)
WHEN NOT MATCHED THEN INSERT VALUES(o.k, o.v);
--#
-- source: with.sql:1403
WITH cte_init AS MATERIALIZED (SELECT 1 a, 'cte_init val' b)
MERGE INTO m USING (select 1 k, 'merge source InitPlan' v offset 0) o ON m.k=o.k
WHEN MATCHED THEN UPDATE SET v = (SELECT b || ' merge update' FROM cte_init WHERE a = 1 LIMIT 1)
WHEN NOT MATCHED THEN INSERT VALUES(o.k, o.v);
--#
-- source: with.sql:1408
SELECT * FROM m where k = 1;
--#
-- source: with.sql:1411
EXPLAIN (VERBOSE, COSTS OFF)
WITH cte_init AS MATERIALIZED (SELECT 1 a, 'cte_init val' b)
MERGE INTO m USING (select 1 k, 'merge source InitPlan' v offset 0) o ON m.k=o.k
WHEN MATCHED THEN UPDATE SET v = (SELECT b || ' merge update' FROM cte_init WHERE a = 1 LIMIT 1)
WHEN NOT MATCHED THEN INSERT VALUES(o.k, o.v);
--#
-- source: with.sql:1418
WITH merge_source_cte AS MATERIALIZED (SELECT 15 a, 'merge_source_cte val' b)
MERGE INTO m USING (select * from merge_source_cte) o ON m.k=o.a
WHEN MATCHED THEN UPDATE SET v = (SELECT b || merge_source_cte.*::text || ' merge update' FROM merge_source_cte WHERE a = 15)
WHEN NOT MATCHED THEN INSERT VALUES(o.a, o.b || (SELECT merge_source_cte.*::text || ' merge insert' FROM merge_source_cte));
--#
-- source: with.sql:1423
SELECT * FROM m where k = 15;
--#
-- source: with.sql:1426
EXPLAIN (VERBOSE, COSTS OFF)
WITH merge_source_cte AS MATERIALIZED (SELECT 15 a, 'merge_source_cte val' b)
MERGE INTO m USING (select * from merge_source_cte) o ON m.k=o.a
WHEN MATCHED THEN UPDATE SET v = (SELECT b || merge_source_cte.*::text || ' merge update' FROM merge_source_cte WHERE a = 15)
WHEN NOT MATCHED THEN INSERT VALUES(o.a, o.b || (SELECT merge_source_cte.*::text || ' merge insert' FROM merge_source_cte));
--#
-- source: with.sql:1432
DROP TABLE m;
--#
-- source: with.sql:1436
TRUNCATE TABLE y;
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
-- source: with.sql:1465
CREATE FUNCTION y_trigger() RETURNS trigger AS $$
begin
  raise notice 'y_trigger: a = %', new.a;
  return new;
end;
$$ LANGUAGE plpgsql;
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
-- source: with.sql:1506
CREATE OR REPLACE FUNCTION y_trigger() RETURNS trigger AS $$
begin
  raise notice 'y_trigger';
  return null;
end;
$$ LANGUAGE plpgsql;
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
-- source: with.sql:1529
DROP FUNCTION y_trigger();
--#
-- source: with.sql:1533
CREATE TEMP TABLE parent ( id int, val text );
--#
-- source: with.sql:1534
CREATE TEMP TABLE child1 ( ) INHERITS ( parent );
--#
-- source: with.sql:1535
CREATE TEMP TABLE child2 ( ) INHERITS ( parent );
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
-- source: with.sql:1589
CREATE RULE y_rule AS ON INSERT TO y WHERE a=0 DO INSTEAD DELETE FROM y;
--#
-- source: with.sql:1590
WITH t AS (
	INSERT INTO y VALUES(0)
)
VALUES(FALSE);
--#
-- source: with.sql:1594
CREATE OR REPLACE RULE y_rule AS ON INSERT TO y DO INSTEAD NOTHING;
--#
-- source: with.sql:1599
CREATE OR REPLACE RULE y_rule AS ON INSERT TO y DO INSTEAD NOTIFY foo;
--#
-- source: with.sql:1604
CREATE OR REPLACE RULE y_rule AS ON INSERT TO y DO ALSO NOTIFY foo;
--#
-- source: with.sql:1609
CREATE OR REPLACE RULE y_rule AS ON INSERT TO y
  DO INSTEAD (NOTIFY foo;
--#
-- source: with.sql:1610
NOTIFY bar);
--#
-- source: with.sql:1618
create table foo (with baz);
--#
-- source: with.sql:1619
create table foo (with ordinality);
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
-- source: partition_join.sql:103
SET max_parallel_workers_per_gather = 0;
--#
-- source: partition_join.sql:106
EXPLAIN (COSTS OFF)
SELECT * FROM prt1 t1 JOIN LATERAL
			  (SELECT * FROM prt1 t2 TABLESAMPLE SYSTEM (t1.a) REPEATABLE(t1.b)) s
			  ON t1.a = s.a;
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
-- source: partition_join.sql:128
RESET max_parallel_workers_per_gather;
--#
-- source: partition_join.sql:131
SET enable_partitionwise_aggregate TO true;
--#
-- source: partition_join.sql:132
SET enable_hashjoin TO false;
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
-- source: partition_join.sql:142
RESET enable_partitionwise_aggregate;
--#
-- source: partition_join.sql:143
RESET enable_hashjoin;
--#
-- source: partition_join.sql:148
CREATE TABLE prt1_e (a int, b int, c int) PARTITION BY RANGE(((a + b)/2));
--#
-- source: partition_join.sql:149
CREATE TABLE prt1_e_p1 PARTITION OF prt1_e FOR VALUES FROM (0) TO (250);
--#
-- source: partition_join.sql:150
CREATE TABLE prt1_e_p2 PARTITION OF prt1_e FOR VALUES FROM (250) TO (500);
--#
-- source: partition_join.sql:151
CREATE TABLE prt1_e_p3 PARTITION OF prt1_e FOR VALUES FROM (500) TO (600);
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
-- source: partition_join.sql:158
CREATE TABLE prt2_e (a int, b int, c int) PARTITION BY RANGE(((b + a)/2));
--#
-- source: partition_join.sql:159
CREATE TABLE prt2_e_p1 PARTITION OF prt2_e FOR VALUES FROM (0) TO (250);
--#
-- source: partition_join.sql:160
CREATE TABLE prt2_e_p2 PARTITION OF prt2_e FOR VALUES FROM (250) TO (500);
--#
-- source: partition_join.sql:161
CREATE TABLE prt2_e_p3 PARTITION OF prt2_e FOR VALUES FROM (500) TO (600);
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
-- source: partition_join.sql:218
SET enable_hashjoin TO off;
--#
-- source: partition_join.sql:219
SET enable_nestloop TO off;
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
-- source: partition_join.sql:242
RESET enable_nestloop;
--#
-- source: partition_join.sql:247
CREATE TABLE prt1_m (a int, b int, c int) PARTITION BY RANGE(a, ((a + b)/2));
--#
-- source: partition_join.sql:248
CREATE TABLE prt1_m_p1 PARTITION OF prt1_m FOR VALUES FROM (0, 0) TO (250, 250);
--#
-- source: partition_join.sql:249
CREATE TABLE prt1_m_p2 PARTITION OF prt1_m FOR VALUES FROM (250, 250) TO (500, 500);
--#
-- source: partition_join.sql:250
CREATE TABLE prt1_m_p3 PARTITION OF prt1_m FOR VALUES FROM (500, 500) TO (600, 600);
--#
-- source: partition_join.sql:251
INSERT INTO prt1_m SELECT i, i, i % 25 FROM generate_series(0, 599, 2) i;
--#
-- source: partition_join.sql:252
ANALYZE prt1_m;
--#
-- source: partition_join.sql:254
CREATE TABLE prt2_m (a int, b int, c int) PARTITION BY RANGE(((b + a)/2), b);
--#
-- source: partition_join.sql:255
CREATE TABLE prt2_m_p1 PARTITION OF prt2_m FOR VALUES FROM (0, 0) TO (250, 250);
--#
-- source: partition_join.sql:256
CREATE TABLE prt2_m_p2 PARTITION OF prt2_m FOR VALUES FROM (250, 250) TO (500, 500);
--#
-- source: partition_join.sql:257
CREATE TABLE prt2_m_p3 PARTITION OF prt2_m FOR VALUES FROM (500, 500) TO (600, 600);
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
-- source: partition_join.sql:268
CREATE TABLE plt1 (a int, b int, c text) PARTITION BY LIST(c);
--#
-- source: partition_join.sql:269
CREATE TABLE plt1_p1 PARTITION OF plt1 FOR VALUES IN ('0000', '0003', '0004', '0010');
--#
-- source: partition_join.sql:270
CREATE TABLE plt1_p2 PARTITION OF plt1 FOR VALUES IN ('0001', '0005', '0002', '0009');
--#
-- source: partition_join.sql:271
CREATE TABLE plt1_p3 PARTITION OF plt1 FOR VALUES IN ('0006', '0007', '0008', '0011');
--#
-- source: partition_join.sql:272
INSERT INTO plt1 SELECT i, i, to_char(i/50, 'FM0000') FROM generate_series(0, 599, 2) i;
--#
-- source: partition_join.sql:273
ANALYZE plt1;
--#
-- source: partition_join.sql:275
CREATE TABLE plt2 (a int, b int, c text) PARTITION BY LIST(c);
--#
-- source: partition_join.sql:276
CREATE TABLE plt2_p1 PARTITION OF plt2 FOR VALUES IN ('0000', '0003', '0004', '0010');
--#
-- source: partition_join.sql:277
CREATE TABLE plt2_p2 PARTITION OF plt2 FOR VALUES IN ('0001', '0005', '0002', '0009');
--#
-- source: partition_join.sql:278
CREATE TABLE plt2_p3 PARTITION OF plt2 FOR VALUES IN ('0006', '0007', '0008', '0011');
--#
-- source: partition_join.sql:279
INSERT INTO plt2 SELECT i, i, to_char(i/50, 'FM0000') FROM generate_series(0, 599, 3) i;
--#
-- source: partition_join.sql:280
ANALYZE plt2;
--#
-- source: partition_join.sql:285
CREATE TABLE plt1_e (a int, b int, c text) PARTITION BY LIST(ltrim(c, 'A'));
--#
-- source: partition_join.sql:286
CREATE TABLE plt1_e_p1 PARTITION OF plt1_e FOR VALUES IN ('0000', '0003', '0004', '0010');
--#
-- source: partition_join.sql:287
CREATE TABLE plt1_e_p2 PARTITION OF plt1_e FOR VALUES IN ('0001', '0005', '0002', '0009');
--#
-- source: partition_join.sql:288
CREATE TABLE plt1_e_p3 PARTITION OF plt1_e FOR VALUES IN ('0006', '0007', '0008', '0011');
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
-- source: partition_join.sql:313
CREATE TABLE pht1 (a int, b int, c text) PARTITION BY HASH(c);
--#
-- source: partition_join.sql:314
CREATE TABLE pht1_p1 PARTITION OF pht1 FOR VALUES WITH (MODULUS 3, REMAINDER 0);
--#
-- source: partition_join.sql:315
CREATE TABLE pht1_p2 PARTITION OF pht1 FOR VALUES WITH (MODULUS 3, REMAINDER 1);
--#
-- source: partition_join.sql:316
CREATE TABLE pht1_p3 PARTITION OF pht1 FOR VALUES WITH (MODULUS 3, REMAINDER 2);
--#
-- source: partition_join.sql:317
INSERT INTO pht1 SELECT i, i, to_char(i/50, 'FM0000') FROM generate_series(0, 599, 2) i;
--#
-- source: partition_join.sql:318
ANALYZE pht1;
--#
-- source: partition_join.sql:320
CREATE TABLE pht2 (a int, b int, c text) PARTITION BY HASH(c);
--#
-- source: partition_join.sql:321
CREATE TABLE pht2_p1 PARTITION OF pht2 FOR VALUES WITH (MODULUS 3, REMAINDER 0);
--#
-- source: partition_join.sql:322
CREATE TABLE pht2_p2 PARTITION OF pht2 FOR VALUES WITH (MODULUS 3, REMAINDER 1);
--#
-- source: partition_join.sql:323
CREATE TABLE pht2_p3 PARTITION OF pht2 FOR VALUES WITH (MODULUS 3, REMAINDER 2);
--#
-- source: partition_join.sql:324
INSERT INTO pht2 SELECT i, i, to_char(i/50, 'FM0000') FROM generate_series(0, 599, 3) i;
--#
-- source: partition_join.sql:325
ANALYZE pht2;
--#
-- source: partition_join.sql:330
CREATE TABLE pht1_e (a int, b int, c text) PARTITION BY HASH(ltrim(c, 'A'));
--#
-- source: partition_join.sql:331
CREATE TABLE pht1_e_p1 PARTITION OF pht1_e FOR VALUES WITH (MODULUS 3, REMAINDER 0);
--#
-- source: partition_join.sql:332
CREATE TABLE pht1_e_p2 PARTITION OF pht1_e FOR VALUES WITH (MODULUS 3, REMAINDER 1);
--#
-- source: partition_join.sql:333
CREATE TABLE pht1_e_p3 PARTITION OF pht1_e FOR VALUES WITH (MODULUS 3, REMAINDER 2);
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
-- source: partition_join.sql:343
ALTER TABLE prt1 DETACH PARTITION prt1_p3;
--#
-- source: partition_join.sql:344
ALTER TABLE prt1 ATTACH PARTITION prt1_p3 DEFAULT;
--#
-- source: partition_join.sql:346
ALTER TABLE prt2 DETACH PARTITION prt2_p3;
--#
-- source: partition_join.sql:347
ALTER TABLE prt2 ATTACH PARTITION prt2_p3 DEFAULT;
--#
-- source: partition_join.sql:354
ALTER TABLE plt1 DETACH PARTITION plt1_p3;
--#
-- source: partition_join.sql:355
ALTER TABLE plt1 ATTACH PARTITION plt1_p3 DEFAULT;
--#
-- source: partition_join.sql:357
ALTER TABLE plt2 DETACH PARTITION plt2_p3;
--#
-- source: partition_join.sql:358
ALTER TABLE plt2 ATTACH PARTITION plt2_p3 DEFAULT;
--#
-- source: partition_join.sql:361
EXPLAIN (COSTS OFF)
SELECT avg(t1.a), avg(t2.b), t1.c, t2.c FROM plt1 t1 RIGHT JOIN plt2 t2 ON t1.c = t2.c WHERE t1.a % 25 = 0 GROUP BY t1.c, t2.c ORDER BY t1.c, t2.c;
--#
-- source: partition_join.sql:366
CREATE TABLE prt1_l (a int, b int, c varchar) PARTITION BY RANGE(a);
--#
-- source: partition_join.sql:367
CREATE TABLE prt1_l_p1 PARTITION OF prt1_l FOR VALUES FROM (0) TO (250);
--#
-- source: partition_join.sql:368
CREATE TABLE prt1_l_p2 PARTITION OF prt1_l FOR VALUES FROM (250) TO (500) PARTITION BY LIST (c);
--#
-- source: partition_join.sql:369
CREATE TABLE prt1_l_p2_p1 PARTITION OF prt1_l_p2 FOR VALUES IN ('0000', '0001');
--#
-- source: partition_join.sql:370
CREATE TABLE prt1_l_p2_p2 PARTITION OF prt1_l_p2 FOR VALUES IN ('0002', '0003');
--#
-- source: partition_join.sql:371
CREATE TABLE prt1_l_p3 PARTITION OF prt1_l FOR VALUES FROM (500) TO (600) PARTITION BY RANGE (b);
--#
-- source: partition_join.sql:372
CREATE TABLE prt1_l_p3_p1 PARTITION OF prt1_l_p3 FOR VALUES FROM (0) TO (13);
--#
-- source: partition_join.sql:373
CREATE TABLE prt1_l_p3_p2 PARTITION OF prt1_l_p3 FOR VALUES FROM (13) TO (25);
--#
-- source: partition_join.sql:374
INSERT INTO prt1_l SELECT i, i % 25, to_char(i % 4, 'FM0000') FROM generate_series(0, 599, 2) i;
--#
-- source: partition_join.sql:375
ANALYZE prt1_l;
--#
-- source: partition_join.sql:377
CREATE TABLE prt2_l (a int, b int, c varchar) PARTITION BY RANGE(b);
--#
-- source: partition_join.sql:378
CREATE TABLE prt2_l_p1 PARTITION OF prt2_l FOR VALUES FROM (0) TO (250);
--#
-- source: partition_join.sql:379
CREATE TABLE prt2_l_p2 PARTITION OF prt2_l FOR VALUES FROM (250) TO (500) PARTITION BY LIST (c);
--#
-- source: partition_join.sql:380
CREATE TABLE prt2_l_p2_p1 PARTITION OF prt2_l_p2 FOR VALUES IN ('0000', '0001');
--#
-- source: partition_join.sql:381
CREATE TABLE prt2_l_p2_p2 PARTITION OF prt2_l_p2 FOR VALUES IN ('0002', '0003');
--#
-- source: partition_join.sql:382
CREATE TABLE prt2_l_p3 PARTITION OF prt2_l FOR VALUES FROM (500) TO (600) PARTITION BY RANGE (a);
--#
-- source: partition_join.sql:383
CREATE TABLE prt2_l_p3_p1 PARTITION OF prt2_l_p3 FOR VALUES FROM (0) TO (13);
--#
-- source: partition_join.sql:384
CREATE TABLE prt2_l_p3_p2 PARTITION OF prt2_l_p3 FOR VALUES FROM (13) TO (25);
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
-- source: partition_join.sql:420
EXPLAIN (COSTS OFF)
SELECT * FROM prt1_l t1 JOIN LATERAL
			  (SELECT * FROM prt1_l t2 TABLESAMPLE SYSTEM (t1.a) REPEATABLE(t1.b)) s
			  ON t1.a = s.a AND t1.b = s.b AND t1.c = s.c;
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
-- source: partition_join.sql:457
CREATE TABLE prt1_n (a int, b int, c varchar) PARTITION BY RANGE(c);
--#
-- source: partition_join.sql:458
CREATE TABLE prt1_n_p1 PARTITION OF prt1_n FOR VALUES FROM ('0000') TO ('0250');
--#
-- source: partition_join.sql:459
CREATE TABLE prt1_n_p2 PARTITION OF prt1_n FOR VALUES FROM ('0250') TO ('0500');
--#
-- source: partition_join.sql:460
INSERT INTO prt1_n SELECT i, i, to_char(i, 'FM0000') FROM generate_series(0, 499, 2) i;
--#
-- source: partition_join.sql:461
ANALYZE prt1_n;
--#
-- source: partition_join.sql:463
CREATE TABLE prt2_n (a int, b int, c text) PARTITION BY LIST(c);
--#
-- source: partition_join.sql:464
CREATE TABLE prt2_n_p1 PARTITION OF prt2_n FOR VALUES IN ('0000', '0003', '0004', '0010', '0006', '0007');
--#
-- source: partition_join.sql:465
CREATE TABLE prt2_n_p2 PARTITION OF prt2_n FOR VALUES IN ('0001', '0005', '0002', '0009', '0008', '0011');
--#
-- source: partition_join.sql:466
INSERT INTO prt2_n SELECT i, i, to_char(i/50, 'FM0000') FROM generate_series(0, 599, 2) i;
--#
-- source: partition_join.sql:467
ANALYZE prt2_n;
--#
-- source: partition_join.sql:469
CREATE TABLE prt3_n (a int, b int, c text) PARTITION BY LIST(c);
--#
-- source: partition_join.sql:470
CREATE TABLE prt3_n_p1 PARTITION OF prt3_n FOR VALUES IN ('0000', '0004', '0006', '0007');
--#
-- source: partition_join.sql:471
CREATE TABLE prt3_n_p2 PARTITION OF prt3_n FOR VALUES IN ('0001', '0002', '0008', '0010');
--#
-- source: partition_join.sql:472
CREATE TABLE prt3_n_p3 PARTITION OF prt3_n FOR VALUES IN ('0003', '0005', '0009', '0011');
--#
-- source: partition_join.sql:474
ANALYZE prt3_n;
--#
-- source: partition_join.sql:476
CREATE TABLE prt4_n (a int, b int, c text) PARTITION BY RANGE(a);
--#
-- source: partition_join.sql:477
CREATE TABLE prt4_n_p1 PARTITION OF prt4_n FOR VALUES FROM (0) TO (300);
--#
-- source: partition_join.sql:478
CREATE TABLE prt4_n_p2 PARTITION OF prt4_n FOR VALUES FROM (300) TO (500);
--#
-- source: partition_join.sql:479
CREATE TABLE prt4_n_p3 PARTITION OF prt4_n FOR VALUES FROM (500) TO (600);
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
-- source: partition_join.sql:527
create temp table prtx1 (a integer, b integer, c integer)
  partition by range (a);
--#
-- source: partition_join.sql:529
create temp table prtx1_1 partition of prtx1 for values from (1) to (11);
--#
-- source: partition_join.sql:530
create temp table prtx1_2 partition of prtx1 for values from (11) to (21);
--#
-- source: partition_join.sql:531
create temp table prtx1_3 partition of prtx1 for values from (21) to (31);
--#
-- source: partition_join.sql:532
create temp table prtx2 (a integer, b integer, c integer)
  partition by range (a);
--#
-- source: partition_join.sql:534
create temp table prtx2_1 partition of prtx2 for values from (1) to (11);
--#
-- source: partition_join.sql:535
create temp table prtx2_2 partition of prtx2 for values from (11) to (21);
--#
-- source: partition_join.sql:536
create temp table prtx2_3 partition of prtx2 for values from (21) to (31);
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
--#
-- source: partition_join.sql:563
select * from prtx1
where not exists (select 1 from prtx2
                  where prtx2.a=prtx1.a and (prtx2.b=prtx1.b+1 or prtx2.c=99))
  and a<20 and c=91;
--#
-- source: partition_join.sql:573
CREATE TABLE prt1_adv (a int, b int, c varchar) PARTITION BY RANGE (a);
--#
-- source: partition_join.sql:574
CREATE TABLE prt1_adv_p1 PARTITION OF prt1_adv FOR VALUES FROM (100) TO (200);
--#
-- source: partition_join.sql:575
CREATE TABLE prt1_adv_p2 PARTITION OF prt1_adv FOR VALUES FROM (200) TO (300);
--#
-- source: partition_join.sql:576
CREATE TABLE prt1_adv_p3 PARTITION OF prt1_adv FOR VALUES FROM (300) TO (400);
--#
-- source: partition_join.sql:577
CREATE INDEX prt1_adv_a_idx ON prt1_adv (a);
--#
-- source: partition_join.sql:578
INSERT INTO prt1_adv SELECT i, i % 25, to_char(i, 'FM0000') FROM generate_series(100, 399) i;
--#
-- source: partition_join.sql:579
ANALYZE prt1_adv;
--#
-- source: partition_join.sql:581
CREATE TABLE prt2_adv (a int, b int, c varchar) PARTITION BY RANGE (b);
--#
-- source: partition_join.sql:582
CREATE TABLE prt2_adv_p1 PARTITION OF prt2_adv FOR VALUES FROM (100) TO (150);
--#
-- source: partition_join.sql:583
CREATE TABLE prt2_adv_p2 PARTITION OF prt2_adv FOR VALUES FROM (200) TO (300);
--#
-- source: partition_join.sql:584
CREATE TABLE prt2_adv_p3 PARTITION OF prt2_adv FOR VALUES FROM (350) TO (500);
--#
-- source: partition_join.sql:585
CREATE INDEX prt2_adv_b_idx ON prt2_adv (b);
--#
-- source: partition_join.sql:586
INSERT INTO prt2_adv_p1 SELECT i % 25, i, to_char(i, 'FM0000') FROM generate_series(100, 149) i;
--#
-- source: partition_join.sql:587
INSERT INTO prt2_adv_p2 SELECT i % 25, i, to_char(i, 'FM0000') FROM generate_series(200, 299) i;
--#
-- source: partition_join.sql:588
INSERT INTO prt2_adv_p3 SELECT i % 25, i, to_char(i, 'FM0000') FROM generate_series(350, 499) i;
--#
-- source: partition_join.sql:589
ANALYZE prt2_adv;
--#
-- source: partition_join.sql:592
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_adv t1 INNER JOIN prt2_adv t2 ON (t1.a = t2.b) WHERE t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:594
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_adv t1 INNER JOIN prt2_adv t2 ON (t1.a = t2.b) WHERE t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:597
EXPLAIN (COSTS OFF)
SELECT t1.* FROM prt1_adv t1 WHERE EXISTS (SELECT 1 FROM prt2_adv t2 WHERE t1.a = t2.b) AND t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:599
SELECT t1.* FROM prt1_adv t1 WHERE EXISTS (SELECT 1 FROM prt2_adv t2 WHERE t1.a = t2.b) AND t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:602
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_adv t1 LEFT JOIN prt2_adv t2 ON (t1.a = t2.b) WHERE t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:604
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_adv t1 LEFT JOIN prt2_adv t2 ON (t1.a = t2.b) WHERE t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:607
EXPLAIN (COSTS OFF)
SELECT t1.* FROM prt1_adv t1 WHERE NOT EXISTS (SELECT 1 FROM prt2_adv t2 WHERE t1.a = t2.b) AND t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:609
SELECT t1.* FROM prt1_adv t1 WHERE NOT EXISTS (SELECT 1 FROM prt2_adv t2 WHERE t1.a = t2.b) AND t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:612
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT 175 phv, * FROM prt1_adv WHERE prt1_adv.b = 0) t1 FULL JOIN (SELECT 425 phv, * FROM prt2_adv WHERE prt2_adv.a = 0) t2 ON (t1.a = t2.b) WHERE t1.phv = t1.a OR t2.phv = t2.b ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:614
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT 175 phv, * FROM prt1_adv WHERE prt1_adv.b = 0) t1 FULL JOIN (SELECT 425 phv, * FROM prt2_adv WHERE prt2_adv.a = 0) t2 ON (t1.a = t2.b) WHERE t1.phv = t1.a OR t2.phv = t2.b ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:617
CREATE TABLE prt2_adv_extra PARTITION OF prt2_adv FOR VALUES FROM (500) TO (MAXVALUE);
--#
-- source: partition_join.sql:618
INSERT INTO prt2_adv SELECT i % 25, i, to_char(i, 'FM0000') FROM generate_series(500, 599) i;
--#
-- source: partition_join.sql:638
EXPLAIN (COSTS OFF)
SELECT t1.b, t1.c, t2.a, t2.c FROM prt2_adv t1 LEFT JOIN prt1_adv t2 ON (t1.b = t2.a) WHERE t1.a = 0 ORDER BY t1.b, t2.a;
--#
-- source: partition_join.sql:648
EXPLAIN (COSTS OFF)
SELECT t1.* FROM prt2_adv t1 WHERE NOT EXISTS (SELECT 1 FROM prt1_adv t2 WHERE t1.b = t2.a) AND t1.a = 0 ORDER BY t1.b;
--#
-- source: partition_join.sql:657
EXPLAIN (COSTS OFF)
SELECT t1.b, t1.c, t2.a, t2.c, t3.a, t3.c FROM prt2_adv t1 LEFT JOIN prt1_adv t2 ON (t1.b = t2.a) INNER JOIN prt1_adv t3 ON (t1.b = t3.a) WHERE t1.a = 0 ORDER BY t1.b, t2.a, t3.a;
--#
-- source: partition_join.sql:659
SELECT t1.b, t1.c, t2.a, t2.c, t3.a, t3.c FROM prt2_adv t1 LEFT JOIN prt1_adv t2 ON (t1.b = t2.a) INNER JOIN prt1_adv t3 ON (t1.b = t3.a) WHERE t1.a = 0 ORDER BY t1.b, t2.a, t3.a;
--#
-- source: partition_join.sql:661
DROP TABLE prt2_adv_extra;
--#
-- source: partition_join.sql:665
ALTER TABLE prt2_adv DETACH PARTITION prt2_adv_p3;
--#
-- source: partition_join.sql:667
CREATE TABLE prt2_adv_p3_1 PARTITION OF prt2_adv FOR VALUES FROM (350) TO (375);
--#
-- source: partition_join.sql:668
CREATE TABLE prt2_adv_p3_2 PARTITION OF prt2_adv FOR VALUES FROM (375) TO (500);
--#
-- source: partition_join.sql:669
INSERT INTO prt2_adv SELECT i % 25, i, to_char(i, 'FM0000') FROM generate_series(350, 499) i;
--#
-- source: partition_join.sql:692
DROP TABLE prt2_adv_p3_1;
--#
-- source: partition_join.sql:693
DROP TABLE prt2_adv_p3_2;
--#
-- source: partition_join.sql:697
ALTER TABLE prt1_adv DETACH PARTITION prt1_adv_p1;
--#
-- source: partition_join.sql:699
ALTER TABLE prt1_adv ATTACH PARTITION prt1_adv_p1 DEFAULT;
--#
-- source: partition_join.sql:700
ALTER TABLE prt1_adv DETACH PARTITION prt1_adv_p3;
--#
-- source: partition_join.sql:710
ALTER TABLE prt1_adv ATTACH PARTITION prt1_adv_p3 FOR VALUES FROM (300) TO (400);
--#
-- source: partition_join.sql:714
ALTER TABLE prt2_adv ATTACH PARTITION prt2_adv_p3 FOR VALUES FROM (350) TO (500);
--#
-- source: partition_join.sql:724
ALTER TABLE prt2_adv ATTACH PARTITION prt2_adv_p3 DEFAULT;
--#
-- source: partition_join.sql:732
DROP TABLE prt1_adv_p3;
--#
-- source: partition_join.sql:735
DROP TABLE prt2_adv_p3;
--#
-- source: partition_join.sql:738
CREATE TABLE prt3_adv (a int, b int, c varchar) PARTITION BY RANGE (a);
--#
-- source: partition_join.sql:739
CREATE TABLE prt3_adv_p1 PARTITION OF prt3_adv FOR VALUES FROM (200) TO (300);
--#
-- source: partition_join.sql:740
CREATE TABLE prt3_adv_p2 PARTITION OF prt3_adv FOR VALUES FROM (300) TO (400);
--#
-- source: partition_join.sql:741
CREATE INDEX prt3_adv_a_idx ON prt3_adv (a);
--#
-- source: partition_join.sql:742
INSERT INTO prt3_adv SELECT i, i % 25, to_char(i, 'FM0000') FROM generate_series(200, 399) i;
--#
-- source: partition_join.sql:743
ANALYZE prt3_adv;
--#
-- source: partition_join.sql:746
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c, t3.a, t3.c FROM prt1_adv t1 LEFT JOIN prt2_adv t2 ON (t1.a = t2.b) LEFT JOIN prt3_adv t3 ON (t1.a = t3.a) WHERE t1.b = 0 ORDER BY t1.a, t2.b, t3.a;
--#
-- source: partition_join.sql:748
SELECT t1.a, t1.c, t2.b, t2.c, t3.a, t3.c FROM prt1_adv t1 LEFT JOIN prt2_adv t2 ON (t1.a = t2.b) LEFT JOIN prt3_adv t3 ON (t1.a = t3.a) WHERE t1.b = 0 ORDER BY t1.a, t2.b, t3.a;
--#
-- source: partition_join.sql:750
DROP TABLE prt1_adv;
--#
-- source: partition_join.sql:751
DROP TABLE prt2_adv;
--#
-- source: partition_join.sql:752
DROP TABLE prt3_adv;
--#
-- source: partition_join.sql:764
CREATE TABLE prt2_adv_p1 PARTITION OF prt2_adv FOR VALUES FROM (100) TO (200);
--#
-- source: partition_join.sql:765
CREATE TABLE prt2_adv_p2 PARTITION OF prt2_adv FOR VALUES FROM (200) TO (400);
--#
-- source: partition_join.sql:767
INSERT INTO prt2_adv SELECT i % 25, i, to_char(i, 'FM0000') FROM generate_series(100, 399) i;
--#
-- source: partition_join.sql:770
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_adv t1 INNER JOIN prt2_adv t2 ON (t1.a = t2.b) WHERE t1.a < 300 AND t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:772
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_adv t1 INNER JOIN prt2_adv t2 ON (t1.a = t2.b) WHERE t1.a < 300 AND t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:775
CREATE TABLE prt1_adv_default PARTITION OF prt1_adv DEFAULT;
--#
-- source: partition_join.sql:778
CREATE TABLE prt2_adv_default PARTITION OF prt2_adv DEFAULT;
--#
-- source: partition_join.sql:781
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_adv t1 INNER JOIN prt2_adv t2 ON (t1.a = t2.b) WHERE t1.a >= 100 AND t1.a < 300 AND t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:783
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_adv t1 INNER JOIN prt2_adv t2 ON (t1.a = t2.b) WHERE t1.a >= 100 AND t1.a < 300 AND t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:790
CREATE TABLE plt1_adv (a int, b int, c text) PARTITION BY LIST (c);
--#
-- source: partition_join.sql:791
CREATE TABLE plt1_adv_p1 PARTITION OF plt1_adv FOR VALUES IN ('0001', '0003');
--#
-- source: partition_join.sql:792
CREATE TABLE plt1_adv_p2 PARTITION OF plt1_adv FOR VALUES IN ('0004', '0006');
--#
-- source: partition_join.sql:793
CREATE TABLE plt1_adv_p3 PARTITION OF plt1_adv FOR VALUES IN ('0008', '0009');
--#
-- source: partition_join.sql:794
INSERT INTO plt1_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (1, 3, 4, 6, 8, 9);
--#
-- source: partition_join.sql:795
ANALYZE plt1_adv;
--#
-- source: partition_join.sql:797
CREATE TABLE plt2_adv (a int, b int, c text) PARTITION BY LIST (c);
--#
-- source: partition_join.sql:798
CREATE TABLE plt2_adv_p1 PARTITION OF plt2_adv FOR VALUES IN ('0002', '0003');
--#
-- source: partition_join.sql:799
CREATE TABLE plt2_adv_p2 PARTITION OF plt2_adv FOR VALUES IN ('0004', '0006');
--#
-- source: partition_join.sql:800
CREATE TABLE plt2_adv_p3 PARTITION OF plt2_adv FOR VALUES IN ('0007', '0009');
--#
-- source: partition_join.sql:801
INSERT INTO plt2_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (2, 3, 4, 6, 7, 9);
--#
-- source: partition_join.sql:802
ANALYZE plt2_adv;
--#
-- source: partition_join.sql:805
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 INNER JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:807
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 INNER JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:810
EXPLAIN (COSTS OFF)
SELECT t1.* FROM plt1_adv t1 WHERE EXISTS (SELECT 1 FROM plt2_adv t2 WHERE t1.a = t2.a AND t1.c = t2.c) AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:812
SELECT t1.* FROM plt1_adv t1 WHERE EXISTS (SELECT 1 FROM plt2_adv t2 WHERE t1.a = t2.a AND t1.c = t2.c) AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:815
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:817
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:820
EXPLAIN (COSTS OFF)
SELECT t1.* FROM plt1_adv t1 WHERE NOT EXISTS (SELECT 1 FROM plt2_adv t2 WHERE t1.a = t2.a AND t1.c = t2.c) AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:822
SELECT t1.* FROM plt1_adv t1 WHERE NOT EXISTS (SELECT 1 FROM plt2_adv t2 WHERE t1.a = t2.a AND t1.c = t2.c) AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:825
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 FULL JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE coalesce(t1.b, 0) < 10 AND coalesce(t2.b, 0) < 10 ORDER BY t1.a, t2.a;
--#
-- source: partition_join.sql:827
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 FULL JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE coalesce(t1.b, 0) < 10 AND coalesce(t2.b, 0) < 10 ORDER BY t1.a, t2.a;
--#
-- source: partition_join.sql:830
CREATE TABLE plt2_adv_extra PARTITION OF plt2_adv FOR VALUES IN ('0000');
--#
-- source: partition_join.sql:831
INSERT INTO plt2_adv_extra VALUES (0, 0, '0000');
--#
-- source: partition_join.sql:851
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c FROM plt2_adv t1 LEFT JOIN plt1_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:861
EXPLAIN (COSTS OFF)
SELECT t1.* FROM plt2_adv t1 WHERE NOT EXISTS (SELECT 1 FROM plt1_adv t2 WHERE t1.a = t2.a AND t1.c = t2.c) AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:869
DROP TABLE plt2_adv_extra;
--#
-- source: partition_join.sql:873
ALTER TABLE plt2_adv DETACH PARTITION plt2_adv_p2;
--#
-- source: partition_join.sql:875
CREATE TABLE plt2_adv_p2_1 PARTITION OF plt2_adv FOR VALUES IN ('0004');
--#
-- source: partition_join.sql:876
CREATE TABLE plt2_adv_p2_2 PARTITION OF plt2_adv FOR VALUES IN ('0006');
--#
-- source: partition_join.sql:877
INSERT INTO plt2_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (4, 6);
--#
-- source: partition_join.sql:900
DROP TABLE plt2_adv_p2_1;
--#
-- source: partition_join.sql:901
DROP TABLE plt2_adv_p2_2;
--#
-- source: partition_join.sql:903
ALTER TABLE plt2_adv ATTACH PARTITION plt2_adv_p2 FOR VALUES IN ('0004', '0006');
--#
-- source: partition_join.sql:906
ALTER TABLE plt1_adv DETACH PARTITION plt1_adv_p1;
--#
-- source: partition_join.sql:908
CREATE TABLE plt1_adv_p1_null PARTITION OF plt1_adv FOR VALUES IN (NULL, '0001', '0003');
--#
-- source: partition_join.sql:909
INSERT INTO plt1_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (1, 3);
--#
-- source: partition_join.sql:910
INSERT INTO plt1_adv VALUES (-1, -1, NULL);
--#
-- source: partition_join.sql:913
ALTER TABLE plt2_adv DETACH PARTITION plt2_adv_p3;
--#
-- source: partition_join.sql:915
CREATE TABLE plt2_adv_p3_null PARTITION OF plt2_adv FOR VALUES IN (NULL, '0007', '0009');
--#
-- source: partition_join.sql:916
INSERT INTO plt2_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (7, 9);
--#
-- source: partition_join.sql:917
INSERT INTO plt2_adv VALUES (-1, -1, NULL);
--#
-- source: partition_join.sql:945
DROP TABLE plt1_adv_p1_null;
--#
-- source: partition_join.sql:947
ALTER TABLE plt1_adv ATTACH PARTITION plt1_adv_p1 FOR VALUES IN ('0001', '0003');
--#
-- source: partition_join.sql:950
CREATE TABLE plt1_adv_extra PARTITION OF plt1_adv FOR VALUES IN (NULL);
--#
-- source: partition_join.sql:954
DROP TABLE plt2_adv_p3_null;
--#
-- source: partition_join.sql:956
ALTER TABLE plt2_adv ATTACH PARTITION plt2_adv_p3 FOR VALUES IN ('0007', '0009');
--#
-- source: partition_join.sql:976
CREATE TABLE plt2_adv_extra PARTITION OF plt2_adv FOR VALUES IN (NULL);
--#
-- source: partition_join.sql:996
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c, t3.a, t3.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) LEFT JOIN plt1_adv t3 ON (t1.a = t3.a AND t1.c = t3.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:998
SELECT t1.a, t1.c, t2.a, t2.c, t3.a, t3.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) LEFT JOIN plt1_adv t3 ON (t1.a = t3.a AND t1.c = t3.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1000
DROP TABLE plt1_adv_extra;
--#
-- source: partition_join.sql:1006
ALTER TABLE plt1_adv ATTACH PARTITION plt1_adv_p1 DEFAULT;
--#
-- source: partition_join.sql:1007
DROP TABLE plt1_adv_p3;
--#
-- source: partition_join.sql:1010
DROP TABLE plt2_adv_p3;
--#
-- source: partition_join.sql:1022
CREATE TABLE plt2_adv_p2_ext PARTITION OF plt2_adv FOR VALUES IN ('0004', '0005', '0006');
--#
-- source: partition_join.sql:1023
INSERT INTO plt2_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (4, 5, 6);
--#
-- source: partition_join.sql:1031
ALTER TABLE plt2_adv DETACH PARTITION plt2_adv_p2_ext;
--#
-- source: partition_join.sql:1033
ALTER TABLE plt2_adv ATTACH PARTITION plt2_adv_p2_ext DEFAULT;
--#
-- source: partition_join.sql:1041
DROP TABLE plt2_adv_p2_ext;
--#
-- source: partition_join.sql:1046
CREATE TABLE plt3_adv (a int, b int, c text) PARTITION BY LIST (c);
--#
-- source: partition_join.sql:1047
CREATE TABLE plt3_adv_p1 PARTITION OF plt3_adv FOR VALUES IN ('0004', '0006');
--#
-- source: partition_join.sql:1048
CREATE TABLE plt3_adv_p2 PARTITION OF plt3_adv FOR VALUES IN ('0007', '0009');
--#
-- source: partition_join.sql:1049
INSERT INTO plt3_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (4, 6, 7, 9);
--#
-- source: partition_join.sql:1050
ANALYZE plt3_adv;
--#
-- source: partition_join.sql:1053
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c, t3.a, t3.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) LEFT JOIN plt3_adv t3 ON (t1.a = t3.a AND t1.c = t3.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1055
SELECT t1.a, t1.c, t2.a, t2.c, t3.a, t3.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) LEFT JOIN plt3_adv t3 ON (t1.a = t3.a AND t1.c = t3.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1059
DROP TABLE plt2_adv_p1;
--#
-- source: partition_join.sql:1061
CREATE TABLE plt2_adv_p1_null PARTITION OF plt2_adv FOR VALUES IN (NULL, '0001', '0003');
--#
-- source: partition_join.sql:1062
INSERT INTO plt2_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (1, 3);
--#
-- source: partition_join.sql:1070
DROP TABLE plt2_adv_p1_null;
--#
-- source: partition_join.sql:1072
CREATE TABLE plt2_adv_p1_null PARTITION OF plt2_adv FOR VALUES IN (NULL);
--#
-- source: partition_join.sql:1080
DROP TABLE plt1_adv;
--#
-- source: partition_join.sql:1081
DROP TABLE plt2_adv;
--#
-- source: partition_join.sql:1082
DROP TABLE plt3_adv;
--#
-- source: partition_join.sql:1086
CREATE TABLE plt1_adv_p1 PARTITION OF plt1_adv FOR VALUES IN ('0001');
--#
-- source: partition_join.sql:1087
CREATE TABLE plt1_adv_p2 PARTITION OF plt1_adv FOR VALUES IN ('0002');
--#
-- source: partition_join.sql:1088
CREATE TABLE plt1_adv_p3 PARTITION OF plt1_adv FOR VALUES IN ('0003');
--#
-- source: partition_join.sql:1089
CREATE TABLE plt1_adv_p4 PARTITION OF plt1_adv FOR VALUES IN (NULL, '0004', '0005');
--#
-- source: partition_join.sql:1090
INSERT INTO plt1_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (1, 2, 3, 4, 5);
--#
-- source: partition_join.sql:1095
CREATE TABLE plt2_adv_p1 PARTITION OF plt2_adv FOR VALUES IN ('0001', '0002');
--#
-- source: partition_join.sql:1096
CREATE TABLE plt2_adv_p2 PARTITION OF plt2_adv FOR VALUES IN (NULL);
--#
-- source: partition_join.sql:1097
CREATE TABLE plt2_adv_p3 PARTITION OF plt2_adv FOR VALUES IN ('0003');
--#
-- source: partition_join.sql:1098
CREATE TABLE plt2_adv_p4 PARTITION OF plt2_adv FOR VALUES IN ('0004', '0005');
--#
-- source: partition_join.sql:1099
INSERT INTO plt2_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (1, 2, 3, 4, 5);
--#
-- source: partition_join.sql:1103
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 INNER JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.c IN ('0003', '0004', '0005') AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1105
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 INNER JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.c IN ('0003', '0004', '0005') AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1107
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.c IS NULL AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1109
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.c IS NULL AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1111
CREATE TABLE plt1_adv_default PARTITION OF plt1_adv DEFAULT;
--#
-- source: partition_join.sql:1114
CREATE TABLE plt2_adv_default PARTITION OF plt2_adv DEFAULT;
--#
-- source: partition_join.sql:1130
CREATE TABLE plt1_adv_p1 PARTITION OF plt1_adv FOR VALUES IN ('0000', '0001', '0002');
--#
-- source: partition_join.sql:1131
CREATE TABLE plt1_adv_p2 PARTITION OF plt1_adv FOR VALUES IN ('0003', '0004');
--#
-- source: partition_join.sql:1132
INSERT INTO plt1_adv SELECT i, i, to_char(i % 5, 'FM0000') FROM generate_series(0, 24) i;
--#
-- source: partition_join.sql:1136
CREATE TABLE plt2_adv_p1 PARTITION OF plt2_adv FOR VALUES IN ('0002');
--#
-- source: partition_join.sql:1137
CREATE TABLE plt2_adv_p2 PARTITION OF plt2_adv FOR VALUES IN ('0003', '0004');
--#
-- source: partition_join.sql:1138
INSERT INTO plt2_adv SELECT i, i, to_char(i % 5, 'FM0000') FROM generate_series(0, 24) i WHERE i % 5 IN (2, 3, 4);
--#
-- source: partition_join.sql:1142
CREATE TABLE plt3_adv_p1 PARTITION OF plt3_adv FOR VALUES IN ('0001');
--#
-- source: partition_join.sql:1143
CREATE TABLE plt3_adv_p2 PARTITION OF plt3_adv FOR VALUES IN ('0003', '0004');
--#
-- source: partition_join.sql:1144
INSERT INTO plt3_adv SELECT i, i, to_char(i % 5, 'FM0000') FROM generate_series(0, 24) i WHERE i % 5 IN (1, 3, 4);
--#
-- source: partition_join.sql:1151
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c, t3.a, t3.c FROM (plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.c = t2.c)) FULL JOIN plt3_adv t3 ON (t1.c = t3.c) WHERE coalesce(t1.a, 0) % 5 != 3 AND coalesce(t1.a, 0) % 5 != 4 ORDER BY t1.c, t1.a, t2.a, t3.a;
--#
-- source: partition_join.sql:1153
SELECT t1.a, t1.c, t2.a, t2.c, t3.a, t3.c FROM (plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.c = t2.c)) FULL JOIN plt3_adv t3 ON (t1.c = t3.c) WHERE coalesce(t1.a, 0) % 5 != 3 AND coalesce(t1.a, 0) % 5 != 4 ORDER BY t1.c, t1.a, t2.a, t3.a;
--#
-- source: partition_join.sql:1161
CREATE TABLE alpha (a double precision, b int, c text) PARTITION BY RANGE (a);
--#
-- source: partition_join.sql:1162
CREATE TABLE alpha_neg PARTITION OF alpha FOR VALUES FROM ('-Infinity') TO (0) PARTITION BY RANGE (b);
--#
-- source: partition_join.sql:1163
CREATE TABLE alpha_pos PARTITION OF alpha FOR VALUES FROM (0) TO (10.0) PARTITION BY LIST (c);
--#
-- source: partition_join.sql:1164
CREATE TABLE alpha_neg_p1 PARTITION OF alpha_neg FOR VALUES FROM (100) TO (200);
--#
-- source: partition_join.sql:1165
CREATE TABLE alpha_neg_p2 PARTITION OF alpha_neg FOR VALUES FROM (200) TO (300);
--#
-- source: partition_join.sql:1166
CREATE TABLE alpha_neg_p3 PARTITION OF alpha_neg FOR VALUES FROM (300) TO (400);
--#
-- source: partition_join.sql:1167
CREATE TABLE alpha_pos_p1 PARTITION OF alpha_pos FOR VALUES IN ('0001', '0003');
--#
-- source: partition_join.sql:1168
CREATE TABLE alpha_pos_p2 PARTITION OF alpha_pos FOR VALUES IN ('0004', '0006');
--#
-- source: partition_join.sql:1169
CREATE TABLE alpha_pos_p3 PARTITION OF alpha_pos FOR VALUES IN ('0008', '0009');
--#
-- source: partition_join.sql:1170
INSERT INTO alpha_neg SELECT -1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(100, 399) i WHERE i % 10 IN (1, 3, 4, 6, 8, 9);
--#
-- source: partition_join.sql:1171
INSERT INTO alpha_pos SELECT  1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(100, 399) i WHERE i % 10 IN (1, 3, 4, 6, 8, 9);
--#
-- source: partition_join.sql:1172
ANALYZE alpha;
--#
-- source: partition_join.sql:1174
CREATE TABLE beta (a double precision, b int, c text) PARTITION BY RANGE (a);
--#
-- source: partition_join.sql:1175
CREATE TABLE beta_neg PARTITION OF beta FOR VALUES FROM (-10.0) TO (0) PARTITION BY RANGE (b);
--#
-- source: partition_join.sql:1176
CREATE TABLE beta_pos PARTITION OF beta FOR VALUES FROM (0) TO ('Infinity') PARTITION BY LIST (c);
--#
-- source: partition_join.sql:1177
CREATE TABLE beta_neg_p1 PARTITION OF beta_neg FOR VALUES FROM (100) TO (150);
--#
-- source: partition_join.sql:1178
CREATE TABLE beta_neg_p2 PARTITION OF beta_neg FOR VALUES FROM (200) TO (300);
--#
-- source: partition_join.sql:1179
CREATE TABLE beta_neg_p3 PARTITION OF beta_neg FOR VALUES FROM (350) TO (500);
--#
-- source: partition_join.sql:1180
CREATE TABLE beta_pos_p1 PARTITION OF beta_pos FOR VALUES IN ('0002', '0003');
--#
-- source: partition_join.sql:1181
CREATE TABLE beta_pos_p2 PARTITION OF beta_pos FOR VALUES IN ('0004', '0006');
--#
-- source: partition_join.sql:1182
CREATE TABLE beta_pos_p3 PARTITION OF beta_pos FOR VALUES IN ('0007', '0009');
--#
-- source: partition_join.sql:1183
INSERT INTO beta_neg SELECT -1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(100, 149) i WHERE i % 10 IN (2, 3, 4, 6, 7, 9);
--#
-- source: partition_join.sql:1184
INSERT INTO beta_neg SELECT -1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(200, 299) i WHERE i % 10 IN (2, 3, 4, 6, 7, 9);
--#
-- source: partition_join.sql:1185
INSERT INTO beta_neg SELECT -1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(350, 499) i WHERE i % 10 IN (2, 3, 4, 6, 7, 9);
--#
-- source: partition_join.sql:1186
INSERT INTO beta_pos SELECT  1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(100, 149) i WHERE i % 10 IN (2, 3, 4, 6, 7, 9);
--#
-- source: partition_join.sql:1187
INSERT INTO beta_pos SELECT  1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(200, 299) i WHERE i % 10 IN (2, 3, 4, 6, 7, 9);
--#
-- source: partition_join.sql:1188
INSERT INTO beta_pos SELECT  1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(350, 499) i WHERE i % 10 IN (2, 3, 4, 6, 7, 9);
--#
-- source: partition_join.sql:1189
ANALYZE beta;
--#
-- source: partition_join.sql:1191
EXPLAIN (COSTS OFF)
SELECT t1.*, t2.* FROM alpha t1 INNER JOIN beta t2 ON (t1.a = t2.a AND t1.b = t2.b) WHERE t1.b >= 125 AND t1.b < 225 ORDER BY t1.a, t1.b;
--#
-- source: partition_join.sql:1193
SELECT t1.*, t2.* FROM alpha t1 INNER JOIN beta t2 ON (t1.a = t2.a AND t1.b = t2.b) WHERE t1.b >= 125 AND t1.b < 225 ORDER BY t1.a, t1.b;
--#
-- source: partition_join.sql:1195
EXPLAIN (COSTS OFF)
SELECT t1.*, t2.* FROM alpha t1 INNER JOIN beta t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE ((t1.b >= 100 AND t1.b < 110) OR (t1.b >= 200 AND t1.b < 210)) AND ((t2.b >= 100 AND t2.b < 110) OR (t2.b >= 200 AND t2.b < 210)) AND t1.c IN ('0004', '0009') ORDER BY t1.a, t1.b, t2.b;
--#
-- source: partition_join.sql:1197
SELECT t1.*, t2.* FROM alpha t1 INNER JOIN beta t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE ((t1.b >= 100 AND t1.b < 110) OR (t1.b >= 200 AND t1.b < 210)) AND ((t2.b >= 100 AND t2.b < 110) OR (t2.b >= 200 AND t2.b < 210)) AND t1.c IN ('0004', '0009') ORDER BY t1.a, t1.b, t2.b;
--#
-- source: partition_join.sql:1199
EXPLAIN (COSTS OFF)
SELECT t1.*, t2.* FROM alpha t1 INNER JOIN beta t2 ON (t1.a = t2.a AND t1.b = t2.b AND t1.c = t2.c) WHERE ((t1.b >= 100 AND t1.b < 110) OR (t1.b >= 200 AND t1.b < 210)) AND ((t2.b >= 100 AND t2.b < 110) OR (t2.b >= 200 AND t2.b < 210)) AND t1.c IN ('0004', '0009') ORDER BY t1.a, t1.b;
--#
-- source: partition_join.sql:1201
SELECT t1.*, t2.* FROM alpha t1 INNER JOIN beta t2 ON (t1.a = t2.a AND t1.b = t2.b AND t1.c = t2.c) WHERE ((t1.b >= 100 AND t1.b < 110) OR (t1.b >= 200 AND t1.b < 210)) AND ((t2.b >= 100 AND t2.b < 110) OR (t2.b >= 200 AND t2.b < 210)) AND t1.c IN ('0004', '0009') ORDER BY t1.a, t1.b;
--#
-- source: partition_join.sql:1204
CREATE TABLE fract_t (id BIGINT, PRIMARY KEY (id)) PARTITION BY RANGE (id);
--#
-- source: partition_join.sql:1205
CREATE TABLE fract_t0 PARTITION OF fract_t FOR VALUES FROM ('0') TO ('1000');
--#
-- source: partition_join.sql:1206
CREATE TABLE fract_t1 PARTITION OF fract_t FOR VALUES FROM ('1000') TO ('2000');
--#
-- source: partition_join.sql:1209
INSERT INTO fract_t (id) (SELECT generate_series(0, 1999));
--#
-- source: partition_join.sql:1210
ANALYZE fract_t;
--#
-- source: partition_join.sql:1214
SET enable_partitionwise_join = on;
--#
-- source: partition_join.sql:1216
EXPLAIN (COSTS OFF)
SELECT x.id, y.id FROM fract_t x LEFT JOIN fract_t y USING (id) ORDER BY x.id ASC LIMIT 10;
--#
-- source: partition_join.sql:1219
EXPLAIN (COSTS OFF)
SELECT x.id, y.id FROM fract_t x LEFT JOIN fract_t y USING (id) ORDER BY x.id DESC LIMIT 10;
--#
-- source: partition_join.sql:1223
DROP TABLE fract_t;
--#
-- source: partition_join.sql:1226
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
-- source: identity.sql:23
ALTER TABLE itest4 ALTER COLUMN a DROP NOT NULL;
--#
-- source: identity.sql:25
ALTER TABLE itest4 ALTER COLUMN b ADD GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:28
ALTER TABLE itest4 ALTER COLUMN b SET DEFAULT '';
--#
-- source: identity.sql:31
CREATE TABLE itest_err_1 (a text generated by default as identity);
--#
-- source: identity.sql:34
CREATE TABLE itest_err_2 (a int generated always as identity generated by default as identity);
--#
-- source: identity.sql:37
CREATE TABLE itest_err_3 (a int default 5 generated by default as identity);
--#
-- source: identity.sql:40
CREATE TABLE itest_err_4 (a serial generated by default as identity);
--#
-- source: identity.sql:42
INSERT INTO itest1 DEFAULT VALUES;
--#
-- source: identity.sql:44
INSERT INTO itest2 DEFAULT VALUES;
--#
-- source: identity.sql:46
INSERT INTO itest3 DEFAULT VALUES;
--#
-- source: identity.sql:48
INSERT INTO itest4 DEFAULT VALUES;
--#
-- source: identity.sql:51
SELECT * FROM itest1;
--#
-- source: identity.sql:52
SELECT * FROM itest2;
--#
-- source: identity.sql:53
SELECT * FROM itest3;
--#
-- source: identity.sql:54
SELECT * FROM itest4;
--#
-- source: identity.sql:59
CREATE TABLE itest5 (a int generated always as identity, b text);
--#
-- source: identity.sql:60
INSERT INTO itest5 VALUES (1, 'a');
--#
-- source: identity.sql:61
INSERT INTO itest5 VALUES (DEFAULT, 'a');
--#
-- source: identity.sql:62
INSERT INTO itest5 VALUES (2, 'b'), (3, 'c');
--#
-- source: identity.sql:63
INSERT INTO itest5 VALUES (DEFAULT, 'b'), (3, 'c');
--#
-- source: identity.sql:64
INSERT INTO itest5 VALUES (2, 'b'), (DEFAULT, 'c');
--#
-- source: identity.sql:65
INSERT INTO itest5 VALUES (DEFAULT, 'b'), (DEFAULT, 'c');
--#
-- source: identity.sql:67
INSERT INTO itest5 OVERRIDING SYSTEM VALUE VALUES (-1, 'aa');
--#
-- source: identity.sql:68
INSERT INTO itest5 OVERRIDING SYSTEM VALUE VALUES (-2, 'bb'), (-3, 'cc');
--#
-- source: identity.sql:69
INSERT INTO itest5 OVERRIDING SYSTEM VALUE VALUES (DEFAULT, 'dd'), (-4, 'ee');
--#
-- source: identity.sql:70
INSERT INTO itest5 OVERRIDING SYSTEM VALUE VALUES (-5, 'ff'), (DEFAULT, 'gg');
--#
-- source: identity.sql:71
INSERT INTO itest5 OVERRIDING SYSTEM VALUE VALUES (DEFAULT, 'hh'), (DEFAULT, 'ii');
--#
-- source: identity.sql:73
INSERT INTO itest5 OVERRIDING USER VALUE VALUES (-1, 'aaa');
--#
-- source: identity.sql:74
INSERT INTO itest5 OVERRIDING USER VALUE VALUES (-2, 'bbb'), (-3, 'ccc');
--#
-- source: identity.sql:75
INSERT INTO itest5 OVERRIDING USER VALUE VALUES (DEFAULT, 'ddd'), (-4, 'eee');
--#
-- source: identity.sql:76
INSERT INTO itest5 OVERRIDING USER VALUE VALUES (-5, 'fff'), (DEFAULT, 'ggg');
--#
-- source: identity.sql:77
INSERT INTO itest5 OVERRIDING USER VALUE VALUES (DEFAULT, 'hhh'), (DEFAULT, 'iii');
--#
-- source: identity.sql:79
SELECT * FROM itest5;
--#
-- source: identity.sql:80
DROP TABLE itest5;
--#
-- source: identity.sql:82
INSERT INTO itest3 VALUES (DEFAULT, 'a');
--#
-- source: identity.sql:83
INSERT INTO itest3 VALUES (DEFAULT, 'b'), (DEFAULT, 'c');
--#
-- source: identity.sql:93
INSERT INTO itest1 VALUES (10, 'xyz');
--#
-- source: identity.sql:98
INSERT INTO itest1 OVERRIDING SYSTEM VALUE VALUES (20, 'xyz');
--#
-- source: identity.sql:100
INSERT INTO itest1 OVERRIDING USER VALUE VALUES (30, 'xyz');
--#
-- source: identity.sql:107
INSERT INTO itest2 VALUES (10, 'xyz');
--#
-- source: identity.sql:109
INSERT INTO itest2 OVERRIDING SYSTEM VALUE VALUES (20, 'xyz');
--#
-- source: identity.sql:111
INSERT INTO itest2 OVERRIDING USER VALUE VALUES (30, 'xyz');
--#
-- source: identity.sql:119
UPDATE itest1 SET a = 101 WHERE a = 1;
--#
-- source: identity.sql:120
UPDATE itest1 SET a = DEFAULT WHERE a = 2;
--#
-- source: identity.sql:124
UPDATE itest2 SET a = 101 WHERE a = 1;
--#
-- source: identity.sql:125
UPDATE itest2 SET a = DEFAULT WHERE a = 2;
--#
-- source: identity.sql:131
CREATE TABLE itest9 (a int GENERATED ALWAYS AS IDENTITY, b text, c bigint);
--#
-- source: identity.sql:143
SELECT * FROM itest9 ORDER BY c;
--#
-- source: identity.sql:148
ALTER TABLE itest4 ALTER COLUMN a DROP IDENTITY;
--#
-- source: identity.sql:150
ALTER TABLE itest4 ALTER COLUMN a DROP IDENTITY IF EXISTS;
--#
-- source: identity.sql:158
SELECT sequence_name FROM itest4_a_seq;
--#
-- source: identity.sql:163
CREATE TABLE itest10 (a int generated by default as identity, b text);
--#
-- source: identity.sql:164
CREATE TABLE itest11 (a int generated always as identity, b text);
--#
-- source: identity.sql:166
CREATE VIEW itestv10 AS SELECT * FROM itest10;
--#
-- source: identity.sql:167
CREATE VIEW itestv11 AS SELECT * FROM itest11;
--#
-- source: identity.sql:169
INSERT INTO itestv10 DEFAULT VALUES;
--#
-- source: identity.sql:172
INSERT INTO itestv11 DEFAULT VALUES;
--#
-- source: identity.sql:175
SELECT * FROM itestv10;
--#
-- source: identity.sql:176
SELECT * FROM itestv11;
--#
-- source: identity.sql:178
INSERT INTO itestv10 VALUES (10, 'xyz');
--#
-- source: identity.sql:179
INSERT INTO itestv10 OVERRIDING USER VALUE VALUES (11, 'xyz');
--#
-- source: identity.sql:183
INSERT INTO itestv11 VALUES (10, 'xyz');
--#
-- source: identity.sql:184
INSERT INTO itestv11 OVERRIDING SYSTEM VALUE VALUES (11, 'xyz');
--#
-- source: identity.sql:188
DROP VIEW itestv10, itestv11;
--#
-- source: identity.sql:193
CREATE TABLE itest13 (a int);
--#
-- source: identity.sql:195
ALTER TABLE itest13 ADD COLUMN b int GENERATED BY DEFAULT AS IDENTITY;
--#
-- source: identity.sql:196
INSERT INTO itest13 VALUES (1), (2), (3);
--#
-- source: identity.sql:198
ALTER TABLE itest13 ADD COLUMN c int GENERATED BY DEFAULT AS IDENTITY;
--#
-- source: identity.sql:199
SELECT * FROM itest13;
--#
-- source: identity.sql:205
ALTER TABLE itest1 ALTER COLUMN a SET DEFAULT 1;
--#
-- source: identity.sql:208
CREATE TABLE itest5 (a serial, b text);
--#
-- source: identity.sql:209
ALTER TABLE itest5 ALTER COLUMN a ADD GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:211
ALTER TABLE itest3 ALTER COLUMN a TYPE int;
--#
-- source: identity.sql:212
SELECT seqtypid::regtype FROM pg_sequence WHERE seqrelid = 'itest3_a_seq'::regclass;
--#
-- source: identity.sql:215
ALTER TABLE itest3 ALTER COLUMN a TYPE text;
--#
-- source: identity.sql:218
ALTER TABLE itest3
  ADD COLUMN c int GENERATED BY DEFAULT AS IDENTITY,
  ALTER COLUMN c SET GENERATED ALWAYS;
--#
-- source: identity.sql:226
CREATE TABLE itest6 (a int GENERATED ALWAYS AS IDENTITY, b text);
--#
-- source: identity.sql:227
INSERT INTO itest6 DEFAULT VALUES;
--#
-- source: identity.sql:229
ALTER TABLE itest6 ALTER COLUMN a SET GENERATED BY DEFAULT SET INCREMENT BY 2 SET START WITH 100 RESTART;
--#
-- source: identity.sql:232
SELECT * FROM itest6;
--#
-- source: identity.sql:234
SELECT table_name, column_name, is_identity, identity_generation FROM information_schema.columns WHERE table_name = 'itest6' ORDER BY 1, 2;
--#
-- source: identity.sql:236
ALTER TABLE itest6 ALTER COLUMN b SET INCREMENT BY 2;
--#
-- source: identity.sql:241
ALTER SEQUENCE itest6_a_seq OWNED BY NONE;
--#
-- source: identity.sql:246
CREATE TABLE itest7 (a int GENERATED ALWAYS AS IDENTITY);
--#
-- source: identity.sql:247
INSERT INTO itest7 DEFAULT VALUES;
--#
-- source: identity.sql:248
SELECT * FROM itest7;
--#
-- source: identity.sql:251
CREATE TABLE itest7a (b text) INHERITS (itest7);
--#
-- source: identity.sql:254
CREATE TABLE itest7b (a int);
--#
-- source: identity.sql:255
CREATE TABLE itest7c (a int GENERATED ALWAYS AS IDENTITY) INHERITS (itest7b);
--#
-- source: identity.sql:256
INSERT INTO itest7c DEFAULT VALUES;
--#
-- source: identity.sql:257
SELECT * FROM itest7c;
--#
-- source: identity.sql:259
CREATE TABLE itest7d (a int not null);
--#
-- source: identity.sql:260
CREATE TABLE itest7e () INHERITS (itest7d);
--#
-- source: identity.sql:261
ALTER TABLE itest7d ALTER COLUMN a ADD GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:262
ALTER TABLE itest7d ADD COLUMN b int GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:264
SELECT table_name, column_name, is_nullable, is_identity, identity_generation FROM information_schema.columns WHERE table_name LIKE 'itest7%' ORDER BY 1, 2;
--#
-- source: identity.sql:267
ALTER TABLE itest7 ALTER COLUMN a SET GENERATED BY DEFAULT;
--#
-- source: identity.sql:268
ALTER TABLE itest7 ALTER COLUMN a RESTART;
--#
-- source: identity.sql:269
ALTER TABLE itest7 ALTER COLUMN a DROP IDENTITY;
--#
-- source: identity.sql:272
CREATE USER regress_identity_user1;
--#
-- source: identity.sql:273
CREATE TABLE itest8 (a int GENERATED ALWAYS AS IDENTITY, b text);
--#
-- source: identity.sql:274
GRANT SELECT, INSERT ON itest8 TO regress_identity_user1;
--#
-- source: identity.sql:275
SET ROLE regress_identity_user1;
--#
-- source: identity.sql:276
INSERT INTO itest8 DEFAULT VALUES;
--#
-- source: identity.sql:277
SELECT * FROM itest8;
--#
-- source: identity.sql:278
RESET ROLE;
--#
-- source: identity.sql:279
DROP TABLE itest8;
--#
-- source: identity.sql:280
DROP USER regress_identity_user1;
--#
-- source: identity.sql:283
CREATE TABLE itest8 (f1 int);
--#
-- source: identity.sql:285
ALTER TABLE itest8
  ADD COLUMN f2 int NOT NULL,
  ALTER COLUMN f2 ADD GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:289
ALTER TABLE itest8
  ADD COLUMN f3 int NOT NULL,
  ALTER COLUMN f3 ADD GENERATED ALWAYS AS IDENTITY,
  ALTER COLUMN f3 SET GENERATED BY DEFAULT SET INCREMENT 10;
--#
-- source: identity.sql:294
ALTER TABLE itest8
  ADD COLUMN f4 int;
--#
-- source: identity.sql:297
ALTER TABLE itest8
  ALTER COLUMN f4 SET NOT NULL,
  ALTER COLUMN f4 ADD GENERATED ALWAYS AS IDENTITY,
  ALTER COLUMN f4 SET DATA TYPE bigint;
--#
-- source: identity.sql:302
ALTER TABLE itest8
  ADD COLUMN f5 int GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:305
ALTER TABLE itest8
  ALTER COLUMN f5 DROP IDENTITY,
  ALTER COLUMN f5 DROP NOT NULL,
  ALTER COLUMN f5 SET DATA TYPE bigint;
--#
-- source: identity.sql:310
INSERT INTO itest8 VALUES(0), (1);
--#
-- source: identity.sql:314
ALTER TABLE itest8
  ADD COLUMN f22 int NOT NULL,
  ALTER COLUMN f22 ADD GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:318
TABLE itest8;
--#
-- source: identity.sql:329
CREATE TYPE itest_type AS (f1 integer, f2 text, f3 bigint);
--#
-- source: identity.sql:330
CREATE TABLE itest12 OF itest_type (f1 WITH OPTIONS GENERATED ALWAYS AS IDENTITY);
--#
-- source: identity.sql:331
DROP TYPE itest_type CASCADE;
--#
-- source: identity.sql:336
CREATE TABLE itest_parent (f1 date NOT NULL, f2 text, f3 bigint) PARTITION BY RANGE (f1);
--#
-- source: identity.sql:337
CREATE TABLE itest_child PARTITION OF itest_parent (
    f3 WITH OPTIONS GENERATED ALWAYS AS IDENTITY
) FOR VALUES FROM ('2016-07-01') TO ('2016-08-01');
--#
-- source: identity.sql:340
DROP TABLE itest_parent;
--#
-- source: identity.sql:345
CREATE TABLE itest14 (id serial);
--#
-- source: identity.sql:346
ALTER TABLE itest14 ALTER id DROP DEFAULT;
--#
-- source: identity.sql:347
ALTER TABLE itest14 ALTER id ADD GENERATED BY DEFAULT AS IDENTITY;
--#
-- source: identity.sql:348
INSERT INTO itest14 (id) VALUES (DEFAULT);
--#
-- source: identity.sql:352
CREATE TABLE itest15 (id integer GENERATED ALWAYS AS IDENTITY NULL);
--#
-- source: identity.sql:353
CREATE TABLE itest15 (id integer NULL GENERATED ALWAYS AS IDENTITY);
--#
-- source: identity.sql:354
CREATE TABLE itest15 (id integer GENERATED ALWAYS AS IDENTITY NOT NULL);
--#
-- source: identity.sql:355
DROP TABLE itest15;
--#
-- source: identity.sql:356
CREATE TABLE itest15 (id integer NOT NULL GENERATED ALWAYS AS IDENTITY);
--#
-- source: identity.sql:360
CREATE TABLE itest15 (a int GENERATED ALWAYS AS IDENTITY, b text);
--#
-- source: identity.sql:361
CREATE TABLE itest16 (a int GENERATED BY DEFAULT AS IDENTITY, b text);
--#
-- source: identity.sql:363
MERGE INTO itest15 t
USING (SELECT 10 AS s_a, 'inserted by merge' AS s_b) s
ON t.a = s.s_a
WHEN NOT MATCHED THEN
	INSERT (a, b) VALUES (s.s_a, s.s_b);
--#
-- source: identity.sql:370
MERGE INTO itest15 t
USING (SELECT 20 AS s_a, 'inserted by merge' AS s_b) s
ON t.a = s.s_a
WHEN NOT MATCHED THEN
	INSERT (a, b) OVERRIDING USER VALUE VALUES (s.s_a, s.s_b);
--#
-- source: identity.sql:376
MERGE INTO itest15 t
USING (SELECT 30 AS s_a, 'inserted by merge' AS s_b) s
ON t.a = s.s_a
WHEN NOT MATCHED THEN
	INSERT (a, b) OVERRIDING SYSTEM VALUE VALUES (s.s_a, s.s_b);
--#
-- source: identity.sql:382
MERGE INTO itest16 t
USING (SELECT 10 AS s_a, 'inserted by merge' AS s_b) s
ON t.a = s.s_a
WHEN NOT MATCHED THEN
	INSERT (a, b) VALUES (s.s_a, s.s_b);
--#
-- source: identity.sql:388
MERGE INTO itest16 t
USING (SELECT 20 AS s_a, 'inserted by merge' AS s_b) s
ON t.a = s.s_a
WHEN NOT MATCHED THEN
	INSERT (a, b) OVERRIDING USER VALUE VALUES (s.s_a, s.s_b);
--#
-- source: identity.sql:394
MERGE INTO itest16 t
USING (SELECT 30 AS s_a, 'inserted by merge' AS s_b) s
ON t.a = s.s_a
WHEN NOT MATCHED THEN
	INSERT (a, b) OVERRIDING SYSTEM VALUE VALUES (s.s_a, s.s_b);
--#
-- source: identity.sql:400
SELECT * FROM itest15;
--#
-- source: identity.sql:401
SELECT * FROM itest16;
--#
-- source: identity.sql:403
DROP TABLE itest16;
--#
-- source: merge.sql:5
CREATE USER regress_merge_privs;
--#
-- source: merge.sql:6
CREATE USER regress_merge_no_privs;
--#
-- source: merge.sql:7
DROP TABLE IF EXISTS target;
--#
-- source: merge.sql:8
DROP TABLE IF EXISTS source;
--#
-- source: merge.sql:9
CREATE TABLE target (tid integer, balance integer)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:11
CREATE TABLE source (sid integer, delta integer) 
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:13
INSERT INTO target VALUES (1, 10);
--#
-- source: merge.sql:14
INSERT INTO target VALUES (2, 20);
--#
-- source: merge.sql:15
INSERT INTO target VALUES (3, 30);
--#
-- source: merge.sql:16
SELECT t.ctid is not null as matched, t.*, s.* FROM source s FULL OUTER JOIN target t ON s.sid = t.tid ORDER BY t.tid, s.sid;
--#
-- source: merge.sql:18
ALTER TABLE target OWNER TO regress_merge_privs;
--#
-- source: merge.sql:19
ALTER TABLE source OWNER TO regress_merge_privs;
--#
-- source: merge.sql:21
CREATE TABLE target2 (tid integer, balance integer)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:23
CREATE TABLE source2 (sid integer, delta integer)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:26
ALTER TABLE target2 OWNER TO regress_merge_no_privs;
--#
-- source: merge.sql:27
ALTER TABLE source2 OWNER TO regress_merge_no_privs;
--#
-- source: merge.sql:29
GRANT INSERT ON target TO regress_merge_no_privs;
--#
-- source: merge.sql:31
SET SESSION AUTHORIZATION regress_merge_privs;
--#
-- source: merge.sql:33
EXPLAIN (COSTS OFF)
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	DELETE;
--#
-- source: merge.sql:43
MERGE INTO target t RANDOMWORD
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	UPDATE SET balance = 0;
--#
-- source: merge.sql:49
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	INSERT DEFAULT VALUES;
--#
-- source: merge.sql:55
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT INTO target DEFAULT VALUES;
--#
-- source: merge.sql:61
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT VALUES (1,1), (2,2);
--#
-- source: merge.sql:67
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT SELECT (1, 1);
--#
-- source: merge.sql:73
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	UPDATE SET balance = 0;
--#
-- source: merge.sql:79
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	UPDATE target SET balance = 0;
--#
-- source: merge.sql:85
MERGE INTO target
USING target
ON tid = tid
WHEN MATCHED THEN DO NOTHING;
--#
-- source: merge.sql:90
WITH foo AS (
  MERGE INTO target USING source ON (true)
  WHEN MATCHED THEN DELETE
) SELECT * FROM foo;
--#
-- source: merge.sql:102
CREATE VIEW tv AS SELECT * FROM target;
--#
-- source: merge.sql:103
MERGE INTO tv t
USING source s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT DEFAULT VALUES;
--#
-- source: merge.sql:108
DROP VIEW tv;
--#
-- source: merge.sql:111
CREATE MATERIALIZED VIEW mv AS SELECT * FROM target;
--#
-- source: merge.sql:112
MERGE INTO mv t
USING source s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT DEFAULT VALUES;
--#
-- source: merge.sql:117
DROP MATERIALIZED VIEW mv;
--#
-- source: merge.sql:121
MERGE INTO target
USING source2
ON target.tid = source2.sid
WHEN MATCHED THEN
	UPDATE SET balance = 0;
--#
-- source: merge.sql:128
SET SESSION AUTHORIZATION regress_merge_no_privs;
--#
-- source: merge.sql:136
GRANT UPDATE ON target2 TO regress_merge_privs;
--#
-- source: merge.sql:139
MERGE INTO target2
USING source
ON target2.tid = source.sid
WHEN MATCHED THEN
	DELETE;
--#
-- source: merge.sql:145
MERGE INTO target2
USING source
ON target2.tid = source.sid
WHEN NOT MATCHED THEN
	INSERT DEFAULT VALUES;
--#
-- source: merge.sql:153
MERGE INTO target t
USING (SELECT * FROM source WHERE t.tid > sid) s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT DEFAULT VALUES;
--#
-- source: merge.sql:163
MERGE INTO target
USING source
ON target.tid = source.sid
WHEN MATCHED THEN
	UPDATE SET balance = 0;
--#
-- source: merge.sql:169
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	UPDATE SET balance = 0;
--#
-- source: merge.sql:174
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	DELETE;
--#
-- source: merge.sql:180
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT DEFAULT VALUES;
--#
-- source: merge.sql:185
ROLLBACK;
--#
-- source: merge.sql:188
INSERT INTO source VALUES (4, 40);
--#
-- source: merge.sql:189
SELECT * FROM source ORDER BY sid;
--#
-- source: merge.sql:190
SELECT * FROM target ORDER BY tid;
--#
-- source: merge.sql:192
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	DO NOTHING;
--#
-- source: merge.sql:217
INSERT INTO target SELECT generate_series(1000,2500), 0;
--#
-- source: merge.sql:218
ALTER TABLE target ADD PRIMARY KEY (tid);
--#
-- source: merge.sql:219
ANALYZE target;
--#
-- source: merge.sql:221
EXPLAIN (COSTS OFF)
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	UPDATE SET balance = 0;
--#
-- source: merge.sql:233
EXPLAIN (COSTS OFF)
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT VALUES (4, NULL);
--#
-- source: merge.sql:239
DELETE FROM target WHERE tid > 100;
--#
-- source: merge.sql:243
INSERT INTO source VALUES (2, 5);
--#
-- source: merge.sql:244
INSERT INTO source VALUES (3, 20);
--#
-- source: merge.sql:269
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	DO NOTHING;
--#
-- source: merge.sql:278
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT VALUES (4, NULL);
--#
-- source: merge.sql:307
DELETE FROM source WHERE sid = 2;
--#
-- source: merge.sql:324
DELETE FROM source WHERE sid = 4;
--#
-- source: merge.sql:330
alter table target drop CONSTRAINT target_pkey;
--#
-- source: merge.sql:331
alter table target alter column tid drop not null;
--#
-- source: merge.sql:335
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT VALUES (4, 4)
WHEN MATCHED THEN
	UPDATE SET balance = 0;
--#
-- source: merge.sql:347
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	UPDATE SET balance = 0
WHEN NOT MATCHED THEN
	INSERT VALUES (4, 4);
--#
-- source: merge.sql:360
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	UPDATE SET balance = t.balance + s.delta;
--#
-- source: merge.sql:370
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT VALUES (s.sid, s.delta);
--#
-- source: merge.sql:379
INSERT INTO source VALUES (5, 50);
--#
-- source: merge.sql:393
DELETE FROM source WHERE sid = 5;
--#
-- source: merge.sql:397
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT (tid, balance) VALUES (s.sid, s.delta);
--#
-- source: merge.sql:406
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT (tid, balance) VALUES (t.tid, s.delta);
--#
-- source: merge.sql:414
MERGE INTO target t
USING source AS s
ON (SELECT true)
WHEN NOT MATCHED THEN
	INSERT (tid, balance) VALUES (t.tid, s.delta);
--#
-- source: merge.sql:424
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	UPDATE SET balance = t.balance + s.delta
WHEN NOT MATCHED THEN
	INSERT VALUES (s.sid, s.delta);
--#
-- source: merge.sql:436
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN  
	DELETE
WHEN MATCHED THEN
	UPDATE SET balance = t.balance - s.delta;
--#
-- source: merge.sql:446
CREATE TABLE wq_target (tid integer not null, balance integer DEFAULT -1)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:448
CREATE TABLE wq_source (balance integer, sid integer)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:451
INSERT INTO wq_source (sid, balance) VALUES (1, 100);
--#
-- source: merge.sql:455
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT (tid) VALUES (s.sid);
--#
-- source: merge.sql:459
SELECT * FROM wq_target;
--#
-- source: merge.sql:463
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN NOT MATCHED AND FALSE THEN
	INSERT (tid) VALUES (s.sid);
--#
-- source: merge.sql:470
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN NOT MATCHED AND s.balance <> 100 THEN
	INSERT (tid) VALUES (s.sid);
--#
-- source: merge.sql:478
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN NOT MATCHED AND s.balance = 100 THEN
	INSERT (tid) VALUES (s.sid);
--#
-- source: merge.sql:487
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN NOT MATCHED AND t.balance = 100 THEN
	INSERT (tid) VALUES (s.sid);
--#
-- source: merge.sql:501
SELECT * FROM wq_source;
--#
-- source: merge.sql:502
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN MATCHED AND s.balance = 100 THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:508
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN MATCHED AND t.balance = 100 THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:515
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN MATCHED AND t.balance = 99 AND s.balance > 100 THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:521
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN MATCHED AND t.balance = 99 AND s.balance = 100 THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:528
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN MATCHED AND t.balance = 99 OR s.balance > 100 THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:534
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN MATCHED AND t.balance = 199 OR s.balance > 100 THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:542
MERGE INTO wq_target t
USING wq_source s ON (t.tid = s.sid)
WHEN matched and t = s or t.tid = s.sid THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:550
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN MATCHED AND t.balance > (SELECT max(balance) FROM target) THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:556
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN MATCHED AND t.xmin = t.xmax THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:561
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN MATCHED AND t.tableoid >= 0 THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:567
DROP TABLE wq_target, wq_source;
--#
-- source: merge.sql:570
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
-- source: merge.sql:598
CREATE TRIGGER merge_bsi BEFORE INSERT ON target FOR EACH STATEMENT EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:599
CREATE TRIGGER merge_bsu BEFORE UPDATE ON target FOR EACH STATEMENT EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:600
CREATE TRIGGER merge_bsd BEFORE DELETE ON target FOR EACH STATEMENT EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:601
CREATE TRIGGER merge_asi AFTER INSERT ON target FOR EACH STATEMENT EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:602
CREATE TRIGGER merge_asu AFTER UPDATE ON target FOR EACH STATEMENT EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:603
CREATE TRIGGER merge_asd AFTER DELETE ON target FOR EACH STATEMENT EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:604
CREATE TRIGGER merge_bri BEFORE INSERT ON target FOR EACH ROW EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:605
CREATE TRIGGER merge_bru BEFORE UPDATE ON target FOR EACH ROW EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:606
CREATE TRIGGER merge_brd BEFORE DELETE ON target FOR EACH ROW EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:607
CREATE TRIGGER merge_ari AFTER INSERT ON target FOR EACH ROW EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:608
CREATE TRIGGER merge_aru AFTER UPDATE ON target FOR EACH ROW EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:609
CREATE TRIGGER merge_ard AFTER DELETE ON target FOR EACH ROW EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:613
UPDATE target SET balance = 0 WHERE tid = 3;
--#
-- source: merge.sql:615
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
-- source: merge.sql:628
create or replace function skip_merge_op() returns trigger
language plpgsql as
$$
BEGIN
	RETURN NULL;
END;
$$;
--#
-- source: merge.sql:636
SELECT * FROM target full outer join source on (sid = tid);
--#
-- source: merge.sql:637
create trigger merge_skip BEFORE INSERT OR UPDATE or DELETE
  ON target FOR EACH ROW EXECUTE FUNCTION skip_merge_op();
--#
-- source: merge.sql:658
SELECT * FROM target FULL OUTER JOIN source ON (sid = tid);
--#
-- source: merge.sql:659
DROP TRIGGER merge_skip ON target;
--#
-- source: merge.sql:660
DROP FUNCTION skip_merge_op();
--#
-- source: merge.sql:678
MERGE INTO target t
USING (SELECT 9 AS sid, 57 AS delta) AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT (tid, balance) VALUES (s.sid, s.delta);
--#
-- source: merge.sql:688
MERGE INTO target t
USING (SELECT sid, delta FROM source WHERE delta > 0) AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT (tid, balance) VALUES (s.sid, s.delta);
--#
-- source: merge.sql:697
MERGE INTO target t
USING (SELECT sid, delta as newname FROM source WHERE delta > 0) AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT (tid, balance) VALUES (s.sid, s.newname);
--#
-- source: merge.sql:707
MERGE INTO target t1
USING target t2
ON t1.tid = t2.tid
WHEN MATCHED THEN
	UPDATE SET balance = t1.balance + t2.balance
WHEN NOT MATCHED THEN
	INSERT VALUES (t2.tid, t2.balance);
--#
-- source: merge.sql:718
MERGE INTO target t
USING (SELECT tid as sid, balance as delta FROM target WHERE balance > 0) AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT (tid, balance) VALUES (s.sid, s.delta);
--#
-- source: merge.sql:727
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
-- source: merge.sql:742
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
-- source: merge.sql:760
SELECT merge_func(3, 4);
--#
-- source: merge.sql:766
prepare foom as merge into target t using (select 1 as sid) s on (t.tid = s.sid) when matched then update set balance = 1;
--#
-- source: merge.sql:767
execute foom;
--#
-- source: merge.sql:772
PREPARE foom2 (integer, integer) AS
MERGE INTO target t
USING (SELECT 1) s
ON t.tid = $1
WHEN MATCHED THEN
UPDATE SET balance = $2;
--#
-- source: merge.sql:779
execute foom2 (1, 1);
--#
-- source: merge.sql:785
CREATE TABLE sq_target (tid integer NOT NULL, balance integer)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:787
CREATE TABLE sq_source (delta integer, sid integer, balance integer DEFAULT 0)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:790
INSERT INTO sq_target(tid, balance) VALUES (1,100), (2,200), (3,300);
--#
-- source: merge.sql:791
INSERT INTO sq_source(sid, delta) VALUES (1,10), (2,20), (4,40);
--#
-- source: merge.sql:794
MERGE INTO sq_target t
USING (SELECT * FROM sq_source) s
ON tid = sid
WHEN MATCHED AND t.balance > delta THEN
	UPDATE SET balance = t.balance + delta;
--#
-- source: merge.sql:799
SELECT * FROM sq_target;
--#
-- source: merge.sql:803
CREATE VIEW v AS SELECT * FROM sq_source WHERE sid < 2;
--#
-- source: merge.sql:806
MERGE INTO sq_target
USING v
ON tid = sid
WHEN MATCHED THEN
    UPDATE SET balance = v.balance + delta;
--#
-- source: merge.sql:816
MERGE INTO sq_target
USING v
ON tid = sid
WHEN MATCHED AND tid > 2 THEN
    UPDATE SET balance = balance + delta
WHEN NOT MATCHED THEN
	INSERT (balance, tid) VALUES (balance + delta, sid)
WHEN MATCHED AND tid < 2 THEN
	DELETE;
--#
-- source: merge.sql:828
INSERT INTO sq_source (sid, balance, delta) VALUES (-1, -1, -10);
--#
-- source: merge.sql:829
MERGE INTO sq_target t
USING v
ON tid = sid
WHEN MATCHED AND tid > 2 THEN
    UPDATE SET balance = t.balance + delta
WHEN NOT MATCHED THEN
	INSERT (balance, tid) VALUES (balance + delta, sid)
WHEN MATCHED AND tid < 2 THEN
	DELETE;
--#
-- source: merge.sql:844
WITH targq AS (
	SELECT * FROM v
)
MERGE INTO sq_target t
USING v
ON tid = sid
WHEN MATCHED AND tid > 2 THEN
    UPDATE SET balance = t.balance + delta
WHEN NOT MATCHED THEN
	INSERT (balance, tid) VALUES (balance + delta, sid)
WHEN MATCHED AND tid < 2 THEN
	DELETE;
--#
-- source: merge.sql:861
MERGE INTO sq_target t
USING v
ON tid = sid
WHEN MATCHED AND tid > 2 THEN
    UPDATE SET balance = t.balance + delta
WHEN NOT MATCHED THEN
	INSERT (balance, tid) VALUES (balance + delta, sid)
WHEN MATCHED AND tid < 2 THEN
	DELETE
RETURNING *;
--#
-- source: merge.sql:874
CREATE TABLE ex_mtarget (a int, b int)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:876
CREATE TABLE ex_msource (a int, b int)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:878
INSERT INTO ex_mtarget SELECT i, i*10 FROM generate_series(1,100,2) i;
--#
-- source: merge.sql:879
INSERT INTO ex_msource SELECT i, i*10 FROM generate_series(1,100,1) i;
--#
-- source: merge.sql:881
CREATE FUNCTION explain_merge(query text) RETURNS SETOF text
LANGUAGE plpgsql AS
$$
DECLARE ln text;
BEGIN
    FOR ln IN
        EXECUTE 'explain (analyze, timing off, summary off, costs off) ' ||
		  query
    LOOP
        ln := regexp_replace(ln, '(Memory( Usage)?|Buckets|Batches): \S*',  '\1: xxx', 'g');
        RETURN NEXT ln;
    END LOOP;
END;
$$;
--#
-- source: merge.sql:897
SELECT explain_merge('
MERGE INTO ex_mtarget t USING ex_msource s ON t.a = s.a
WHEN MATCHED THEN
	UPDATE SET b = t.b + 1');
--#
-- source: merge.sql:903
SELECT explain_merge('
MERGE INTO ex_mtarget t USING ex_msource s ON t.a = s.a
WHEN MATCHED AND t.a < 10 THEN
	UPDATE SET b = t.b + 1');
--#
-- source: merge.sql:909
SELECT explain_merge('
MERGE INTO ex_mtarget t USING ex_msource s ON t.a = s.a
WHEN MATCHED AND t.a < 10 THEN
	UPDATE SET b = t.b + 1
WHEN MATCHED AND t.a >= 10 AND t.a <= 20 THEN
	DELETE');
--#
-- source: merge.sql:917
SELECT explain_merge('
MERGE INTO ex_mtarget t USING ex_msource s ON t.a = s.a
WHEN NOT MATCHED AND s.a < 10 THEN
	INSERT VALUES (a, b)');
--#
-- source: merge.sql:923
SELECT explain_merge('
MERGE INTO ex_mtarget t USING ex_msource s ON t.a = s.a
WHEN MATCHED AND t.a < 10 THEN
	UPDATE SET b = t.b + 1
WHEN MATCHED AND t.a >= 30 AND t.a <= 40 THEN
	DELETE
WHEN NOT MATCHED AND s.a < 20 THEN
	INSERT VALUES (a, b)');
--#
-- source: merge.sql:933
SELECT explain_merge('
MERGE INTO ex_mtarget t USING ex_msource s ON t.a = s.a AND t.a < -1000
WHEN MATCHED AND t.a < 10 THEN
	DO NOTHING');
--#
-- source: merge.sql:938
DROP TABLE ex_msource, ex_mtarget;
--#
-- source: merge.sql:939
DROP FUNCTION explain_merge(text);
--#
-- source: merge.sql:943
MERGE INTO sq_target t
USING v
ON tid = sid
WHEN MATCHED THEN
    UPDATE SET balance = (SELECT count(*) FROM sq_target);
--#
-- source: merge.sql:948
SELECT * FROM sq_target WHERE tid = 1;
--#
-- source: merge.sql:952
MERGE INTO sq_target t
USING v
ON tid = sid
WHEN MATCHED AND (SELECT count(*) > 0 FROM sq_target) THEN
    UPDATE SET balance = 42;
--#
-- source: merge.sql:961
MERGE INTO sq_target t
USING v
ON tid = sid AND (SELECT count(*) > 0 FROM sq_target)
WHEN MATCHED THEN
    UPDATE SET balance = 42;
--#
-- source: merge.sql:969
DROP TABLE sq_target, sq_source CASCADE;
--#
-- source: merge.sql:971
CREATE TABLE pa_target (tid integer, balance float, val text)
	PARTITION BY LIST (tid);
--#
-- source: merge.sql:974
CREATE TABLE part1 PARTITION OF pa_target FOR VALUES IN (1,4)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:976
CREATE TABLE part2 PARTITION OF pa_target FOR VALUES IN (2,5,6)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:978
CREATE TABLE part3 PARTITION OF pa_target FOR VALUES IN (3,8,9)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:980
CREATE TABLE part4 PARTITION OF pa_target DEFAULT
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:983
CREATE TABLE pa_source (sid integer, delta float);
--#
-- source: merge.sql:985
INSERT INTO pa_source SELECT id, id * 10  FROM generate_series(1,14) AS id;
--#
-- source: merge.sql:987
INSERT INTO pa_target SELECT id, id * 100, 'initial' FROM generate_series(1,14,2) AS id;
--#
-- source: merge.sql:991
MERGE INTO pa_target t
  USING pa_source s
  ON t.tid = s.sid
  WHEN MATCHED THEN
    UPDATE SET balance = balance + delta, val = val || ' updated by merge'
  WHEN NOT MATCHED THEN
    INSERT VALUES (sid, delta, 'inserted by merge');
--#
-- source: merge.sql:998
SELECT * FROM pa_target ORDER BY tid;
--#
-- source: merge.sql:1003
MERGE INTO pa_target t
  USING pa_source s
  ON t.tid = s.sid AND tid = 1
  WHEN MATCHED THEN
    UPDATE SET balance = balance + delta, val = val || ' updated by merge'
  WHEN NOT MATCHED THEN
    INSERT VALUES (sid, delta, 'inserted by merge');
--#
-- source: merge.sql:1015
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
    INSERT VALUES (sid, delta, 'inserted by merge');
IF FOUND THEN
  GET DIAGNOSTICS result := ROW_COUNT;
END IF;
RETURN result;
END;
$$;
--#
-- source: merge.sql:1032
SELECT merge_func();
--#
-- source: merge.sql:1036
DROP TABLE pa_target CASCADE;
--#
-- source: merge.sql:1043
CREATE TABLE part1 (tid integer, balance float, val text)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1045
CREATE TABLE part2 (balance float, tid integer, val text)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1047
CREATE TABLE part3 (tid integer, balance float, val text)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1049
CREATE TABLE part4 (extraid text, tid integer, balance float, val text)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1051
ALTER TABLE part4 DROP COLUMN extraid;
--#
-- source: merge.sql:1053
ALTER TABLE pa_target ATTACH PARTITION part1 FOR VALUES IN (1,4);
--#
-- source: merge.sql:1054
ALTER TABLE pa_target ATTACH PARTITION part2 FOR VALUES IN (2,5,6);
--#
-- source: merge.sql:1055
ALTER TABLE pa_target ATTACH PARTITION part3 FOR VALUES IN (3,8,9);
--#
-- source: merge.sql:1056
ALTER TABLE pa_target ATTACH PARTITION part4 DEFAULT;
--#
-- source: merge.sql:1083
MERGE INTO pa_target t
  USING pa_source s
  ON t.tid = s.sid AND tid IN (1, 5)
  WHEN MATCHED AND tid % 5 = 0 THEN DELETE
  WHEN MATCHED THEN
    UPDATE SET balance = balance + delta, val = val || ' updated by merge'
  WHEN NOT MATCHED THEN
    INSERT VALUES (sid, delta, 'inserted by merge');
--#
-- source: merge.sql:1116
CREATE FUNCTION trig_fn() RETURNS trigger LANGUAGE plpgsql AS
  $$ BEGIN RETURN NULL; END; $$;
--#
-- source: merge.sql:1118
CREATE TRIGGER del_trig BEFORE DELETE ON pa_target
  FOR EACH ROW EXECUTE PROCEDURE trig_fn();
--#
-- source: merge.sql:1142
CREATE TRIGGER ins_trig BEFORE INSERT ON pa_target
  FOR EACH ROW EXECUTE PROCEDURE trig_fn();
--#
-- source: merge.sql:1164
ALTER TABLE pa_target ENABLE ROW LEVEL SECURITY;
--#
-- source: merge.sql:1165
ALTER TABLE pa_target FORCE ROW LEVEL SECURITY;
--#
-- source: merge.sql:1166
CREATE POLICY pa_target_pol ON pa_target USING (tid != 0);
--#
-- source: merge.sql:1167
MERGE INTO pa_target t
  USING pa_source s
  ON t.tid = s.sid AND t.tid IN (1,2,3,4)
  WHEN MATCHED THEN
    UPDATE SET tid = tid - 1;
--#
-- source: merge.sql:1174
DROP TABLE pa_source;
--#
-- source: merge.sql:1178
CREATE TABLE pa_target (logts timestamp, tid integer, balance float, val text)
	PARTITION BY RANGE (logts);
--#
-- source: merge.sql:1181
CREATE TABLE part_m01 PARTITION OF pa_target
	FOR VALUES FROM ('2017-01-01') TO ('2017-02-01')
	PARTITION BY LIST (tid);
--#
-- source: merge.sql:1184
CREATE TABLE part_m01_odd PARTITION OF part_m01
	FOR VALUES IN (1,3,5,7,9) WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1186
CREATE TABLE part_m01_even PARTITION OF part_m01
	FOR VALUES IN (2,4,6,8) WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1188
CREATE TABLE part_m02 PARTITION OF pa_target
	FOR VALUES FROM ('2017-02-01') TO ('2017-03-01')
	PARTITION BY LIST (tid);
--#
-- source: merge.sql:1191
CREATE TABLE part_m02_odd PARTITION OF part_m02
	FOR VALUES IN (1,3,5,7,9) WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1193
CREATE TABLE part_m02_even PARTITION OF part_m02
	FOR VALUES IN (2,4,6,8) WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1196
CREATE TABLE pa_source (sid integer, delta float)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1201
INSERT INTO pa_target SELECT '2017-01-31', id, id * 100, 'initial' FROM generate_series(1,9,3) AS id;
--#
-- source: merge.sql:1202
INSERT INTO pa_target SELECT '2017-02-28', id, id * 100, 'initial' FROM generate_series(2,9,3) AS id;
--#
-- source: merge.sql:1206
MERGE INTO pa_target t
  USING (SELECT '2017-01-15' AS slogts, * FROM pa_source WHERE sid < 10) s
  ON t.tid = s.sid
  WHEN MATCHED THEN
    UPDATE SET balance = balance + delta, val = val || ' updated by merge'
  WHEN NOT MATCHED THEN
    INSERT VALUES (slogts::timestamp, sid, delta, 'inserted by merge');
--#
-- source: merge.sql:1221
CREATE TABLE pa_target (tid integer PRIMARY KEY) PARTITION BY LIST (tid);
--#
-- source: merge.sql:1222
CREATE TABLE pa_targetp PARTITION OF pa_target DEFAULT;
--#
-- source: merge.sql:1223
CREATE TABLE pa_source (sid integer);
--#
-- source: merge.sql:1225
INSERT INTO pa_source VALUES (1), (2);
--#
-- source: merge.sql:1227
EXPLAIN (VERBOSE, COSTS OFF)
MERGE INTO pa_target t USING pa_source s ON t.tid = s.sid
  WHEN NOT MATCHED THEN INSERT VALUES (s.sid);
--#
-- source: merge.sql:1231
MERGE INTO pa_target t USING pa_source s ON t.tid = s.sid
  WHEN NOT MATCHED THEN INSERT VALUES (s.sid);
--#
-- source: merge.sql:1234
TABLE pa_target;
--#
-- source: merge.sql:1239
DROP TABLE pa_targetp;
--#
-- source: merge.sql:1253
CREATE TABLE cj_target (tid integer, balance float, val text)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1255
CREATE TABLE cj_source1 (sid1 integer, scat integer, delta integer)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1257
CREATE TABLE cj_source2 (sid2 integer, sval text)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1259
INSERT INTO cj_source1 VALUES (1, 10, 100);
--#
-- source: merge.sql:1260
INSERT INTO cj_source1 VALUES (1, 20, 200);
--#
-- source: merge.sql:1261
INSERT INTO cj_source1 VALUES (2, 20, 300);
--#
-- source: merge.sql:1262
INSERT INTO cj_source1 VALUES (3, 10, 400);
--#
-- source: merge.sql:1263
INSERT INTO cj_source2 VALUES (1, 'initial source2');
--#
-- source: merge.sql:1264
INSERT INTO cj_source2 VALUES (2, 'initial source2');
--#
-- source: merge.sql:1265
INSERT INTO cj_source2 VALUES (3, 'initial source2');
--#
-- source: merge.sql:1268
MERGE INTO cj_target t
USING cj_source1 s1
	INNER JOIN cj_source2 s2 ON sid1 = sid2
ON t.tid = sid1
WHEN NOT MATCHED THEN
	INSERT VALUES (sid1, delta, sval);
--#
-- source: merge.sql:1276
MERGE INTO cj_target t
USING cj_source2 s2
	INNER JOIN cj_source1 s1 ON sid1 = sid2 AND scat = 20
ON t.tid = sid1
WHEN NOT MATCHED THEN
	INSERT VALUES (sid2, delta, sval)
WHEN MATCHED THEN
	DELETE;
--#
-- source: merge.sql:1286
MERGE INTO cj_target t
USING cj_source2 s2
	INNER JOIN cj_source1 s1 ON sid1 = sid2
ON t.tid = sid1
WHEN NOT MATCHED THEN
	INSERT VALUES (sid2, delta + scat, sval)
WHEN MATCHED THEN
	UPDATE SET val = val || ' updated by merge';
--#
-- source: merge.sql:1295
MERGE INTO cj_target t
USING cj_source2 s2
	INNER JOIN cj_source1 s1 ON sid1 = sid2 AND scat = 20
ON t.tid = sid1
WHEN MATCHED THEN
	UPDATE SET val = val || ' ' || delta::text;
--#
-- source: merge.sql:1302
SELECT * FROM cj_target;
--#
-- source: merge.sql:1305
MERGE INTO cj_target t
USING (SELECT *, 'join input'::text AS phv FROM cj_source1) fj
	FULL JOIN cj_source2 fj2 ON fj.scat = fj2.sid2 * 10
ON t.tid = fj.scat
WHEN NOT MATCHED THEN
	INSERT (tid, balance, val) VALUES (fj.scat, fj.delta, fj.phv);
--#
-- source: merge.sql:1314
ALTER TABLE cj_source1 RENAME COLUMN sid1 TO sid;
--#
-- source: merge.sql:1315
ALTER TABLE cj_source2 RENAME COLUMN sid2 TO sid;
--#
-- source: merge.sql:1317
TRUNCATE cj_target;
--#
-- source: merge.sql:1319
MERGE INTO cj_target t
USING cj_source1 s1
	INNER JOIN cj_source2 s2 ON s1.sid = s2.sid
ON t.tid = s1.sid
WHEN NOT MATCHED THEN
	INSERT VALUES (s2.sid, delta, sval);
--#
-- source: merge.sql:1326
DROP TABLE cj_source2, cj_source1, cj_target;
--#
-- source: merge.sql:1329
CREATE TABLE fs_target (a int, b int, c text)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1331
MERGE INTO fs_target t
USING generate_series(1,100,1) AS id
ON t.a = id
WHEN MATCHED THEN
	UPDATE SET b = b + id
WHEN NOT MATCHED THEN
	INSERT VALUES (id, -1);
--#
-- source: merge.sql:1339
MERGE INTO fs_target t
USING generate_series(1,100,2) AS id
ON t.a = id
WHEN MATCHED THEN
	UPDATE SET b = b + id, c = 'updated '|| id.*::text
WHEN NOT MATCHED THEN
	INSERT VALUES (id, -1, 'inserted ' || id.*::text);
--#
-- source: merge.sql:1347
SELECT count(*) FROM fs_target;
--#
-- source: merge.sql:1348
DROP TABLE fs_target;
--#
-- source: merge.sql:1354
CREATE TABLE measurement (
    city_id         int not null,
    logdate         date not null,
    peaktemp        int,
    unitsales       int
) WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1360
CREATE TABLE measurement_y2006m02 (
    CHECK ( logdate >= DATE '2006-02-01' AND logdate < DATE '2006-03-01' )
) INHERITS (measurement) WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1363
CREATE TABLE measurement_y2006m03 (
    CHECK ( logdate >= DATE '2006-03-01' AND logdate < DATE '2006-04-01' )
) INHERITS (measurement) WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1366
CREATE TABLE measurement_y2007m01 (
    filler          text,
    peaktemp        int,
    logdate         date not null,
    city_id         int not null,
    unitsales       int
    CHECK ( logdate >= DATE '2007-01-01' AND logdate < DATE '2007-02-01')
) WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1374
ALTER TABLE measurement_y2007m01 DROP COLUMN filler;
--#
-- source: merge.sql:1375
ALTER TABLE measurement_y2007m01 INHERIT measurement;
--#
-- source: merge.sql:1376
INSERT INTO measurement VALUES (0, '2005-07-21', 5, 15);
--#
-- source: merge.sql:1378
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
-- source: merge.sql:1397
CREATE TRIGGER insert_measurement_trigger
    BEFORE INSERT ON measurement
    FOR EACH ROW EXECUTE PROCEDURE measurement_insert_trigger();
--#
-- source: merge.sql:1400
INSERT INTO measurement VALUES (1, '2006-02-10', 35, 10);
--#
-- source: merge.sql:1401
INSERT INTO measurement VALUES (1, '2006-02-16', 45, 20);
--#
-- source: merge.sql:1402
INSERT INTO measurement VALUES (1, '2006-03-17', 25, 10);
--#
-- source: merge.sql:1403
INSERT INTO measurement VALUES (1, '2006-03-27', 15, 40);
--#
-- source: merge.sql:1404
INSERT INTO measurement VALUES (1, '2007-01-15', 10, 10);
--#
-- source: merge.sql:1405
INSERT INTO measurement VALUES (1, '2007-01-17', 10, 10);
--#
-- source: merge.sql:1407
SELECT tableoid::regclass, * FROM measurement ORDER BY city_id, logdate;
--#
-- source: merge.sql:1409
CREATE TABLE new_measurement (LIKE measurement) WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1410
INSERT INTO new_measurement VALUES (0, '2005-07-21', 25, 20);
--#
-- source: merge.sql:1411
INSERT INTO new_measurement VALUES (1, '2006-03-01', 20, 10);
--#
-- source: merge.sql:1412
INSERT INTO new_measurement VALUES (1, '2006-02-16', 50, 10);
--#
-- source: merge.sql:1413
INSERT INTO new_measurement VALUES (2, '2006-02-10', 20, 20);
--#
-- source: merge.sql:1414
INSERT INTO new_measurement VALUES (1, '2006-03-27', NULL, NULL);
--#
-- source: merge.sql:1415
INSERT INTO new_measurement VALUES (1, '2007-01-17', NULL, NULL);
--#
-- source: merge.sql:1416
INSERT INTO new_measurement VALUES (1, '2007-01-15', 5, NULL);
--#
-- source: merge.sql:1417
INSERT INTO new_measurement VALUES (1, '2007-01-16', 10, 10);
--#
-- source: merge.sql:1420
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
-- source: merge.sql:1431
SELECT tableoid::regclass, * FROM measurement ORDER BY city_id, logdate, peaktemp;
--#
-- source: merge.sql:1434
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
-- source: merge.sql:1448
MERGE INTO new_measurement nm
 USING ONLY measurement m ON
      (nm.city_id = m.city_id and nm.logdate=m.logdate)
WHEN MATCHED THEN DELETE;
--#
-- source: merge.sql:1453
SELECT * FROM new_measurement ORDER BY city_id, logdate;
--#
-- source: merge.sql:1456
MERGE INTO new_measurement nm
 USING measurement m ON
      (nm.city_id = m.city_id and nm.logdate=m.logdate)
WHEN MATCHED THEN DELETE;
--#
-- source: merge.sql:1463
DROP TABLE measurement, new_measurement CASCADE;
--#
-- source: merge.sql:1464
DROP FUNCTION measurement_insert_trigger();
--#
-- source: merge.sql:1469
DROP TABLE target, target2;
--#
-- source: merge.sql:1470
DROP TABLE source, source2;
--#
-- source: merge.sql:1471
DROP FUNCTION merge_trigfunc();
--#
-- source: merge.sql:1472
DROP USER regress_merge_privs;
--#
-- source: merge.sql:1473
DROP USER regress_merge_no_privs;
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
-- source: returning.sql:137
CREATE TEMP TABLE joinme (f2j text, other int);
--#
-- source: returning.sql:138
INSERT INTO joinme VALUES('more', 12345);
--#
-- source: returning.sql:139
INSERT INTO joinme VALUES('zoo2', 54321);
--#
-- source: returning.sql:140
INSERT INTO joinme VALUES('other', 0);
--#
-- source: returning.sql:142
CREATE TEMP VIEW joinview AS
  SELECT foo.*, other FROM foo JOIN joinme ON (f2 = f2j);
--#
-- source: returning.sql:145
SELECT * FROM joinview;
--#
-- source: returning.sql:147
CREATE RULE joinview_u AS ON UPDATE TO joinview DO INSTEAD
  UPDATE foo SET f1 = new.f1, f3 = new.f3
    FROM joinme WHERE f2 = f2j AND f2 = old.f2
    RETURNING foo.*, other;
--#
-- source: returning.sql:152
UPDATE joinview SET f1 = f1 + 1 WHERE f3 = 57 RETURNING *, other + 1;
--#
-- source: returning.sql:159
INSERT INTO foo AS bar DEFAULT VALUES RETURNING *;
--#
-- source: returning.sql:160
INSERT INTO foo AS bar DEFAULT VALUES RETURNING foo.*;
--#
-- source: returning.sql:161
INSERT INTO foo AS bar DEFAULT VALUES RETURNING bar.*;
--#
-- source: returning.sql:162
INSERT INTO foo AS bar DEFAULT VALUES RETURNING bar.f3;
--#
-- source: sqljson.sql:2
SELECT JSON_OBJECT();
--#
-- source: sqljson.sql:3
SELECT JSON_OBJECT(RETURNING json);
--#
-- source: sqljson.sql:4
SELECT JSON_OBJECT(RETURNING json FORMAT JSON);
--#
-- source: sqljson.sql:5
SELECT JSON_OBJECT(RETURNING jsonb);
--#
-- source: sqljson.sql:6
SELECT JSON_OBJECT(RETURNING jsonb FORMAT JSON);
--#
-- source: sqljson.sql:7
SELECT JSON_OBJECT(RETURNING text);
--#
-- source: sqljson.sql:8
SELECT JSON_OBJECT(RETURNING text FORMAT JSON);
--#
-- source: sqljson.sql:9
SELECT JSON_OBJECT(RETURNING text FORMAT JSON ENCODING UTF8);
--#
-- source: sqljson.sql:10
SELECT JSON_OBJECT(RETURNING text FORMAT JSON ENCODING INVALID_ENCODING);
--#
-- source: sqljson.sql:11
SELECT JSON_OBJECT(RETURNING bytea);
--#
-- source: sqljson.sql:12
SELECT JSON_OBJECT(RETURNING bytea FORMAT JSON);
--#
-- source: sqljson.sql:13
SELECT JSON_OBJECT(RETURNING bytea FORMAT JSON ENCODING UTF8);
--#
-- source: sqljson.sql:14
SELECT JSON_OBJECT(RETURNING bytea FORMAT JSON ENCODING UTF16);
--#
-- source: sqljson.sql:15
SELECT JSON_OBJECT(RETURNING bytea FORMAT JSON ENCODING UTF32);
--#
-- source: sqljson.sql:17
SELECT JSON_OBJECT('foo': NULL::int FORMAT JSON);
--#
-- source: sqljson.sql:18
SELECT JSON_OBJECT('foo': NULL::int FORMAT JSON ENCODING UTF8);
--#
-- source: sqljson.sql:19
SELECT JSON_OBJECT('foo': NULL::json FORMAT JSON);
--#
-- source: sqljson.sql:20
SELECT JSON_OBJECT('foo': NULL::json FORMAT JSON ENCODING UTF8);
--#
-- source: sqljson.sql:21
SELECT JSON_OBJECT('foo': NULL::jsonb FORMAT JSON);
--#
-- source: sqljson.sql:22
SELECT JSON_OBJECT('foo': NULL::jsonb FORMAT JSON ENCODING UTF8);
--#
-- source: sqljson.sql:24
SELECT JSON_OBJECT(NULL: 1);
--#
-- source: sqljson.sql:25
SELECT JSON_OBJECT('a': 2 + 3);
--#
-- source: sqljson.sql:26
SELECT JSON_OBJECT('a' VALUE 2 + 3);
--#
-- source: sqljson.sql:28
SELECT JSON_OBJECT('a' || 2: 1);
--#
-- source: sqljson.sql:29
SELECT JSON_OBJECT(('a' || 2) VALUE 1);
--#
-- source: sqljson.sql:32
SELECT JSON_OBJECT('a': 2::text);
--#
-- source: sqljson.sql:33
SELECT JSON_OBJECT('a' VALUE 2::text);
--#
-- source: sqljson.sql:35
SELECT JSON_OBJECT(1::text: 2);
--#
-- source: sqljson.sql:36
SELECT JSON_OBJECT((1::text) VALUE 2);
--#
-- source: sqljson.sql:39
SELECT JSON_OBJECT(json '[1]': 123);
--#
-- source: sqljson.sql:40
SELECT JSON_OBJECT(ARRAY[1,2,3]: 'aaa');
--#
-- source: sqljson.sql:42
SELECT JSON_OBJECT(
	'a': '123',
	1.23: 123,
	'c': json '[ 1,true,{ } ]',
	'd': jsonb '{ "x" : 123.45 }'
);
--#
-- source: sqljson.sql:49
SELECT JSON_OBJECT(
	'a': '123',
	1.23: 123,
	'c': json '[ 1,true,{ } ]',
	'd': jsonb '{ "x" : 123.45 }'
	RETURNING jsonb
);
--#
-- source: sqljson.sql:65
SELECT JSON_OBJECT('a': '123', 'b': JSON_OBJECT('a': 111, 'b': 'aaa'));
--#
-- source: sqljson.sql:66
SELECT JSON_OBJECT('a': '123', 'b': JSON_OBJECT('a': 111, 'b': 'aaa' RETURNING jsonb));
--#
-- source: sqljson.sql:68
SELECT JSON_OBJECT('a': JSON_OBJECT('b': 1 RETURNING text));
--#
-- source: sqljson.sql:69
SELECT JSON_OBJECT('a': JSON_OBJECT('b': 1 RETURNING text) FORMAT JSON);
--#
-- source: sqljson.sql:70
SELECT JSON_OBJECT('a': JSON_OBJECT('b': 1 RETURNING bytea));
--#
-- source: sqljson.sql:71
SELECT JSON_OBJECT('a': JSON_OBJECT('b': 1 RETURNING bytea) FORMAT JSON);
--#
-- source: sqljson.sql:73
SELECT JSON_OBJECT('a': '1', 'b': NULL, 'c': 2);
--#
-- source: sqljson.sql:74
SELECT JSON_OBJECT('a': '1', 'b': NULL, 'c': 2 NULL ON NULL);
--#
-- source: sqljson.sql:75
SELECT JSON_OBJECT('a': '1', 'b': NULL, 'c': 2 ABSENT ON NULL);
--#
-- source: sqljson.sql:77
SELECT JSON_OBJECT(1: 1, '1': NULL WITH UNIQUE);
--#
-- source: sqljson.sql:78
SELECT JSON_OBJECT(1: 1, '1': NULL ABSENT ON NULL WITH UNIQUE);
--#
-- source: sqljson.sql:79
SELECT JSON_OBJECT(1: 1, '1': NULL NULL ON NULL WITH UNIQUE RETURNING jsonb);
--#
-- source: sqljson.sql:80
SELECT JSON_OBJECT(1: 1, '1': NULL ABSENT ON NULL WITH UNIQUE RETURNING jsonb);
--#
-- source: sqljson.sql:82
SELECT JSON_OBJECT(1: 1, '2': NULL, '1': 1 NULL ON NULL WITH UNIQUE);
--#
-- source: sqljson.sql:83
SELECT JSON_OBJECT(1: 1, '2': NULL, '1': 1 ABSENT ON NULL WITH UNIQUE);
--#
-- source: sqljson.sql:84
SELECT JSON_OBJECT(1: 1, '2': NULL, '1': 1 ABSENT ON NULL WITHOUT UNIQUE);
--#
-- source: sqljson.sql:85
SELECT JSON_OBJECT(1: 1, '2': NULL, '1': 1 ABSENT ON NULL WITH UNIQUE RETURNING jsonb);
--#
-- source: sqljson.sql:86
SELECT JSON_OBJECT(1: 1, '2': NULL, '1': 1 ABSENT ON NULL WITHOUT UNIQUE RETURNING jsonb);
--#
-- source: sqljson.sql:87
SELECT JSON_OBJECT(1: 1, '2': NULL, '3': 1, 4: NULL, '5': 'a' ABSENT ON NULL WITH UNIQUE RETURNING jsonb);
--#
-- source: sqljson.sql:91
SELECT JSON_ARRAY();
--#
-- source: sqljson.sql:92
SELECT JSON_ARRAY(RETURNING json);
--#
-- source: sqljson.sql:93
SELECT JSON_ARRAY(RETURNING json FORMAT JSON);
--#
-- source: sqljson.sql:94
SELECT JSON_ARRAY(RETURNING jsonb);
--#
-- source: sqljson.sql:95
SELECT JSON_ARRAY(RETURNING jsonb FORMAT JSON);
--#
-- source: sqljson.sql:96
SELECT JSON_ARRAY(RETURNING text);
--#
-- source: sqljson.sql:97
SELECT JSON_ARRAY(RETURNING text FORMAT JSON);
--#
-- source: sqljson.sql:98
SELECT JSON_ARRAY(RETURNING text FORMAT JSON ENCODING UTF8);
--#
-- source: sqljson.sql:99
SELECT JSON_ARRAY(RETURNING text FORMAT JSON ENCODING INVALID_ENCODING);
--#
-- source: sqljson.sql:100
SELECT JSON_ARRAY(RETURNING bytea);
--#
-- source: sqljson.sql:101
SELECT JSON_ARRAY(RETURNING bytea FORMAT JSON);
--#
-- source: sqljson.sql:102
SELECT JSON_ARRAY(RETURNING bytea FORMAT JSON ENCODING UTF8);
--#
-- source: sqljson.sql:103
SELECT JSON_ARRAY(RETURNING bytea FORMAT JSON ENCODING UTF16);
--#
-- source: sqljson.sql:104
SELECT JSON_ARRAY(RETURNING bytea FORMAT JSON ENCODING UTF32);
--#
-- source: sqljson.sql:106
SELECT JSON_ARRAY('aaa', 111, true, array[1,2,3], NULL, json '{"a": [1]}', jsonb '["a",3]');
--#
-- source: sqljson.sql:108
SELECT JSON_ARRAY('a',  NULL, 'b' NULL   ON NULL);
--#
-- source: sqljson.sql:109
SELECT JSON_ARRAY('a',  NULL, 'b' ABSENT ON NULL);
--#
-- source: sqljson.sql:110
SELECT JSON_ARRAY(NULL, NULL, 'b' ABSENT ON NULL);
--#
-- source: sqljson.sql:111
SELECT JSON_ARRAY('a',  NULL, 'b' NULL   ON NULL RETURNING jsonb);
--#
-- source: sqljson.sql:112
SELECT JSON_ARRAY('a',  NULL, 'b' ABSENT ON NULL RETURNING jsonb);
--#
-- source: sqljson.sql:113
SELECT JSON_ARRAY(NULL, NULL, 'b' ABSENT ON NULL RETURNING jsonb);
--#
-- source: sqljson.sql:115
SELECT JSON_ARRAY(JSON_ARRAY('{ "a" : 123 }' RETURNING text));
--#
-- source: sqljson.sql:116
SELECT JSON_ARRAY(JSON_ARRAY('{ "a" : 123 }' FORMAT JSON RETURNING text));
--#
-- source: sqljson.sql:117
SELECT JSON_ARRAY(JSON_ARRAY('{ "a" : 123 }' FORMAT JSON RETURNING text) FORMAT JSON);
--#
-- source: sqljson.sql:119
SELECT JSON_ARRAY(SELECT i FROM (VALUES (1), (2), (NULL), (4)) foo(i));
--#
-- source: sqljson.sql:120
SELECT JSON_ARRAY(SELECT i FROM (VALUES (NULL::int[]), ('{1,2}'), (NULL), (NULL), ('{3,4}'), (NULL)) foo(i));
--#
-- source: sqljson.sql:121
SELECT JSON_ARRAY(SELECT i FROM (VALUES (NULL::int[]), ('{1,2}'), (NULL), (NULL), ('{3,4}'), (NULL)) foo(i) RETURNING jsonb);
--#
-- source: sqljson.sql:124
SELECT JSON_ARRAY(SELECT i FROM (VALUES (3), (1), (NULL), (2)) foo(i) ORDER BY i);
--#
-- source: sqljson.sql:126
SELECT JSON_ARRAY(SELECT FROM (VALUES (1)) foo(i));
--#
-- source: sqljson.sql:127
SELECT JSON_ARRAY(SELECT i, i FROM (VALUES (1)) foo(i));
--#
-- source: sqljson.sql:128
SELECT JSON_ARRAY(SELECT * FROM (VALUES (1, 2)) foo(i, j));
--#
-- source: sqljson.sql:131
SELECT	JSON_ARRAYAGG(i) IS NULL,
		JSON_ARRAYAGG(i RETURNING jsonb) IS NULL
FROM generate_series(1, 0) i;
--#
-- source: sqljson.sql:135
SELECT	JSON_ARRAYAGG(i),
		JSON_ARRAYAGG(i RETURNING jsonb)
FROM generate_series(1, 5) i;
--#
-- source: sqljson.sql:139
SELECT JSON_ARRAYAGG(i ORDER BY i DESC)
FROM generate_series(1, 5) i;
--#
-- source: sqljson.sql:142
SELECT JSON_ARRAYAGG(i::text::json)
FROM generate_series(1, 5) i;
--#
-- source: sqljson.sql:145
SELECT JSON_ARRAYAGG(JSON_ARRAY(i, i + 1 RETURNING text) FORMAT JSON)
FROM generate_series(1, 5) i;
--#
-- source: sqljson.sql:148
SELECT	JSON_ARRAYAGG(NULL),
		JSON_ARRAYAGG(NULL RETURNING jsonb)
FROM generate_series(1, 5);
--#
-- source: sqljson.sql:152
SELECT	JSON_ARRAYAGG(NULL NULL ON NULL),
		JSON_ARRAYAGG(NULL NULL ON NULL RETURNING jsonb)
FROM generate_series(1, 5);
--#
-- source: sqljson.sql:157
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
-- source: sqljson.sql:172
SELECT
	bar, JSON_ARRAYAGG(bar) FILTER (WHERE bar > 2) OVER (PARTITION BY foo.bar % 2)
FROM
	(VALUES (NULL), (3), (1), (NULL), (NULL), (5), (2), (4), (NULL), (5), (4)) foo(bar);
--#
-- source: sqljson.sql:178
SELECT	JSON_OBJECTAGG('key': 1) IS NULL,
		JSON_OBJECTAGG('key': 1 RETURNING jsonb) IS NULL
WHERE FALSE;
--#
-- source: sqljson.sql:182
SELECT JSON_OBJECTAGG(NULL: 1);
--#
-- source: sqljson.sql:184
SELECT JSON_OBJECTAGG(NULL: 1 RETURNING jsonb);
--#
-- source: sqljson.sql:186
SELECT
	JSON_OBJECTAGG(i: i),


	JSON_OBJECTAGG(i: i RETURNING jsonb)
FROM
	generate_series(1, 5) i;
--#
-- source: sqljson.sql:194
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
-- source: sqljson.sql:204
SELECT JSON_OBJECTAGG(k: v WITH UNIQUE KEYS)
FROM (VALUES (1, 1), (1, NULL), (2, 2)) foo(k, v);
--#
-- source: sqljson.sql:207
SELECT JSON_OBJECTAGG(k: v ABSENT ON NULL WITH UNIQUE KEYS)
FROM (VALUES (1, 1), (1, NULL), (2, 2)) foo(k, v);
--#
-- source: sqljson.sql:210
SELECT JSON_OBJECTAGG(k: v ABSENT ON NULL WITH UNIQUE KEYS)
FROM (VALUES (1, 1), (0, NULL), (3, NULL), (2, 2), (4, NULL)) foo(k, v);
--#
-- source: sqljson.sql:213
SELECT JSON_OBJECTAGG(k: v WITH UNIQUE KEYS RETURNING jsonb)
FROM (VALUES (1, 1), (1, NULL), (2, 2)) foo(k, v);
--#
-- source: sqljson.sql:216
SELECT JSON_OBJECTAGG(k: v ABSENT ON NULL WITH UNIQUE KEYS RETURNING jsonb)
FROM (VALUES (1, 1), (1, NULL), (2, 2)) foo(k, v);
--#
-- source: sqljson.sql:220
EXPLAIN (VERBOSE, COSTS OFF)
SELECT JSON_OBJECT('foo' : '1' FORMAT JSON, 'bar' : 'baz' RETURNING json);
--#
-- source: sqljson.sql:223
CREATE VIEW json_object_view AS
SELECT JSON_OBJECT('foo' : '1' FORMAT JSON, 'bar' : 'baz' RETURNING json);
--#
-- source: sqljson.sql:228
DROP VIEW json_object_view;
--#
-- source: sqljson.sql:231
EXPLAIN (VERBOSE, COSTS OFF)
SELECT JSON_ARRAY('1' FORMAT JSON, 2 RETURNING json);
--#
-- source: sqljson.sql:234
CREATE VIEW json_array_view AS
SELECT JSON_ARRAY('1' FORMAT JSON, 2 RETURNING json);
--#
-- source: sqljson.sql:239
DROP VIEW json_array_view;
--#
-- source: sqljson.sql:242
EXPLAIN (VERBOSE, COSTS OFF)
SELECT JSON_OBJECTAGG(i: ('111' || i)::bytea FORMAT JSON WITH UNIQUE RETURNING text) FILTER (WHERE i > 3)
FROM generate_series(1,5) i;
--#
-- source: sqljson.sql:246
EXPLAIN (VERBOSE, COSTS OFF)
SELECT JSON_OBJECTAGG(i: ('111' || i)::bytea FORMAT JSON WITH UNIQUE RETURNING text) OVER (PARTITION BY i % 2)
FROM generate_series(1,5) i;
--#
-- source: sqljson.sql:250
CREATE VIEW json_objectagg_view AS
SELECT JSON_OBJECTAGG(i: ('111' || i)::bytea FORMAT JSON WITH UNIQUE RETURNING text) FILTER (WHERE i > 3)
FROM generate_series(1,5) i;
--#
-- source: sqljson.sql:256
DROP VIEW json_objectagg_view;
--#
-- source: sqljson.sql:259
EXPLAIN (VERBOSE, COSTS OFF)
SELECT JSON_ARRAYAGG(('111' || i)::bytea FORMAT JSON NULL ON NULL RETURNING text) FILTER (WHERE i > 3)
FROM generate_series(1,5) i;
--#
-- source: sqljson.sql:263
EXPLAIN (VERBOSE, COSTS OFF)
SELECT JSON_ARRAYAGG(('111' || i)::bytea FORMAT JSON NULL ON NULL RETURNING text) OVER (PARTITION BY i % 2)
FROM generate_series(1,5) i;
--#
-- source: sqljson.sql:267
CREATE VIEW json_arrayagg_view AS
SELECT JSON_ARRAYAGG(('111' || i)::bytea FORMAT JSON NULL ON NULL RETURNING text) FILTER (WHERE i > 3)
FROM generate_series(1,5) i;
--#
-- source: sqljson.sql:273
DROP VIEW json_arrayagg_view;
--#
-- source: sqljson.sql:276
EXPLAIN (VERBOSE, COSTS OFF)
SELECT JSON_ARRAY(SELECT i FROM (VALUES (1), (2), (NULL), (4)) foo(i) RETURNING jsonb);
--#
-- source: sqljson.sql:279
CREATE VIEW json_array_subquery_view AS
SELECT JSON_ARRAY(SELECT i FROM (VALUES (1), (2), (NULL), (4)) foo(i) RETURNING jsonb);
--#
-- source: sqljson.sql:284
DROP VIEW json_array_subquery_view;
--#
-- source: sqljson.sql:287
SELECT NULL IS JSON;
--#
-- source: sqljson.sql:288
SELECT NULL IS NOT JSON;
--#
-- source: sqljson.sql:289
SELECT NULL::json IS JSON;
--#
-- source: sqljson.sql:290
SELECT NULL::jsonb IS JSON;
--#
-- source: sqljson.sql:291
SELECT NULL::text IS JSON;
--#
-- source: sqljson.sql:292
SELECT NULL::bytea IS JSON;
--#
-- source: sqljson.sql:293
SELECT NULL::int IS JSON;
--#
-- source: sqljson.sql:295
SELECT '' IS JSON;
--#
-- source: sqljson.sql:297
SELECT bytea '\x00' IS JSON;
--#
-- source: sqljson.sql:299
CREATE TABLE test_is_json (js text);
--#
-- source: sqljson.sql:301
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
-- source: sqljson.sql:319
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
-- source: sqljson.sql:332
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
-- source: sqljson.sql:345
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
-- source: sqljson.sql:358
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
-- source: sqljson.sql:372
EXPLAIN (VERBOSE, COSTS OFF)
SELECT '1' IS JSON AS "any", ('1' || i) IS JSON SCALAR AS "scalar", '[]' IS NOT JSON ARRAY AS "array", '{}' IS JSON OBJECT WITH UNIQUE AS "object" FROM generate_series(1, 3) i;
--#
-- source: sqljson.sql:375
CREATE VIEW is_json_view AS
SELECT '1' IS JSON AS "any", ('1' || i) IS JSON SCALAR AS "scalar", '[]' IS NOT JSON ARRAY AS "array", '{}' IS JSON OBJECT WITH UNIQUE AS "object" FROM generate_series(1, 3) i;
--#
-- source: sqljson.sql:380
DROP VIEW is_json_view;
