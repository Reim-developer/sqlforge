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
