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
-- source: merge.sql:26
ALTER TABLE target2 OWNER TO regress_merge_no_privs;
--#
-- source: merge.sql:27
ALTER TABLE source2 OWNER TO regress_merge_no_privs;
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
-- source: merge.sql:102
CREATE VIEW tv AS SELECT * FROM target;
--#
-- source: merge.sql:108
DROP VIEW tv;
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
-- source: merge.sql:217
INSERT INTO target SELECT generate_series(1000,2500), 0;
--#
-- source: merge.sql:218
ALTER TABLE target ADD PRIMARY KEY (tid);
--#
-- source: merge.sql:219
ANALYZE target;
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
-- source: merge.sql:379
INSERT INTO source VALUES (5, 50);
--#
-- source: merge.sql:393
DELETE FROM source WHERE sid = 5;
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
-- source: merge.sql:459
SELECT * FROM wq_target;
--#
-- source: merge.sql:501
SELECT * FROM wq_source;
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
-- source: merge.sql:799
SELECT * FROM sq_target;
--#
-- source: merge.sql:803
CREATE VIEW v AS SELECT * FROM sq_source WHERE sid < 2;
--#
-- source: merge.sql:828
INSERT INTO sq_source (sid, balance, delta) VALUES (-1, -1, -10);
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
-- source: merge.sql:948
SELECT * FROM sq_target WHERE tid = 1;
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
-- source: merge.sql:998
SELECT * FROM pa_target ORDER BY tid;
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
-- source: merge.sql:1302
SELECT * FROM cj_target;
--#
-- source: merge.sql:1314
ALTER TABLE cj_source1 RENAME COLUMN sid1 TO sid;
--#
-- source: merge.sql:1315
ALTER TABLE cj_source2 RENAME COLUMN sid2 TO sid;
--#
-- source: merge.sql:1326
DROP TABLE cj_source2, cj_source1, cj_target;
--#
-- source: merge.sql:1329
CREATE TABLE fs_target (a int, b int, c text)
  WITH (autovacuum_enabled=off);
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
-- source: merge.sql:1431
SELECT tableoid::regclass, * FROM measurement ORDER BY city_id, logdate, peaktemp;
--#
-- source: merge.sql:1453
SELECT * FROM new_measurement ORDER BY city_id, logdate;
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
-- source: returning.sql:96
INSERT INTO voo VALUES(11,'zit');
--#
-- source: returning.sql:98
INSERT INTO voo VALUES(12,'zoo') RETURNING *, f1*2;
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
-- source: returning.sql:119
update voo set f1 = f1 + 1 where f2 = 'zoo2';
--#
-- source: returning.sql:120
update voo set f1 = f1 + 1 where f2 = 'zoo2' RETURNING *, f1*2;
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
