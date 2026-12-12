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
