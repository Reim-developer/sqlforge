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
