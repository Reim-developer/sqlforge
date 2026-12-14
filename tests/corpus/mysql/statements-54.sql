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
-- source: suite/perfschema/t/start_server_off.test:44
truncate performance_schema.setup_objects;
--#
-- source: suite/perfschema/t/start_server_off.test:45
truncate performance_schema.setup_actors;
--#
-- source: suite/perfschema/t/start_server_off.test:53
show session status like "performance_schema%_lost";
--#
-- source: suite/perfschema/t/start_server_off.test:57
show session variables like "performance_schema";
--#
-- source: suite/perfschema/t/statement_digest_charset.test:7
DROP DATABASE IF EXISTS pfs_charset_test;
--#
-- source: suite/perfschema/t/statement_digest_charset.test:9
CREATE DATABASE pfs_charset_test;
--#
-- source: suite/perfschema/t/statement_digest_charset.test:10
USE pfs_charset_test;
--#
-- source: suite/perfschema/t/statement_digest_charset.test:32
SELECT * FROM performance_schema.events_statements_summary_by_digest
  WHERE digest_text LIKE 'XXXYYY%' LIMIT 1;
--#
-- source: suite/perfschema/t/statement_digest_charset.test:35
DROP DATABASE pfs_charset_test;
--#
-- source: suite/perfschema/t/statement_digest_consumers.test:18
SELECT * FROM performance_schema.setup_consumers;
--#
-- source: suite/perfschema/t/statement_digest_consumers.test:28
SELECT schema_name, digest, digest_text, count_star FROM performance_schema.events_statements_summary_by_digest WHERE schema_name IS NOT NULL;
--#
-- source: suite/perfschema/t/statement_digest_consumers.test:29
SELECT digest, digest_text FROM performance_schema.events_statements_current;
--#
-- source: suite/perfschema/t/statement_digest_consumers2.test:31
SELECT digest, digest_text FROM performance_schema.events_statements_current WHERE source NOT LIKE 'srv_session.cc%';
--#
-- source: suite/perfschema/t/statement_digest_long_query.test:17
truncate table events_statements_summary_by_digest;
--#
-- source: suite/perfschema/t/statement_digest_long_query.test:26
SELECT
  1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1
 +1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1
 +1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1
 +1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1
 +1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1
 +1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1
 +1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1
 +1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1
 +1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1
 +1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1
 +1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1
 +1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1
 +1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1
 +1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1
 +1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1;
--#
-- source: suite/perfschema/t/statement_digest_long_query.test:46
SELECT schema_name, digest, digest_text, count_star FROM events_statements_summary_by_digest;
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:63
CREATE TABLE t1 (s1 INT);
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:64
INSERT INTO t1 VALUES (100), (200), (300);
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:71
TRUNCATE performance_schema.events_statements_summary_by_digest;
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:75
UPDATE t1 SET s1 = 400;
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:103
UPDATE t1 SET s1 = 500;
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:120
UPDATE t1 SET s1 = 600;
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:138
SELECT @digest_1 = @digest_2 AS 'Expect 1';
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:140
SELECT @digest_2 = @digest_3 AS 'Expect 1';
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:146
SELECT @max_timer_wait_1 < @max_timer_wait_2 AS 'Expect 1';
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:159
SELECT @max_timer_wait_3 = @max_timer_wait_2 AS 'Expect 1';
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:165
SELECT @query_sample_text_1 AS 'Expect UPDATE t1 SET s1 = 400';
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:168
SELECT @query_sample_text_2 AS 'Expect UPDATE t1 SET s1 = 500';
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:171
SELECT @query_sample_text_3 AS 'Expect UPDATE t1 SET s1 = 500';
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:202
UPDATE t1 SET s1 = 700;
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:217
UPDATE t1 SET s1 = 800;
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:232
SELECT @max_timer_wait_1 = @max_timer_wait_2 AS 'Expect 1';
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:233
SELECT @query_sample_timer_wait_1 > @query_sample_timer_wait_2 AS 'Expect 1';
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:248
SELECT @query_sample_text_1 AS 'Expect UPDATE t1 SET s1 = 700';
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:251
SELECT @query_sample_text_2 AS 'Expect UPDATE t1 SET s1 = 800';
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:322
SELECT @max_timer_wait_1 = @max_timer_wait_2 AS 'Expect 1 because query is not sampled';
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:324
SELECT @query_sample_timer_wait_1 = @query_sample_timer_wait_2 AS 'Expect 1 because query is not sampled';
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:326
SELECT @last_seen_1 < @last_seen_2 AS 'Expect 1 because a more recent query with same digest was queried';
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:336
SELECT @query_sample_text_2 AS 'Expect UPDATE t1 SET s1 = 700';
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:346
CREATE TABLE t1 (s1 int);
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:347
INSERT INTO t1 values (100),(200),(300);
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:383
SELECT @digest_1 = @digest_2 AS "check_digest";
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:386
SELECT @max_timer_wait_1 < @max_timer_wait_2 AS "check_wait";
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:389
SELECT @query_sample_text_1 AS "Expect UPDATE t1 SET s1 = 400";
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:391
SELECT @query_sample_text_2 AS "Expect UPDATE t1 SET s1 = 500";
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:414
TRUNCATE performance_schema.events_statements_history;
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:438
UPDATE t1 SET s1 = 1000;
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:457
UPDATE t1 SET s1 = 1100;
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:475
SELECT @max_timer_wait_2 > @query_sample_timer_wait_2 AS 'Expect 1';
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:481
SELECT COUNT(*) FROM performance_schema.events_statements_history
  WHERE digest = @digest_2 AND timer_wait = @query_sample_timer_wait_2
    AND sql_text = @query_sample_text_2;
--#
-- source: suite/perfschema/t/statement_digest_query_sample.test:488
SELECT @query_sample_seen_2 = @last_seen_2 AS 'Expect 1';
--#
-- source: suite/perfschema/t/statement_digest_query_sample_no_text.test:17
SELECT @@global.performance_schema_max_sql_text_length;
--#
-- source: suite/perfschema/t/statement_digest_query_sample_no_text.test:24
INSERT INTO t1 values (100), (200), (300);
--#
-- source: suite/perfschema/t/statement_digest_query_sample_no_text.test:31
SELECT query_sample_text
FROM performance_schema.events_statements_summary_by_digest
WHERE digest_text = "UPDATE `t1` SET `s1` = ?";
--#
-- source: suite/perfschema/t/statement_digest_query_sample_short_text.test:31
SELECT length(query_sample_text) = 10 AS 'Expect 1 as QUERY_SAMPLE_TEXT is 10'
FROM performance_schema.events_statements_summary_by_digest
WHERE digest_text = "UPDATE `t1` SET `s1` = ?";
--#
-- source: suite/perfschema/t/statement_program_concurrency.test:10
TRUNCATE TABLE performance_schema.events_statements_summary_by_program;
--#
-- source: suite/perfschema/t/statement_program_concurrency.test:27
CREATE TABLE t1(
   i INT NOT NULL
);
--#
-- source: suite/perfschema/t/statement_program_concurrency.test:34
CREATE PROCEDURE proc()
BEGIN
  INSERT INTO t1 SELECT * FROM t1;
END|
DELIMITER ;|

--send CALL proc();


connect (con2,localhost,root,,db2);

USE db2;

CREATE TABLE t2(
   i INT NOT NULL
);

LOAD DATA INFILE '../../std_data/wl5766_data.txt' INTO TABLE t2;
DELIMITER;
--#
-- source: suite/perfschema/t/statement_program_concurrency.test:53
CREATE FUNCTION addition(x INT, y INT) RETURNS INT
BEGIN
  INSERT INTO t2 SELECT * FROM t2;
  RETURN x+y;
END|
DELIMITER ;|

--send SELECT addition(1234,9876);


connect (con3,localhost,root,,db3);

USE db3;

CREATE TABLE t(
   i INT NOT NULL,
   j INT
);

CREATE TABLE t3(
   i INT NOT NULL
);

LOAD DATA INFILE '../../std_data/wl5766_data.txt' INTO TABLE t3;
INSERT INTO t VALUES ( 10,1000 );
CREATE TRIGGER trg AFTER INSERT ON t FOR EACH ROW
  INSERT INTO t3 SELECT * FROM t3;  

--send INSERT INTO t VALUES ( 20,2000);

connection con1;
--reap;

connection con2;
--reap;

connection con3;
--reap;

connection default;
--source include/wait_until_connected_again.inc

SELECT OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, COUNT_STAR, COUNT_STATEMENTS
       FROM performance_schema.events_statements_summary_by_program
       WHERE OBJECT_SCHEMA='db1' OR OBJECT_SCHEMA='db2' OR OBJECT_SCHEMA='db3'
       ORDER BY OBJECT_SCHEMA, OBJECT_NAME;

SELECT EVENT_NAME, SQL_TEXT, CURRENT_SCHEMA, OBJECT_TYPE, OBJECT_SCHEMA,
       OBJECT_NAME, NESTING_EVENT_TYPE, NESTING_EVENT_LEVEL FROM
       performance_schema.events_statements_history WHERE CURRENT_SCHEMA='db1'
       OR CURRENT_SCHEMA='db2' OR CURRENT_SCHEMA='db3' 
       ORDER BY CURRENT_SCHEMA, OBJECT_NAME, EVENT_ID;

TRUNCATE TABLE performance_schema.events_statements_summary_by_program;
TRUNCATE TABLE performance_schema.events_statements_history;

--echo 

DROP PROCEDURE db1.proc;
DROP FUNCTION db2.addition;
DROP TRIGGER db3.trg;

DROP TABLE db1.t1;
DROP TABLE db2.t2;
DROP TABLE db3.t3;
DROP TABLE db3.t;

DROP DATABASE db1;
DROP DATABASE db2;
DROP DATABASE db3;

disconnect con1;
disconnect con2;
disconnect con3;


--source include/wait_until_count_sessions.inc
--#
-- source: suite/perfschema/t/statement_program_lost_inst.test:43
SELECT OBJECT_TYPE, OBJECT_NAME, OBJECT_SCHEMA FROM 
performance_schema.events_statements_summary_by_program 
WHERE OBJECT_SCHEMA='nested_sp' ORDER BY OBJECT_NAME;
--#
-- source: suite/perfschema/t/statement_program_lost_inst.test:47
Flush status;
--#
-- source: suite/perfschema/t/statement_program_lost_inst.test:48
show global status like "%performance_schema_program_lost%";
--#
-- source: suite/perfschema/t/statement_program_lost_inst.test:49
show global status like "%performance_schema_nested_statement_lost%";
--#
-- source: suite/perfschema/t/statement_program_nested.test:15
SELECT EVENT_NAME, SQL_TEXT, CURRENT_SCHEMA, OBJECT_TYPE, OBJECT_SCHEMA,
       OBJECT_NAME, NESTING_EVENT_TYPE, NESTING_EVENT_LEVEL 
       FROM performance_schema.events_statements_history_long WHERE
       CURRENT_SCHEMA='nested_sp' ORDER BY 
       OBJECT_NAME,NESTING_EVENT_LEVEL,SQL_TEXT,EVENT_NAME;
--#
-- source: suite/perfschema/t/statement_program_nested.test:21
SELECT OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, COUNT_STAR, COUNT_STATEMENTS 
       FROM performance_schema.events_statements_summary_by_program
       WHERE OBJECT_SCHEMA='nested_sp' ORDER BY OBJECT_NAME;
--#
-- source: suite/perfschema/t/statement_program_nested.test:47
update performance_schema.setup_instruments set enabled='YES', timed='NO'
  where name like "statement/sp/%" order by name;
--#
-- source: suite/perfschema/t/statement_program_nested.test:57
SELECT EVENT_NAME, TIMER_START, TIMER_END, TIMER_WAIT FROM 
       performance_schema.events_statements_history_long WHERE
       CURRENT_SCHEMA='nested_sp' AND EVENT_NAME like "statement/sp/%";
--#
-- source: suite/perfschema/t/statement_program_nested.test:64
update performance_schema.setup_instruments set enabled='YES', timed='YES'
  where name like "statement/sp/%" order by name;
--#
-- source: suite/perfschema/t/statement_program_nesting_event_check.test:18
SELECT EVENT_NAME, SQL_TEXT, OBJECT_NAME, NESTING_EVENT_TYPE, NESTING_EVENT_LEVEL
       FROM performance_schema.events_statements_history_long 
       WHERE CURRENT_SCHEMA='stored_programs' AND
       (SQL_TEXT not like '%count(*) = 1%' OR SQL_TEXT IS NULL)
       ORDER BY OBJECT_NAME, NESTING_EVENT_LEVEL, SQL_TEXT, EVENT_NAME;
--#
-- source: suite/perfschema/t/statement_program_nesting_event_check.test:35
SELECT EVENT_NAME, SQL_TEXT, OBJECT_NAME, NESTING_EVENT_TYPE, NESTING_EVENT_LEVEL
       FROM performance_schema.events_statements_history_long 
       WHERE CURRENT_SCHEMA='nested_sp' 
       ORDER BY OBJECT_NAME, NESTING_EVENT_LEVEL, SQL_TEXT, EVENT_NAME;
--#
-- source: suite/perfschema/t/statement_program_non_nested.test:17
SELECT OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, COUNT_STAR, COUNT_STATEMENTS 
       FROM performance_schema.events_statements_summary_by_program
       WHERE OBJECT_SCHEMA='stored_programs' ORDER BY OBJECT_NAME;
--#
-- source: suite/perfschema/t/statement_program_non_nested.test:21
SELECT EVENT_NAME, SQL_TEXT, CURRENT_SCHEMA, OBJECT_TYPE, OBJECT_SCHEMA,
       OBJECT_NAME, NESTING_EVENT_TYPE, NESTING_EVENT_LEVEL FROM
       performance_schema.events_statements_history_long WHERE
       CURRENT_SCHEMA='stored_programs' AND 
       (SQL_TEXT not like '%count(*) = 1%' OR SQL_TEXT IS NULL)
       ORDER BY OBJECT_NAME, NESTING_EVENT_LEVEL, SQL_TEXT, EVENT_NAME;
--#
-- source: suite/perfschema/t/statement_program_non_nested.test:62
SELECT EVENT_NAME, TIMER_START, TIMER_END, TIMER_WAIT FROM
       performance_schema.events_statements_history_long WHERE
       CURRENT_SCHEMA='stored_programs' AND EVENT_NAME like "statement/sp/%";
--#
-- source: suite/perfschema/t/statement_program_non_nested.test:83
CREATE DATABASE sp;
--#
-- source: suite/perfschema/t/statement_program_non_nested.test:84
USE sp;
--#
-- source: suite/perfschema/t/statement_program_non_nested.test:93
CREATE PROCEDURE fail1(IN a INT  OUT x CHAR(16)) 
  SET a=1;
--#
-- source: suite/perfschema/t/statement_program_non_nested.test:97
CREATE FUNCTION fail2(a INT , b INT) RETURNS INT
  x=SELECT COUNT(*) FROM t;
--#
-- source: suite/perfschema/t/statement_program_non_nested.test:101
CREATE EVENT fail3 SCHEDULE EVERY MICROSECOND DO
  DROP TABLE t;
--#
-- source: suite/perfschema/t/statement_program_non_nested.test:106
SELECT OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, COUNT_STAR, COUNT_STATEMENTS
       FROM performance_schema.events_statements_summary_by_program
       WHERE OBJECT_SCHEMA='sp';
--#
-- source: suite/perfschema/t/statement_program_non_nested.test:112
CREATE PROCEDURE p(x1 INT, x2 INT)
BEGIN
  INSERT INTO t1 VALUES (x1, x2);
END|
DELIMITER ;|

CREATE FUNCTION f(y1 INT, y2 INT) RETURNS INT
  RETURN y1+y2;

CREATE TRIGGER trg AFTER INSERT ON t1 FOR EACH ROW
  SET @neg=-1;

--echo 
--error 1318
CALL p(7);
--error 1318
SELECT f("add",1,3);
--error 1064
INSERT INTO t1;

--echo 
--echo 
SELECT OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, COUNT_STAR, COUNT_STATEMENTS
       FROM performance_schema.events_statements_summary_by_program
       WHERE OBJECT_SCHEMA='sp';

--echo 
DROP PROCEDURE p;
DROP FUNCTION f;
DROP TRIGGER trg;
DROP TABLE t1;
DROP DATABASE sp;
--#
-- source: suite/perfschema/t/status_reprepare.test:18
PREPARE stmt1 FROM "SELECT c1 FROM test.t1";
--#
-- source: suite/perfschema/t/status_reprepare.test:24
SHOW SESSION STATUS LIKE "%com_stmt_%prepare%";
--#
-- source: suite/perfschema/t/status_reprepare.test:27
SELECT * FROM performance_schema.session_status WHERE VARIABLE_NAME LIKE "%com_stmt%";
--#
-- source: suite/perfschema/t/status_reprepare.test:29
SELECT VARIABLE_VALUE FROM performance_schema.global_status
  WHERE VARIABLE_NAME LIKE "Com_stmt_reprepare"
  INTO @count_global_reprepare_before;
--#
-- source: suite/perfschema/t/status_reprepare.test:34
ALTER TABLE test.t1 ADD COLUMN c2 INTEGER;
--#
-- source: suite/perfschema/t/status_reprepare.test:45
SELECT VARIABLE_VALUE FROM performance_schema.global_status
  WHERE VARIABLE_NAME LIKE "Com_stmt_reprepare"
  INTO @count_global_reprepare_after;
--#
-- source: suite/perfschema/t/status_reprepare.test:50
SELECT @count_global_reprepare_after - @count_global_reprepare_before;
--#
-- source: suite/perfschema/t/stmt_lock_time.test:10
CREATE TABLE t1(id INT PRIMARY KEY,val INT);
--#
-- source: suite/perfschema/t/stmt_lock_time.test:29
SELECT SQL_TEXT, (LOCK_TIME >= 4900000000000) as locked_5_sec
  FROM performance_schema.events_statements_current;
--#
-- source: suite/perfschema/t/stmt_lock_time.test:42
SELECT query_sample_text, (SUM_LOCK_TIME >= 4900000000000) as locked_5_sec
  FROM performance_schema.events_statements_summary_by_digest
  WHERE query_sample_text LIKE 'SELECT * FROM t1 %';
--#
-- source: suite/perfschema/t/sxlock_func.test:7
UPDATE performance_schema.setup_instruments SET enabled = 'YES'
WHERE name like 'wait/synch/sxlock/%';
--#
-- source: suite/perfschema/t/sxlock_func.test:16
select name from performance_schema.setup_instruments
  where name like "wait/synch/sxlock/%"
  and name not in
    ("wait/synch/sxlock/innodb/buf_block_lock",
     "wait/synch/sxlock/innodb/buf_block_debug_latch")
  order by name;
--#
-- source: suite/perfschema/t/sxlock_func.test:24
select name from performance_schema.rwlock_instances
  where name in
  (
    'wait/synch/sxlock/innodb/btr_search_latch',
    'wait/synch/sxlock/innodb/checkpoint_lock',
    'wait/synch/sxlock/innodb/dict_operation_lock',
    'wait/synch/sxlock/innodb/trx_i_s_cache_lock',
    'wait/synch/sxlock/innodb/trx_purge_latch'
  )
  order by name;
--#
-- source: suite/perfschema/t/sxlock_func.test:51
select operation from performance_schema.events_waits_history_long
  where event_name like "wait/synch/sxlock/%"
  and operation = "shared_lock" limit 1;
--#
-- source: suite/perfschema/t/sxlock_func.test:57
select operation from performance_schema.events_waits_history_long
  where event_name like "wait/synch/sxlock/%"
  and operation = "exclusive_lock" limit 1;
--#
-- source: suite/perfschema/t/system_events_component.test:37
UPDATE performance_schema.threads SET instrumented = 'NO' WHERE processlist_id = CONNECTION_ID();
--#
-- source: suite/perfschema/t/system_events_component.test:42
UPDATE performance_schema.setup_instruments SET enabled = 'NO', timed = 'NO';
--#
-- source: suite/perfschema/t/system_events_component.test:46
TRUNCATE events_waits_current;
--#
-- source: suite/perfschema/t/system_events_component.test:47
TRUNCATE events_waits_history;
--#
-- source: suite/perfschema/t/system_events_component.test:48
TRUNCATE events_waits_history_long;
--#
-- source: suite/perfschema/t/system_events_component.test:49
TRUNCATE events_stages_current;
--#
-- source: suite/perfschema/t/system_events_component.test:50
TRUNCATE events_stages_history;
--#
-- source: suite/perfschema/t/system_events_component.test:51
TRUNCATE events_stages_history_long;
--#
-- source: suite/perfschema/t/system_events_component.test:52
TRUNCATE events_statements_current;
--#
-- source: suite/perfschema/t/system_events_component.test:53
TRUNCATE events_statements_history;
--#
-- source: suite/perfschema/t/system_events_component.test:54
TRUNCATE events_statements_history_long;
--#
-- source: suite/perfschema/t/system_events_component.test:55
TRUNCATE events_transactions_current;
--#
-- source: suite/perfschema/t/system_events_component.test:56
TRUNCATE events_transactions_history;
--#
-- source: suite/perfschema/t/system_events_component.test:57
TRUNCATE events_transactions_history_long;
--#
-- source: suite/perfschema/t/system_events_component.test:77
UPDATE performance_schema.setup_instruments SET enabled = 'yes', timed = 'yes'
  WHERE name LIKE 'stage/%' OR name LIKE 'statement/%' OR name = 'transaction' OR
        name LIKE '%metadata/sql%' OR name LIKE 'wait/synch/mutex/sql/THD::%';
--#
-- source: suite/perfschema/t/system_events_component.test:112
SELECT (COUNT(*) > 0) AS "Expect 1" FROM events_waits_current AS t1 WHERE source <> "";
--#
-- source: suite/perfschema/t/system_events_component.test:113
SELECT (COUNT(*) > 0) AS "Expect 1" FROM events_waits_history WHERE source <> "";
--#
-- source: suite/perfschema/t/system_events_component.test:114
SELECT (COUNT(*) > 0) AS "Expect 1" FROM events_waits_history_long WHERE source <> "";
--#
-- source: suite/perfschema/t/system_events_component.test:118
SELECT (COUNT(*) > 0) AS "Expect 1" FROM events_stages_history WHERE source <> "";
--#
-- source: suite/perfschema/t/system_events_component.test:119
SELECT (COUNT(*) > 0) AS "Expect 1" FROM events_stages_history_long WHERE source <> "";
--#
-- source: suite/perfschema/t/system_events_component.test:120
SELECT (COUNT(*) > 0) AS "Expect 1" FROM events_statements_current WHERE source <> "";
--#
-- source: suite/perfschema/t/system_events_component.test:121
SELECT (COUNT(*) > 0) AS "Expect 1" FROM events_statements_history WHERE source <> "";
--#
-- source: suite/perfschema/t/system_events_component.test:122
SELECT (COUNT(*) > 0) AS "Expect 1" FROM events_statements_history_long WHERE source <> "";
--#
-- source: suite/perfschema/t/system_events_component.test:123
SELECT (COUNT(*) > 0) AS "Expect 1" FROM events_transactions_current WHERE source <> "";
--#
-- source: suite/perfschema/t/system_events_component.test:124
SELECT (COUNT(*) > 0) AS "Expect 1" FROM events_transactions_history WHERE source <> "";
--#
-- source: suite/perfschema/t/system_events_component.test:125
SELECT (COUNT(*) > 0) AS "Expect 1" FROM events_transactions_history_long WHERE source <> "";
--#
-- source: suite/perfschema/t/system_events_component.test:126
SELECT (COUNT(*) > 0) AS "Expect 1" FROM metadata_locks WHERE object_schema = "test" AND source <> "";
--#
-- source: suite/perfschema/t/system_events_component.test:138
SELECT (COUNT(*) = 0) AS "Expect 1" FROM events_waits_current WHERE source <> "";
--#
-- source: suite/perfschema/t/system_events_component.test:139
SELECT (COUNT(*) = 0) AS "Expect 1" FROM events_waits_history WHERE source <> "";
--#
-- source: suite/perfschema/t/system_events_component.test:140
SELECT (COUNT(*) = 0) AS "Expect 1" FROM events_waits_history_long WHERE source <> "";
--#
-- source: suite/perfschema/t/system_events_component.test:145
SELECT (COUNT(*) > 0) AS "Expect 1" FROM events_stages_history WHERE source = "";
--#
-- source: suite/perfschema/t/system_events_component.test:146
SELECT (COUNT(*) > 0) AS "Expect 1" FROM events_stages_history_long WHERE source = "";
--#
-- source: suite/perfschema/t/system_events_component.test:148
SELECT (COUNT(*) = 0) AS "Expect 1" FROM events_statements_current WHERE source <> "";
--#
-- source: suite/perfschema/t/system_events_component.test:149
SELECT (COUNT(*) = 0) AS "Expect 1" FROM events_statements_history WHERE source <> "";
--#
-- source: suite/perfschema/t/system_events_component.test:150
SELECT (COUNT(*) = 0) AS "Expect 1" FROM events_statements_history_long WHERE source <> "";
--#
-- source: suite/perfschema/t/system_events_component.test:151
SELECT (COUNT(*) = 0) AS "Expect 1" FROM events_transactions_current WHERE source <> "";
--#
-- source: suite/perfschema/t/system_events_component.test:152
SELECT (COUNT(*) = 0) AS "Expect 1" FROM events_transactions_history WHERE source <> "";
--#
-- source: suite/perfschema/t/system_events_component.test:153
SELECT (COUNT(*) = 0) AS "Expect 1" FROM events_transactions_history_long WHERE source <> "";
--#
-- source: suite/perfschema/t/system_events_component.test:154
SELECT (COUNT(*) = 0) AS "Expect 1" FROM metadata_locks WHERE object_schema = "test" AND source <> "";
--#
-- source: suite/perfschema/t/system_events_component.test:250
UPDATE performance_schema.threads SET instrumented = 'YES' WHERE processlist_id = CONNECTION_ID();
--#
-- source: suite/perfschema/t/system_events_plugin.test:90
INSERT INTO performance_schema.pfs_example_employee_name VALUES (99, "First", "Last");
--#
-- source: suite/perfschema/t/system_events_plugin.test:91
UPDATE performance_schema.pfs_example_employee_name SET employee_number = 100 where employee_number = 99;
--#
-- source: suite/perfschema/t/system_events_plugin.test:92
DELETE FROM performance_schema.pfs_example_employee_name;
--#
-- source: suite/perfschema/t/table_aggregate_global_2u_2t.test:8
update performance_schema.setup_consumers
  set enabled='NO' where name='thread_instrumentation';
--#
-- source: suite/perfschema/t/table_aggregate_global_2u_2t.test:12
delete from performance_schema.setup_actors
  where user in ('user2', 'user4');
--#
-- source: suite/perfschema/t/table_aggregate_global_2u_2t.test:16
delete from performance_schema.setup_objects
  where object_name='t2';
--#
-- source: suite/perfschema/t/table_aggregate_off.test:8
update performance_schema.setup_consumers
  set enabled='NO' where name='global_instrumentation';
--#
-- source: suite/perfschema/t/table_aggregate_thread_2u_2t.test:8
update performance_schema.setup_consumers
  set enabled='NO' where name like 'event%';
--#
-- source: suite/perfschema/t/table_binary_log_transaction_compression_stats_basic.test:47
SET SESSION binlog_transaction_compression = OFF;
--#
-- source: suite/perfschema/t/table_binary_log_transaction_compression_stats_basic.test:91
UPDATE t1 SET c2 = 'a' WHERE c1 = 2;
--#
-- source: suite/perfschema/t/table_component.test:29
show tables in performance_schema
  where Tables_in_performance_schema like "%pfs_example%";
--#
-- source: suite/perfschema/t/table_component.test:34
select TABLE_SCHEMA, TABLE_NAME, TABLE_TYPE, ENGINE
  from information_schema.tables
  where TABLE_NAME like "pfs_example%" AND
        TABLE_SCHEMA= "performance_schema";
--#
-- source: suite/perfschema/t/table_component.test:46
select * from performance_schema.pfs_example_continent;
--#
-- source: suite/perfschema/t/table_component.test:47
select * from performance_schema.pfs_example_country;
--#
-- source: suite/perfschema/t/table_component.test:53
insert into performance_schema.pfs_example_continent
  values ("bar3");
--#
-- source: suite/perfschema/t/table_component.test:56
insert into performance_schema.pfs_example_country
  values ("foo3", "bar3", 2016, 100, 3.33, "FO3");
--#
-- source: suite/perfschema/t/table_component.test:65
select performance_schema.pfs_example_continent.NAME as CONTINENT_NAME,
       performance_schema.pfs_example_country.NAME as COUNTRY_NAME,
       YEAR, POPULATION, GROWTH_FACTOR
  from performance_schema.pfs_example_continent,
      performance_schema.pfs_example_country
  where pfs_example_country.CONTINENT=pfs_example_continent.NAME;
--#
-- source: suite/perfschema/t/table_component.test:76
update performance_schema.pfs_example_continent
  set NAME="bar3"
  where NAME="bar1";
--#
-- source: suite/perfschema/t/table_component.test:80
update performance_schema.pfs_example_country
  set GROWTH_FACTOR=8.88
  where NAME="foo1";
--#
-- source: suite/perfschema/t/table_component.test:101
explain select * from performance_schema.pfs_example_continent
  where NAME="bar1";
--#
-- source: suite/perfschema/t/table_component.test:108
update performance_schema.setup_consumers set ENABLED='YES';
--#
-- source: suite/perfschema/t/table_component.test:109
update performance_schema.setup_instruments set ENABLED='YES', TIMED='YES';
--#
-- source: suite/perfschema/t/table_component.test:111
insert into performance_schema.setup_objects values
  ('TABLE', "performance_schema", "pfs_example_country", 'YES', 'YES');
--#
-- source: suite/perfschema/t/table_component.test:122
select COUNT_STAR, COUNT_FETCH, COUNT_INSERT, COUNT_UPDATE, COUNT_DELETE
  from performance_schema.table_io_waits_summary_by_table
  where OBJECT_NAME="pfs_example_country";
--#
-- source: suite/perfschema/t/table_component.test:127
select INDEX_NAME, COUNT_STAR, COUNT_FETCH, COUNT_INSERT, COUNT_UPDATE, COUNT_DELETE
  from performance_schema.table_io_waits_summary_by_index_usage
  where OBJECT_NAME="pfs_example_country";
--#
-- source: suite/perfschema/t/table_component.test:132
insert into performance_schema.pfs_example_country
  values ("foo4", "bar4", 2016, 100, 4.44, "FO4");
--#
-- source: suite/perfschema/t/table_component.test:146
update performance_schema.pfs_example_country
  set GROWTH_FACTOR=5.55
  where NAME="foo4" and CONTINENT="bar4";
--#
-- source: suite/perfschema/t/table_component.test:161
update performance_schema.pfs_example_country
  set GROWTH_FACTOR=6.66
  where NAME="foo4" and CONTINENT="bar4";
--#
-- source: suite/perfschema/t/table_component.test:176
delete from performance_schema.pfs_example_country
  where NAME="foo4" and CONTINENT="bar4";
--#
-- source: suite/perfschema/t/table_component.test:189
delete from performance_schema.setup_objects
  where OBJECT_NAME="pfs_example_country";
--#
-- source: suite/perfschema/t/table_component.test:202
INSERT into performance_schema.pfs_example_country values
  ("Home", "Europe", 2022, 1, 1, "HO1"),
  ("Home", "America", 2022, 2, 2, "HO2"),
  ("Canada", "America", 2022, 3, 3, "CAN");
--#
-- source: suite/perfschema/t/table_component.test:209
SELECT * FROM performance_schema.pfs_example_country
  WHERE NAME = 'nowhere';
--#
-- source: suite/perfschema/t/table_component.test:212
SELECT * FROM performance_schema.pfs_example_country
  FORCE INDEX(name)
  WHERE NAME = 'nowhere';
--#
-- source: suite/perfschema/t/table_component.test:218
SELECT * FROM performance_schema.pfs_example_country
  WHERE NAME = 'Canada';
--#
-- source: suite/perfschema/t/table_component.test:221
SELECT * FROM performance_schema.pfs_example_country
  FORCE INDEX(name)
  WHERE NAME = 'Canada';
--#
-- source: suite/perfschema/t/table_component.test:227
SELECT * FROM performance_schema.pfs_example_country
  WHERE NAME = 'Home'
  ORDER BY CONTINENT;
--#
-- source: suite/perfschema/t/table_component.test:231
SELECT * FROM performance_schema.pfs_example_country
  FORCE INDEX(name)
  WHERE NAME = 'Home'
  ORDER BY CONTINENT;
--#
-- source: suite/perfschema/t/table_component_binlog.test:18
SELECT "it's alive";
--#
-- source: suite/perfschema/t/table_component_lifecycle.test:11
select * from INFORMATION_SCHEMA.tables
  where TABLE_NAME like "pfs_example_%";
--#
-- source: suite/perfschema/t/table_component_lifecycle.test:15
describe performance_schema.pfs_example_continent;
--#
-- source: suite/perfschema/t/table_component_lifecycle.test:18
show create table performance_schema.pfs_example_continent;
--#
-- source: suite/perfschema/t/table_component_lifecycle.test:29
select TABLE_SCHEMA, TABLE_NAME, ENGINE, VERSION, TABLE_COMMENT
  from INFORMATION_SCHEMA.tables
  where TABLE_NAME like "pfs_example_%"
  order by table_name;
--#
-- source: suite/perfschema/t/table_io_aggregate_global_2u_2t.test:6
update performance_schema.setup_instruments
  set enabled='NO' where name='wait/lock/table/sql/handler';
--#
-- source: suite/perfschema/t/table_lock_aggregate_global_2u_2t.test:12
update performance_schema.setup_instruments
  set enabled='NO' where name='wait/io/table/sql/handler';
--#
-- source: suite/perfschema/t/table_name.test:22
CREATE TEMPORARY TABLE sql_temp2_innodb (a int, b text) ENGINE=INNODB;
--#
-- source: suite/perfschema/t/table_name.test:23
INSERT INTO sql_temp2_innodb VALUES(1,'one');
--#
-- source: suite/perfschema/t/table_name.test:27
SELECT object_type, object_schema, object_name
FROM performance_schema.objects_summary_global_by_type
WHERE object_schema="test"
ORDER BY object_name;
--#
-- source: suite/perfschema/t/table_name.test:34
DROP TABLE sql_temp2_innodb;
--#
-- source: suite/perfschema/t/table_name.test:46
CREATE TEMPORARY TABLE `#sql_temp3_innodb` (a int, b text) ENGINE=INNODB;
--#
-- source: suite/perfschema/t/table_name.test:47
CHECK TABLE `#sql_temp3_innodb`;
--#
-- source: suite/perfschema/t/table_name.test:48
INSERT INTO `#sql_temp3_innodb` VALUES(1,'one');
--#
-- source: suite/perfschema/t/table_name.test:59
DROP TABLE `#sql_temp3_innodb`;
--#
-- source: suite/perfschema/t/table_name_myisam.test:23
CREATE TABLE `#sql_1` (a int, b text);
--#
-- source: suite/perfschema/t/table_name_myisam.test:27
CREATE TABLE `sql_1` (a int, b text);
--#
-- source: suite/perfschema/t/table_name_myisam.test:28
INSERT INTO `sql_1` VALUES(1,'one');
--#
-- source: suite/perfschema/t/table_name_myisam.test:40
DROP TABLE `sql_1`;
--#
-- source: suite/perfschema/t/table_name_myisam.test:51
CREATE TEMPORARY TABLE sql_temp2_myisam (a int, b text) ENGINE=MYISAM;
--#
-- source: suite/perfschema/t/table_name_myisam.test:52
INSERT INTO sql_temp2_myisam VALUES(1,'one');
--#
-- source: suite/perfschema/t/table_name_myisam.test:64
DROP TABLE sql_temp2_myisam;
--#
-- source: suite/perfschema/t/table_name_myisam.test:75
CREATE TEMPORARY TABLE `#sql_temp3_myisam` (a int, b text) ENGINE=MYISAM;
--#
-- source: suite/perfschema/t/table_name_myisam.test:76
CHECK TABLE `#sql_temp3_myisam`;
--#
-- source: suite/perfschema/t/table_name_myisam.test:77
INSERT INTO `#sql_temp3_myisam` VALUES(1,'one');
--#
-- source: suite/perfschema/t/table_name_myisam.test:89
DROP TABLE `#sql_temp3_myisam`;
--#
-- source: suite/perfschema/t/table_name_myisam.test:103
CREATE TEMPORARY TABLE `sql_temp4_myisam` (a int, b text) ENGINE=MYISAM;
--#
-- source: suite/perfschema/t/table_name_myisam.test:104
INSERT INTO `sql_temp4_myisam` VALUES(1,'one');
--#
-- source: suite/perfschema/t/table_name_myisam.test:106
CREATE TEMPORARY TABLE `#sql_temp4_myisam` (a int, b text) ENGINE=MYISAM;
--#
-- source: suite/perfschema/t/table_name_myisam.test:107
INSERT INTO `#sql_temp4_myisam` VALUES(1,'one');
--#
-- source: suite/perfschema/t/table_name_myisam.test:118
TRUNCATE TABLE `sql_temp4_myisam`;
--#
-- source: suite/perfschema/t/table_name_myisam.test:119
TRUNCATE TABLE `#sql_temp4_myisam`;
--#
-- source: suite/perfschema/t/table_name_myisam.test:130
DROP TABLE `sql_temp4_myisam`;
--#
-- source: suite/perfschema/t/table_name_myisam.test:131
DROP TABLE `#sql_temp4_myisam`;
--#
-- source: suite/perfschema/t/table_name_myisam.test:145
CREATE TABLE t1 (a int) ENGINE=MYISAM;
--#
-- source: suite/perfschema/t/table_plugin.test:45
select * from performance_schema.pfs_example_employee_name;
--#
-- source: suite/perfschema/t/table_plugin.test:46
select * from performance_schema.pfs_example_employee_salary;
--#
-- source: suite/perfschema/t/table_plugin.test:47
select * from performance_schema.pfs_example_machine;
--#
-- source: suite/perfschema/t/table_plugin.test:48
select * from performance_schema.pfs_example_machine_by_employee_by_type;
--#
-- source: suite/perfschema/t/table_plugin.test:53
insert into performance_schema.pfs_example_employee_name
  values (4, "foo4", "bar4");
--#
-- source: suite/perfschema/t/table_plugin.test:56
insert into performance_schema.pfs_example_employee_salary
  values (4, 4000, "2013-12-12", "10:10:10");
--#
-- source: suite/perfschema/t/table_plugin.test:59
insert into performance_schema.pfs_example_machine
  values (10, 'LAPTOP', "IBM", 4);
--#
-- source: suite/perfschema/t/table_plugin.test:62
insert into performance_schema.pfs_example_employee_salary
  values (NULL,1000000000,NULL,NULL);
--#
-- source: suite/perfschema/t/table_plugin.test:65
insert into performance_schema.pfs_example_employee_salary (employee_salary,date_of_birth)
  values (10000000,'1988-04-17');
--#
-- source: suite/perfschema/t/table_plugin.test:69
insert into performance_schema.pfs_example_machine_by_employee_by_type
  values ("a", "b", LAPTOP, 101);
--#
-- source: suite/perfschema/t/table_plugin.test:80
select FIRST_NAME, LAST_NAME, EMPLOYEE_SALARY
   from performance_schema.pfs_example_employee_name,
        performance_schema.pfs_example_employee_salary
   where performance_schema.pfs_example_employee_name.EMPLOYEE_NUMBER=
         performance_schema.pfs_example_employee_salary.EMPLOYEE_NUMBER;
--#
-- source: suite/perfschema/t/table_plugin.test:89
update performance_schema.pfs_example_employee_name
  set FIRST_NAME="foo42", LAST_NAME="bar42"
  where LAST_NAME="bar4";
--#
-- source: suite/perfschema/t/table_plugin.test:93
update performance_schema.pfs_example_employee_salary
  set EMPLOYEE_SALARY=8000
  where EMPLOYEE_NUMBER=2;
--#
-- source: suite/perfschema/t/table_plugin.test:97
update performance_schema.pfs_example_machine
  set MACHINE_TYPE = 'DESKTOP'
  where MACHINE_SL_NUMBER=10;
--#
-- source: suite/perfschema/t/table_plugin.test:102
update performance_schema.pfs_example_machine_by_employee_by_type
  set count=0
  where MACHINE_SL_NUMBER=10;
--#
-- source: suite/perfschema/t/table_plugin.test:124
explain select * from performance_schema.pfs_example_employee_name
  where EMPLOYEE_NUMBER=2;
--#
-- source: suite/perfschema/t/table_plugin.test:127
insert into performance_schema.pfs_example_employee_name values
   (5,"foo","bar"), (6,"foofoo","barbar")
 , (7,"foo","bar"), (8,"foofoo","barbar")
 , (9,"foo","bar"), (10,"foofoo","barbar")
 , (11,"foo","bar"), (12,"foofoo","barbar")
 , (13,"foo","bar"), (14,"foofoo","barbar")
 , (15,"foo","bar"), (16,"foofoo","barbar")
 , (17,"foo","bar"), (18,"foofoo","barbar")
 , (19,"foo","bar"), (20,"foofoo","barbar")
 , (21,"foo","bar"), (22,"foofoo","barbar")
 , (23,"foo","bar"), (24,"foofoo","barbar")
 , (25,"foo","bar"), (26,"foofoo","barbar")
 , (27,"foo","bar"), (28,"foofoo","barbar")
 , (29,"foo","bar"), (30,"foofoo","barbar")
 , (31,"foo","bar"), (32,"foofoo","barbar")
 , (33,"foo","bar"), (34,"foofoo","barbar")
 , (35,"foo","bar"), (36,"foofoo","barbar")
 , (37,"foo","bar"), (38,"foofoo","barbar")
 , (39,"foo","bar"), (40,"foofoo","barbar")
 , (41,"foo","bar"), (42,"foofoo","barbar")
 , (43,"foo","bar"), (44,"foofoo","barbar")
 , (45,"foo","bar"), (46,"foofoo","barbar")
 , (47,"foo","bar"), (48,"foofoo","barbar")
 , (49,"foo","bar"), (50,"foofoo","barbar")
 , (51,"foo","bar"), (52,"foofoo","barbar")
 , (53,"foo","bar"), (54,"foofoo","barbar")
 , (55,"foo","bar"), (56,"foofoo","barbar")
 , (57,"foo","bar"), (58,"foofoo","barbar")
 , (59,"foo","bar"), (60,"foofoo","barbar");
--#
-- source: suite/perfschema/t/table_plugin.test:157
explain select * from performance_schema.pfs_example_employee_name
  where FIRST_NAME='foo';
--#
-- source: suite/perfschema/t/table_plugin.test:167
insert into performance_schema.setup_objects values
  ('TABLE', "performance_schema", "pfs_example_employee_name", 'YES', 'YES');
--#
-- source: suite/perfschema/t/table_plugin.test:174
insert into performance_schema.pfs_example_employee_name values
  (61, "foo5", "bar5");
--#
-- source: suite/perfschema/t/table_plugin.test:178
select COUNT_STAR, COUNT_FETCH, COUNT_INSERT, COUNT_UPDATE, COUNT_DELETE
  from performance_schema.table_io_waits_summary_by_table
  where OBJECT_NAME="pfs_example_employee_name";
--#
-- source: suite/perfschema/t/table_plugin.test:183
select INDEX_NAME, COUNT_STAR, COUNT_FETCH, COUNT_INSERT, COUNT_UPDATE, COUNT_DELETE
  from performance_schema.table_io_waits_summary_by_index_usage
  where OBJECT_NAME="pfs_example_employee_name";
--#
-- source: suite/perfschema/t/table_plugin.test:188
update performance_schema.pfs_example_employee_name set LAST_NAME="bar55"
  where EMPLOYEE_NUMBER=61;
--#
-- source: suite/perfschema/t/table_plugin.test:202
update performance_schema.pfs_example_employee_name set LAST_NAME="bar56"
  where FIRST_NAME="foo5";
--#
-- source: suite/perfschema/t/table_plugin.test:220
delete from performance_schema.pfs_example_employee_name
  where EMPLOYEE_NUMBER=61;
--#
-- source: suite/perfschema/t/table_plugin.test:235
delete from performance_schema.setup_objects
  where OBJECT_NAME="pfs_example_employee_name";
--#
-- source: suite/perfschema/t/table_plugin_early_load.test:14
call mtr.add_suppression("\\[ERROR\\] \\[[^]]*\\] \\[[^]]*\\] Plugin pfs_example_plugin_employee reported: 'Error returned from add_tables\\(\\)'");
--#
-- source: suite/perfschema/t/table_plugin_early_load.test:15
call mtr.add_suppression("\\[ERROR\\] \\[[^]]*\\] \\[[^]]*\\] Plugin 'pfs_example_plugin_employee' init function returned error.");
--#
-- source: suite/perfschema/t/table_plugin_in_use.test:23
update performance_schema.setup_objects
  set ENABLED = "YES", TIMED = "YES"
  where OBJECT_TYPE = "TABLE" and OBJECT_SCHEMA = "performance_schema";
--#
-- source: suite/perfschema/t/table_plugin_in_use.test:33
describe performance_schema.pfs_example_employee_name;
--#
-- source: suite/perfschema/t/table_plugin_in_use.test:36
show create table performance_schema.pfs_example_employee_name;
--#
-- source: suite/perfschema/t/table_plugin_in_use.test:47
select name from mysql.plugin
  where name like 'pfs_example_%';
--#
-- source: suite/perfschema/t/table_plugin_lifecycle.test:59
insert into performance_schema.pfs_example_employee_name
  values (1, "First", "Last");
--#
-- source: suite/perfschema/t/table_plugin_lifecycle.test:63
update performance_schema.pfs_example_employee_name
  set employee_number = 2 where employee_number = 1;
--#
-- source: suite/perfschema/t/table_plugin_lifecycle.test:67
delete from performance_schema.pfs_example_employee_name;
--#
-- source: suite/perfschema/t/table_schema.test:6
select * from information_schema.columns where table_schema="performance_schema"
   order by table_name COLLATE utf8mb3_general_ci, ordinal_position;
--#
-- source: suite/perfschema/t/table_schema.test:16
select count(*) from information_schema.columns
   where table_schema="performance_schema" and data_type = "bigint"
   and column_name like "%number_of_bytes" into @count_byte_columns;
--#
-- source: suite/perfschema/t/table_schema.test:22
select @count_byte_columns > 0;
--#
-- source: suite/perfschema/t/table_schema.test:26
select count(*) from information_schema.columns
   where table_schema="performance_schema" and data_type="bigint"
   and column_name like "%number_of_bytes"
   and column_type not like "%unsigned" into @count_byte_signed;
--#
-- source: suite/perfschema/t/table_schema.test:31
select (@count_byte_columns - @count_byte_signed) = 0;
--#
-- source: suite/perfschema/t/table_schema.test:38
select count(*) from information_schema.columns
   where table_schema="performance_schema" and data_type = "bigint"
   and column_name like "%object_instance_begin" into @count_object_columns;
--#
-- source: suite/perfschema/t/table_schema.test:44
select @count_object_columns > 0;
--#
-- source: suite/perfschema/t/table_schema.test:48
select count(*) from information_schema.columns
   where table_schema="performance_schema" and data_type="bigint"
   and column_name like "%object_instance_begin"
   and column_type like "%unsigned" into @count_object_unsigned;
--#
-- source: suite/perfschema/t/table_schema.test:53
select (@count_object_columns - @count_object_unsigned) = 0;
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:15
UPDATE performance_schema.setup_loggers SET level='none';
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:33
SELECT test_emit_log("error", "message #1");
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:34
SELECT test_emit_log("info", "message #2");
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:38
UPDATE performance_schema.setup_loggers SET level="error";
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:39
UPDATE performance_schema.setup_loggers SET level='none' WHERE name='logger/sql/error_log';
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:42
SELECT test_emit_log("debug", "message #3");
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:43
SELECT test_emit_log("info", "message #4");
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:44
SELECT test_emit_log("warn", "message #5");
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:45
SELECT test_emit_log("error", "message #6");
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:52
SELECT test_emit_log("debug", "message #7");
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:53
SELECT test_emit_log("info", "message #8");
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:54
SELECT test_emit_log("warn", "message #9");
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:55
SELECT test_emit_log("error", "message #10");
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:56
SELECT test_emit_log("invalid", "message #11");
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:61
SELECT test_emit_log_with_attributes("error", "message #12");
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:62
SELECT test_emit_log_with_attributes("invalid", "message #13");
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:66
UPDATE performance_schema.setup_loggers SET level="debug";
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:68
UPDATE performance_schema.setup_loggers SET level='none' WHERE name LIKE 'logger/sql/%';
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:69
UPDATE performance_schema.setup_loggers SET level='debug' WHERE name LIKE 'logger/sql/error_log';
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:70
SELECT test_emit_log_with_attributes("debug", "message #14");
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:74
UPDATE performance_schema.setup_loggers SET level="warn";
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:77
UPDATE performance_schema.setup_loggers SET level='warn' WHERE name LIKE 'logger/sql/error_log';
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:78
SELECT test_log_wrappers(1, "test");
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:82
SELECT test_log_registration();
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:86
SELECT test_invalid_operations();
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:87
SELECT test_invalid_operations_export();
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:90
call mtr.add_suppression("Test message");
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:91
UPDATE performance_schema.setup_loggers SET level='warn' WHERE name='logger/sql/error_log';
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:92
SELECT test_error_log();
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:95
UPDATE performance_schema.setup_loggers SET level="none";
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:105
SHOW STATUS LIKE 'Performance_schema_logger_lost';
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:106
SHOW GLOBAL VARIABLES LIKE "performance_schema_max_logger_classes";
--#
-- source: suite/perfschema/t/telemetry_logs_server.test:113
SELECT name, level FROM performance_schema.setup_loggers;
--#
-- source: suite/perfschema/t/telemetry_logs_server_general_log.test:14
call mtr.add_suppression("Test message #33");
--#
-- source: suite/perfschema/t/telemetry_logs_server_general_log.test:29
SET @@session.sql_log_off = OFF;
--#
-- source: suite/perfschema/t/telemetry_logs_server_general_log.test:52
UPDATE performance_schema.setup_loggers SET level='info' WHERE name='logger/sql/general_log';
--#
-- source: suite/perfschema/t/telemetry_logs_server_general_log.test:86
select 4;
--#
-- source: suite/perfschema/t/telemetry_logs_server_general_log.test:99
set @@session.long_query_time = @old_long_query_time;
--#
-- source: suite/perfschema/t/telemetry_logs_server_slow_log.test:42
set session long_query_time=0.3;
--#
-- source: suite/perfschema/t/telemetry_logs_server_slow_log.test:50
UPDATE performance_schema.setup_loggers SET level='warn' WHERE name='logger/sql/slow_log';
--#
-- source: suite/perfschema/t/telemetry_logs_server_slow_log.test:68
set session long_query_time=0;
--#
-- source: suite/perfschema/t/telemetry_metrics_server.test:6
SELECT test_component_metric_log('TEST - No metrics exported with all meters disabled:');
--#
-- source: suite/perfschema/t/telemetry_metrics_server.test:8
UPDATE performance_schema.setup_meters SET enabled = 'NO';
--#
-- source: suite/perfschema/t/telemetry_metrics_server.test:9
SELECT test_report_metrics();
--#
-- source: suite/perfschema/t/telemetry_metrics_server.test:12
SELECT test_component_metric_log('TEST - Reload component:');
--#
-- source: suite/perfschema/t/telemetry_metrics_server.test:18
SELECT test_component_metric_log('TEST - Check registration with slot holes:');
--#
-- source: suite/perfschema/t/telemetry_metrics_server.test:20
SELECT count(*) FROM performance_schema.setup_metrics;
--#
-- source: suite/perfschema/t/telemetry_metrics_server.test:21
SELECT test_register_metric_a();
--#
-- source: suite/perfschema/t/telemetry_metrics_server.test:23
SELECT test_register_metric_b();
--#
-- source: suite/perfschema/t/telemetry_metrics_server.test:25
SELECT test_unregister_metric_a();
--#
-- source: suite/perfschema/t/telemetry_metrics_server.test:27
SELECT test_unregister_metric_b();
--#
-- source: suite/perfschema/t/telemetry_metrics_server.test:31
SELECT test_component_metric_log('TEST - All metrics exported except ones in mysql.x group:');
--#
-- source: suite/perfschema/t/telemetry_metrics_server.test:33
UPDATE performance_schema.setup_meters SET enabled = 'YES';
--#
-- source: suite/perfschema/t/telemetry_metrics_server.test:34
UPDATE performance_schema.setup_meters SET enabled = 'NO' WHERE NAME='mysql.x';
--#
-- source: suite/perfschema/t/telemetry_metrics_server.test:38
SELECT test_component_metric_log('TEST - All metrics exported:');
--#
-- source: suite/perfschema/t/telemetry_metrics_server.test:42
SHOW STATUS LIKE 'Performance_schema_meter_lost';
--#
-- source: suite/perfschema/t/telemetry_metrics_server.test:43
SHOW STATUS LIKE 'Performance_schema_metric_lost';
--#
-- source: suite/perfschema/t/telemetry_metrics_server.test:47
SELECT test_component_metric_log('TEST - Register duplicate meters/metrics:');
--#
-- source: suite/perfschema/t/telemetry_metrics_server.test:49
SELECT test_duplicate_metrics();
--#
-- source: suite/perfschema/t/telemetry_metrics_server.test:55
SELECT test_component_metric_log('TEST - Register invalid meters/metrics:');
--#
-- source: suite/perfschema/t/telemetry_metrics_server.test:57
SELECT test_invalid_metrics();
--#
-- source: suite/perfschema/t/telemetry_metrics_server.test:63
SELECT test_component_metric_log('TEST - Register same meter/metric twice:');
--#
-- source: suite/perfschema/t/telemetry_metrics_server.test:73
SELECT test_component_metric_log('TEST - Restart server with restricted num. of classes:');
--#
-- source: suite/perfschema/t/telemetry_metrics_server.test:79
SHOW GLOBAL VARIABLES LIKE "performance_schema_max_meter_classes";
--#
-- source: suite/perfschema/t/telemetry_metrics_server.test:80
SHOW GLOBAL VARIABLES LIKE "performance_schema_max_metric_classes";
--#
-- source: suite/perfschema/t/telemetry_metrics_server.test:85
SELECT name, enabled, frequency FROM performance_schema.setup_meters;
--#
-- source: suite/perfschema/t/telemetry_traces_prepared_stmt.test:22
SELECT test_component_trace_log('***** TEST - Prepared statement with query attrs only:');
--#
-- source: suite/perfschema/t/telemetry_traces_prepared_stmt.test:25
SELECT SQRT(4) AS square_root;
--#
-- source: suite/perfschema/t/telemetry_traces_server.test:27
SET @mem_limit_orig= @@GLOBAL.connection_memory_limit;
--#
-- source: suite/perfschema/t/telemetry_traces_server.test:30
UPDATE performance_schema.setup_instruments SET ENABLED = 'NO', TIMED = 'NO' WHERE NAME LIKE 'statement/%';
--#
-- source: suite/perfschema/t/telemetry_traces_server.test:31
UPDATE performance_schema.setup_consumers SET ENABLED = 'NO' WHERE NAME LIKE '%statements%';
--#
-- source: suite/perfschema/t/telemetry_traces_server.test:38
CREATE USER internal@localhost IDENTIFIED BY 'internal';
--#
-- source: suite/perfschema/t/telemetry_traces_server.test:39
CREATE USER api@localhost IDENTIFIED BY 'api';
--#
-- source: suite/perfschema/t/telemetry_traces_server.test:40
CREATE USER normal@localhost IDENTIFIED BY 'normal';
--#
-- source: suite/perfschema/t/telemetry_traces_server.test:43
SHOW VARIABLES LIKE 'test_server_telemetry_traces.%';
--#
-- source: suite/perfschema/t/telemetry_traces_server.test:53
SELECT count(*) FROM performance_schema.threads WHERE telemetry_active = 'YES';
--#
-- source: suite/perfschema/t/telemetry_traces_server.test:68
SELECT 4;
--#
-- source: suite/perfschema/t/telemetry_traces_server.test:74
SELECT 5;
--#
-- source: suite/perfschema/t/telemetry_traces_server.test:96
SELECT 6;
--#
-- source: suite/perfschema/t/telemetry_traces_server.test:118
SELECT 7;
--#
-- source: suite/perfschema/t/telemetry_traces_server.test:142
SELECT 8;
--#
-- source: suite/perfschema/t/telemetry_traces_server.test:146
SELECT 9;
--#
-- source: suite/perfschema/t/telemetry_traces_server.test:154
SELECT 10;
--#
-- source: suite/perfschema/t/telemetry_traces_server.test:158
SELECT 11, (SELECT COUNT(*) FROM DUAL);
--#
-- source: suite/perfschema/t/telemetry_traces_server.test:162
CREATE PROCEDURE proc1()
BEGIN
  SELECT "proc1 stmt#1";
  SELECT "proc1 stmt#2";
END|
CREATE PROCEDURE proc2()
BEGIN
  CALL proc1();
  CALL proc1();
END|
DELIMITER ;|
--query_attributes activate on
CALL proc2();


SELECT 12;

--echo  
CALL proc2();

--echo  
DELIMITER;
--#
-- source: suite/perfschema/t/telemetry_traces_server.test:184
CREATE FUNCTION SayHi( name VARCHAR(20) )
RETURNS VARCHAR(30)
DETERMINISTIC
BEGIN
  DECLARE greeting VARCHAR(20);
  SET greeting = CONCAT('Hi ', name);
  RETURN greeting;
END|
DELIMITER ;|
--query_attributes activate on
SELECT SayHi('Marc');

--echo  
PREPARE stmt1 FROM 'SELECT SQRT(?) AS square_root';
SET @a = 4;
EXECUTE stmt1 USING @a;
DEALLOCATE PREPARE stmt1;

--echo  
CREATE TABLE t1 (s1 INT) ENGINE=InnoDB;
START TRANSACTION;
--query_attributes activate on
INSERT INTO t1 VALUES (1),(2);
ROLLBACK;

--echo 
INSERT INTO t1 VALUES (1),(2);
DELIMITER;
--#
-- source: suite/perfschema/t/telemetry_traces_server.test:212
CREATE PROCEDURE curdemo()
BEGIN
  DECLARE done INT DEFAULT FALSE;
  DECLARE a INT;
  DECLARE t1_cursor CURSOR FOR SELECT s1 FROM t1;
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
  OPEN t1_cursor;
  read_loop: LOOP
    FETCH t1_cursor INTO a;
    IF done THEN
      LEAVE read_loop;
    END IF;
  END LOOP;
  CLOSE t1_cursor;
END|
DELIMITER ;|
CALL curdemo();

--echo  
DELIMITER;
--#
-- source: suite/perfschema/t/telemetry_traces_server.test:232
CREATE TRIGGER valcheck BEFORE INSERT ON t1 FOR EACH ROW IF NEW.s1 < 0 THEN SET NEW.s1 = 0; END IF; |
DELIMITER ;|
INSERT INTO t1 VALUES (1),(-2);
DROP TRIGGER valcheck;

--echo  
CREATE DEFINER=root@localhost VIEW big_nums AS SELECT s1 FROM t1 WHERE s1 > 1;
SELECT count(*) FROM big_nums;

--echo  
CREATE EVENT new_item ON SCHEDULE AT CURRENT_TIMESTAMP DO INSERT INTO t1 VALUES(100);
--sleep 6

--echo 
--error ER_BAD_FIELD_ERROR
SELECT wrong FROM t1;

--echo 
--query_attributes activate on
--error ER_PARSE_ERROR
SEEELECT s1 FROM t1;

--echo 
--disable_result_log
EXPLAIN SELECT s1 FROM t1;
--enable_result_log

--echo  
DESCRIBE t1;
DROP TABLE t1;

--echo 
--disable_result_log
SHOW PROCESSLIST;
--enable_result_log

--echo 
DELIMITER;
--#
-- source: suite/perfschema/t/telemetry_traces_server.test:270
CREATE PROCEDURE SetMemLimit( amount INT )
BEGIN
  SET @@GLOBAL.connection_memory_limit=amount;
END|
DELIMITER ;|
CALL SetMemLimit(33333333);

--echo 
INSTALL COMPONENT "file://component_test_mysql_command_services";
SELECT test_mysql_command_services_udf("SELECT 1+1");

--echo 
--query_attributes activate on
SELECT test_mysql_command_services_udf("SELECT 2+2");
UNINSTALL COMPONENT "file://component_test_mysql_command_services";

--echo 
CREATE TABLE t2 (s1 INT) ENGINE=MEMORY;
--query_attributes activate on
INSERT INTO t2 VALUES (1),(2);
DROP TABLE t2;

--echo 
DELIMITER;
--#
-- source: suite/perfschema/t/thread_cache.test:16
SET @saved_thread_cache_size = @@global.thread_cache_size;
--#
-- source: suite/perfschema/t/thread_cache.test:20
show global variables like "thread_cache_size";
--#
-- source: suite/perfschema/t/threads_history.test:24
update performance_schema.threads
  set INSTRUMENTED='YES', HISTORY='YES'
  where PROCESSLIST_ID = connection_id();
--#
-- source: suite/perfschema/t/threads_innodb.test:15
SELECT name, type, processlist_user, processlist_host, processlist_db,
       processlist_command, processlist_state, processlist_info,
       parent_thread_id, `role`, instrumented
FROM performance_schema.threads
WHERE name LIKE 'thread/innodb/%'
AND name NOT LIKE 'thread/innodb/trx\_recovery\_rollback\_thread'
AND name NOT LIKE 'thread/innodb/clone_gtid_thread'
GROUP BY name;
--#
-- source: suite/perfschema/t/threads_mysql.test:23
SELECT COUNT(*) = 0 FROM performance_schema.threads
  WHERE name like 'thread/sql/event%';
--#
-- source: suite/perfschema/t/threads_mysql.test:44
SELECT name, type, processlist_user, processlist_host, processlist_db,
       processlist_command, processlist_info,
       IF(parent_thread_id IS NULL, parent_thread_id, 'unified parent_thread_id')
         AS unified_parent_thread_id,
       `role`, instrumented
FROM performance_schema.threads
WHERE name LIKE 'thread/sql%'
ORDER BY name;
--#
-- source: suite/perfschema/t/threads_mysql.test:54
CREATE TEMPORARY TABLE t1 AS
SELECT thread_id FROM performance_schema.threads
WHERE name LIKE 'thread/sql%';
--#
-- source: suite/perfschema/t/threads_mysql.test:63
SELECT name, type, processlist_user, processlist_host, processlist_db,
       processlist_command, processlist_info,
       IF(parent_thread_id IS NULL, parent_thread_id, 'unified parent_thread_id')
         AS unified_parent_thread_id,
       `role`, instrumented
FROM performance_schema.threads
WHERE name LIKE 'thread/sql%'
  AND thread_id NOT IN (SELECT thread_id FROM t1)
ORDER BY name;
--#
-- source: suite/perfschema/t/threads_mysql.test:74
INSERT INTO t1
SELECT thread_id FROM performance_schema.threads
WHERE name LIKE 'thread/sql%';
--#
-- source: suite/perfschema/t/threads_mysql.test:77
SELECT COUNT(*) INTO @aux FROM t1;
--#
-- source: suite/perfschema/t/threads_mysql.test:116
SELECT t2.name AS parent_thread_name, t1.name AS child_thread_name
FROM performance_schema.threads t1 INNER JOIN performance_schema.threads t2
ON t1.parent_thread_id = t2.thread_id
WHERE t1.name LIKE 'thread/sql%'
  AND t1.parent_thread_id IS NOT NULL
ORDER BY parent_thread_name, child_thread_name;
--#
-- source: suite/perfschema/t/threads_mysql_freebsd.test:18
SELECT THREAD_ID, NAME, THREAD_OS_ID from performance_schema.threads
  WHERE THREAD_OS_ID is NULL;
--#
-- source: suite/perfschema/t/transaction.test:17
UPDATE performance_schema.threads
  SET instrumented='NO' WHERE name like '%clone_gtid_thread%';
--#
-- source: suite/perfschema/t/transaction.test:31
SET SESSION AUTOCOMMIT= 1;
--#
-- source: suite/perfschema/t/transaction.test:43
SET SESSION AUTOCOMMIT= 0;
--#
-- source: suite/perfschema/t/transaction.test:72
DROP TABLE IF EXISTS nt1;
--#
-- source: suite/perfschema/t/transaction.test:74
CREATE TABLE t1 (s1 int, s2 varchar(64)) ENGINE=INNODB;
--#
-- source: suite/perfschema/t/transaction.test:75
CREATE TABLE nt1 (s1 int, s2 varchar(64)) ENGINE=MYISAM;
--#
-- source: suite/perfschema/t/transaction.test:83
SELECT * FROM nt1;
--#
-- source: suite/perfschema/t/transaction.test:91
UPDATE performance_schema.threads
  SET instrumented='NO' WHERE processlist_id = CONNECTION_ID();
--#
-- source: suite/perfschema/t/transaction.test:98
CALL clear_transaction_tables();
--#
-- source: suite/perfschema/t/transaction.test:115
INSERT INTO t1 VALUES (101, 'COMMITTED');
--#
-- source: suite/perfschema/t/transaction.test:122
INSERT INTO t1 VALUES (102, 'ROLLED BACK');
--#
-- source: suite/perfschema/t/transaction.test:128
CALL transaction_verifier(1, @con1_thread_id, 'transaction', 'COMMITTED',   0, '', '', '', '', 'READ WRITE', 'REPEATABLE READ', 'NO', 0, 0, 0, 1);
--#
-- source: suite/perfschema/t/transaction.test:129
CALL transaction_verifier(1, @con1_thread_id, 'transaction', 'ROLLED BACK', 0, '', '', '', '', 'READ WRITE', 'REPEATABLE READ', 'NO', 0, 0, 0, 1);
--#
-- source: suite/perfschema/t/transaction.test:137
INSERT INTO t1 VALUES (103, 'COMMIT AND CHAIN');
--#
-- source: suite/perfschema/t/transaction.test:139
INSERT INTO t1 VALUES (104, 'COMMIT AND CHAIN');
--#
-- source: suite/perfschema/t/transaction.test:145
CALL transaction_verifier(1, @con1_thread_id, 'transaction', 'COMMITTED', 0, '', '', '', '', 'READ WRITE', 'REPEATABLE READ', 'NO', 0, 0, 0, 2);
--#
-- source: suite/perfschema/t/transaction.test:157
INSERT INTO t1 VALUES (301, 'SERIALIZABLE');
--#
-- source: suite/perfschema/t/transaction.test:162
INSERT INTO t1 VALUES (302, 'REPEATABLE READ');
--#
-- source: suite/perfschema/t/transaction.test:166
SELECT @@binlog_format INTO @binlog_save;
--#
-- source: suite/perfschema/t/transaction.test:167
SET SESSION BINLOG_FORMAT='ROW';
--#
-- source: suite/perfschema/t/transaction.test:170
INSERT INTO t1 VALUES (303, 'READ COMMITTED');
--#
-- source: suite/perfschema/t/transaction.test:175
INSERT INTO t1 VALUES (304, 'READ UNCOMMITTED');
--#
-- source: suite/perfschema/t/transaction.test:179
SET binlog_format= @binlog_save;
--#
-- source: suite/perfschema/t/transaction.test:183
CALL transaction_verifier(1, @con1_thread_id, 'transaction', 'COMMITTED', 0, '', '', '', '', 'READ WRITE', 'SERIALIZABLE', 'NO', 0, 0, 0, 1);
--#
-- source: suite/perfschema/t/transaction.test:185
CALL transaction_verifier(1, @con1_thread_id, 'transaction', 'COMMITTED', 0, '', '', '', '', 'READ WRITE', 'READ COMMITTED', 'NO', 0, 0, 0, 1);
--#
-- source: suite/perfschema/t/transaction.test:186
CALL transaction_verifier(1, @con1_thread_id, 'transaction', 'COMMITTED', 0, '', '', '', '', 'READ WRITE', 'READ UNCOMMITTED', 'NO', 0, 0, 0, 1);
--#
-- source: suite/perfschema/t/transaction.test:201
INSERT INTO t1 VALUES (410, 'READ ONLY');
--#
-- source: suite/perfschema/t/transaction.test:202
INSERT INTO t1 VALUES (411, 'READ ONLY');
--#
-- source: suite/perfschema/t/transaction.test:203
INSERT INTO t1 VALUES (412, 'READ ONLY');
--#
-- source: suite/perfschema/t/transaction.test:204
INSERT INTO t1 VALUES (413, 'READ ONLY');
--#
-- source: suite/perfschema/t/transaction.test:215
CALL transaction_verifier(1, @con1_thread_id, 'transaction', 'COMMITTED', 0, '', '', '', '', 'READ ONLY', 'REPEATABLE READ', 'NO', 0, 0, 0, 1);
--#
-- source: suite/perfschema/t/transaction.test:224
UPDATE performance_schema.setup_instruments SET timed = 'NO' WHERE name = 'transaction';
--#
-- source: suite/perfschema/t/transaction.test:226
TRUNCATE performance_schema.events_transactions_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/transaction.test:239
SELECT * FROM performance_schema.events_transactions_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/transaction.test:242
UPDATE performance_schema.setup_instruments SET enabled = 'YES' WHERE name = 'transaction';
--#
-- source: suite/perfschema/t/transaction.test:254
INSERT INTO t1 VALUES (501, 'IMPLICIT START');
--#
-- source: suite/perfschema/t/transaction.test:259
CALL transaction_verifier(0, @con1_thread_id, 'transaction', 'ACTIVE', 0, '', '', '', '', 'READ WRITE', '', 'NO', 0, 0, 0, 1);
--#
-- source: suite/perfschema/t/transaction.test:262
INSERT INTO t1 VALUES (502, 'IMPLICIT START');
--#
-- source: suite/perfschema/t/transaction.test:268
CALL transaction_verifier(0, @con1_thread_id, 'transaction', 'COMMITTED', 0, '', '', '', '', 'READ WRITE', '', 'NO', 0, 0, 0, 1);
--#
-- source: suite/perfschema/t/transaction.test:269
CALL transaction_verifier(1, @con1_thread_id, 'transaction', 'COMMITTED', 0, '', '', '', '', 'READ WRITE', '', 'NO', 0, 0, 0, 1);
--#
-- source: suite/perfschema/t/transaction.test:281
INSERT INTO t1 VALUES (601, 'IMPLICIT COMMIT');
--#
-- source: suite/perfschema/t/transaction.test:287
CALL transaction_verifier(1, @con1_thread_id, 'transaction', '', 0, '', '', '', '', '', '', 'NO', 0, 0, 0, 0);
--#
-- source: suite/perfschema/t/transaction.test:290
INSERT INTO t1 VALUES (602, 'IMPLICIT COMMIT');
--#
-- source: suite/perfschema/t/transaction.test:296
ALTER TABLE t1 ADD KEY (s3);
--#
-- source: suite/perfschema/t/transaction.test:301
CALL transaction_verifier(0, @con1_thread_id, 'transaction', 'ACTIVE',    0, '', '', '', '', 'READ WRITE', '', 'NO', 0, 0, 0, 0);
--#
-- source: suite/perfschema/t/transaction.test:314
XA START 'XA_CON1_GTRID_001', 'XA_CON1_BQUAL_001', 1234567890;
--#
-- source: suite/perfschema/t/transaction.test:319
CALL transaction_verifier(0, @con1_thread_id, 'transaction', 'ACTIVE', 1234567890, 'XA_CON1_GTRID_001', 'XA_CON1_BQUAL_001', 'ACTIVE', '', 'READ WRITE', '', 'NO', 0, 0, 0, 1);
--#
-- source: suite/perfschema/t/transaction.test:325
INSERT INTO t1 VALUES (701, 'XA');
--#
-- source: suite/perfschema/t/transaction.test:326
XA END 'XA_CON1_GTRID_001', 'XA_CON1_BQUAL_001', 1234567890;
--#
-- source: suite/perfschema/t/transaction.test:331
CALL transaction_verifier(0, @con1_thread_id, 'transaction', 'ACTIVE', 1234567890, 'XA_CON1_GTRID_001', 'XA_CON1_BQUAL_001', 'IDLE', '', 'READ WRITE', '', 'NO', 0, 0, 0, 1);
--#
-- source: suite/perfschema/t/transaction.test:338
XA PREPARE 'XA_CON1_GTRID_001', 'XA_CON1_BQUAL_001', 1234567890;
--#
-- source: suite/perfschema/t/transaction.test:343
CALL transaction_verifier(0, @con1_thread_id, 'transaction', 'ACTIVE', 1234567890, 'XA_CON1_GTRID_001', 'XA_CON1_BQUAL_001', 'PREPARED', '', 'READ WRITE', '', 'NO', 0, 0, 0, 1);
--#
-- source: suite/perfschema/t/transaction.test:350
XA COMMIT 'XA_CON1_GTRID_001', 'XA_CON1_BQUAL_001', 1234567890;
--#
-- source: suite/perfschema/t/transaction.test:355
CALL transaction_verifier(0, @con1_thread_id, 'transaction', 'COMMITTED', 1234567890, 'XA_CON1_GTRID_001', 'XA_CON1_BQUAL_001', 'COMMITTED', '', 'READ WRITE', '', 'NO', 0, 0, 0, 1);
--#
-- source: suite/perfschema/t/transaction.test:356
CALL transaction_verifier(1, @con1_thread_id, 'transaction', 'COMMITTED', 1234567890, 'XA_CON1_GTRID_001', 'XA_CON1_BQUAL_001', 'COMMITTED', '', 'READ WRITE', '', 'NO', 0, 0, 0, 1);
--#
-- source: suite/perfschema/t/transaction.test:365
XA START 'XA_CON1_002';
--#
-- source: suite/perfschema/t/transaction.test:366
INSERT INTO t1 VALUES (702, 'XA');
--#
-- source: suite/perfschema/t/transaction.test:367
XA END 'XA_CON1_002';
--#
-- source: suite/perfschema/t/transaction.test:368
XA PREPARE 'XA_CON1_002';
--#
-- source: suite/perfschema/t/transaction.test:373
CALL transaction_verifier(0, @con1_thread_id, 'transaction', 'ACTIVE', 0, 'XA_CON1_002', '', 'PREPARED', '', 'READ WRITE', '', 'NO', 0, 0, 0, 1);
--#
-- source: suite/perfschema/t/transaction.test:376
XA ROLLBACK 'XA_CON1_002';
--#
-- source: suite/perfschema/t/transaction.test:381
CALL transaction_verifier(0, @con1_thread_id, 'transaction', 'ROLLED BACK', 0, 'XA_CON1_002', '', 'ROLLBACK ONLY', '', 'READ WRITE', '', 'NO', 0, 0, 0, 1);
--#
-- source: suite/perfschema/t/transaction.test:382
CALL transaction_verifier(1, @con1_thread_id, 'transaction', 'ROLLED BACK', 0, 'XA_CON1_002', '', 'ROLLBACK ONLY', '', 'READ WRITE', '', 'NO', 0, 0, 0, 1);
--#
-- source: suite/perfschema/t/transaction.test:384
SELECT * FROM performance_schema.events_transactions_current ORDER BY event_id;
--#
-- source: suite/perfschema/t/transaction.test:390
XA START   'GTRID_6789012345678901234567890123456789012345678901234567890123','BQUAL_6789012345678901234567890123456789012345678901234567890123',1234567890;
--#
-- source: suite/perfschema/t/transaction.test:391
INSERT INTO t1 VALUES (703, 'XA LONG');
--#
-- source: suite/perfschema/t/transaction.test:392
XA END     'GTRID_6789012345678901234567890123456789012345678901234567890123','BQUAL_6789012345678901234567890123456789012345678901234567890123',1234567890;
--#
-- source: suite/perfschema/t/transaction.test:393
XA PREPARE 'GTRID_6789012345678901234567890123456789012345678901234567890123','BQUAL_6789012345678901234567890123456789012345678901234567890123',1234567890;
--#
-- source: suite/perfschema/t/transaction.test:394
XA COMMIT  'GTRID_6789012345678901234567890123456789012345678901234567890123','BQUAL_6789012345678901234567890123456789012345678901234567890123',1234567890;
--#
-- source: suite/perfschema/t/transaction.test:399
CALL transaction_verifier(0, @con1_thread_id, 'transaction', 'COMMITTED', 1234567890, 'GTRID_6789012345678901234567890123456789012345678901234567890123', 'BQUAL_6789012345678901234567890123456789012345678901234567890123', 'COMMITTED', '', 'READ WRITE', '', 'NO', 0, 0, 0, 1);
--#
-- source: suite/perfschema/t/transaction.test:400
CALL transaction_verifier(1, @con1_thread_id, 'transaction', 'COMMITTED', 1234567890, 'GTRID_6789012345678901234567890123456789012345678901234567890123', 'BQUAL_6789012345678901234567890123456789012345678901234567890123', 'COMMITTED', '', 'READ WRITE', '', 'NO', 0, 0, 0, 1);
--#
-- source: suite/perfschema/t/transaction.test:407
XA START   'GTRID_6789012345678901234567890123456789012345678901234567890123',0x425155414C5FA5A53839303132333435363738393031323334353637383930313233343536373839303132333435363738393031323334353637383930313233,1234567890;
--#
-- source: suite/perfschema/t/transaction.test:408
INSERT INTO t1 VALUES (704, 'XA LONG/BINARY');
--#
-- source: suite/perfschema/t/transaction.test:409
XA END     'GTRID_6789012345678901234567890123456789012345678901234567890123',0x425155414C5FA5A53839303132333435363738393031323334353637383930313233343536373839303132333435363738393031323334353637383930313233,1234567890;
--#
-- source: suite/perfschema/t/transaction.test:410
XA PREPARE 'GTRID_6789012345678901234567890123456789012345678901234567890123',0x425155414C5FA5A53839303132333435363738393031323334353637383930313233343536373839303132333435363738393031323334353637383930313233,1234567890;
--#
-- source: suite/perfschema/t/transaction.test:411
XA COMMIT  'GTRID_6789012345678901234567890123456789012345678901234567890123',0x425155414C5FA5A53839303132333435363738393031323334353637383930313233343536373839303132333435363738393031323334353637383930313233,1234567890;
--#
-- source: suite/perfschema/t/transaction.test:415
CALL transaction_verifier(0, @con1_thread_id, 'transaction', 'COMMITTED', 1234567890, 'GTRID_6789012345678901234567890123456789012345678901234567890123', '0x425155414C5FA5A53839303132333435363738393031323334353637383930313233343536373839303132333435363738393031323334353637383930313233', 'COMMITTED', '', 'READ WRITE', '', 'NO', 0, 0, 0, 1);
--#
-- source: suite/perfschema/t/transaction.test:416
CALL transaction_verifier(1, @con1_thread_id, 'transaction', 'COMMITTED', 1234567890, 'GTRID_6789012345678901234567890123456789012345678901234567890123', '0x425155414C5FA5A53839303132333435363738393031323334353637383930313233343536373839303132333435363738393031323334353637383930313233', 'COMMITTED', '', 'READ WRITE', '', 'NO', 0, 0, 0, 1);
--#
-- source: suite/perfschema/t/transaction.test:433
SELECT COUNT(*) FROM performance_schema.events_transactions_current ORDER BY event_id;
--#
-- source: suite/perfschema/t/transaction.test:439
INSERT INTO nt1 VALUES (801, 'NON-TRANSACTIONAL');
--#
-- source: suite/perfschema/t/transaction.test:444
CALL transaction_verifier(0, @con1_thread_id, 'transaction', '', 0, '', '', '', '', '', '', '', 0, 0, 0, 0);
--#
-- source: suite/perfschema/t/transaction.test:452
CALL transaction_verifier(1, @con1_thread_id, 'transaction', '', 0, '', '', '', '', '', '', '', 0, 0, 0, 0);
--#
-- source: suite/perfschema/t/transaction.test:462
INSERT INTO nt1 VALUES (802, 'NON-TRANSACTIONAL');
--#
-- source: suite/perfschema/t/transaction.test:472
INSERT INTO t1 VALUES (802, 'TRANSACTIONAL');
--#
-- source: suite/perfschema/t/transaction.test:500
INSERT INTO t1 VALUES (901, 'SAVEPOINT');
--#
-- source: suite/perfschema/t/transaction.test:501
SAVEPOINT SVP001;
--#
-- source: suite/perfschema/t/transaction.test:506
CALL transaction_verifier(0, @con1_thread_id, 'transaction', 'ACTIVE', 0, '', '', '', '', 'READ WRITE', '', 'NO', 1, 0, 0, 1);
--#
-- source: suite/perfschema/t/transaction.test:513
INSERT INTO t1 VALUES (902, 'SAVEPOINT');
--#
-- source: suite/perfschema/t/transaction.test:514
SAVEPOINT SVP002;
--#
-- source: suite/perfschema/t/transaction.test:515
INSERT INTO t1 VALUES (903, 'SAVEPOINT');
--#
-- source: suite/perfschema/t/transaction.test:516
SAVEPOINT SVP003;
--#
-- source: suite/perfschema/t/transaction.test:517
INSERT INTO t1 VALUES (904, 'SAVEPOINT');
--#
-- source: suite/perfschema/t/transaction.test:518
SELECT COUNT(*) FROM t1 WHERE s1 > 900;
--#
-- source: suite/perfschema/t/transaction.test:525
ROLLBACK TO SVP002;
--#
-- source: suite/perfschema/t/transaction.test:530
CALL transaction_verifier(0, @con1_thread_id, 'transaction', 'ACTIVE', 0, '', '', '', '', 'READ WRITE', '', 'NO', 3, 1, 0, 1);
--#
-- source: suite/perfschema/t/transaction.test:537
RELEASE SAVEPOINT SVP001;
--#
-- source: suite/perfschema/t/transaction.test:542
CALL transaction_verifier(0, @con1_thread_id, 'transaction', 'ACTIVE', 0, '', '', '', '', 'READ WRITE', '', 'NO', 3, 1, 1, 1);
--#
-- source: suite/perfschema/t/transaction.test:553
CALL transaction_verifier(1, @con1_thread_id, 'transaction', 'COMMITTED', 0, '', '', '', '', 'READ WRITE', '', 'NO', 3, 1, 1, 1);
--#
-- source: suite/perfschema/t/transaction.test:576
INSERT INTO t1 VALUES (1110, 'INSERT 1110');
--#
-- source: suite/perfschema/t/transaction.test:578
TRUNCATE performance_schema.events_transactions_current;
--#
-- source: suite/perfschema/t/transaction.test:584
INSERT INTO t1 VALUES (1111, 'INSERT 1111');
--#
-- source: suite/perfschema/t/transaction.test:590
CALL transaction_verifier(1, @con1_thread_id, 'transaction', 'COMMITTED', 0, '', '', '', '', '', '', '', 0, 0, 0, 1);
--#
-- source: suite/perfschema/t/transaction.test:598
UPDATE performance_schema.setup_consumers
  SET enabled = 'NO'
  WHERE name = 'thread_instrumentation';
--#
-- source: suite/perfschema/t/transaction.test:607
INSERT INTO t1 VALUES (1120, 'INSERT 1120');
--#
-- source: suite/perfschema/t/transaction.test:614
SELECT EVENT_NAME, COUNT_STAR, SUM_TIMER_WAIT, MIN_TIMER_WAIT, AVG_TIMER_WAIT, COUNT_READ_WRITE
  FROM performance_schema.events_transactions_summary_global_by_event_name
  WHERE count_star = 1 and sum_timer_wait != 0;
--#
-- source: suite/perfschema/t/transaction.test:627
INSERT INTO t1 VALUES (1121, 'INSERT 1121');
--#
-- source: suite/perfschema/t/transaction.test:637
UPDATE performance_schema.setup_consumers SET enabled = 'YES' WHERE name = 'thread_instrumentation';
--#
-- source: suite/perfschema/t/transaction.test:641
CALL clear_history();
--#
-- source: suite/perfschema/t/transaction.test:648
SET SESSION binlog_format = STATEMENT;
--#
-- source: suite/perfschema/t/transaction.test:658
INSERT INTO t1 VALUES (1130, 'INSERT 1130');
--#
-- source: suite/perfschema/t/transaction.test:662
UPDATE t1, performance_schema.setup_instruments pfs
  SET t1.s1 = 1, pfs.timed = 'NO';
--#
-- source: suite/perfschema/t/transaction.test:667
SET SESSION AUTOCOMMIT = 1;
--#
-- source: suite/perfschema/t/transaction.test:672
CALL transaction_verifier(1, @con1_thread_id, 'transaction', 'COMMITTED', 0, '', '', '', '', '', '', 'NO', 0, 0, 0, 1);
--#
-- source: suite/perfschema/t/transaction.test:698
CALL transaction_verifier(1, @con1_thread_id, 'transaction', 'ROLLED BACK', 0, '', '', '', '', '', '', 'YES', 0, 0, 0, 1);
--#
-- source: suite/perfschema/t/transaction.test:709
INSERT INTO t1 VALUES (1150, 'DROP CONNECTION');
--#
-- source: suite/perfschema/t/transaction.test:713
CALL transaction_verifier(0, @con2_thread_id, 'transaction', 'ACTIVE', 0, '', '', '', '', 'READ WRITE', '', 'NO', 0, 0, 0, 1);
--#
-- source: suite/perfschema/t/transaction.test:724
CALL transaction_verifier(0, @con2_thread_id, '', '', 0, '', '', '', '', '', '', '', 0, 0, 0, 0);
--#
-- source: suite/perfschema/t/transaction.test:725
CALL transaction_verifier(1, @con2_thread_id, '', '', 0, '', '', '', '', '', '', '', 0, 0, 0, 0);
--#
-- source: suite/perfschema/t/transaction.test:741
DROP TABLE nt1;
--#
-- source: suite/perfschema/t/transaction_gtid.test:149
SET @@SESSION.AUTOCOMMIT = 0;
--#
-- source: suite/perfschema/t/transaction_gtid.test:167
SET @@SESSION.AUTOCOMMIT = 1;
--#
-- source: suite/perfschema/t/transaction_gtid.test:198
SET SESSION GTID_NEXT = 'AUTOMATIC';
--#
-- source: suite/perfschema/t/transaction_nested_events.test:31
DROP DATABASE IF EXISTS db;
--#
-- source: suite/perfschema/t/transaction_nested_events.test:36
CREATE TABLE db.t1 (s1 int, s2 varchar(64)) ENGINE=INNODB;
--#
-- source: suite/perfschema/t/transaction_nested_events.test:37
CREATE TABLE db.nt1 (s1 int, s2 varchar(64)) ENGINE=MYISAM;
--#
-- source: suite/perfschema/t/transaction_nested_events.test:38
CREATE PROCEDURE db.tp_update() UPDATE t1 SET s1 = s1 + 1;
--#
-- source: suite/perfschema/t/transaction_nested_events.test:39
CREATE PROCEDURE db.tp_start() START TRANSACTION;
--#
-- source: suite/perfschema/t/transaction_nested_events.test:40
CREATE PROCEDURE db.tp_rollback() ROLLBACK;
--#
-- source: suite/perfschema/t/transaction_nested_events.test:41
CREATE PROCEDURE db.tp_commit() COMMIT;
--#
-- source: suite/perfschema/t/transaction_nested_events.test:290
CREATE TRIGGER trigger_before_update BEFORE UPDATE ON t1
FOR EACH ROW
BEGIN
  IF OLD.s1 >= 505 THEN
    SIGNAL sqlstate '45001' SET message_text = "FORCE ERROR";
  END IF;
END;|
DELIMITER ;|

--echo
--echo 
--disable_result_log
--disable_query_log
SHOW CREATE TABLE t1;
--enable_query_log
--enable_result_log

--echo
--echo 
--connection default
CALL test.clear_history();
--connection con1

--echo
--echo 
--echo 
--echo
START TRANSACTION;
INSERT INTO t1 VALUES (500, "INSERT 500");
INSERT INTO t1 VALUES (501, "INSERT 501");
INSERT INTO t1 VALUES (502, "INSERT 502");
INSERT INTO t1 VALUES (503, "INSERT 503");
INSERT INTO t1 VALUES (504, "INSERT 504");
INSERT INTO t1 VALUES (505, "INSERT 505");
--echo
SELECT * FROM t1 ORDER BY s1;
--echo
--echo 
--echo
--error ER_SIGNAL_EXCEPTION
UPDATE t1 SET s1 = s1 * 2 WHERE s1 >= 500;
--echo
--echo 
--echo
SELECT * FROM t1 ORDER BY s1;
COMMIT;
--echo
DROP TRIGGER trigger_before_update;


--source ../include/transaction_nested_events_verifier.inc

--echo 
--disable_testcase BUG
--echo 
--echo 
--echo 
--connection con1




--echo
--echo 
--echo
DELIMITER;
--#
-- source: suite/perfschema/t/trigger_table_io.test:16
create trigger t1_bi before insert on t1
for each row insert into test.t2 set b = new.a, v = 0;
--#
-- source: suite/perfschema/t/trigger_table_io.test:19
create trigger t1_ai after insert on t1
for each row update test.t2 set v = 1 where b = new.a;
--#
-- source: suite/perfschema/t/trigger_table_io.test:22
create trigger t1_bu before update on t1
for each row update test.t2 set v = 3 where b = old.a;
--#
-- source: suite/perfschema/t/trigger_table_io.test:25
create trigger t1_au after update on t1
for each row update test.t2 set v = 4 where b = new.a;
--#
-- source: suite/perfschema/t/trigger_table_io.test:28
create trigger t1_bd before delete on t1
for each row delete from test.t2 where b = old.a;
--#
-- source: suite/perfschema/t/trigger_table_io.test:31
create trigger t1_ad after delete on t1
for each row insert into test.t2 set b = old.a, v = 99;
--#
-- source: suite/perfschema/t/trigger_table_io.test:40
insert into t1 set a = 1, v = 10;
--#
-- source: suite/perfschema/t/trigger_table_io.test:42
insert into t1 set a = 2, v = 20;
--#
-- source: suite/perfschema/t/trigger_table_io.test:48
update t1 set v = v + 100;
--#
-- source: suite/perfschema/t/unary_digest.test:16
select 1 from expect_unary;
--#
-- source: suite/perfschema/t/unary_digest.test:18
select +1 from expect_unary;
--#
-- source: suite/perfschema/t/unary_digest.test:20
select -1 from expect_unary;
--#
-- source: suite/perfschema/t/unary_digest.test:22
select ++++++++++++++++++++++++++++++++++++++++++++++++1 from expect_unary;
--#
-- source: suite/perfschema/t/unary_digest.test:24
select ------------------------------------------------1 from expect_unary;
--#
-- source: suite/perfschema/t/unary_digest.test:27
select 0+1 from expect_binary;
--#
-- source: suite/perfschema/t/unary_digest.test:29
select 0-1 from expect_binary;
--#
-- source: suite/perfschema/t/unary_digest.test:31
select 0 ++++++++++++++++++++++++++++++++++++++++++++++++1 from expect_binary;
--#
-- source: suite/perfschema/t/unary_digest.test:33
select 0 ------------------------------------------------1 from expect_binary;
--#
-- source: suite/perfschema/t/unary_digest.test:36
insert into expect_full_reduce values (0, 0, 0);
--#
-- source: suite/perfschema/t/unary_digest.test:38
insert into expect_full_reduce values (0, 0, -1);
--#
-- source: suite/perfschema/t/unary_digest.test:40
insert into expect_full_reduce values (0, 0, +1);
--#
-- source: suite/perfschema/t/unary_digest.test:42
insert into expect_full_reduce values (0, -1, 0);
--#
-- source: suite/perfschema/t/unary_digest.test:44
insert into expect_full_reduce values (0, -1, -1);
--#
-- source: suite/perfschema/t/unary_digest.test:46
insert into expect_full_reduce values (0, -1, +1);
--#
-- source: suite/perfschema/t/unary_digest.test:48
insert into expect_full_reduce values (0, +1, 0);
--#
-- source: suite/perfschema/t/unary_digest.test:50
insert into expect_full_reduce values (0, +1, -1);
--#
-- source: suite/perfschema/t/unary_digest.test:52
insert into expect_full_reduce values (0, +1, +1);
--#
-- source: suite/perfschema/t/unary_digest.test:54
insert into expect_full_reduce values (-1, 0, 0);
--#
-- source: suite/perfschema/t/unary_digest.test:56
insert into expect_full_reduce values (-1, 0, -1);
--#
-- source: suite/perfschema/t/unary_digest.test:58
insert into expect_full_reduce values (-1, 0, +1);
--#
-- source: suite/perfschema/t/unary_digest.test:60
insert into expect_full_reduce values (-1, -1, 0);
--#
-- source: suite/perfschema/t/unary_digest.test:62
insert into expect_full_reduce values (-1, -1, -1);
--#
-- source: suite/perfschema/t/unary_digest.test:64
insert into expect_full_reduce values (-1, -1, +1);
--#
-- source: suite/perfschema/t/unary_digest.test:66
insert into expect_full_reduce values (-1, +1, 0);
--#
-- source: suite/perfschema/t/unary_digest.test:68
insert into expect_full_reduce values (-1, +1, -1);
--#
-- source: suite/perfschema/t/unary_digest.test:70
insert into expect_full_reduce values (-1, +1, +1);
--#
-- source: suite/perfschema/t/unary_digest.test:72
insert into expect_full_reduce values (+1, 0, 0);
--#
-- source: suite/perfschema/t/unary_digest.test:74
insert into expect_full_reduce values (+1, 0, -1);
--#
-- source: suite/perfschema/t/unary_digest.test:76
insert into expect_full_reduce values (+1, 0, +1);
--#
-- source: suite/perfschema/t/unary_digest.test:78
insert into expect_full_reduce values (+1, -1, 0);
--#
-- source: suite/perfschema/t/unary_digest.test:80
insert into expect_full_reduce values (+1, -1, -1);
--#
-- source: suite/perfschema/t/unary_digest.test:82
insert into expect_full_reduce values (+1, -1, +1);
--#
-- source: suite/perfschema/t/unary_digest.test:84
insert into expect_full_reduce values (+1, +1, 0);
--#
-- source: suite/perfschema/t/unary_digest.test:86
insert into expect_full_reduce values (+1, +1, -1);
--#
-- source: suite/perfschema/t/unary_digest.test:88
insert into expect_full_reduce values (+1, +1, +1);
--#
-- source: suite/perfschema/t/unary_digest.test:91
select a-b, a+b, -a, -b, +a, +b from expect_unchanged;
--#
-- source: suite/perfschema/t/unary_digest.test:96
select * from expect_where_eq where a = 1;
--#
-- source: suite/perfschema/t/unary_digest.test:98
select * from expect_where_eq where a = -1;
--#
-- source: suite/perfschema/t/unary_digest.test:100
select * from expect_where_eq where a = +1;
--#
-- source: suite/perfschema/t/unary_digest.test:103
select * from expect_where_ne where a != 1;
--#
-- source: suite/perfschema/t/unary_digest.test:105
select * from expect_where_ne where a != -1;
--#
-- source: suite/perfschema/t/unary_digest.test:107
select * from expect_where_ne where a <> +1;
--#
-- source: suite/perfschema/t/unary_digest.test:110
select * from expect_where_lt where a < 1;
--#
-- source: suite/perfschema/t/unary_digest.test:112
select * from expect_where_lt where a < -1;
--#
-- source: suite/perfschema/t/unary_digest.test:114
select * from expect_where_lt where a < +1;
--#
-- source: suite/perfschema/t/unary_digest.test:117
select * from expect_where_gt where a > 1;
--#
-- source: suite/perfschema/t/unary_digest.test:119
select * from expect_where_gt where a > -1;
--#
-- source: suite/perfschema/t/unary_digest.test:121
select * from expect_where_gt where a > +1;
--#
-- source: suite/perfschema/t/unary_digest.test:124
select * from expect_where_le where a <= 1;
--#
-- source: suite/perfschema/t/unary_digest.test:126
select * from expect_where_le where a <= -1;
--#
-- source: suite/perfschema/t/unary_digest.test:128
select * from expect_where_le where a <= +1;
--#
-- source: suite/perfschema/t/unary_digest.test:131
select * from expect_where_ge where a >= 1;
--#
-- source: suite/perfschema/t/unary_digest.test:133
select * from expect_where_ge where a >= -1;
--#
-- source: suite/perfschema/t/unary_digest.test:135
select * from expect_where_ge where a >= +1;
--#
-- source: suite/perfschema/t/unary_digest.test:138
select * from expect_where_spaceship where a <=> 1;
--#
-- source: suite/perfschema/t/unary_digest.test:140
select * from expect_where_spaceship where a <=> -1;
--#
-- source: suite/perfschema/t/unary_digest.test:142
select * from expect_where_spaceship where a <=> +1;
--#
-- source: suite/perfschema/t/unary_digest.test:147
select case when a > 0 then 1 end from expect_case_then;
--#
-- source: suite/perfschema/t/unary_digest.test:149
select case when a > 0 then -1 end from expect_case_then;
--#
-- source: suite/perfschema/t/unary_digest.test:151
select case when a > 0 then +1 end from expect_case_then;
--#
-- source: suite/perfschema/t/unary_digest.test:155
select case when a > 0 then 1 else 0 end from expect_case_then_else1;
--#
-- source: suite/perfschema/t/unary_digest.test:157
select case when a > 0 then -1 else 0 end from expect_case_then_else1;
--#
-- source: suite/perfschema/t/unary_digest.test:159
select case when a > 0 then +1 else 0 end from expect_case_then_else1;
--#
-- source: suite/perfschema/t/unary_digest.test:163
select case when a > 0 then 0 else 1 end from expect_case_else;
--#
-- source: suite/perfschema/t/unary_digest.test:165
select case when a > 0 then 0 else -1 end from expect_case_else;
--#
-- source: suite/perfschema/t/unary_digest.test:167
select case when a > 0 then 0 else +1 end from expect_case_else;
--#
-- source: suite/perfschema/t/unary_digest.test:171
select case when a > 0 then 1 else 2 end from expect_case_both;
--#
-- source: suite/perfschema/t/unary_digest.test:173
select case when a > 0 then -1 else -2 end from expect_case_both;
--#
-- source: suite/perfschema/t/unary_digest.test:175
select case when a > 0 then +1 else +2 end from expect_case_both;
--#
-- source: suite/perfschema/t/unary_digest.test:179
select case when a > 0 then case when b > 0 then 1 else 2 end else 3 end from expect_nested_case;
--#
-- source: suite/perfschema/t/unary_digest.test:181
select case when a > 0 then case when b > 0 then -1 else -2 end else -3 end from expect_nested_case;
--#
-- source: suite/perfschema/t/unary_digest.test:183
select case when a > 0 then case when b > 0 then +1 else +2 end else +3 end from expect_nested_case;
--#
-- source: suite/perfschema/t/user_var_func.test:1
set @v1a="Hello";
--#
-- source: suite/perfschema/t/user_var_func.test:2
set @v2a="World";
--#
-- source: suite/perfschema/t/user_var_func.test:3
set @v3a=65;
--#
-- source: suite/perfschema/t/user_var_func.test:4
set @v4a=NULL;
--#
-- source: suite/perfschema/t/user_var_func.test:6
select @v1a, @v2a, @v3a, @v4a, @v_unknown;
--#
-- source: suite/perfschema/t/user_var_func.test:8
select VARIABLE_NAME, VARIABLE_VALUE
  from performance_schema.user_variables_by_thread
  order by VARIABLE_NAME;
--#
-- source: suite/perfschema/t/user_var_func.test:14
set @v1b="Salut";
--#
-- source: suite/perfschema/t/user_var_func.test:15
set @v2b="La compagnie";
--#
-- source: suite/perfschema/t/user_var_func.test:16
set @v3b=12;
--#
-- source: suite/perfschema/t/user_var_func.test:17
set @v4b=NULL;
--#
-- source: suite/perfschema/t/user_var_func.test:19
select @v1b, @v2b, @v3b, @v4b, @v_unknown;
--#
-- source: suite/perfschema/t/user_var_func.test:37
set @blob_under_16_bits=repeat("a", 65000);
--#
-- source: suite/perfschema/t/user_var_func.test:38
set @blob_under_24_bits=repeat("a", 1000000);
--#
-- source: suite/perfschema/t/user_var_func.test:43
select length(@blob_under_16_bits);
--#
-- source: suite/perfschema/t/user_var_func.test:44
select length(@blob_under_24_bits);
--#
-- source: suite/perfschema/t/user_var_func.test:47
select variable_name, length(variable_value)
  from performance_schema.user_variables_by_thread
  where VARIABLE_NAME like "blob%"
  order by VARIABLE_NAME;
--#
-- source: suite/perfschema/t/user_var_func.test:55
set @a=10;
--#
-- source: suite/perfschema/t/user_var_func.test:58
CREATE procedure test_user_val
(IN input INT,OUT output INT)
BEGIN
    SELECT input + input
    INTO output;
END|
DELIMITER ;|

CALL test_user_val(@a , @total);
select VARIABLE_NAME,VARIABLE_VALUE from performance_schema.user_variables_by_thread 
where variable_name in ('a','total') order by VARIABLE_NAME;




create table t1 (c1 int);

DELIMITER;
--#
-- source: suite/perfschema/t/user_var_func.test:76
CREATE TRIGGER test_uvar_trigger
    AFTER INSERT ON t1
     FOR EACH ROW BEGIN
     set @a=@a+@a;
END|
DELIMITER ;|

insert into t1 values(1);
select VARIABLE_NAME,VARIABLE_VALUE from performance_schema.user_variables_by_thread 
where variable_name ='a' order by VARIABLE_NAME;

insert into t1 values(1);
select VARIABLE_NAME,VARIABLE_VALUE from performance_schema.user_variables_by_thread 
where variable_name ='a' order by VARIABLE_NAME;

drop table t1;
drop procedure test_user_val;


--echo 
--echo 
--echo 

SET @bc=123.656;
SET @cde='123.656';

SELECT @bc,@cde,variable_name,variable_value,CAST(variable_value AS CHAR) val_char,CAST(variable_value AS DEC(9,4)) val_num
    FROM performance_schema.user_variables_by_thread
    WHERE (variable_name='bc' OR variable_name='cde')
    ORDER BY variable_name;
--#
-- source: suite/perfschema/t/variables_info.test:11
create table test.marker(before_marker timestamp, after_marker timestamp);
--#
-- source: suite/perfschema/t/variables_info.test:19
select VARIABLE_NAME, VARIABLE_SOURCE, SET_TIME, SET_USER, SET_HOST
  from performance_schema.variables_info
  where VARIABLE_SOURCE = 'EXPLICIT' AND
  VARIABLE_NAME LIKE 'performance%'
  order by VARIABLE_NAME;
--#
-- source: suite/perfschema/t/variables_info.test:27
select VARIABLE_NAME, VARIABLE_SOURCE, SET_TIME, SET_USER, SET_HOST
  from performance_schema.variables_info
  where VARIABLE_SOURCE = 'COMMAND_LINE' AND
  (VARIABLE_NAME = 'max_connections' OR
  VARIABLE_NAME = 'skip_networking')
  order by VARIABLE_NAME;
--#
-- source: suite/perfschema/t/variables_info.test:41
select VARIABLE_NAME, VARIABLE_SOURCE, SET_USER, SET_HOST
  from performance_schema.variables_info
  where VARIABLE_SOURCE = 'COMMAND_LINE' AND
  (VARIABLE_NAME = 'max_connections' OR
  VARIABLE_NAME = 'skip_networking')
  order by VARIABLE_NAME;
--#
-- source: suite/perfschema/t/variables_info.test:55
select VARIABLE_NAME, VARIABLE_SOURCE, SET_TIME, SET_USER, SET_HOST
  from performance_schema.variables_info
  where VARIABLE_SOURCE = 'PERSISTED'
  order by VARIABLE_NAME;
--#
-- source: suite/perfschema/t/variables_info.test:67
select VARIABLE_NAME, VARIABLE_SOURCE, SET_USER, SET_HOST
  from performance_schema.variables_info
  where VARIABLE_SOURCE = 'PERSISTED'
  order by VARIABLE_NAME;
--#
-- source: suite/perfschema/t/variables_info.test:74
SELECT now() into @before_timestamp;
--#
-- source: suite/perfschema/t/variables_info.test:87
SELECT now() into @after_timestamp;
--#
-- source: suite/perfschema/t/variables_info.test:89
truncate table test.marker;
--#
-- source: suite/perfschema/t/variables_info.test:90
insert into test.marker values (@before_timestamp, @after_timestamp);
--#
-- source: suite/perfschema/t/variables_info.test:98
select VARIABLE_NAME, VARIABLE_SOURCE,
  if (SET_TIME >= @before_timestamp, "pass", "fail") as SET_TIME_BEFORE_CHECK,
  if (SET_TIME <= @after_timestamp, "pass", "fail") as SET_TIME_AFTER_CHECK,
  SET_USER, SET_HOST
  from performance_schema.variables_info
  where VARIABLE_NAME in
    ('sort_buffer_size',
     'max_heap_table_size',
     'replica_net_timeout',
     'max_execution_time',
     'max_user_connections',
     'innodb_default_row_format')
  order by VARIABLE_NAME;
--#
-- source: suite/perfschema/t/variables_info.test:127
select VARIABLE_NAME, VARIABLE_SOURCE
  from performance_schema.variables_info
  where VARIABLE_NAME = 'innodb_fast_shutdown' OR
  VARIABLE_NAME = 'innodb_file_per_table';
--#
-- source: suite/perfschema/t/variables_info.test:139
select VARIABLE_NAME, VARIABLE_SOURCE, SET_TIME, SET_USER, SET_HOST
  from performance_schema.variables_info
  where VARIABLE_NAME = 'innodb_fast_shutdown' OR
  VARIABLE_NAME = 'innodb_file_per_table';
--#
-- source: suite/perfschema/t/variables_info.test:155
CREATE USER WL9720@localhost;
--#
-- source: suite/perfschema/t/variables_info.test:156
GRANT ALL ON *.* to WL9720@localhost;
--#
-- source: suite/perfschema/t/variables_info.test:165
SET SESSION max_heap_table_size=999424;
--#
-- source: suite/perfschema/t/variables_info.test:176
select VARIABLE_NAME, VARIABLE_SOURCE,
  if (SET_TIME >= @before_timestamp, "pass", "fail") as SET_TIME_BEFORE_CHECK,
  if (SET_TIME <= @after_timestamp, "pass", "fail") as SET_TIME_AFTER_CHECK,
  SET_USER, SET_HOST
  from performance_schema.variables_info
  where VARIABLE_NAME = 'max_heap_table_size';
--#
-- source: suite/perfschema/t/variables_info.test:188
select before_marker, after_marker into @before_timestamp, @after_timestamp
  from test.marker;
--#
-- source: suite/perfschema/t/variables_info.test:200
select VARIABLE_NAME, VARIABLE_SOURCE, SET_TIME, SET_USER, SET_HOST
  from performance_schema.variables_info
  where VARIABLE_NAME = 'session_track_system_variables';
--#
-- source: suite/perfschema/t/variables_info.test:222
select VARIABLE_NAME, VARIABLE_SOURCE,
  if (SET_TIME >= @before_timestamp, "pass", "fail") as SET_TIME_BEFORE_CHECK,
  if (SET_TIME <= @after_timestamp, "pass", "fail") as SET_TIME_AFTER_CHECK,
  SET_USER, SET_HOST
  from performance_schema.variables_info
  where VARIABLE_NAME = 'session_track_system_variables';
--#
-- source: suite/perfschema/t/variables_info.test:256
DROP USER WL9720@localhost;
--#
-- source: suite/perfschema/t/variables_info.test:259
select SET_TIME
  from performance_schema.variables_info
  where VARIABLE_NAME = 'sql_auto_is_null';
--#
-- source: suite/perfschema/t/variables_info.test:266
SET SESSION sql_auto_is_null= 1;
--#
-- source: suite/perfschema/t/variables_info.test:268
select SET_TIME is not null as CHECK_TIME
  from performance_schema.variables_info
  where VARIABLE_NAME = 'sql_auto_is_null';
--#
-- source: suite/perfschema/t/variables_info.test:272
select SET_TIME
  from performance_schema.variables_info
  where VARIABLE_NAME = 'sort_buffer_size';
--#
-- source: suite/perfschema/t/variables_info.test:281
select SET_TIME is not null as CHECK_TIME
  from performance_schema.variables_info
  where VARIABLE_NAME = 'sort_buffer_size';
--#
-- source: suite/perfschema/t/variables_info.test:289
select SET_TIME is not null as CHECK_TIME
  from performance_schema.variables_info
  where VARIABLE_NAME = 'foreign_key_checks';
--#
-- source: suite/perfschema/t/variables_info.test:305
select VARIABLE_NAME, VARIABLE_SOURCE,
  if (SET_TIME >= @before_timestamp, "pass", "fail") as SET_TIME_BEFORE_CHECK,
  if (SET_TIME <= @after_timestamp, "pass", "fail") as SET_TIME_AFTER_CHECK,
  SET_USER, SET_HOST
  from performance_schema.variables_info
  where VARIABLE_NAME = 'foreign_key_checks';
--#
-- source: suite/perfschema/t/variables_info.test:312
select SET_TIME
  from performance_schema.variables_info
  where VARIABLE_NAME = 'sql_log_bin';
--#
-- source: suite/perfschema/t/variables_info_autocommit.test:4
select * from performance_schema.variables_info
  where VARIABLE_NAME in ("autocommit", "big_tables");
--#
-- source: suite/query_rewrite_plugins/t/basic.test:11
SELECT PLUGIN_NAME, PLUGIN_TYPE
FROM information_schema.plugins
WHERE plugin_name = 'Rewriter';
--#
-- source: suite/query_rewrite_plugins/t/character_set.test:15
SELECT * FROM mydb.mytable WHERE mycol = 'xxx';
--#
-- source: suite/query_rewrite_plugins/t/character_set.test:18
CALL query_rewrite.flush_rewrite_rules();
--#
-- source: suite/query_rewrite_plugins/t/character_set.test:37
SET @@session.character_set_client = utf8mb4;
--#
-- source: suite/query_rewrite_plugins/t/character_set.test:39
SET @@session.character_set_client = DEFAULT;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:30
SELECT PLUGIN_NAME, PLUGIN_TYPE, PLUGIN_VERSION, PLUGIN_TYPE_VERSION
FROM information_schema.plugins
WHERE plugin_name LIKE 'ddl_rewriter';
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:54
CREATE TABLE t(i int)   ;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:57
CREATE TABLE t(i int, `j encryption='n'j` int);
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:77
CREATE TABLE t(i int) DATA DIRECTORY = "/tmp";
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:80
CREATE TABLE t(i int) ENCRYPTION = "n";
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:90
CREATE TABLE s.t(i int) DATA DIRECTORY = '/tmp';
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:93
CREATE TABLE t(i int);
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:93
CREATE SCHEMA s  ;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:104
CREATE SCHEMA `s encryption='n' s`;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:105
DROP SCHEMA `s encryption='n' s`;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:111
CREATE TABLE t(i int) DATA DIRECTORY = '/tmp', ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:113
create table t(i int) DATA DIRECTORY = '/tmp', ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:116
CREATE TABLE t(i int) data directory = '/tmp', ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:119
CREATE TABLE t(i int) INDEX DIRECTORY = '/tmp', ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:121
CREATE TABLE t(i int) index directory = '/tmp', ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:124
CREATE TABLE t(i int) ENCRYPTION = 'N', ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:126
CREATE TABLE t(i int) encryption = 'n', ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:128
CREATE TABLE t(i int) ENCRYPTION = 'Y', ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:130
CREATE TABLE t(i int) ENCRYPTION = 'y', ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:138
CREATE TABLE t(i int) ENGINE = MyISAM ENCRYPTION = 'N';
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:140
CREATE TABLE t(i int) ENGINE = MyISAM,ENCRYPTION = 'N';
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:142
CREATE TABLE t(i int) ENGINE = MyISAM, ENCRYPTION = 'N';
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:144
CREATE TABLE t(i int) ENGINE = MyISAM ,ENCRYPTION = 'N';
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:146
CREATE TABLE t(i int) ENGINE = MyISAM , ENCRYPTION = 'N';
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:154
CREATE TABLE t(i int) ENCRYPTION = 'N' ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:156
CREATE TABLE t(i int) ENCRYPTION = 'N',ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:160
CREATE TABLE t(i int) ENCRYPTION = 'N' ,ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:162
CREATE TABLE t(i int) ENCRYPTION = 'N' , ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:170
CREATE TABLE t(i int) ENCRYPTION 'N' ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:172
CREATE TABLE t(i int) ENCRYPTION='N' ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:174
CREATE TABLE t(i int) ENCRYPTION= 'N' ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:176
CREATE TABLE t(i int) ENCRYPTION ='N' ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:186
CREATE TABLE t(i int) ENCRYPTION ='N'
                      ,ENGINE = MyISAM
                      DATA
                      DIRECTORY = '/tmp'
                      DEFAULT CHARSET latin1
                      INDEX

                      DIRECTORY '/t
                      mp';
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:202
CREATE TABLE t (
    i  int NOT NULL AUTO_INCREMENT,
    mt mediumtext NOT NULL,
    c  varchar(10) NOT NULL,
    ti tinyint(1) unsigned NOT NULL,
    PRIMARY KEY (i, ti)
  )
  ENGINE = InnoDB AUTO_INCREMENT = 0
  DEFAULT CHARSET = latin1, DATA DIRECTORY = '/tmp'
  PARTITION BY LIST (ti) (
    PARTITION p0 VALUES IN (0) ENGINE = InnoDB,
    PARTITION p1 VALUES IN (1) DATA DIRECTORY = '/tmp' ,ENGINE = InnoDB
  );
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:223
CREATE PROCEDURE p() CREATE TABLE test.t(i int) ENCRYPTION = 'N';
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:236
PREPARE stmt FROM 'CREATE TABLE test.t(i int) ENCRYPTION = "N"';
--#
-- source: suite/query_rewrite_plugins/t/delete.test:15
INSERT INTO t1 VALUES (1, 2), (3, 4), (5, 2), (7, 4);
--#
-- source: suite/query_rewrite_plugins/t/delete.test:16
INSERT INTO t2 VALUES (10, 20), (30, 40), (50, 60);
--#
-- source: suite/query_rewrite_plugins/t/delete.test:17
CREATE VIEW v1 AS SELECT t1.* FROM t1 JOIN t2 ON t1.b=t2.b;
--#
-- source: suite/query_rewrite_plugins/t/delete.test:18
CREATE VIEW v2 AS SELECT b, a FROM t1 WHERE b > 20;
--#
-- source: suite/query_rewrite_plugins/t/delete.test:22
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'DELETE FROM test.t1 PARTITION (p0) WHERE a = ? ORDER BY b LIMIT 2',
         'DELETE FROM test.t1 PARTITION (p0) WHERE b = ? ORDER BY b LIMIT 2' ),

       ( 'DELETE test.t1 FROM test.t1 join test.t2 WHERE test.t1.a = ?',
         'DELETE test.t1 FROM test.t1 join test.t2 WHERE test.t1.a IN (?,3,5)' ),

       ( 'DELETE test.v1 FROM test.v1 join test.t2 WHERE test.v1.a = ?',
         'DELETE test.v1 FROM test.v1 join test.t2 WHERE test.v1.a IN (?,3,5)' ),

       ( 'DELETE test.v2 FROM test.v2 WHERE test.v2.a = ?',
         'DELETE test.v2 FROM test.v2 WHERE test.v2.a IN (?,3,5)' ),

       ( 'DELETE FROM test.v1',
         'DELETE FROM test.t2' );
--#
-- source: suite/query_rewrite_plugins/t/delete.test:40
DELETE FROM test.t1 PARTITION (p0) WHERE a = 4 ORDER BY b LIMIT 2;
--#
-- source: suite/query_rewrite_plugins/t/delete.test:43
DELETE test.t1 FROM test.t1 join test.t2 WHERE test.t1.a = 1;
--#
-- source: suite/query_rewrite_plugins/t/delete.test:48
DELETE test.v1 FROM test.v1 join test.t2 WHERE test.v1.a = 1;
--#
-- source: suite/query_rewrite_plugins/t/delete.test:51
DELETE test.v2 FROM test.v2 WHERE test.v2.a = 1;
--#
-- source: suite/query_rewrite_plugins/t/delete.test:54
DELETE FROM test.v1;
--#
-- source: suite/query_rewrite_plugins/t/deleted_rule.test:7
CREATE TABLE t1 ( c1 VARCHAR(10) );
--#
-- source: suite/query_rewrite_plugins/t/deleted_rule.test:8
INSERT INTO t1 VALUES ( 'abc' ), ( 'def' );
--#
-- source: suite/query_rewrite_plugins/t/deleted_rule.test:10
CREATE TABLE t2 ( c1 VARCHAR(10) );
--#
-- source: suite/query_rewrite_plugins/t/deleted_rule.test:11
INSERT INTO t2 VALUES ( '123' ), ( '456' );
--#
-- source: suite/query_rewrite_plugins/t/deleted_rule.test:15
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT * FROM test.t1', 'SELECT * FROM test.t2' );
--#
-- source: suite/query_rewrite_plugins/t/deleted_rule.test:23
DELETE FROM query_rewrite.rewrite_rules
WHERE pattern = 'SELECT * FROM test.t1';
--#
-- source: suite/query_rewrite_plugins/t/digest_collision.test:5
SET sql_mode = concat ( @@sql_mode, ',PIPES_AS_CONCAT' );
--#
-- source: suite/query_rewrite_plugins/t/digest_collision.test:15
SET @query_term = 'SELECT * FROM test.t1 WHERE a = "digest_collision.test"';
--#
-- source: suite/query_rewrite_plugins/t/digest_collision.test:16
SET @a_union_branch = ' UNION ' || @query_term;
--#
-- source: suite/query_rewrite_plugins/t/digest_collision.test:17
SET @tail1 = 'UNION SELECT 1';
--#
-- source: suite/query_rewrite_plugins/t/digest_collision.test:18
SET @tail2 = 'UNION SELECT 2';
--#
-- source: suite/query_rewrite_plugins/t/digest_collision.test:20
SELECT character_maximum_length INTO @max_pattern_length
FROM information_schema.columns
WHERE table_name = 'rewrite_rules'
AND column_name = 'pattern';
--#
-- source: suite/query_rewrite_plugins/t/digest_collision.test:25
SET @no_unions_that_fit =
  floor(
    ( @max_pattern_length - char_length(@query_term) - char_length(@tail1) ) /
    char_length(@a_union_branch));
--#
-- source: suite/query_rewrite_plugins/t/digest_collision.test:30
SELECT @query_term, @a_union_branch, @max_pattern_length, @no_unions_that_fit;
--#
-- source: suite/query_rewrite_plugins/t/digest_collision.test:32
SET @pattern1 = @query_term || repeat( @a_union_branch, @no_unions_that_fit);
--#
-- source: suite/query_rewrite_plugins/t/digest_collision.test:34
SET @pattern2 = concat ( @pattern1, @tail1 );
--#
-- source: suite/query_rewrite_plugins/t/digest_collision.test:36
SET @nonmatching_query = concat ( @pattern1, @tail2 );
--#
-- source: suite/query_rewrite_plugins/t/digest_collision.test:38
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement  )
VALUES ( @pattern1, 'SELECT "Rewrite rule #1"' ),
       ( @pattern2, 'SELECT "Rewrite rule #2"' );
--#
-- source: suite/query_rewrite_plugins/t/digest_collision.test:44
SELECT group_concat(replacement) =
  'SELECT "Rewrite rule #1",SELECT "Rewrite rule #2"'
AS digests_indeed_collide
FROM query_rewrite.rewrite_rules
GROUP BY pattern_digest;
--#
-- source: suite/query_rewrite_plugins/t/digest_collision.test:50
SELECT char_length(pattern) FROM query_rewrite.rewrite_rules;
--#
-- source: suite/query_rewrite_plugins/t/digest_collision.test:53
EXECUTE pattern1_stmt;
--#
-- source: suite/query_rewrite_plugins/t/digest_collision.test:56
EXECUTE pattern2_stmt;
--#
-- source: suite/query_rewrite_plugins/t/digest_collision.test:61
EXECUTE nonmatching_stmt;
--#
-- source: suite/query_rewrite_plugins/t/digest_collision.test:67
SELECT search_error_log( '[Note]', '%Plugin Rewriter reported: ''Statement "SELECT * FROM test.t1 ' ||
                           'WHERE a = "digest_collision.test"%' );
--#
-- source: suite/query_rewrite_plugins/t/disabled_rule.test:7
CREATE TABLE t1 ( c1 VARCHAR(10), c2 VARCHAR(10) );
--#
-- source: suite/query_rewrite_plugins/t/disabled_rule.test:9
INSERT INTO t1 VALUES ( 'abc', 'def' ), ( 'ghi', 'klm' ), ( 'nop', 'qrs' );
--#
-- source: suite/query_rewrite_plugins/t/disabled_rule.test:13
INSERT INTO t2 VALUES ( 'abc' ), ( 'klm' );
--#
-- source: suite/query_rewrite_plugins/t/disabled_rule.test:17
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement, enabled )
VALUES ( 'SELECT * FROM test.t2',
         'SELECT * FROM test.t1 JOIN test.t2 ON test.t1.c1 = test.t2.c1', 'NO'
         );
--#
-- source: suite/query_rewrite_plugins/t/disabled_rule.test:25
SELECT * FROM test.t2;
--#
-- source: suite/query_rewrite_plugins/t/disabled_rule.test:28
SELECT pattern, replacement, enabled FROM query_rewrite.rewrite_rules;
--#
-- source: suite/query_rewrite_plugins/t/disabled_rule.test:31
UPDATE query_rewrite.rewrite_rules
SET enabled = 'YES'
WHERE pattern = 'SELECT * FROM test.t2';
--#
-- source: suite/query_rewrite_plugins/t/disabled_rule.test:41
UPDATE query_rewrite.rewrite_rules
SET enabled = 'NO'
WHERE pattern = 'SELECT * FROM test.t2';
--#
-- source: suite/query_rewrite_plugins/t/engines.test:9
ALTER TABLE query_rewrite.rewrite_rules DROP COLUMN pattern_digest;
--#
-- source: suite/query_rewrite_plugins/t/engines.test:11
ALTER TABLE query_rewrite.rewrite_rules ENGINE = myisam;
--#
-- source: suite/query_rewrite_plugins/t/engines.test:12
SELECT engine FROM information_schema.tables WHERE table_name = 'rewrite_rules';
--#
-- source: suite/query_rewrite_plugins/t/engines.test:16
ALTER TABLE query_rewrite.rewrite_rules ENGINE = memory;
--#
-- source: suite/query_rewrite_plugins/t/error-nodb.test:7
SET sql_mode = 'PIPES_AS_CONCAT';
--#
-- source: suite/query_rewrite_plugins/t/error-nodb.test:8
CALL mtr.add_suppression("Plugin rewriter reported: " ||
                         "'Wrong column count or names when loading rules.'");
--#
-- source: suite/query_rewrite_plugins/t/errors.test:8
CALL mtr.add_suppression("Plugin rewriter reported: " ||
                         "'Some rules failed to load.'");
--#
-- source: suite/query_rewrite_plugins/t/errors.test:22
SELECT load_rewrite_rules();
--#
-- source: suite/query_rewrite_plugins/t/errors.test:23
DROP FUNCTION load_rewrite_rules;
--#
-- source: suite/query_rewrite_plugins/t/errors.test:26
INSERT INTO t1 VALUES( 'abc', 'def' ), ( 'ghi', 'klm' ), ( 'nop', 'qrs' );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:28
CREATE TABLE t2( c1 VARCHAR(10) );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:29
INSERT INTO t2 VALUES ( 'tuv' ), ( 'wxy' );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:34
CREATE DATABASE query_rewrite;
--#
-- source: suite/query_rewrite_plugins/t/errors.test:35
CREATE TABLE query_rewrite.rewrite_rules ( pattern INT, replacement INT );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:41
SHOW STATUS LIKE 'Rewriter_reload_error';
--#
-- source: suite/query_rewrite_plugins/t/errors.test:42
SHOW STATUS LIKE 'Rewriter_number_loaded_rules';
--#
-- source: suite/query_rewrite_plugins/t/errors.test:47
SELECT search_error_log( '[Error]', "%Plugin Rewriter reported: 'Wrong%" );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:48
SHOW STATUS LIKE 'Rewriter_number_reloads';
--#
-- source: suite/query_rewrite_plugins/t/errors.test:55
CREATE TABLE query_rewrite.rewrite_rules ( enabled CHAR(1) DEFAULT 'Y' );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:82
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT c1 FROM test.t1 WHERE c1 = ?', 'SELECT c1 FROM test.t2 WHERE q c1 = ?' );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:91
SELECT c1 FROM test.t1 WHERE c1 = 'abc';
--#
-- source: suite/query_rewrite_plugins/t/errors.test:93
SELECT * FROM query_rewrite.rewrite_rules;
--#
-- source: suite/query_rewrite_plugins/t/errors.test:96
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT c1 FROM test.t1', 'SELECT * FROM test.t1' );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:108
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT c1 FROM test.t1 WHERE dqdq c1 = ? OR c2 = ?',
         'SELECT * FROM test.t1 WHERE c2 = ? OR c1 = ?' );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:121
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT c1 FROM test.t1 WHERE c2 = ?', '' );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:132
DELETE FROM query_rewrite.rewrite_rules
WHERE pattern = 'SELECT c1 FROM test.t1 WHERE c2 = ?';
--#
-- source: suite/query_rewrite_plugins/t/errors.test:135
ALTER TABLE query_rewrite.rewrite_rules
MODIFY COLUMN replacement VARCHAR(10000) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin;
--#
-- source: suite/query_rewrite_plugins/t/errors.test:138
INSERT INTO query_rewrite.rewrite_rules ( pattern )
VALUES ( 'SELECT c1 FROM test.t1 WHERE c2 = ?' );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:152
ALTER TABLE query_rewrite.rewrite_rules
MODIFY COLUMN pattern VARCHAR(5000) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin;
--#
-- source: suite/query_rewrite_plugins/t/errors.test:155
INSERT INTO query_rewrite.rewrite_rules ( replacement )
VALUES ( 'SELECT c1 FROM test.t1 WHERE c2 = ?' );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:167
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES
( 'SELECT * FROM test.t1 WHERE c1 = ?', 'SELECT * FROM test.t2 WHERE c2 = ? AND c1 = ?' );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:177
SELECT * FROM test.t1 WHERE c1 = 'abc';
--#
-- source: suite/query_rewrite_plugins/t/errors.test:183
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT "Fail, please", ?', 'SELECT 1 LIMIT ?' );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:197
SELECT 'Fail, please', 'a';
--#
-- source: suite/query_rewrite_plugins/t/errors.test:200
SELECT c1 FROM test.t1;
--#
-- source: suite/query_rewrite_plugins/t/errors.test:203
UPDATE query_rewrite.rewrite_rules
SET replacement = 'SELECT c1 FROM test.t2 WHERE c1 = ?', enabled = 'YES'
WHERE pattern = 'SELECT c1 FROM test.t1 WHERE c1 = ?';
--#
-- source: suite/query_rewrite_plugins/t/errors.test:213
SELECT c1 FROM test.t2 WHERE c1 = 'tuv';
--#
-- source: suite/query_rewrite_plugins/t/errors.test:221
DELETE FROM query_rewrite.rewrite_rules WHERE pattern <> 'SELECT c1 FROM test.t1';
--#
-- source: suite/query_rewrite_plugins/t/errors.test:222
DELETE FROM query_rewrite.rewrite_rules WHERE pattern IS NULL;
--#
-- source: suite/query_rewrite_plugins/t/errors.test:223
DELETE FROM query_rewrite.rewrite_rules WHERE replacement IS NULL;
--#
-- source: suite/query_rewrite_plugins/t/errors.test:230
SELECT c1 FROM t1 WHERE c1 = 'abc';
--#
-- source: suite/query_rewrite_plugins/t/errors.test:237
DELETE FROM query_rewrite.rewrite_rules;
--#
-- source: suite/query_rewrite_plugins/t/errors.test:239
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'error', 'error' ),
       ( 'select 1', 'select 2' );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:254
UPDATE performance_schema.setup_consumers
SET enabled = 'NO'
WHERE NAME = 'statements_digest';
--#
-- source: suite/query_rewrite_plugins/t/errors.test:261
PREPARE stmt1 FROM 'SELECT 1';
--#
-- source: suite/query_rewrite_plugins/t/errors.test:265
UPDATE performance_schema.setup_consumers
SET enabled = 'YES'
WHERE NAME = 'statements_digest';
--#
-- source: suite/query_rewrite_plugins/t/insert.test:7
CREATE TABLE t1 ( a INT, b INT , c INT, PRIMARY KEY(a));
--#
-- source: suite/query_rewrite_plugins/t/insert.test:8
CREATE TABLE t2 ( c INT, d INT );
--#
-- source: suite/query_rewrite_plugins/t/insert.test:9
INSERT INTO t1 (a, b) VALUES (1, 2), (3, 4), (4, 5);
--#
-- source: suite/query_rewrite_plugins/t/insert.test:10
INSERT INTO t2 VALUES (10, 20);
--#
-- source: suite/query_rewrite_plugins/t/insert.test:14
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'INSERT INTO test.t1 ( a, b ) VALUES ( ?, ? )
          ON DUPLICATE KEY UPDATE c = ?, a = ?',
         'INSERT INTO test.t1 ( b, a ) VALUES ( ?, ? )
          ON DUPLICATE KEY UPDATE c = ?, a = 25' ),
       ( 'INSERT INTO test.t1 ( a, b ) SELECT c, d FROM test.t2 WHERE c IN (?, ?)',
         'INSERT INTO test.t1 ( a, b ) VALUES ( ?, ? )' ),
       ( 'REPLACE INTO test.t1 ( a, b ) SELECT c, d FROM test.t2 WHERE c IN (?, ?)',
         'REPLACE INTO test.t1 ( a, b ) VALUES ( ?, ? )' ),
        ('INSERT INTO test.t1 ( a, b ) SELECT c + 2222, 2 FROM test.t2',
         'INSERT /*+ QB_NAME(hi) */ INTO test.t1 ( a, b )
          SELECT c + 2222, 2 FROM test.t2'),
        ('INSERT INTO test.t1(a, c) VALUES(?, ?), (?, ?)',
        'INSERT INTO test.t1(a, b) VALUES(?, ?), (?, ?)'),
        ('REPLACE INTO test.t1(a, c) VALUES(?, ?)',
        'REPLACE INTO test.t1(a, c) VALUES(?, 2)'),
        ('INSERT INTO test.t1 ( a, b ) SELECT ?, ? FROM test.t2',
        'INSERT INTO test.t1 ( a, c ) SELECT ?, ? FROM test.t2');
--#
-- source: suite/query_rewrite_plugins/t/insert.test:36
INSERT INTO test.t1 ( a, b ) VALUES ( 2, 1 )
ON DUPLICATE KEY UPDATE c = 5, a = 5;
--#
-- source: suite/query_rewrite_plugins/t/insert.test:40
INSERT INTO test.t1 ( a, b ) SELECT c, d FROM test.t2 WHERE c IN (11, 31);
--#
-- source: suite/query_rewrite_plugins/t/insert.test:43
INSERT INTO test.t1( a, b ) SELECT c + 2222, 2 FROM test.t2;
--#
-- source: suite/query_rewrite_plugins/t/insert.test:46
REPLACE INTO test.t1 ( a, b ) SELECT c, d FROM test.t2 WHERE c IN (100, 300);
--#
-- source: suite/query_rewrite_plugins/t/insert.test:50
INSERT INTO test.t1(a, c) VALUES(1001, 200), (1000, 2000);
--#
-- source: suite/query_rewrite_plugins/t/insert.test:51
REPLACE INTO test.t1(a, c) VALUES(1002, 200);
--#
-- source: suite/query_rewrite_plugins/t/insert.test:55
INSERT INTO test.t1 ( a, b ) SELECT 22, 3 FROM test.t2;
--#
-- source: suite/query_rewrite_plugins/t/insert.test:58
INSERT INTO test.t1 ( a, b ) SELECT c, d FROM test.t2;
--#
-- source: suite/query_rewrite_plugins/t/joins.test:3
CREATE TABLE t1 ( c1 INTEGER, c2 INTEGER );
--#
-- source: suite/query_rewrite_plugins/t/joins.test:4
CREATE TABLE t2 ( c1 INTEGER, c2 INTEGER );
--#
-- source: suite/query_rewrite_plugins/t/joins.test:5
INSERT INTO t1 VALUES (1, 2), (2, 0), (3, 1), (4, 3), (5, 4), (6, 1), (7, 2);
--#
-- source: suite/query_rewrite_plugins/t/joins.test:6
INSERT INTO t2 VALUES (1, 1), (3, 3), (4, 0), (6, 3), (9, 1), (8, 10);
--#
-- source: suite/query_rewrite_plugins/t/joins.test:12
INSERT INTO query_rewrite.rewrite_rules( pattern, replacement  )
VALUES ( 'SELECT * FROM test.t1 JOIN test.t2 ON ' ||
         '( test.t1.c1 = test.t2.c1 AND test.t1.c2 > ? )',
         'SELECT * FROM test.t1 JOIN test.t2 ON ' ||
         '( test.t1.c1 = test.t2.c1 AND test.t2.c2 > ? )' ),
       ( 'SELECT * FROM ( SELECT * FROM test.t2 WHERE c1=? ) b',
         'SELECT * FROM test.t1 WHERE c1=?' ),
       ( 'SELECT ( SELECT c1 FROM test.t2 WHERE c2=? ) c1',
         'SELECT c1, c2 FROM test.t1 WHERE c2=?' ),
       ( 'SELECT * FROM test.t1 ' ||
         'JOIN ( SELECT * FROM test.t2 WHERE c1 > ? ) a ' ||
         'ON ( test.t1.c1 = test.t2.c1 AND test.t1.c2 <> ? )',
         'SELECT * FROM test.t1 JOIN test.t2 ' ||
         'ON ( test.t1.c1 = test.t2.c1 AND test.t2.c1 > ? AND test.t1.c2 <> ? )'),
       ( 'WITH qn AS ( SELECT c1 FROM test.t2 WHERE c2 = ? ) SELECT c1 FROM qn',
         'SELECT c1, c2+1 FROM test.t1 WHERE c2=?' ),
       ( 'WITH qn AS ( SELECT c1 FROM test.t2 WHERE c2 = ? ) SELECT * FROM qn, qn AS qn1',
         'WITH qn(a,b) AS ( SELECT c1,c2+1 FROM test.t1 WHERE c2 = ? ) SELECT * FROM qn, qn AS qn1'
       );
--#
-- source: suite/query_rewrite_plugins/t/joins.test:36
SELECT * FROM t1 JOIN t2 ON ( t1.c1 = t2.c1 AND t2.c2 > 2 );
--#
-- source: suite/query_rewrite_plugins/t/joins.test:38
SELECT * FROM ( SELECT * FROM test.t2 WHERE c1 = 3 ) b;
--#
-- source: suite/query_rewrite_plugins/t/joins.test:40
SELECT ( SELECT c1 FROM test.t2 WHERE c2 = 1 ) c1;
--#
-- source: suite/query_rewrite_plugins/t/joins.test:42
SELECT *
FROM test.t1 JOIN ( SELECT * FROM test.t2 WHERE c1 > 1 ) a
ON ( test.t1.c1 = test.t2.c1 AND test.t1.c2 <> 3 );
--#
-- source: suite/query_rewrite_plugins/t/joins.test:46
WITH qn AS ( SELECT c1 FROM test.t2 WHERE c2 = 1 ) SELECT c1 FROM qn;
--#
-- source: suite/query_rewrite_plugins/t/joins.test:49
WITH qn AS ( SELECT c1 FROM test.t2 WHERE c2 = 1 ) SELECT * FROM qn, qn AS qn1;
--#
-- source: suite/query_rewrite_plugins/t/logging_general.test:9
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement  )
  VALUES ( 'SELECT"The_original_query"', 'SELECT"The_rewritten_query"');
--#
-- source: suite/query_rewrite_plugins/t/logging_general.test:16
SELECT 'The_original_query';
--#
-- source: suite/query_rewrite_plugins/t/logging_general_raw.test:11
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement  )
VALUES ( 'SELECT"The_original_query"', 'SELECT"The_rewritten_query"' );
--#
-- source: suite/query_rewrite_plugins/t/multiple.test:19
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT "abc"', 'SELECT "Rewritten"' );
--#
-- source: suite/query_rewrite_plugins/t/multiple.test:26
SELECT 'abc';
--#
-- source: suite/query_rewrite_plugins/t/multiple.test:27
SELECT 'ABC';
--#
-- source: suite/query_rewrite_plugins/t/new_rule.test:23
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )

VALUES ( 'SELECT * FROM test.t1 WHERE ( c1 = ? AND TRUE ) OR c2 = ?',
         'SELECT c1 FROM test.t1 WHERE c1 = ?' ),

       ( 'SELECT * FROM test.t2',
         'SELECT * FROM test.t1 JOIN test.t2 ON test.t1.c1 = t2.c1' );
--#
-- source: suite/query_rewrite_plugins/t/new_rule.test:37
SELECT c2 FROM test.t1;
--#
-- source: suite/query_rewrite_plugins/t/new_rule.test:42
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT c2 FROM test.t1', 'SELECT * FROM test.t1' );
--#
-- source: suite/query_rewrite_plugins/t/normalized.test:16
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ('SELECT /*+ NO_MRR(t1 idx1) */ * FROM test.t1',
        'SELECT /*+ MRR(t1) */ * FROM test.t1');
--#
-- source: suite/query_rewrite_plugins/t/normalized.test:21
SELECT normalized_pattern FROM query_rewrite.rewrite_rules;
--#
-- source: suite/query_rewrite_plugins/t/optional_columns.test:27
ALTER TABLE query_rewrite.rewrite_rules DROP COLUMN message;
--#
-- source: suite/query_rewrite_plugins/t/optional_columns.test:34
ALTER TABLE query_rewrite.rewrite_rules DROP COLUMN normalized_pattern;
--#
-- source: suite/query_rewrite_plugins/t/performance_schema.test:10
SELECT enabled INTO @original_setting
FROM performance_schema.setup_consumers
WHERE NAME = 'statements_digest';
--#
-- source: suite/query_rewrite_plugins/t/performance_schema.test:20
SELECT 'original';
--#
-- source: suite/query_rewrite_plugins/t/performance_schema.test:24
SELECT sql_text, digest
FROM performance_schema.events_statements_history
WHERE sql_text = "SELECT 'original'";
--#
-- source: suite/query_rewrite_plugins/t/performance_schema.test:32
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT "original"', 'SELECT "rewritten"' );
--#
-- source: suite/query_rewrite_plugins/t/performance_schema.test:43
SELECT sql_text, digest
FROM performance_schema.events_statements_history
WHERE sql_text LIKE 'SELECT %' AND sql_text NOT LIKE '%@@skip_networking%@@skip_name_resolve%' ORDER BY event_id;
--#
-- source: suite/query_rewrite_plugins/t/performance_schema.test:48
UPDATE performance_schema.setup_consumers
SET enabled = @original_setting
WHERE NAME = 'statements_digest';
--#
-- source: suite/query_rewrite_plugins/t/pre_parse_example.test:9
SELECT PLUGIN_NAME, PLUGIN_TYPE
FROM information_schema.plugins
WHERE plugin_name LIKE 'rewrite%';
--#
-- source: suite/query_rewrite_plugins/t/pre_parse_example.test:17
SELECT 'LOWERCASE';
--#
-- source: suite/query_rewrite_plugins/t/pre_parse_example.test:20
SELECT 'LOWERCASE AGAIN';
--#
-- source: suite/query_rewrite_plugins/t/pre_parse_example.test:24
SELECT @c1p1;
--#
-- source: suite/query_rewrite_plugins/t/pre_parse_example.test:25
SELECT @c2p1;
--#
-- source: suite/query_rewrite_plugins/t/pre_parse_example.test:32
SELECT 'UPPERCASE';
--#
-- source: suite/query_rewrite_plugins/t/prepared_statements.test:7
CREATE TABLE t1 ( a INTEGER, b CHAR(1) );
--#
-- source: suite/query_rewrite_plugins/t/prepared_statements.test:8
INSERT INTO t1 VALUES ( 1, 'a' ), ( 2, 'b' ), ( 3, 'c' );
--#
-- source: suite/query_rewrite_plugins/t/prepared_statements.test:12
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT a FROM test.t1 WHERE a = ?',
         'SELECT b FROM test.t1 WHERE a = ?' ),
       ( 'SELECT 1, ?', 'SELECT "rewritten"' );
--#
-- source: suite/query_rewrite_plugins/t/prepared_statements.test:19
SELECT a FROM test.t1 WHERE a = 1;
--#
-- source: suite/query_rewrite_plugins/t/prepared_statements.test:21
PREPARE stmt1 FROM 'SELECT a FROM test.t1 WHERE a = 1';
--#
-- source: suite/query_rewrite_plugins/t/prepared_statements.test:24
PREPARE stmt2 FROM 'SELECT a FROM test.t1 WHERE a = ?';
--#
-- source: suite/query_rewrite_plugins/t/prepared_statements.test:26
SET @var = 1;
--#
-- source: suite/query_rewrite_plugins/t/prepared_statements.test:27
EXECUTE stmt2 USING @var;
--#
-- source: suite/query_rewrite_plugins/t/prepared_statements.test:29
SET @var = 2;
--#
-- source: suite/query_rewrite_plugins/t/prepared_statements.test:32
SET @var = 3;
--#
-- source: suite/query_rewrite_plugins/t/prepared_statements.test:35
PREPARE stmt3 FROM 'SELECT 1, ?';
--#
-- source: suite/query_rewrite_plugins/t/prepared_statements.test:36
SET @var= 1;
--#
-- source: suite/query_rewrite_plugins/t/prepared_statements.test:41
PREPARE stmt3 FROM 'SELECT ?, ?';
--#
-- source: suite/query_rewrite_plugins/t/prepared_statements.test:43
EXECUTE stmt3 USING @var, @var;
--#
-- source: suite/query_rewrite_plugins/t/privileges.test:10
CREATE USER mysqluser1@localhost;
--#
-- source: suite/query_rewrite_plugins/t/privileges.test:15
INSERT INTO query_rewrite.rewrite_rules ( pattern ) VALUES ( '' );
--#
-- source: suite/query_rewrite_plugins/t/privileges.test:17
INSERT INTO query_rewrite.rewrite_rules ( replacement ) VALUES ( '' );
--#
-- source: suite/query_rewrite_plugins/t/privileges.test:19
INSERT INTO query_rewrite.rewrite_rules ( enabled ) VALUES ( '' );
--#
-- source: suite/query_rewrite_plugins/t/privileges.test:21
INSERT INTO query_rewrite.rewrite_rules ( message ) VALUES ( '' );
--#
-- source: suite/query_rewrite_plugins/t/privileges.test:24
SELECT pattern FROM query_rewrite.rewrite_rules;
--#
-- source: suite/query_rewrite_plugins/t/privileges.test:26
SELECT replacement FROM query_rewrite.rewrite_rules;
--#
-- source: suite/query_rewrite_plugins/t/privileges.test:28
SELECT enabled FROM query_rewrite.rewrite_rules;
--#
-- source: suite/query_rewrite_plugins/t/privileges.test:30
SELECT message FROM query_rewrite.rewrite_rules;
--#
-- source: suite/query_rewrite_plugins/t/privileges.test:33
UPDATE query_rewrite.rewrite_rules SET pattern = '';
--#
-- source: suite/query_rewrite_plugins/t/privileges.test:35
UPDATE query_rewrite.rewrite_rules SET replacement = '';
--#
-- source: suite/query_rewrite_plugins/t/privileges.test:37
UPDATE query_rewrite.rewrite_rules SET enabled = '';
--#
-- source: suite/query_rewrite_plugins/t/privileges.test:39
UPDATE query_rewrite.rewrite_rules SET message = '';
--#
-- source: suite/query_rewrite_plugins/t/privileges.test:48
DROP USER mysqluser1@localhost;
--#
-- source: suite/query_rewrite_plugins/t/recovery.test:9
SELECT plugin_name, plugin_type
FROM information_schema.plugins
WHERE plugin_name = 'Rewriter';
--#
-- source: suite/query_rewrite_plugins/t/recovery.test:13
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT "Rewrite"', 'SELECT "Rewritten"' );
--#
-- source: suite/query_rewrite_plugins/t/recovery.test:19
SELECT 'Rewrite';
--#
-- source: suite/query_rewrite_plugins/t/refresh_thread.test:20
CALL mtr.add_suppression( "Got error from storage engine while refreshing " ||
                          "rewrite rules." );
--#
-- source: suite/query_rewrite_plugins/t/refresh_thread.test:31
SELECT COUNT(user) FROM information_schema.processlist WHERE user LIKE 'root';
--#
-- source: suite/query_rewrite_plugins/t/refresh_thread.test:44
SET debug_sync = 'now WAIT_FOR parked';
--#
-- source: suite/query_rewrite_plugins/t/rpl_ddl_rewriter.test:34
CREATE SCHEMA mysqltest_ddl_rewriter;
--#
-- source: suite/query_rewrite_plugins/t/rpl_ddl_rewriter.test:35
USE mysqltest_ddl_rewriter;
--#
-- source: suite/query_rewrite_plugins/t/rpl_ddl_rewriter.test:36
CREATE TABLE t1(i int) DATA DIRECTORY = '/tmp';
--#
-- source: suite/query_rewrite_plugins/t/rpl_ddl_rewriter.test:37
CREATE TABLE t2(i int) INDEX DIRECTORY = '/tmp';
--#
-- source: suite/query_rewrite_plugins/t/rpl_ddl_rewriter.test:38
CREATE TABLE t3(i int) ENCRYPTION = 'n';
--#
-- source: suite/query_rewrite_plugins/t/rpl_ddl_rewriter.test:66
DROP SCHEMA mysqltest_ddl_rewriter;
--#
-- source: suite/query_rewrite_plugins/t/rpl_skip_rewrite.test:47
SELECT PLUGIN_NAME, PLUGIN_TYPE, PLUGIN_VERSION, PLUGIN_TYPE_VERSION
FROM information_schema.plugins
WHERE plugin_name LIKE 'Rewriter';
--#
-- source: suite/query_rewrite_plugins/t/rpl_skip_rewrite.test:51
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement)
VALUES ('INSERT INTO test.t1 (a,b) VALUES (?, ?)',
        'INSERT INTO test.t1 (b,a) VALUES (?, ?)');
--#
-- source: suite/query_rewrite_plugins/t/rpl_skip_rewrite.test:63
SET @saved_binlog_format=@@global.binlog_format;
--#
-- source: suite/query_rewrite_plugins/t/rpl_skip_rewrite.test:64
SET SESSION binlog_format = 'STATEMENT';
--#
-- source: suite/query_rewrite_plugins/t/rpl_skip_rewrite.test:69
CREATE USER 'replication_applier'@'localhost';
--#
-- source: suite/query_rewrite_plugins/t/rpl_skip_rewrite.test:70
GRANT SYSTEM_VARIABLES_ADMIN, REPLICATION_APPLIER, CREATE, INSERT, DELETE, SKIP_QUERY_REWRITE on *.* to 'replication_applier'@'localhost';
--#
-- source: suite/query_rewrite_plugins/t/rpl_skip_rewrite.test:77
CREATE TABLE test.t1 ( a INT, b INT , c INT, PRIMARY KEY(a));
--#
-- source: suite/query_rewrite_plugins/t/rpl_skip_rewrite.test:78
INSERT INTO test.t1 (a, b) VALUES (1, 2);
--#
-- source: suite/query_rewrite_plugins/t/rpl_skip_rewrite.test:95
REVOKE SKIP_QUERY_REWRITE ON *.* FROM 'replication_applier'@'localhost';
--#
-- source: suite/query_rewrite_plugins/t/rpl_skip_rewrite.test:101
INSERT INTO test.t1 (a, b) VALUES (3, 4);
--#
-- source: suite/query_rewrite_plugins/t/rpl_skip_rewrite.test:121
CHANGE REPLICATION SOURCE TO PRIVILEGE_CHECKS_USER = NULL;
--#
-- source: suite/query_rewrite_plugins/t/rpl_skip_rewrite.test:127
INSERT INTO test.t1 (a, b) VALUES (5, 6);
--#
-- source: suite/query_rewrite_plugins/t/rpl_skip_rewrite.test:148
INSERT INTO test.t1 (a, b) VALUES (7, 8);
--#
-- source: suite/query_rewrite_plugins/t/rpl_skip_rewrite.test:164
DROP USER 'replication_applier'@'localhost';
--#
-- source: suite/query_rewrite_plugins/t/rules_table.test:9
CREATE TABLE IF NOT EXISTS query_rewrite.rewrite_rules (
  pattern_database VARCHAR(20),
  enabled ENUM('YES', 'NO') CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL
    DEFAULT 'YES',
  replacement VARCHAR(1000),
  message VARCHAR(100),
  pattern VARCHAR(1000)
);
--#
-- source: suite/query_rewrite_plugins/t/rules_table.test:20
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT "rewrite me"', 'SELECT "rewritten"' );
--#
-- source: suite/query_rewrite_plugins/t/rules_table.test:25
SELECT pattern, pattern_database, replacement, message
FROM query_rewrite.rewrite_rules;
--#
-- source: suite/query_rewrite_plugins/t/rules_table.test:28
SELECT "rewrite me";
--#
-- source: suite/query_rewrite_plugins/t/schema.test:14
CALL mtr.add_suppression("Plugin rewriter reported: 'Some rules failed to load.'");
--#
-- source: suite/query_rewrite_plugins/t/schema.test:21
CREATE TABLE t1 ( a VARCHAR(23) );
--#
-- source: suite/query_rewrite_plugins/t/schema.test:22
INSERT INTO t1 VALUES ( 'This was not rewritten.' );
--#
-- source: suite/query_rewrite_plugins/t/schema.test:26
INSERT
INTO query_rewrite.rewrite_rules ( pattern, pattern_database, replacement )
VALUES ( 'SELECT * FROM db1.nonexistent_table1', NULL, 'SELECT "Rule #1"' ),
       ( 'SELECT * FROM db2.nonexistent_table2', NULL, 'SELECT "Rule #2"' ),
       ( 'SELECT * FROM nonexistent_table_db1', 'db1', 'SELECT "Rule #3"' ),
       ( 'SELECT * FROM nonexistent_table_db2', 'db2', 'SELECT "Rule #4"' ),
       ( 'SELECT * FROM nonexistent_table',      NULL, 'SELECT "Rule #5"' ),
       ( 'SELECT * FROM test.t1',              'test', 'SELECT "Rule #6"' ),
       ( 'SELECT 1 FROM t1',                   'test', 'SELECT 4 FROM t1' ),
       ( 'SELECT 2 FROM t1',                     NULL, 'SELECT 5 FROM t1' ),
       ( 'SELECT 3 FROM test.t1',                NULL, 'SELECT 6 FROM t1' );
--#
-- source: suite/query_rewrite_plugins/t/schema.test:45
SELECT * FROM db1.nonexistent_table1;
--#
-- source: suite/query_rewrite_plugins/t/schema.test:46
SELECT * FROM db2.nonexistent_table2;
--#
-- source: suite/query_rewrite_plugins/t/schema.test:48
SELECT * FROM nonexistent_table_db1;
--#
-- source: suite/query_rewrite_plugins/t/schema.test:50
SELECT * FROM nonexistent_table_db2;
--#
-- source: suite/query_rewrite_plugins/t/skip_rewrite.test:4
CREATE USER rewrite_skipper@localhost;
--#
-- source: suite/query_rewrite_plugins/t/skip_rewrite.test:5
GRANT SKIP_QUERY_REWRITE on *.* to rewrite_skipper@localhost;
--#
-- source: suite/query_rewrite_plugins/t/skip_rewrite.test:7
INSERT INTO query_rewrite.rewrite_rules (pattern, replacement)
    VALUES ( 'INSERT INTO test.t1 VALUES(?, ?, ?)',
             'INSERT INTO test.t1 VALUES(?, NULL, ?)' );
--#
-- source: suite/query_rewrite_plugins/t/skip_rewrite.test:11
INSERT INTO query_rewrite.rewrite_rules (pattern, replacement)
    VALUES ( 'REPLACE INTO test.t1 VALUES(?, ?, ?)',
             'REPLACE INTO test.t1 VALUES(? + 1, ? + 1, ? + 1)' );
--#
-- source: suite/query_rewrite_plugins/t/skip_rewrite.test:15
INSERT INTO query_rewrite.rewrite_rules (pattern, replacement)
    VALUES ( 'UPDATE test.t1 SET b = ? WHERE a = ?',
             'UPDATE test.t1 SET b = 123 WHERE a = ?' );
--#
-- source: suite/query_rewrite_plugins/t/skip_rewrite.test:19
INSERT INTO query_rewrite.rewrite_rules (pattern, replacement)
    VALUES ( 'DELETE FROM test.t1 WHERE a = ?',
             'DELETE FROM test.t1' );
--#
-- source: suite/query_rewrite_plugins/t/skip_rewrite.test:23
INSERT INTO query_rewrite.rewrite_rules (pattern, replacement)
    VALUES ( 'SELECT a, b FROM test.t1',
             'SELECT a, b, c FROM test.t1' );
--#
-- source: suite/query_rewrite_plugins/t/skip_rewrite.test:29
CREATE TABLE t1 (a INT, b INT, c INT);
--#
-- source: suite/query_rewrite_plugins/t/skip_rewrite.test:40
SELECT a, b FROM test.t1;
--#
-- source: suite/query_rewrite_plugins/t/skip_rewrite.test:42
INSERT INTO test.t1 VALUES (2, 2, 2);
--#
-- source: suite/query_rewrite_plugins/t/skip_rewrite.test:45
REPLACE INTO test.t1 VALUES (2, 2, 2);
--#
-- source: suite/query_rewrite_plugins/t/skip_rewrite.test:48
UPDATE test.t1 SET b = 3 WHERE a = 2;
--#
-- source: suite/query_rewrite_plugins/t/skip_rewrite.test:51
DELETE FROM test.t1 WHERE a = 1;
--#
-- source: suite/query_rewrite_plugins/t/skip_rewrite.test:80
DROP USER rewrite_skipper@localhost;
--#
-- source: suite/query_rewrite_plugins/t/special.test:6
CREATE TABLE t1 ( c1 INTEGER, c2 CHAR(1), c3 CHAR(1) );
--#
-- source: suite/query_rewrite_plugins/t/special.test:8
INSERT INTO t1 VALUES ( 1, 'd', 'a' ),
                      ( 3, 'c', 'b' ),
                      ( 2, 'b', 'c' ),
                      ( 4, 'a', 'a' ),
                      ( 6, 'd', 'b' ),
                      ( 5, 'f', 'c' ),
                      ( 8, 'd', 'a' ),
                      ( 7, 'e', 'b' );
--#
-- source: suite/query_rewrite_plugins/t/special.test:19
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT c1, c2 FROM test.t1 ORDER BY 1',
         'SELECT c1, c2 FROM test.t1 ORDER BY 2, 1 DESC' );
--#
-- source: suite/query_rewrite_plugins/t/special.test:26
SELECT c1, c2 FROM test.t1 ORDER BY 1;
--#
-- source: suite/query_rewrite_plugins/t/special.test:29
SELECT c1, c2 FROM test.t1 ORDER BY c1;
--#
-- source: suite/query_rewrite_plugins/t/special.test:31
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT c1, c2 FROM test.t1 LIMIT ?',
         'SELECT c1, c2 FROM test.t1 ORDER BY 1 LIMIT 1, ?' );
--#
-- source: suite/query_rewrite_plugins/t/special.test:38
SELECT c1, c2 FROM test.t1 LIMIT 2;
--#
-- source: suite/query_rewrite_plugins/t/special.test:41
SELECT c1, c2 FROM test.t1 LIMIT 4;
--#
-- source: suite/query_rewrite_plugins/t/special.test:44
SELECT c1, c2 FROM test.t1 LIMIT 2, 1;
--#
-- source: suite/query_rewrite_plugins/t/special.test:47
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT c1 + ? AS c FROM test.t1',
         'SELECT c1 + ? * 2 AS c FROM test.t1 ORDER BY c' );
--#
-- source: suite/query_rewrite_plugins/t/special.test:54
SELECT c1 + 3 AS c FROM test.t1;
--#
-- source: suite/query_rewrite_plugins/t/special.test:57
SELECT c1 + 20 AS c FROM test.t1;
--#
-- source: suite/query_rewrite_plugins/t/special.test:60
SELECT c1 + 3 * 2 AS c FROM test.t1;
--#
-- source: suite/query_rewrite_plugins/t/special.test:62
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES  (  'SELECT c1 * ? FROM test.t1', 'SELECT c1 + ? FROM test.t1'  );
--#
-- source: suite/query_rewrite_plugins/t/special.test:68
SELECT c1 * 3 FROM test.t1;
--#
-- source: suite/query_rewrite_plugins/t/special.test:71
SELECT c1 + 3 FROM test.t1;
--#
-- source: suite/query_rewrite_plugins/t/special.test:73
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT COUNT( c1 ), c2, c3 FROM test.t1 GROUP BY 2, 3',
         'SELECT SUM( c1 ), c2, c3 FROM test.t1 GROUP BY 2, 3' );
--#
-- source: suite/query_rewrite_plugins/t/special.test:77
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT COUNT( c1 ), c2, c3 FROM test.t1 GROUP BY 3, 2',
         'SELECT SUM( c1 ), c2, c3 FROM test.t1 GROUP BY 3, 2' );
--#
-- source: suite/query_rewrite_plugins/t/special.test:85
SELECT COUNT( c1 ), c2, c3 FROM test.t1 GROUP BY 2, 3;
--#
-- source: suite/query_rewrite_plugins/t/special.test:89
SELECT COUNT( c1 ), c2, c3 FROM test.t1 GROUP BY 3, 2;
--#
-- source: suite/query_rewrite_plugins/t/special.test:93
SELECT COUNT( c1 ), c2, c3 FROM test.t1 GROUP BY c2, c3;
--#
-- source: suite/query_rewrite_plugins/t/special.test:95
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT COUNT(c1) as c, c2, c3 FROM test.t1 GROUP BY 2, 3 HAVING c > ?',
         'SELECT COUNT(c1) as c, c2, c3 FROM test.t1 GROUP BY 2, 3 HAVING c < ?'
         );
--#
-- source: suite/query_rewrite_plugins/t/special.test:100
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT COUNT(c1) as c, c2, c3 FROM test.t1 GROUP BY 3, 2 HAVING c > ?',
         'SELECT COUNT(c1) as c, c2, c3 FROM test.t1 GROUP BY 3, 2 HAVING c < ?'
         );
--#
-- source: suite/query_rewrite_plugins/t/special.test:108
SELECT COUNT( c1 ) as c, c2, c3 FROM test.t1 GROUP BY 2, 3 HAVING c > 2;
--#
-- source: suite/query_rewrite_plugins/t/special.test:111
SELECT COUNT( c1 ) as c, c2, c3 FROM test.t1 GROUP BY 3, 2 HAVING c > 3;
--#
-- source: suite/query_rewrite_plugins/t/special.test:114
CREATE TABLE t2 ( c1 INTEGER, c2 CHAR ( 1 ), c3 CHAR ( 1 ) );
--#
-- source: suite/query_rewrite_plugins/t/special.test:116
INSERT INTO t2 VALUES ( 1, 'd', 'a' ),
                      ( 2, 'b', 'c' ),
                      ( 6, 'd', 'b' ),
                      ( 5, 'f', 'c' );
--#
-- source: suite/query_rewrite_plugins/t/special.test:121
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT c.c1, c.c2 FROM test.t1 AS c JOIN test.t2 AS d ON(c.c1=d.c1)WHERE c.c1=1',
         'SELECT c.c1, c.c2 FROM test.t1 AS c JOIN test.t2 AS d ON ( c.c1=d.c1 )' );
--#
-- source: suite/query_rewrite_plugins/t/special.test:127
SELECT c.c1, c.c2 FROM test.t1 AS c JOIN test.t2 AS d ON ( c.c1=d.c1 ) WHERE c.c1=1;
--#
-- source: suite/query_rewrite_plugins/t/special.test:129
SELECT c.c1, c.c2 FROM test.t1 AS d JOIN test.t2 AS c ON ( c.c1=d.c1 ) WHERE c.c1=1;
--#
-- source: suite/query_rewrite_plugins/t/special.test:132
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT c.c1 FROM ( SELECT c1 FROM test.t1 WHERE c1=? ) c',
         'SELECT c1 FROM test.t1 WHERE c1=?' );
--#
-- source: suite/query_rewrite_plugins/t/special.test:138
SELECT c.c1 FROM ( SELECT c1 FROM test.t1 WHERE c1=3 ) c;
--#
-- source: suite/query_rewrite_plugins/t/special.test:141
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT c1,c2,c3 FROM test.t1 WHERE c1=? ' ||
         'UNION ' ||
         'SELECT c1 FROM test.t1 WHERE c1=? ORDER BY 2',
         'SELECT c1,c2, c3 FROM test.t1 WHERE c1 IN ( ?,? ) ORDER BY 2' );
--#
-- source: suite/query_rewrite_plugins/t/special.test:150
SELECT c1, c2, c3 FROM test.t1 WHERE c1 = 1
UNION
SELECT c1 FROM test.t1 WHERE c1 = 2 ORDER BY 2;
--#
-- source: suite/query_rewrite_plugins/t/special.test:155
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT c1, c2 FROM test.t1 WHERE c1 IN ' ||
         '( ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ? )',

         'SELECT c1, c2 FROM test.t1 WHERE c1 NOT IN ' ||
         '( ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ? )' );
--#
-- source: suite/query_rewrite_plugins/t/special.test:164
SELECT c1, c2
FROM test.t1
WHERE c1 IN ( 1, 2, 3, 4, 5, 7, 8, 9, 10, 11, 12, 13, 14 );
--#
-- source: suite/query_rewrite_plugins/t/special.test:168
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT test.t1.c1,  ( SELECT c1 FROM test.t2 WHERE c1=? ) t'
         ' FROM test.t1, '
         '      ( SELECT * FROM ( SELECT * FROM test.t2 WHERE c1=? ) tb ) tc'
         ' WHERE test.t1.c2=tc.c2 AND tc.c1 < ?',
          'SELECT test.t1.c1, test.t2.c1, test.t2.c2, test.t1.c2'
          ' FROM test.t1 JOIN test.t2 ON ( test.t1.c1=t2.c1 AND test.t2.c1 IN ( ?, ? ) )'
          ' WHERE test.t1.c1 > ?' );
--#
-- source: suite/query_rewrite_plugins/t/special.test:179
SELECT test.t1.c1,  ( SELECT c1 FROM test.t2 WHERE c1=2 ) t
FROM test.t1,
      ( SELECT * FROM ( SELECT * FROM test.t2 WHERE c1=1 ) tb ) tc
WHERE test.t1.c2=tc.c2 AND tc.c1 < 0;
--#
-- source: suite/query_rewrite_plugins/t/special.test:185
SHOW STATUS LIKE 'Rewriter%';
--#
-- source: suite/query_rewrite_plugins/t/stored_procedures.test:12
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT ?, ?, ?', 'SELECT ?, ?' );
--#
-- source: suite/query_rewrite_plugins/t/stored_procedures.test:17
SELECT 1, 2, 3;
--#
-- source: suite/query_rewrite_plugins/t/stored_procedures.test:21
CREATE PROCEDURE p1() SELECT 1, 2, 3//

CREATE PROCEDURE p2()
BEGIN
  SELECT 1, 2, 3;
  SELECT 4, 5, 6;
END//

DELIMITER ;//

CALL p1();
CALL p2();

DROP PROCEDURE p1;
DROP PROCEDURE p2;
DROP TABLE t1;
--source suite/query_rewrite_plugins/include/uninstall_rewriter.inc
--#
-- source: suite/query_rewrite_plugins/t/transactions.test:15
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT "Rewrite me conn 1"', 'SELECT "Rewritten conn 1 rule 1"' );
--#
-- source: suite/query_rewrite_plugins/t/transactions.test:24
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT "Rewrite me conn 2"', 'SELECT "Rewritten conn 2 rule 1"' );
--#
-- source: suite/query_rewrite_plugins/t/transactions.test:30
SELECT "Rewrite me conn 1";
--#
-- source: suite/query_rewrite_plugins/t/transactions.test:31
SELECT "Rewrite me conn 2";
--#
-- source: suite/query_rewrite_plugins/t/transactions.test:47
SELECT xxx(pattern) FROM query_rewrite.rewrite_rules;
--#
-- source: suite/query_rewrite_plugins/t/transactions.test:61
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT "Rewrite me"', 'SELECT "Rewritten w/rule 1"' );
--#
-- source: suite/query_rewrite_plugins/t/transactions.test:65
SELECT 'Rewrite me';
--#
-- source: suite/query_rewrite_plugins/t/transactions.test:66
SHOW STATUS LIKE 'Rewriter_%';
--#
-- source: suite/query_rewrite_plugins/t/transactions.test:80
CALL mtr.add_suppression("Got error from storage engine while refreshing rewrite rules.");
--#
-- source: suite/query_rewrite_plugins/t/transactions.test:144
SET SESSION autocommit = ON;
--#
-- source: suite/query_rewrite_plugins/t/transactions.test:147
INSERT INTO query_rewrite.rewrite_rules (pattern, replacement)
        VALUES('SELECT ?', 'SELECT ? + 1');
--#
-- source: suite/query_rewrite_plugins/t/type.test:7
CREATE TABLE t1 ( c1 INT, c2 DECIMAL(2,1), c3 FLOAT, c4 CHAR(4) );
--#
-- source: suite/query_rewrite_plugins/t/type.test:9
INSERT INTO t1 VALUES ( 2, 2.1, -32032.6809e+10, 0x63617474 ),
                      ( 3, 3.5, -56.58, 'abcd' ),
                      ( x'ffff', 2.2, 59e-5, 'aaaa' );
--#
-- source: suite/query_rewrite_plugins/t/type.test:16
INSERT INTO query_rewrite.rewrite_rules( pattern, replacement )
VALUES ( 'SELECT * FROM test.t1 WHERE c1 = ?',
         'SELECT c1 FROM test.t1 WHERE c1 = ?' ),
       ( 'SELECT * FROM test.t1 WHERE c2 = ?',
         'SELECT c2 FROM test.t1 WHERE c2 = ?' ),
       ( 'SELECT * FROM test.t1 WHERE c3 = ?',
         'SELECT c3 FROM test.t1 WHERE c3 = ?' ),
       ( 'SELECT * FROM test.t1 WHERE c4 <> ? AND c1 = ?',
         'SELECT c4 FROM test.t1 WHERE c4 <> ? AND c1 = ?' ),
       ( 'SELECT * FROM test.t1 WHERE c4 = ?',
         'SELECT c4 FROM test.t1 WHERE c4 = ?' );
--#
-- source: suite/query_rewrite_plugins/t/type.test:30
SELECT * FROM test.t1 WHERE c1 = x'02';
--#
-- source: suite/query_rewrite_plugins/t/type.test:32
SELECT * FROM test.t1 WHERE c1 = 65535;
--#
-- source: suite/query_rewrite_plugins/t/type.test:34
SELECT * FROM test.t1 WHERE c2 = 2.1;
--#
-- source: suite/query_rewrite_plugins/t/type.test:36
SELECT * FROM test.t1 WHERE c3 < 1e-1;
--#
-- source: suite/query_rewrite_plugins/t/type.test:38
SELECT * FROM test.t1 WHERE c4 = 'catt';
--#
-- source: suite/query_rewrite_plugins/t/type.test:40
SELECT * FROM test.t1 WHERE c4 = 0x41414141;
--#
-- source: suite/query_rewrite_plugins/t/type.test:43
SELECT * FROM test.t1 WHERE c4 = 'cattnfwefhewfewfewhufewfwefw';
--#
-- source: suite/query_rewrite_plugins/t/type.test:45
SELECT * FROM test.t1
WHERE c4 <> 'defreeghhgiregrhghurehgiurheiugirehiugreihgiurhrrrrrrrrrreewvew'
AND c1 = 2;
--#
-- source: suite/query_rewrite_plugins/t/update.test:7
CREATE TABLE t1 (a INT NOT NULL, b int, PRIMARY KEY (a));
--#
-- source: suite/query_rewrite_plugins/t/update.test:9
INSERT INTO t1 VALUES (1, 10), (2, 20), (3, 30);
--#
-- source: suite/query_rewrite_plugins/t/update.test:14
INSERT INTO query_rewrite.rewrite_rules ( pattern, pattern_database, replacement )
VALUES ( 'UPDATE test.t1 SET a = ? WHERE b = ? ORDER BY 3 LIMIT ?', 'test',
         'UPDATE test.t1 SET b = ? WHERE b = ? ORDER BY a LIMIT 4'),
       ( 'UPDATE test.t1, test.t2 SET t1.a = ?, t2.a = ? WHERE t1.b = ?', 'test',
         'UPDATE test.t1, test.t2 SET t1.a = ?, t1.b = ? WHERE t1.a = ?' ),
       ('UPDATE t1 LEFT JOIN t2 ON t1.a = ? SET t1.b = 20 WHERE t1.b > 25', 'test',
        'UPDATE t1 LEFT JOIN t2 ON t2.a = ? SET t1.b = 20 WHERE t1.b > 25') ;
--#
-- source: suite/query_rewrite_plugins/t/update.test:27
UPDATE test.t1 SET a = 0 WHERE b = 2 ORDER BY 3 LIMIT 2;
--#
-- source: suite/query_rewrite_plugins/t/update.test:30
UPDATE test.t1 SET a = 0 WHERE b = 2 ORDER BY a LIMIT 2;
--#
-- source: suite/query_rewrite_plugins/t/update.test:35
UPDATE test.t1, test.t2 SET t1.a = 2, t2.a = 25 WHERE t1.b = 21;
--#
-- source: suite/query_rewrite_plugins/t/update.test:40
UPDATE t1 LEFT JOIN t2 ON t1.a = 25 SET t1.b = 20 WHERE t1.b > 25;
--#
-- source: suite/query_rewrite_plugins/t/verbose.test:9
SHOW VARIABLES LIKE 'Rewriter_verbose';
--#
-- source: suite/query_rewrite_plugins/t/verbose.test:14
SELECT @@log_error_verbosity;
--#
-- source: suite/query_rewrite_plugins/t/verbose.test:16
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT 1', 'SELECT "rewritten"' );
--#
-- source: suite/query_rewrite_plugins/t/verbose.test:21
UPDATE performance_schema.setup_consumers
SET enabled = 'YES'
WHERE NAME = 'events_statements_history';
--#
-- source: suite/query_rewrite_plugins/t/verbose.test:28
SELECT 'nonrewritten';
--#
-- source: suite/query_rewrite_plugins/t/verbose.test:33
SELECT search_error_log( '[Note]', "%Plugin Rewriter reported: " ||
                         "'Statement \"SELECT 'nonrewritten'\"%" ) INTO @line;
--#
-- source: suite/query_rewrite_plugins/t/verbose.test:35
SELECT @line;
--#
-- source: suite/query_rewrite_plugins/t/verbose.test:37
SELECT digest INTO @pfs_digest
FROM performance_schema.events_statements_history_long
WHERE sql_text = "SELECT 'nonrewritten'"
LIMIT 1;
--#
-- source: suite/query_rewrite_plugins/t/verbose.test:43
SELECT substring_index(substring_index(@line, 'digest "', -1), '"', 1)
INTO @log_digest;
--#
-- source: suite/query_rewrite_plugins/t/verbose.test:46
SELECT @pfs_digest = @log_digest AS digest_is_correct;
--#
-- source: suite/query_rewrite_plugins/t/warnings.test:6
call mtr.add_suppression("Plugin rewriter reported: 'Some rules failed to load.'");
--#
-- source: suite/query_rewrite_plugins/t/warnings.test:12
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'LOAD DATA INFILE "tab1.data" INTO TABLE test.t1',
         'LOAD DATA INFILE "tab2.data" INTO TABLE test.t1' ),
       ( 'DO CONCAT("a", "b")', 'DO CONCAT("c", "d")' );
--#
-- source: suite/query_rewrite_plugins/t/warnings.test:21
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SHOW WARNINGS', 'SHOW /* I rewrote it */ WARNINGS' );
--#
-- source: suite/query_rewrite_plugins/t/warnings.test:31
SELECT @p1;
--#
-- source: suite/query_rewrite_plugins/t/warnings.test:32
SELECT @p2;
--#
-- source: suite/query_rewrite_plugins/t/warnings.test:36
SHOW WARNINGS and give me a parse error, please;
--#
-- source: suite/query_rewrite_plugins/t/warnings.test:44
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SHOW WARNINGS', 'SELECT "used to be SHOW WARNINGS"' ),
       ( 'SELECT 1', 'SHOW WARNINGS' );
--#
-- source: suite/router/t/authentication_db_account.test:7
CREATE USER account1@'%' IDENTIFIED BY 'pwd1';
--#
-- source: suite/router/t/authentication_db_account.test:8
CREATE USER account2@'%' IDENTIFIED BY 'pwd2';
--#
-- source: suite/router/t/authentication_db_account.test:64
-a basic_json
  --path /svc/authentication/login
  --expected-status Unauthorized
  -u account1 -p pwd1;
--#
-- source: suite/router/t/authentication_db_account.test:73
-a basic_json
  --path /svc/authentication/login
  --expected-status Unauthorized
  -u account2 -p pwd2;
--#
-- source: suite/router/t/authentication_db_account.test:80
DROP USER account1@'%';
--#
-- source: suite/router/t/authentication_db_account.test:81
DROP USER account2@'%';
--#
-- source: suite/router/t/authentication_endpoints_user.test:11
CREATE USER user1@'%' IDENTIFIED BY 'secret1';
--#
-- source: suite/router/t/authentication_endpoints_user.test:12
CREATE USER user2@'%' IDENTIFIED BY 'secret2';
--#
-- source: suite/router/t/authentication_endpoints_user.test:13
CREATE USER user3@'%' IDENTIFIED BY 'secret3';
--#
-- source: suite/router/t/authentication_endpoints_user.test:239
DROP USER user1@'%';
--#
-- source: suite/router/t/authentication_endpoints_user.test:240
DROP USER user2@'%';
--#
-- source: suite/router/t/authentication_endpoints_user.test:241
DROP USER user3@'%';
--#
-- source: suite/router/t/authentication_http.test:11
CREATE USER user_valid@'%' IDENTIFIED BY 'pwd';
--#
-- source: suite/router/t/authentication_http.test:102
DROP USER user_valid@'%';
--#
-- source: suite/router/t/authentication_invalidate_user.test:38
insert into mysql_rest_service_metadata.mrs_user(id, auth_app_id, name,
vendor_user_id, login_permitted)
values (0x11EFD1DC9D62CD2E89FABBBF8E89057E,
(select id from mysql_rest_service_metadata.auth_app limit 1),
"user_valid", "user_valid@%", 1);
--#
-- source: suite/router/t/authentication_invalidate_user.test:44
insert into mysql_rest_service_metadata.mrs_user_has_role(user_id, role_id)
values (0x11EFD1DC9D62CD2E89FABBBF8E89057E, 0x31000000000000000000000000000000);
--#
-- source: suite/router/t/authentication_invalidate_user.test:62
update mysql_rest_service_metadata.mrs_user set login_permitted = 0 where id = 0x11EFD1DC9D62CD2E89FABBBF8E89057E;
--#
-- source: suite/router/t/authentication_invalidate_user.test:80
update mysql_rest_service_metadata.mrs_user set login_permitted = 1 where id = 0x11EFD1DC9D62CD2E89FABBBF8E89057E;
--#
-- source: suite/router/t/authentication_invalidate_user.test:98
delete from mysql_rest_service_metadata.mrs_user where id = 0x11EFD1DC9D62CD2E89FABBBF8E89057E;
--#
-- source: suite/router/t/authentication_invalidate_user_jwt.test:59
delete from mysql_rest_service_metadata.mrs_user;
--#
-- source: suite/router/t/authentication_limit_host.test:15
CREATE USER 'u1'@'%' IDENTIFIED BY 'p1';
--#
-- source: suite/router/t/authentication_limit_host.test:16
CREATE USER 'u2'@'%' IDENTIFIED BY 'p2';
--#
-- source: suite/router/t/authentication_limit_host.test:17
CREATE USER 'u3'@'%' IDENTIFIED BY 'p3';
--#
-- source: suite/router/t/authentication_limit_host.test:19
CREATE USER 'u4'@'%' IDENTIFIED BY 'p4';
--#
-- source: suite/router/t/authentication_limit_host.test:20
CREATE USER 'u5'@'%' IDENTIFIED BY 'p5';
--#
-- source: suite/router/t/authentication_limit_host.test:21
CREATE USER 'u6'@'%' IDENTIFIED BY 'p6';
--#
-- source: suite/router/t/authentication_limit_host.test:23
CREATE USER 'u7'@'%' IDENTIFIED BY 'p7';
--#
-- source: suite/router/t/authentication_limit_host.test:24
CREATE USER 'u8'@'%' IDENTIFIED BY 'p8';
--#
-- source: suite/router/t/authentication_limit_host.test:25
CREATE USER 'u9'@'%' IDENTIFIED BY 'p9';
--#
-- source: suite/router/t/authentication_limit_host.test:64
UPDATE  `mysql_rest_service_metadata`.`config` SET data=
  '{"authentication":{"throttling":{"perHost":{"maximumAttemptsPerMinute":1}}}}';
--#
-- source: suite/router/t/authentication_limit_host.test:108
UPDATE  `mysql_rest_service_metadata`.`config` SET data=
  '{"authentication":{"throttling":{"perHost":{"maximumAttemptsPerMinute":2},"blockWhenAttemptsExceededInSeconds":2}}}';
--#
-- source: suite/router/t/authentication_limit_host.test:138
UPDATE  `mysql_rest_service_metadata`.`config` SET data=
  '{"authentication":{"throttling":{"perHost":{"minimumTimeBetweenRequestsInMs":1000}}}}';
--#
-- source: suite/router/t/authentication_limit_host.test:170
DROP USER 'u2'@'%';
--#
-- source: suite/router/t/authentication_limit_host.test:171
DROP USER 'u3'@'%';
--#
-- source: suite/router/t/authentication_limit_host.test:173
DROP USER 'u4'@'%';
--#
-- source: suite/router/t/authentication_limit_host.test:174
DROP USER 'u5'@'%';
--#
-- source: suite/router/t/authentication_limit_host.test:175
DROP USER 'u6'@'%';
--#
-- source: suite/router/t/authentication_limit_host.test:177
DROP USER 'u7'@'%';
--#
-- source: suite/router/t/authentication_limit_host.test:178
DROP USER 'u8'@'%';
--#
-- source: suite/router/t/authentication_limit_host.test:179
DROP USER 'u9'@'%';
--#
-- source: suite/router/t/authentication_limit_users.test:57
UPDATE  `mysql_rest_service_metadata`.`config` SET data=
  '{"authentication":{"throttling":{"perAccount":{"maximumAttemptsPerMinute":1}}}}';
--#
-- source: suite/router/t/authentication_limit_users.test:120
UPDATE  `mysql_rest_service_metadata`.`config` SET data=
  '{"authentication":{"throttling":{"perAccount":{"maximumAttemptsPerMinute":2},"blockWhenAttemptsExceededInSeconds":2}}}';
--#
-- source: suite/router/t/authentication_limit_users.test:161
UPDATE  `mysql_rest_service_metadata`.`config` SET data=
  '{"authentication":{"throttling":{"perAccount":{"minimumTimeBetweenRequestsInMs":1000}}}}';
--#
-- source: suite/router/t/authentication_multiple_services.test:17
create user mrsuser@'%' identified by 'S3kre7';
--#
-- source: suite/router/t/authentication_multiple_services.test:18
grant all on *.* to mrsuser@'%';
--#
-- source: suite/router/t/authentication_multiple_services.test:191
drop user mrsuser@'%';
--#
-- source: suite/router/t/authentication_mysql_accounts.test:19
CREATE USER user_valid_empty_pass@'%' IDENTIFIED BY '';
--#
-- source: suite/router/t/authentication_mysql_accounts.test:21
CREATE USER user_wrong_host@'not-existing-invalid-host' IDENTIFIED BY 'pwd';
--#
-- source: suite/router/t/authentication_mysql_accounts.test:22
CREATE USER user_locked@'%' IDENTIFIED BY 'pwd' ACCOUNT LOCK;
--#
-- source: suite/router/t/authentication_mysql_accounts.test:23
GRANT ALL ON *.* TO user_no_login@'%';
--#
-- source: suite/router/t/authentication_mysql_accounts.test:24
GRANT ALL ON *.* TO user_wrong_host@'not-existing-invalid-host';
--#
-- source: suite/router/t/authentication_mysql_accounts.test:25
GRANT ALL ON *.* TO user_locked@'%';
--#
-- source: suite/router/t/authentication_mysql_accounts.test:93
-a BASIC
  --path /svc/authentication/login
  --expected-status Unauthorized
  -u user_no_login -p pwd;
--#
-- source: suite/router/t/authentication_mysql_accounts.test:99
-a BASIC
  --path /svc/authentication/login
  --expected-status Unauthorized
  -u user_wrong_host -p pwd;
--#
-- source: suite/router/t/authentication_mysql_accounts.test:105
-a BASIC
  --path /svc/authentication/login
  --expected-status Unauthorized
  -u user_locked -p pwd;
--#
-- source: suite/router/t/authentication_mysql_accounts.test:114
-a BASIC
  --path /svc/authentication/login
  --expected-status Unauthorized
  -u user_valid
  -p invalid_password;
--#
-- source: suite/router/t/authentication_mysql_accounts.test:124
-a BASIC
  --path /svc/authentication/login
  --expected-status Unauthorized
  -u user_valid_empty_pass;
--#
-- source: suite/router/t/authentication_mysql_accounts.test:130
DROP USER user_valid_empty_pass@'%';
--#
-- source: suite/router/t/authentication_mysql_accounts.test:131
DROP USER user_no_login@'%';
--#
-- source: suite/router/t/authentication_mysql_accounts.test:132
DROP USER user_wrong_host@'not-existing-invalid-host';
--#
-- source: suite/router/t/authentication_mysql_accounts.test:133
DROP USER user_locked@'%';
--#
-- source: suite/router/t/authentication_mysql_accounts.test:144
REVOKE ALL PRIVILEGES, GRANT OPTION FROM 'mysql_rest_service_meta_provider';
--#
-- source: suite/router/t/authentication_mysql_accounts.test:145
REVOKE ALL PRIVILEGES, GRANT OPTION FROM 'mysql_rest_service_data_provider';
--#
-- source: suite/router/t/authentication_mysql_accounts.test:146
GRANT mysql_rest_service_meta_provider TO mrs_user WITH ADMIN OPTION;
--#
-- source: suite/router/t/authentication_mysql_accounts.test:147
GRANT mysql_rest_service_data_provider TO mrs_user WITH ADMIN OPTION;
--#
-- source: suite/router/t/authentication_mysql_cookie.test:250
-a BASIC
  --expected-status Unauthorized
  --path /svc_local/authentication/login?onCompletionRedirect=
  -u mrsuser -p S3kre7;
--#
-- source: suite/router/t/authentication_mysql_cookie.test:259
-a BASIC
  --expected-status Unauthorized
  --path /svc_local/authentication/login?onCompletionRedirect=/remote/index.html
  -u mrsuser -p S3kre7;
--#
-- source: suite/router/t/authentication_mysql_cookie.test:268
-a BASIC
  --expected-status Unauthorized
  --path /svc_bad/authentication/login?onCompletionRedirect=/something/here/file.txt
  -u mrsuser -p S3kre7;
--#
-- source: suite/router/t/authentication_mysql_cookie.test:277
-a BASIC
  --expected-status Unauthorized
  --path /svc_aaa/authentication/login?onCompletionRedirect=aaa!
  -u mrsuser -p S3kre7;
--#
-- source: suite/router/t/authentication_mysql_cookie.test:286
-a BASIC
  --path /svc_local/authentication/login?onCompletionRedirect=/local/something/1
  -u mrsuser -p S3kre7;
--#
-- source: suite/router/t/authentication_session.test:28
UPDATE mysql_rest_service_metadata.config SET data='{"session": {"expiration": 3, "inactivity": 1}}';
--#
-- source: suite/router/t/authentication_url_host.test:48
create database host_tests;
--#
-- source: suite/router/t/authentication_url_host.test:49
create table host_tests.table1(id int unsigned NOT NULL AUTO_INCREMENT, value VARCHAR(30), PRIMARY KEY (id));
--#
-- source: suite/router/t/authentication_url_host.test:50
create table host_tests.table2(id int unsigned NOT NULL AUTO_INCREMENT, value VARCHAR(30), PRIMARY KEY (id));
--#
-- source: suite/router/t/authentication_url_host.test:51
create table host_tests.table3(id int unsigned NOT NULL AUTO_INCREMENT, value VARCHAR(30), PRIMARY KEY (id));
--#
-- source: suite/router/t/authentication_url_host.test:52
insert into host_tests.table1 values(1, "TABLE1");
--#
-- source: suite/router/t/authentication_url_host.test:53
insert into host_tests.table2 values(2, "TABLE2");
--#
-- source: suite/router/t/authentication_url_host.test:54
insert into host_tests.table3 values(3, "TABLE3");
--#
-- source: suite/router/t/authentication_url_host.test:66
SET @service_id1=@service_id;
--#
-- source: suite/router/t/authentication_url_host.test:72
SET @service_id2=@service_id;
--#
-- source: suite/router/t/authentication_url_host.test:78
SET @service_id3=@service_id;
--#
-- source: suite/router/t/authentication_url_host.test:84
SET @service_id4=@service_id;
--#
-- source: suite/router/t/authentication_url_host.test:93
SET @schema_id1=@schema_id;
--#
-- source: suite/router/t/authentication_url_host.test:99
SET @schema_id2=@schema_id;
--#
-- source: suite/router/t/authentication_url_host.test:105
SET @schema_id3=@schema_id;
--#
-- source: suite/router/t/authentication_url_host.test:183
UPDATE `mysql_rest_service_metadata`.`db_schema` SET requires_auth=1;
--#
-- source: suite/router/t/authentication_url_host.test:295
INSERT INTO `mysql_rest_service_metadata`.`service_has_auth_app`(service_id,auth_app_id) VALUES(@service_id4, @auth_app_mysql);
--#
-- source: suite/router/t/authentication_url_host.test:302
DROP SCHEMA host_tests;
--#
-- source: suite/router/t/bootstrap_mrs_conf_set_option.test:7
CREATE USER mrs_bootstrap_user IDENTIFIED BY 'pass';
--#
-- source: suite/router/t/bootstrap_mrs_conf_set_option.test:8
GRANT SELECT, INSERT, UPDATE on mysql_rest_service_metadata.* to mrs_bootstrap_user;
--#
-- source: suite/router/t/bootstrap_mrs_conf_set_option.test:9
GRANT mysql_rest_service_data_provider TO mrs_bootstrap_user WITH ADMIN OPTION;
--#
-- source: suite/router/t/bootstrap_mrs_conf_set_option.test:10
GRANT CREATE USER ON *.* TO mrs_bootstrap_user WITH GRANT OPTION;
--#
-- source: suite/router/t/bootstrap_mrs_conf_set_option.test:11
GRANT mysql_rest_service_meta_provider TO mrs_bootstrap_user WITH ADMIN OPTION;
--#
-- source: suite/router/t/bootstrap_mrs_conf_set_option.test:16
/ Bootstrapping MySQL Router.* instance at '.*'.*/ Bootstrapping MySQL Router instance at 'DIRECTORY'/
   /Creating configuration .*mysqlrouter.conf/Creating configuration ...\/mysqlrouter.conf/
   /.*mysqlrouter.* -c .*mysqlrouter.conf/$ mysqlrouter -c ...\/mysqlrouter.conf/
   /Adjusting configuration file .*mysqlrouter.conf/Adjusting configuration file ...\/mysqlrouter.conf/
   /- Adjusting permissions of generated files\n//
   ;
--#
-- source: suite/router/t/bootstrap_mrs_conf_set_option.test:35
/mysql_user=mysql_router_mrs1_.*/mysql_user=mysql_router_mrs1_RANDOM/
                /user=mysql_router1_.*/user=mysql_router1_RANDOM/
                /plugin_folder=.*/plugin_folder=ROUTER_PLUGIN_DIRECTORY/
                /destinations=.*/destinations=ADDR:PORT/ ;
--#
-- source: suite/router/t/bootstrap_mrs_conf_set_option.test:52
DROP USER 'mrs_bootstrap_user'@'%';
--#
-- source: suite/router/t/bootstrap_mrs_developer.test:5
CREATE USER 'admin'@'%' IDENTIFIED BY 'admin_pass';
--#
-- source: suite/router/t/bootstrap_mrs_developer.test:6
GRANT ALL PRIVILEGES ON *.* TO 'admin'@'%' WITH GRANT OPTION;
--#
-- source: suite/router/t/bootstrap_mrs_developer.test:35
select JSON_EXTRACT(attributes, "$.developer") as developer from mysql_rest_service_metadata.router;
--#
-- source: suite/router/t/bootstrap_mrs_developer.test:70
DROP USER 'admin'@'%';
--#
-- source: suite/router/t/bootstrap_mrs_no_permissions.test:10
/ Bootstrapping MySQL Router.* instance at '.*'.*/ Bootstrapping MySQL Router instance at 'DIRECTORY'/
   /Creating configuration .*mysqlrouter.conf/Creating configuration ...\/mysqlrouter.conf/
   /.*mysqlrouter.* -c .*mysqlrouter.conf/$ mysqlrouter -c ...\/mysqlrouter.conf/
   /.*Adjusting permissions of generated files.*\n//
   ;
--#
-- source: suite/router/t/bootstrap_mrs_no_schema.test:11
GRANT ALL PRIVILEGES ON *.* TO 'mrs_bootstrap_user'@'%' WITH GRANT OPTION;
--#
-- source: suite/router/t/bootstrap_mrs_no_schema.test:17
/ Bootstrapping MySQL Router.* instance at \'.*/ Bootstrapping MySQL Router instance at 'DIRECTORY'/
   /Creating configuration .*mysqlrouter.conf/Creating configuration ...\/mysqlrouter.conf/
   /.*mysqlrouter.* -c .*mysqlrouter.conf/$ mysqlrouter -c ...\/mysqlrouter.conf/
   /\(mysql_router1_[^)]+\)/(mysql_router1_RANDOM)/
   / Using existing certificates from the '.*' directory/Using existing certificates from the 'TEMP_DIRECTORY' directory/
   /Reconfiguring MySQL Router.* instance at \'.*\'/Reconfiguring MySQL Router instance at 'DIRECTORY'/
   /.*Adjusting permissions of generated files.*\n//
   ;

--error 1,2,256

exec $MYSQLROUTER_BOOTSTRAP
   --conf-set-option=DEFAULT.plugin_folder=$ROUTER_PLUGIN_DIRECTORY
   -B mrs_bootstrap_user:pass@127.0.0.1:$MASTER_MYPORT
   --directory $MYSQL_TMP_DIR/bootstrap_folder/
   --mrs --mrs-global-secret something_important 2>&1;

# Make sure the user(s) autocreated by the boorstrap were deleted
--assert(`SELECT count(*)=0 from mysql.user WHERE user like "mysql_router1_%"`)
--assert(`SELECT count(*)=0 from mysql.user WHERE user like "mysql_router_mrs1_%"`)

# NOTE: we do not remove `bootstrap_folder` in the cleanup as it should be
# cleaned up by the failed bootstrap. The MTR will check that.

# Cleanup
DROP USER 'mrs_bootstrap_user'@'%';
--source ../include/innodb_cluster/cleanup.inc
--source include/rpl/sync.inc
--source include/group_replication_end.inc
--#
-- source: suite/router/t/configuration_invalid.test:33
UPDATE mysql_rest_service_metadata.config SET `data` = '{
       "responseCache": {
         "maxCacheSize": "xyz"
       }
     }';
--#
-- source: suite/router/t/configuration_invalid.test:50
UPDATE mysql_rest_service_metadata.config SET `data` = '{
       "fileCache": {
         "maxCacheSize": "xyz"
       }
     }';
--#
-- source: suite/router/t/configuration_invalid.test:67
UPDATE mysql_rest_service_metadata.config SET `data` = '{
       "session": {
         "expiration": "xyz"
       }
     }';
--#
-- source: suite/router/t/configuration_invalid.test:84
UPDATE mysql_rest_service_metadata.config SET `data` = '{
       "session": {
         "inactivity": "xyz"
       }
     }';
--#
-- source: suite/router/t/configuration_invalid.test:101
UPDATE mysql_rest_service_metadata.config SET `data` = '{
       "jwt": {
         "expiration": "xyz"
       }
     }';
--#
-- source: suite/router/t/configuration_invalid.test:119
UPDATE mysql_rest_service_metadata.config SET `data` = '{
       "session": {
         "expiration": 100000000000
        }
     }';
--#
-- source: suite/router/t/configuration_invalid.test:136
UPDATE mysql_rest_service_metadata.config SET `data` = '{
       "session": {
         "inactivity": 100000000000
       }
     }';
--#
-- source: suite/router/t/configuration_invalid.test:153
UPDATE mysql_rest_service_metadata.config SET `data` = '{
       "jwt": {
         "expiration": 100000000000
       }
     }';
--#
-- source: suite/router/t/content_files_directory_index.test:36
UPDATE  `mysql_rest_service_metadata`.`config` SET data='{"directoryIndexDirective":["second.html"]}';
--#
-- source: suite/router/t/content_files_directory_index.test:85
SET @my_content_set=@content_set_id;
--#
-- source: suite/router/t/content_files_directory_index.test:90
SET @my_content_file=@content_file_id;
--#
-- source: suite/router/t/content_files_static_content.test:41
SET @my_set=@content_set_id;
--#
-- source: suite/router/t/destination_offline.test:13
create database test_schema;
--#
-- source: suite/router/t/destination_offline.test:14
create table test_schema.tab(id int unsigned NOT NULL AUTO_INCREMENT, value VARCHAR(30), PRIMARY KEY (id));
--#
-- source: suite/router/t/destination_offline.test:15
insert into test_schema.tab values(1, "Andresh");
--#
-- source: suite/router/t/destination_offline.test:68
DROP SCHEMA test_schema;
--#
-- source: suite/router/t/destination_socket.test:21
CREATE SCHEMA `mrs`;
--#
-- source: suite/router/t/document_etags.test:54
update `mysql_rest_service_metadata`.`object_field` set no_check = 1 where name = "cvarchar";
--#
-- source: suite/router/t/document_etags.test:64
update basic_schema.table3 set cvarchar = "new_value" where id = 1;
--#
-- source: suite/router/t/document_etags.test:73
update basic_schema.table3 set cdouble = 12.12 where id = 1;
--#
-- source: suite/router/t/field_filters.test:22
UPDATE `mysql_rest_service_metadata`.`object_field` SET enabled=(name="id" or name="cenum" or name="ctext");
--#
-- source: suite/router/t/function_item.test:17
CREATE USER user1@'%' IDENTIFIED BY 'secretpass1';
--#
-- source: suite/router/t/function_item.test:18
CREATE USER user_root@'%' IDENTIFIED BY 'secretpass';
--#
-- source: suite/router/t/function_item.test:271
SET @db_object_id_func=@db_object_id;
--#
-- source: suite/router/t/function_item.test:794
drop user user1@'%';
--#
-- source: suite/router/t/function_item.test:795
drop user user_root@'%';
--#
-- source: suite/router/t/function_media.test:153
-t POST
  --expected-status BadRequest;
--#
-- source: suite/router/t/function_media.test:217
-t PUT --payload '{}';
--#
-- source: suite/router/t/json_view.test:14
create table sakila.not_auto_inc (
  id int primary key,
  data text
);
--#
-- source: suite/router/t/json_view.test:19
create table sakila.compound (
  id1 int,
  id2 int,
  data text,
  primary key(id1, id2)
);
--#
-- source: suite/router/t/json_view.test:25
insert into sakila.compound values (1,1,'one'), (1,2,'two'), (3,1,'three');
--#
-- source: suite/router/t/json_view.test:416
insert into sakila.country (country_id, country) values (2222, 'New Country');
--#
-- source: suite/router/t/json_view.test:417
insert into sakila.city (city_id, city, country_id) values (3000, 'Capital City', 2222), (3001, 'Just a City', 2222), (3002, 'Another City', 2222), (3003, 'Deleted City', 2222);
--#
-- source: suite/router/t/json_view.test:460
insert into sakila.not_auto_inc values (10, ''), (11, ''), (12, ''), (13, ''), (14, ''), (15, '');
--#
-- source: suite/router/t/json_view.test:481
DROP SCHEMA sakila;
--#
-- source: suite/router/t/metadata_schema_version_compat.test:55
that minor and patch version is higher than expected;
--#
-- source: suite/router/t/metadata_upgrade.test:39
DROP view `mysql_rest_service_metadata`.`schema_version`;
--#
-- source: suite/router/t/metadata_upgrade.test:41
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER
VIEW `mysql_rest_service_metadata`.`schema_version`(`major`,`minor`,`patch`)
AS select 0 AS `0`,0 AS `0`,0 AS `0`;
--#
-- source: suite/router/t/metadata_upgrade.test:58
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER
VIEW `mysql_rest_service_metadata`.`schema_version`(`major`,`minor`,`patch`)
AS select 3 AS `3`, 0 AS `0`, 5 AS `5`;
--#
-- source: suite/router/t/metadata_upgrade.test:80
select major from `mysql_rest_service_metadata`.`msm_schema_version`;
--#
-- source: suite/router/t/mrs_metadata_logger.test:80
UPDATE mysql_rest_service_metadata.config SET data =
        JSON_SET(IFNULL(data, "{}"), "$.mrsMetadataLogger",
                        JSON_OBJECT("logLevel", "INFO", "flushInterval", 1, "bufferSize", "inv"));
--#
-- source: suite/router/t/mrs_metadata_logger.test:91
truncate mysql_rest_service_metadata.router_general_log;
--#
-- source: suite/router/t/mrs_metadata_logger.test:102
UPDATE mysql_rest_service_metadata.config SET data =
    JSON_SET(IFNULL(data, "{}"),
                    "$.mrsMetadataLogger", JSON_OBJECT("logLevel", "INVALID",
                                                       "flushInterval", 1));
--#
-- source: suite/router/t/mrs_metadata_logger.test:114
UPDATE mysql_rest_service_metadata.config SET data =
    JSON_SET(IFNULL(data, "{}"),
                    "$.mrsMetadataLogger", JSON_OBJECT("logLevel", "INFO",
                                                       "flushInterval", "inv",
                                                       "bufferSize", 1));
--#
-- source: suite/router/t/mrs_metadata_logger.test:127
UPDATE mysql_rest_service_metadata.config SET data =
    JSON_SET(IFNULL(data, "{}"),
                    "$.mrsMetadataLogger", JSON_OBJECT("logLevel", "INFO",
                                                       "flushInterval", 0,
                                                       "bufferSize", 1));
--#
-- source: suite/router/t/mrs_metadata_logger.test:140
UPDATE mysql_rest_service_metadata.config SET data =
    JSON_SET(IFNULL(data, "{}"),
                    "$.mrsMetadataLogger", JSON_OBJECT("logLevel", "INFO",
                                                       "flushInterval", 86401,
                                                       "bufferSize", 1));
--#
-- source: suite/router/t/mrs_metadata_logger.test:153
UPDATE mysql_rest_service_metadata.config SET data =
    JSON_SET(IFNULL(data, "{}"),
                    "$.mrsMetadataLogger", JSON_OBJECT("logLevel", "INFO",
                                                       "flushInterval", "1",
                                                       "bufferSize", "inv"));
--#
-- source: suite/router/t/mrs_metadata_logger.test:166
UPDATE mysql_rest_service_metadata.config SET data =
    JSON_SET(IFNULL(data, "{}"),
                    "$.mrsMetadataLogger", JSON_OBJECT("logLevel", "INFO",
                                                       "flushInterval", 1,
                                                       "bufferSize", 0));
--#
-- source: suite/router/t/mrs_metadata_logger.test:179
UPDATE mysql_rest_service_metadata.config SET data =
    JSON_SET(IFNULL(data, "{}"),
                    "$.mrsMetadataLogger", JSON_OBJECT("logLevel", "INFO",
                                                       "flushInterval", 1,
                                                       "bufferSize", 10001));
--#
-- source: suite/router/t/mrs_metadata_logger.test:194
UPDATE mysql_rest_service_metadata.config SET data =
    JSON_SET(IFNULL(data, "{}"),
                    "$.mrsMetadataLogger", JSON_OBJECT("logLevel", "DEBUG",
                                                       "flushInterval", 1,
                                                       "bufferSize", 1));
--#
-- source: suite/router/t/mrs_schema_monitor.test:32
DELETE from mysql_rest_service_metadata.router where id = 1;
--#
-- source: suite/router/t/mrs_schema_monitor.test:35
SELECT id from mysql_rest_service_metadata.router where id = 1;
--#
-- source: suite/router/t/mrs_schema_monitor.test:42
DROP view `mysql_rest_service_metadata`.`msm_schema_version`;
--#
-- source: suite/router/t/mrs_schema_monitor.test:44
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER
VIEW `mysql_rest_service_metadata`.`msm_schema_version`(`major`,`minor`,`patch`)
AS select 1 AS `1`,0 AS `0`,0 AS `0`;
--#
-- source: suite/router/t/mrs_schema_monitor.test:52
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER
VIEW `mysql_rest_service_metadata`.`msm_schema_version`(`major`,`minor`,`patch`)
AS select 4 AS `4`,0 AS `0`,0 AS `0`;
--#
-- source: suite/router/t/mrs_schema_monitor.test:62
update `mysql_rest_service_metadata`.`config` set service_enabled = 0;
--#
-- source: suite/router/t/mrs_schema_monitor.test:64
update `mysql_rest_service_metadata`.`config` set service_enabled = 1;
--#
-- source: suite/router/t/mrs_schema_monitor.test:88
delete from `mysql_rest_service_metadata`.`audit_log`;
--#
-- source: suite/router/t/openapi_authentication_db_object.test:10
CREATE USER user2@'%' IDENTIFIED BY 'secretpass2';
--#
-- source: suite/router/t/openapi_authentication_db_object.test:11
CREATE USER user3@'%' IDENTIFIED BY 'secretpass3';
--#
-- source: suite/router/t/openapi_authentication_db_object.test:145
-t GET
  --path /svc/different_types/open-api-catalog/all_types
  --expected-status 401;
--#
-- source: suite/router/t/openapi_authentication_db_object.test:163
"type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/different_types/all_types"]}}
  }
}';
--let $mrs_client_arg_exclude_json_pointer=/components/schemas/basic_schema_table2/properties/date/example,/components/schemas/pk_types_schema_t_timestamp/properties/id/example,/components/schemas/basic_schema_view1/properties/date/example,/components/schemas/basic_schema_table3/properties/cdatetime/example,/components/schemas/basic_schema_table3/properties/ctimestamp/example
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # II.2

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user1
  -p secretpass1
  --session-file $MYSQL_TMP_DIR/user_session.dat;

--let $mrs_client_arg_path='/svc/different_types/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/different_types/all_types"]}}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # II.3

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user1
  -p secretpass1
  --session-file $MYSQL_TMP_DIR/user_session.dat;

exec $MRS_CLIENT_ARGS
  -t GET
  --path /svc/different_types/open-api-catalog/all_types
  --expected-status 401;


--echo
--echo #
--echo # III.1

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user2
  -p secretpass2
  --session-file $MYSQL_TMP_DIR/user_session2.dat;

--let $mrs_client_arg_path='/svc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session2.dat
# Explicity checking if "all_types" DB Object exists in OpenAPI description
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/different_types/all_types"]}
  }
}';
--let $mrs_client_arg_exclude_json_pointer=/components/schemas/basic_schema_table2/properties/date/example,/components/schemas/basic_schema_table3/properties/cdatetime/example,/components/schemas/basic_schema_table3/properties/ctimestamp/example,/components/schemas/pk_types_schema_t_timestamp/properties/id/example,/components/schemas/basic_schema_view1/properties/date/example
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # III.2

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user2
  -p secretpass2
  --session-file $MYSQL_TMP_DIR/user_session2.dat;

--let $mrs_client_arg_path='/svc/different_types/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session2.dat
# Explicity checking if "all_types" DB Object exists in OpenAPI description
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/different_types/all_types"]}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # III.3

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user2
  -p secretpass2
  --session-file $MYSQL_TMP_DIR/user_session2.dat;

--let $mrs_client_arg_path='/svc/different_types/open-api-catalog/all_types'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session2.dat
# Explicity checking if "all_types" DB Object exists in OpenAPI description
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/different_types/all_types"]}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # IV.1

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user3
  -p secretpass3
  --session-file $MYSQL_TMP_DIR/user_session3.dat;

--let $mrs_client_arg_path='/svc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session3.dat
# Explicity checking if "all_types" DB Object exists in OpenAPI description
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/different_types/all_types"]}
  }
}';
--let $mrs_client_arg_exclude_json_pointer=/components/schemas/basic_schema_table2/properties/date/example,/components/schemas/basic_schema_table3/properties/cdatetime/example,/components/schemas/basic_schema_table3/properties/ctimestamp/example,/components/schemas/pk_types_schema_t_timestamp/properties/id/example,/components/schemas/basic_schema_view1/properties/date/example
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # IV.2

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user3
  -p secretpass3
  --session-file $MYSQL_TMP_DIR/user_session3.dat;

--let $mrs_client_arg_path='/svc/different_types/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session3.dat
# Explicity checking if "all_types" DB Object exists in OpenAPI description
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/different_types/all_types"]}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # IV.3

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user3
  -p secretpass3
  --session-file $MYSQL_TMP_DIR/user_session3.dat;

--let $mrs_client_arg_path='/svc/different_types/open-api-catalog/all_types'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session3.dat
# Explicity checking if "all_types" DB Object exists in OpenAPI description
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/different_types/all_types"]}
  }
}';
--source ../include/mrs/mrs_client.inc


# Cleanup
remove_file $MYSQL_TMP_DIR/user_session.dat;
remove_file $MYSQL_TMP_DIR/user_session2.dat;
remove_file $MYSQL_TMP_DIR/user_session3.dat;
drop user user1@'%';
drop user user2@'%';
drop user user3@'%';
--source ../include/mrs/cleanup.inc
--#
-- source: suite/router/t/openapi_authentication_db_schema.test:120
"type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/different_types_as_pk/t_decimal"]}}
  }
}';
--let $mrs_client_arg_exclude_json_pointer=/components/schemas/basic_schema_table2/properties/date/example,/components/schemas/basic_schema_table3/properties/ctimestamp/example,components/schemas/basic_schema_table3/properties/cdatetime/example,/components/schemas/basic_schema_view1/properties/date/example
--source ../include/mrs/mrs_client.inc

--echo
--echo #
--echo # I.2
exec $MRS_CLIENT_ARGS
  -t GET
  --path /svc/different_types_as_pk/open-api-catalog/
  --expected-status 401;

--echo
--echo #
--echo # I.3
exec $MRS_CLIENT_ARGS
  -t GET
  --path /svc/different_types_as_pk/open-api-catalog/t_decimal
  --expected-status 401;

--echo
--echo #
--echo # II.1

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user1
  -p secretpass1
  --session-file $MYSQL_TMP_DIR/user_session.dat;

--let $mrs_client_arg_path='/svc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/different_types_as_pk/t_decimal"]}}
  }
}';
--let $mrs_client_arg_exclude_json_pointer=/components/schemas/basic_schema_table2/properties/date/example,/components/schemas/basic_schema_table3/properties/ctimestamp/example,components/schemas/basic_schema_table3/properties/cdatetime/example,/components/schemas/basic_schema_view1/properties/date/example
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # II.2

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user1
  -p secretpass1
  --session-file $MYSQL_TMP_DIR/user_session.dat;

exec $MRS_CLIENT_ARGS
  -t GET
  --path /svc/different_types_as_pk/open-api-catalog/
  --expected-status 401;


--echo
--echo #
--echo # II.3

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user1
  -p secretpass1
  --session-file $MYSQL_TMP_DIR/user_session.dat;

exec $MRS_CLIENT_ARGS
  -t GET
  --path /svc/different_types_as_pk/open-api-catalog/
  --expected-status 401;


--echo
--echo #
--echo # III.1

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user2
  -p secretpass2
  --session-file $MYSQL_TMP_DIR/user_session2.dat;

--let $mrs_client_arg_path='/svc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session2.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/different_types_as_pk/t_decimal"]}
  }
}';
--let $mrs_client_arg_exclude_json_pointer=/components/schemas/basic_schema_table2/properties/date/example,/components/schemas/basic_schema_table3/properties/ctimestamp/example,components/schemas/basic_schema_table3/properties/cdatetime/example,components/schemas/pk_types_schema_t_timestamp/properties/id/example,/components/schemas/basic_schema_view1/properties/date/example
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # III.2

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user2
  -p secretpass2
  --session-file $MYSQL_TMP_DIR/user_session2.dat;

--let $mrs_client_arg_path='/svc/different_types_as_pk/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session2.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/different_types_as_pk/t_decimal"]}
  }
}';
--let $mrs_client_arg_exclude_json_pointer=components/schemas/pk_types_schema_t_timestamp/properties/id/example
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # III.3

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user2
  -p secretpass2
  --session-file $MYSQL_TMP_DIR/user_session2.dat;

--let $mrs_client_arg_path='/svc/different_types_as_pk/open-api-catalog/t_decimal'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session2.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/different_types_as_pk/t_decimal"]}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # IV.1

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user3
  -p secretpass3
  --session-file $MYSQL_TMP_DIR/user_session3.dat;

--let $mrs_client_arg_path='/svc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session3.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/different_types_as_pk/t_decimal"]}
  }
}';
--let $mrs_client_arg_exclude_json_pointer=/components/schemas/basic_schema_table2/properties/date/example,/components/schemas/basic_schema_table3/properties/ctimestamp/example,components/schemas/basic_schema_table3/properties/cdatetime/example,components/schemas/pk_types_schema_t_timestamp/properties/id/example,/components/schemas/basic_schema_view1/properties/date/example
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # IV.2

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user3
  -p secretpass3
  --session-file $MYSQL_TMP_DIR/user_session3.dat;

--let $mrs_client_arg_path='/svc/different_types_as_pk/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session3.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/different_types_as_pk/t_decimal"]}
  }
}';
--let $mrs_client_arg_exclude_json_pointer=components/schemas/pk_types_schema_t_timestamp/properties/id/example
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # IV.3

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user3
  -p secretpass3
  --session-file $MYSQL_TMP_DIR/user_session3.dat;

--let $mrs_client_arg_path='/svc/different_types_as_pk/open-api-catalog/t_decimal'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session3.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/different_types_as_pk/t_decimal"]}
  }
}';
--source ../include/mrs/mrs_client.inc


# Cleanup
remove_file $MYSQL_TMP_DIR/user_session.dat;
remove_file $MYSQL_TMP_DIR/user_session2.dat;
remove_file $MYSQL_TMP_DIR/user_session3.dat;
drop user user1@'%';
drop user user2@'%';
drop user user3@'%';
--source ../include/mrs/cleanup.inc
--#
-- source: suite/router/t/openapi_db_service_basic.test:11
UPDATE `mysql_rest_service_metadata`.`service` SET comments="A comment" WHERE url_context_root="/svc";
--#
-- source: suite/router/t/openapi_function_auth.test:99
UPDATE `mysql_rest_service_metadata`.`service` SET name="" WHERE url_context_root="/svc";
--#
-- source: suite/router/t/openapi_function_auth.test:154
"type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/func/nothing"]}}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # I.2
--let $mrs_client_arg_path='/svc/func/open-api-catalog/'
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/func/nothing"]}}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # I.3
exec $MRS_CLIENT_ARGS
  -t GET
  --path /svc/func/open-api-catalog/nothing
  --expected-status 401;


--echo
--echo #
--echo # II.1
exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user_valid
  -p pwd
  --session-file $MYSQL_TMP_DIR/user_session.dat;

--let $mrs_client_arg_path='/svc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/func/nothing"]}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # II.2
exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u root
  --session-file $MYSQL_TMP_DIR/user_session.dat;

--let $mrs_client_arg_path='/svc/func/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/func/nothing"]}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # II.3
exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u root
  --session-file $MYSQL_TMP_DIR/user_session.dat;

--let $mrs_client_arg_path='/svc/func/open-api-catalog/nothing'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/func/nothing"]}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # III.1

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user1
  -p secretpass1
  --session-file $MYSQL_TMP_DIR/user_session1.dat;

--let $mrs_client_arg_path='/svc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session1.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/func/nothing"]}}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # III.2

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user1
  -p secretpass1
  --session-file $MYSQL_TMP_DIR/user_session1.dat;

--let $mrs_client_arg_path='/svc/func/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session1.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/func/nothing"]}}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # III.3

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user1
  -p secretpass1
  --session-file $MYSQL_TMP_DIR/user_session1.dat;

exec $MRS_CLIENT_ARGS
  -t GET
  --path /svc/func/open-api-catalog/nothing
  --expected-status 401;


--echo
--echo #
--echo # IV.1

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user2
  -p secretpass2
  --session-file $MYSQL_TMP_DIR/user_session2.dat;

--let $mrs_client_arg_path='/svc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session2.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/func/nothing/put"]}}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # IV.2

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user2
  -p secretpass2
  --session-file $MYSQL_TMP_DIR/user_session2.dat;

--let $mrs_client_arg_path='/svc/func/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session2.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/func/nothing/put"]}}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # IV.3

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user2
  -p secretpass2
  --session-file $MYSQL_TMP_DIR/user_session2.dat;

--let $mrs_client_arg_path='/svc/func/open-api-catalog/nothing'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session2.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/func/nothing/put"]}}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # V.1

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user3
  -p secretpass3
  --session-file $MYSQL_TMP_DIR/user_session3.dat;

--let $mrs_client_arg_path='/svc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session3.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/func/nothing"]}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # V.2

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user3
  -p secretpass3
  --session-file $MYSQL_TMP_DIR/user_session3.dat;

--let $mrs_client_arg_path='/svc/func/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session3.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/func/nothing"]}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # V.3

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user3
  -p secretpass3
  --session-file $MYSQL_TMP_DIR/user_session3.dat;

--let $mrs_client_arg_path='/svc/func/open-api-catalog/nothing'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session3.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/func/nothing"]}
  }
}';
--source ../include/mrs/mrs_client.inc


# Cleanup
DROP USER user_valid@'%';
remove_file $MYSQL_TMP_DIR/user_session.dat;
remove_file $MYSQL_TMP_DIR/user_session1.dat;
remove_file $MYSQL_TMP_DIR/user_session2.dat;
remove_file $MYSQL_TMP_DIR/user_session3.dat;
drop user user1@'%';
drop user user2@'%';
drop user user3@'%';
--source ../include/mrs/cleanup.inc
--#
-- source: suite/router/t/openapi_procedure_auth.test:82
SET @db_object_id_proc=@db_object_id;
--#
-- source: suite/router/t/openapi_procedure_auth.test:164
-t GET
  --path /svc/proc/open-api-catalog/one
  --expected-status 401;
--#
-- source: suite/router/t/openapi_procedure_auth.test:182
"type":"object",
  "properties": {
     "paths" : {"required":["/svc/proc/one"]}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # II.2
exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u root
  --session-file $MYSQL_TMP_DIR/user_session.dat;

--let $mrs_client_arg_path='/svc/proc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/proc/one"]}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # II.3
exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u root
  --session-file $MYSQL_TMP_DIR/user_session.dat;

--let $mrs_client_arg_path='/svc/proc/open-api-catalog/one'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/proc/one"]}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # III.1
exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user1
  -p secretpass1
  --session-file $MYSQL_TMP_DIR/user_session1.dat;

--let $mrs_client_arg_path='/svc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session1.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/proc/one"]}}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # III.2
exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user1
  -p secretpass1
  --session-file $MYSQL_TMP_DIR/user_session1.dat;

--let $mrs_client_arg_path='/svc/proc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session1.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/proc/one"]}}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # III.3
exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user1
  -p secretpass1
  --session-file $MYSQL_TMP_DIR/user_session1.dat;

exec $MRS_CLIENT_ARGS
  -t GET
  --path /svc/proc/open-api-catalog/one
  --expected-status 401;


--echo
--echo #
--echo # IV.1

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user2
  -p secretpass2
  --session-file $MYSQL_TMP_DIR/user_session2.dat;

--let $mrs_client_arg_path='/svc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session2.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/proc/one/put"]}}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # IV.2

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user2
  -p secretpass2
  --session-file $MYSQL_TMP_DIR/user_session2.dat;

--let $mrs_client_arg_path='/svc/proc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session2.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/proc/one/put"]}}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # IV.3

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user2
  -p secretpass2
  --session-file $MYSQL_TMP_DIR/user_session2.dat;

--let $mrs_client_arg_path='/svc/proc/open-api-catalog/one'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session2.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/proc/one/put"]}}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # V.1

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user3
  -p secretpass3
  --session-file $MYSQL_TMP_DIR/user_session3.dat;

--let $mrs_client_arg_path='/svc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session3.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/proc/one"]}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # V.2

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user3
  -p secretpass3
  --session-file $MYSQL_TMP_DIR/user_session3.dat;

--let $mrs_client_arg_path='/svc/proc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session3.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/proc/one"]}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # V.3

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user3
  -p secretpass3
  --session-file $MYSQL_TMP_DIR/user_session3.dat;

--let $mrs_client_arg_path='/svc/proc/open-api-catalog/one'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session3.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/proc/one"]}
  }
}';
--source ../include/mrs/mrs_client.inc


# Cleanup
DROP USER user_valid@'%';
remove_file $MYSQL_TMP_DIR/user_session.dat;
remove_file $MYSQL_TMP_DIR/user_session1.dat;
remove_file $MYSQL_TMP_DIR/user_session2.dat;
remove_file $MYSQL_TMP_DIR/user_session3.dat;
drop user user1@'%';
drop user user2@'%';
drop user user3@'%';
--source ../include/mrs/cleanup.inc
--#
-- source: suite/router/t/openapi_with_functions.test:74
UPDATE `mysql_rest_service_metadata`.`service` SET name="" WHERE url_context_root="/svc2";
--#
-- source: suite/router/t/options_files_directory_index.test:24
UPDATE  `mysql_rest_service_metadata`.`config` SET data='{"directoryIndexDirective":["second.html"],"defaultStaticContent":{"first.html":"first page", "second.html":"second page"}}';
--#
-- source: suite/router/t/options_files_share_content_set.test:30
UPDATE  `mysql_rest_service_metadata`.`config` SET data='{}';
--#
-- source: suite/router/t/options_files_share_content_set.test:43
SET @schema_id1=@content_set_id;
--#
-- source: suite/router/t/options_files_share_content_set.test:59
SET @schema_id2=@content_set_id;
--#
-- source: suite/router/t/options_files_share_global.test:89
UPDATE  `mysql_rest_service_metadata`.`config` SET data='{"defaultStaticContent":{"index.html":"first page", "other.html":"second page"}}';
--#
-- source: suite/router/t/options_files_share_global.test:124
UPDATE  `mysql_rest_service_metadata`.`config` SET data='{"defaultStaticContent":{"index.html":"first page", "other.html":"second page"}, "directoryIndexDirective":["other.html"],"logging":{"exceptions":true, "request":{"headers":true, "body":true}, "response":{"headers":true, "body":true}}}';
--#
-- source: suite/router/t/options_files_share_global.test:156
UPDATE  `mysql_rest_service_metadata`.`config` SET data='{"defaultStaticContent":{"index.html":"first page", "other.html":"second page"}, "directoryIndexDirective":["other.html"],"defaultRedirects":{"redirect.html":"/svc1/sch1/obj1/1"}}';
--#
-- source: suite/router/t/options_files_share_global.test:189
UPDATE  `mysql_rest_service_metadata`.`config` SET data=NULL;
--#
-- source: suite/router/t/options_files_share_global_no_service.test:40
SELECT data from  `mysql_rest_service_metadata`.`config`;
--#
-- source: suite/router/t/passthrough_db_user.test:5
create schema db1;
--#
-- source: suite/router/t/passthrough_db_user.test:7
create table db1.tbl (a int primary key auto_increment, user varchar(100) default (current_user()));
--#
-- source: suite/router/t/passthrough_db_user.test:8
create table db1.tbl2 (a int primary key auto_increment, user varchar(100) default (current_user()));
--#
-- source: suite/router/t/register_name.test:48
select router_name from mysql_rest_service_metadata.router;
--#
-- source: suite/router/t/response_cache.test:11
create table basic_schema.counter(id int primary key auto_increment);
--#
-- source: suite/router/t/response_cache_table_update.test:18
update mysql_rest_service_metadata.config set data = json_merge_patch(data, '{"responseCache":{"maxCacheSize":100200}}');
--#
-- source: suite/router/t/restart.test:7
SELECT 1 as column_name;
--#
-- source: suite/router/t/role_privileges.test:9
create schema test_schema;
--#
-- source: suite/router/t/role_privileges.test:10
use test_schema;
--#
-- source: suite/router/t/role_privileges.test:11
create table test_schema.tbl (id int primary key);
--#
-- source: suite/router/t/role_privileges.test:12
insert into test_schema.tbl values (1), (2), (3), (4), (5);
--#
-- source: suite/router/t/role_privileges.test:13
create procedure test_schema.sp() begin end;
--#
-- source: suite/router/t/role_privileges.test:358
set @tmp=(select id from mysql_rest_service_metadata.mrs_role where caption='ular' limit 1);
--#
-- source: suite/router/t/role_privileges.test:359
update mysql_rest_service_metadata.mrs_role set derived_from_role_id=@tmp where caption='circ';
--#
-- source: suite/router/t/role_privileges.test:1443
drop schema test_schema;
--#
-- source: suite/router/t/scripting_base_tests.test:63
(class {
    static { _classThis = this;
--#
-- source: suite/router/t/scripting_base_tests.test:69
static helloUser() {
      const userId = getCurrentMrsUserId();
--#
-- source: suite/router/t/scripting_base_tests.test:71
const query = 'SELECT name FROM mysql_rest_service_metadata.mrs_user WHERE id = UNHEX(?)';
--#
-- source: suite/router/t/scripting_base_tests.test:72
const result = getSession().runSql(query, [userId]).fetchOneObject();
--#
-- source: suite/router/t/scripting_base_tests.test:73
return 'Hello ' + result.name + '!';
--#
-- source: suite/router/t/scripting_base_tests.test:76
static helloSomeone(someone) {
      return 'Hello ' + someone + '!';
--#
-- source: suite/router/t/scripting_base_tests.test:80
static getSampleContentSetPath() {
      return getContentSetPath('Sample');
--#
-- source: suite/router/t/scripting_base_tests.test:84
static errorCCallbackMissingParams() {
      return getContentSetPath();
--#
-- source: suite/router/t/scripting_base_tests.test:90
return 'Unexpected successful response!';
--#
-- source: suite/router/t/scripting_base_tests.test:93
return _classThis;
--#
-- source: suite/router/t/scripting_base_tests.test:93
export { Sample };
--#
-- source: suite/router/t/scripting_base_tests.test:93
";

--source ../include/mrs/content_file/add.inc
SET @auth_content_file_id=@content_file_id;


--let $default_script_file="/Sample.js"
--let $default_script_class_name=Sample


# helloWorld end point registration
--let $script_function_name=helloWorld
--source scripting_add_endpoint.inc

# helloUser end point registration
--let $script_function_name=helloUser
--let $mrs_add_db_object_auth=1
--source scripting_add_endpoint.inc

# getSampleContentSetPath
--let $script_function_name=getSampleContentSetPath
--source scripting_add_endpoint.inc

# errorCCallbackMissingParams
--let $script_function_name=errorCCallbackMissingParams
--source scripting_add_endpoint.inc

# helloSomeone
--let $script_function_name=helloSomeone
--let $mrs_add_object_fields=sample
--let $mrs_add_object_field_types=VARCHAR(10)
--source scripting_add_endpoint.inc

# defaultTimeOut
--let $script_function_name=defaultTimeOut
--source scripting_add_endpoint.inc


--source ../include/mrs/end_object_definition.inc

## Test starts here
--echo
--echo  Calls JavaScript functions to exercise the functionality provided out
--echo  of the box, including:
--echo
--echo  The global functions:
--echo  - getSession()
--echo  - getContentSetPath()
--echo  - getSession()
--echo  - getCurrentMrsUserId
--echo
--echo  Passing parameters in the request
--echo  The default timeout

# Simple hello world test
exec $MRS_CLIENT_ARGS
  --path /svc1/basic_schema/helloWorld;

# Tests getContentSetPath() global function
exec $MRS_CLIENT_ARGS
  --path /svc1/basic_schema/getSampleContentSetPath;


exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc1/authentication/login
  -u user1
  -p secretpass1
  --session-file $MYSQL_TMP_DIR/user_session1.dat;

# Testing getCurrentMrsUserId() global function and getSession() global function
exec $MRS_CLIENT_ARGS
  --path /svc1/basic_schema/helloUser
  --session-file $MYSQL_TMP_DIR/user_session1.dat;

# Testing return of passed parameter
--let $mrs_client_arg_path='/svc1/basic_schema/helloSomeone'
--let $mrs_client_arg_request_type=PUT
--let $mrs_client_arg_payload='{"sample":"dude!"}'
--source ../include/mrs/mrs_client.inc  

# Negative Tests Cases
# --------------------
# The following test is here to verify the session is perfectly usable in
# subsequent requests, i.e. the next one should successfully timeout, rather
# than immediately returning with 'Commands out of sync; you can't run...'

# Testing defaultTimeOut
exec $MRS_CLIENT_ARGS
  --path /svc1/basic_schema/defaultTimeOut
  --expected-status RequestTimeout;


# Invalid parameters format
--let $mrs_client_arg_path='/svc1/basic_schema/helloWorld'
--let $mrs_client_arg_request_type=PUT
--let $mrs_client_arg_payload='["one", "two"]'
--let $mrs_client_arg_expected_status=BadRequest
--source ../include/mrs/mrs_client.inc  


# Invalid parameters, function receives no parameters
--let $mrs_client_arg_path='/svc1/basic_schema/helloWorld'
--let $mrs_client_arg_request_type=PUT
--let $mrs_client_arg_payload='{"invalid_value":"some value"}'
--let $mrs_client_arg_expected_status=BadRequest
--source ../include/mrs/mrs_client.inc  


# Invalid parameters, missing parameters
# TODO(rennox): should it validate based on object_fields??
# Right now, the function is called with no parameters which is valid in
# JavaScript
exec $MRS_CLIENT_ARGS
  --path /svc1/basic_schema/helloSomeone;

# Invalid parameters received
--let $mrs_client_arg_path='/svc1/basic_schema/helloSomeone'
--let $mrs_client_arg_request_type=PUT
--let $mrs_client_arg_payload='{"invalid_value":"some value"}'
--let $mrs_client_arg_expected_status=BadRequest
--source ../include/mrs/mrs_client.inc  


# Testing missing parameters in backend exposed function
exec $MRS_CLIENT_ARGS
  --path /svc1/basic_schema/errorCCallbackMissingParams
  --json-pointer /status,/message;

# Cleanup

remove_file $MYSQL_TMP_DIR/user_session1.dat;
drop user user1@'%';

--source ../include/mrs/cleanup.inc
--#
-- source: suite/router/t/scripting_multi_service.test:55
";

--source ../include/mrs/content_file/add.inc
SET @auth_content_file_id=@content_file_id;

--let $default_script_file="/Sample.js"
--let $default_script_class_name=Sample

# helloWorld end point registration
--let $script_function_name=helloWorld
--source scripting_add_endpoint.inc


######## DEFINITION OF SERVICE 2 ########
--let $mrs_grant_privilege_service_path=/svc2
--let $mrs_grant_privilege_schema_path=*
--let $mrs_grant_privilege_object_path=*
--let $mrs_grant_privilege_crud_operations=READ,CREATE,UPDATE,DELETE
--source ../include/mrs/role/grant_privilege.inc

# Service
--let $mrs_add_service_path="/svc2"
--let $mrs_add_host_name=""
--source ../include/mrs/service/add.inc

# A schema is needed to create the db_object
--let $mrs_add_schema=basic_schema
--let $mrs_add_schema_path=/basic_schema
--source ../include/mrs/db_schema/add.inc


# Content Set
--let $mrs_add_content_set_path=/set
--let $mrs_add_content_set_enabled=1
--let $mrs_add_content_set_options='{"script_module_files":[{"class_name":"Sample","file_to_load":"/Sample.js"}],"contains_mrs_scripts":true}'
--let $mrs_add_content_set_content_type='SCRIPTS'
--source ../include/mrs/content_set/add.inc
SET @my_set=@content_set_id;

# Content files
--let $mrs_add_content_file_path=/Sample.js
let $mrs_add_content="let Sample = (() => {
  let _classThis;
--#
-- source: suite/router/t/scripting_type_bridging.test:70
export { Types };
--#
-- source: suite/router/t/static_file_access.test:63
SET @auth_content_set_id=@content_set_id;
--#
-- source: suite/router/t/static_file_access.test:84
SET @auth_content_file_id=@content_file_id;
--#
-- source: suite/router/t/static_file_access.test:108
SET @private_set=@content_set_id;
--#
-- source: suite/router/t/static_file_access.test:119
SET @disabled_set=@content_set_id;
--#
-- source: suite/router/t/static_file_access.test:520
-t POST
  --path /svc1/set/redirect.html
  --response-type RAW
  --expected-status 403;
--#
-- source: suite/router/t/static_file_access.test:526
-t PUT
  --path /svc1/set/redirect.html
  --response-type RAW
  --expected-status 403;
--#
-- source: suite/router/t/static_file_access.test:532
-t DELETE
  --path /svc1/set/redirect.html
  --response-type RAW
  --expected-status 403;
--#
-- source: suite/router/t/static_file_access.test:542
-t POST
  --path /svc1/set/
  --response-type RAW
  --expected-status 403;
--#
-- source: suite/router/t/static_file_access.test:548
-t PUT
  --path /svc1/set/
  --response-type RAW
  --expected-status 403;
--#
-- source: suite/router/t/static_file_access.test:554
-t DELETE
  --path /svc1/set/
  --response-type RAW
  --expected-status 403;
--#
-- source: suite/router/t/static_file_access.test:564
-t POST
  --path /svc1/set/b.txt
  --response-type RAW
  --expected-status 403;
--#
-- source: suite/router/t/static_file_access.test:570
-t PUT
  --path /svc1/set/b.txt
  --response-type RAW
  --expected-status 403;
--#
-- source: suite/router/t/static_file_access.test:576
-t DELETE
  --path /svc1/set/b.txt
  --response-type RAW
  --expected-status 403;
--#
-- source: suite/router/t/static_file_access.test:593
drop user user2@'%';
--#
-- source: suite/router/t/static_file_cache.test:8
update mysql_rest_service_metadata.config set data = json_merge_patch(data, '{"responseCache":{"maxCacheSize":200}, "fileCache":{"maxCacheSize":80}}');
--#
-- source: suite/router/t/static_file_cache.test:46
truncate mysql_rest_service_metadata.router_status;
--#
-- source: suite/router/t/static_file_cache.test:89
update mysql_rest_service_metadata.config set data = json_merge_patch(data, '{"responseCache":{"maxCacheSize":200}, "fileCache":{"maxCacheSize":40}}');
--#
-- source: suite/router/t/table_create_access.test:119
UPDATE mysql_rest_service_metadata.object_field
   SET allow_sorting=1 WHERE name = "id";
--#
-- source: suite/router/t/table_filter_object.test:42
UPDATE `mysql_rest_service_metadata`.`object_field` SET allow_sorting=TRUE;
--#
-- source: suite/router/t/table_invalid_metadata.test:30
UPDATE `mysql_rest_service_metadata`.`object_field`
   SET `db_column`=JSON_SET(`db_column`, "$.id_generation", "xyz")
   WHERE `name`="ctinyint";
--#
-- source: suite/router/t/table_invalid_metadata.test:34
UPDATE `mysql_rest_service_metadata`.`object_field`
   SET `db_column`=JSON_SET(`db_column`, "$.datatype", "MYSQL_SUPER_TYPE")
   WHERE `name`="cmediumint";
--#
-- source: suite/router/t/table_offset_limit.test:6
CREATE TABLE test.id_unsigned_int(
  id INTEGER UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  value INTEGER);
--#
-- source: suite/router/t/table_offset_limit.test:10
INSERT INTO test.id_unsigned_int(id, value)
   VALUES(1, 1), (2, 2), (3, 3), (4, 4);
--#
-- source: suite/router/t/table_offset_limit.test:13
CREATE TABLE test.id_unsigned_bigint(
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  value INTEGER);
--#
-- source: suite/router/t/table_offset_limit.test:17
INSERT INTO test.id_unsigned_bigint(id, value)
   VALUES(1, 1), (2, 2), (3, 3), (4, 4);
--#
-- source: suite/router/t/table_offset_limit.test:20
CREATE TABLE test.id_bigint(
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  value INTEGER);
--#
-- source: suite/router/t/table_offset_limit.test:24
INSERT INTO test.id_bigint(id, value)
   VALUES(1, 1), (2, 2), (3, 3), (4, 4);
--#
-- source: suite/router/t/table_offset_limit.test:136
DROP TABLE test.id_unsigned_int;
--#
-- source: suite/router/t/table_offset_limit.test:137
DROP TABLE test.id_unsigned_bigint;
--#
-- source: suite/router/t/table_offset_limit.test:138
DROP TABLE test.id_bigint;
--#
-- source: suite/router/t/table_pagination_set_to_null.test:77
UPDATE `mysql_rest_service_metadata`.`db_object`
  SET request_path="/m25", items_per_page=NULL
  WHERE request_path="/m2";
--#
-- source: suite/router/t/table_type_bigints.test:6
CREATE TABLE test.num(
  id INTEGER,
  b BIGINT AUTO_INCREMENT PRIMARY KEY,
  ub BIGINT UNSIGNED,
  d DECIMAL);
--#
-- source: suite/router/t/table_type_bigints.test:12
INSERT INTO test.num(id,b,ub,d) VALUES(-10,-10, 0, -15922.638440778302);
--#
-- source: suite/router/t/table_type_bigints.test:13
INSERT INTO test.num(id,b,ub,d) VALUES(0, 0, 0, 0.0);
--#
-- source: suite/router/t/table_type_bigints.test:14
INSERT INTO test.num(id,b,ub,d) VALUES(10, 10, 10, 10.1);
--#
-- source: suite/router/t/table_type_bigints.test:15
INSERT INTO test.num(id,b,ub,d) VALUES(2147483647, 9223372036854775807, 18446744073709551615, 15922.638440778302);
--#
-- source: suite/router/t/table_type_bigints.test:176
DROP TABLE test.num;
--#
-- source: suite/router/t/table_type_boolean.test:6
CREATE TABLE IF NOT EXISTS test.type_boolean(id INT AUTO_INCREMENT NOT NULL,  name VARCHAR(5), is_active BOOL, PRIMARY KEY (id));
--#
-- source: suite/router/t/table_type_boolean.test:7
CREATE TABLE IF NOT EXISTS test.type_tinyint1(id INT AUTO_INCREMENT NOT NULL, name VARCHAR(5), is_active TINYINT(1), PRIMARY KEY (id));
--#
-- source: suite/router/t/table_type_boolean.test:8
CREATE TABLE IF NOT EXISTS test.type_bit1(id INT AUTO_INCREMENT NOT NULL,     name VARCHAR(5), is_active BIT(1), PRIMARY KEY (id));
--#
-- source: suite/router/t/table_type_boolean.test:9
CREATE TABLE IF NOT EXISTS test.type_tinyint2(id INT AUTO_INCREMENT NOT NULL, name VARCHAR(5), is_active TINYINT(2), PRIMARY KEY (id));
--#
-- source: suite/router/t/table_type_boolean.test:10
CREATE TABLE IF NOT EXISTS test.type_bit2(id INT AUTO_INCREMENT NOT NULL,     name VARCHAR(5), is_active BIT(2), PRIMARY KEY (id));
--#
-- source: suite/router/t/table_type_boolean.test:12
INSERT INTO test.type_boolean(name, is_active)  VALUES("0", 0),("1",1),("TRUE", TRUE), ("FALSE", FALSE);
--#
-- source: suite/router/t/table_type_boolean.test:13
INSERT INTO test.type_tinyint1(name, is_active) VALUES("0", 0),("1",1),("TRUE", TRUE), ("FALSE", FALSE);
--#
-- source: suite/router/t/table_type_boolean.test:14
INSERT INTO test.type_bit1(name, is_active)     VALUES("0", 0),("1",1),("TRUE", TRUE), ("FALSE", FALSE);
--#
-- source: suite/router/t/table_type_boolean.test:15
INSERT INTO test.type_tinyint2(name, is_active) VALUES("0", 0),("1",1),("TRUE", TRUE), ("FALSE", FALSE);
--#
-- source: suite/router/t/table_type_boolean.test:16
INSERT INTO test.type_bit2(name, is_active)     VALUES("0", 0),("1",1),("TRUE", TRUE), ("FALSE", FALSE);
--#
-- source: suite/router/t/table_type_boolean.test:154
DROP TABLE test.type_boolean;
--#
-- source: suite/router/t/table_type_boolean.test:155
DROP TABLE test.type_tinyint1;
--#
-- source: suite/router/t/table_type_boolean.test:156
DROP TABLE test.type_bit1;
--#
-- source: suite/router/t/table_type_boolean.test:157
DROP TABLE test.type_tinyint2;
--#
-- source: suite/router/t/table_type_boolean.test:158
DROP TABLE test.type_bit2;
--#
-- source: suite/router/t/table_type_date.test:7
CREATE TABLE `test`.`date_values` (
             `id` int NOT NULL AUTO_INCREMENT, `dt` date DEFAULT NULL, PRIMARY KEY (`id`));
--#
-- source: suite/router/t/table_type_date.test:9
INSERT INTO `test`.`date_values` (id, dt) VALUES 
           (1, '2024-10-01'),
           (2, '2025-10-01'),
           (3, NULL),
           (4, '2026-10-01'),
           (5, '1908-10-01');
--#
-- source: suite/router/t/table_type_geometry.test:8
CREATE TABLE test.geo0(
  id INTEGER AUTO_INCREMENT PRIMARY KEY,
  g GEOMETRY SRID 0);
--#
-- source: suite/router/t/table_type_geometry.test:12
CREATE TABLE test.geo4326(
  id INTEGER AUTO_INCREMENT PRIMARY KEY,
  g GEOMETRY SRID 4326);
--#
-- source: suite/router/t/table_type_geometry.test:17
INSERT INTO test.geo0(g)
   VALUES(ST_GeomFromText('POINT(0 0)')),
         (ST_GeomFromText('LINESTRING(110 100, 20 30)')),
         (ST_GeomFromText('POLYGON((-110 100, 0 0, 0 100, -110 100))')),
         (NULL);
--#
-- source: suite/router/t/table_type_geometry.test:23
INSERT INTO test.geo4326(g)
   VALUES(ST_GeomFromText('POINT(0 0)',4326)),
         (ST_GeomFromText('POINT(90 89)',4326)),
         (ST_GeomFromText('POINT(80 0)',4326)),
         (ST_GeomFromText('POINT(-90 89)',4326)),
         (NULL);
--#
-- source: suite/router/t/table_type_geometry.test:212
DROP TABLE test.geo0;
--#
-- source: suite/router/t/table_type_geometry.test:213
DROP TABLE test.geo4326;
--#
-- source: suite/router/t/table_type_geometry_collection.test:6
CREATE TABLE test.geo0(
  id INTEGER AUTO_INCREMENT PRIMARY KEY,
  gc GEOMETRYCOLLECTION SRID 0);
--#
-- source: suite/router/t/table_type_geometry_collection.test:10
CREATE TABLE test.geo4326(
  id INTEGER AUTO_INCREMENT PRIMARY KEY,
  gc GEOMETRYCOLLECTION SRID 4326);
--#
-- source: suite/router/t/table_type_geometry_collection.test:15
INSERT INTO test.geo0(gc)
   VALUES(ST_GeomFromText('GEOMETRYCOLLECTION(POINT(10 10), POINT(30 30), LINESTRING(15 15, 20 20))')),
         (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(20 20), POINT(40 40), LINESTRING(25 25, 30 30))')),
         (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(20 20), POINT(40 40), POINT(60 60))'));
--#
-- source: suite/router/t/table_type_geometry_collection.test:20
INSERT INTO test.geo4326(gc)
   VALUES(ST_GeomFromText('GEOMETRYCOLLECTION(POINT(1 1), POINT(2 2))', 4326)),
         (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(2 2), LINESTRING(2 2, 3 3))', 4326)),
         (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(2 2), POINT(3 3))', 4326)),
         (NULL);
--#
-- source: suite/router/t/table_type_vector.test:12
INSERT INTO test.vec(v)
   VALUES(STRING_TO_VECTOR('[0]')),
         (STRING_TO_VECTOR('[1,2]')),
         (STRING_TO_VECTOR('[0,2]')),
         (NULL);
--#
-- source: suite/router/t/table_type_vector.test:90
DROP TABLE test.vec;
--#
-- source: suite/router/t/timeout.test:8
update mysql_rest_service_metadata.config set data = json_merge_patch(data, '{"sqlQuery":{"timeout":1000}}');
--#
-- source: suite/router/t/timeout.test:10
create table basic_schema.sig (a int, b int);
--#
-- source: suite/router/t/timeout.test:11
insert into basic_schema.sig values (1,0), (2,0);
--#
-- source: suite/router/t/url_host.test:24
insert into host_tests.table2 values(1, "TABLE2");
--#
-- source: suite/router/t/url_host.test:27
insert into host_tests.table3 values(1, "TABLE3");
--#
-- source: suite/router/t/user_id_basic.test:31
CREATE TABLE IF NOT EXISTS `test`.`user1` (
  `user_id` BINARY(16) NOT NULL,
  `nickname` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NULL,
  PRIMARY KEY (`user_id`))
ENGINE = InnoDB;
--#
-- source: suite/router/t/user_id_basic.test:38
CREATE TABLE IF NOT EXISTS `test`.`user2` (
  `id` int AUTO_INCREMENT PRIMARY KEY,
  `user_id` BINARY(16) NOT NULL,
  `nickname` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NULL)
ENGINE = InnoDB;
--#
-- source: suite/router/t/user_id_basic.test:45
INSERT INTO `test`.`user2`(user_id, nickname, email) VALUES(0, "none", "no-email");
--#
-- source: suite/router/t/user_id_basic.test:237
DROP TABLE `test`.`user1`;
--#
-- source: suite/router/t/user_id_basic.test:238
DROP TABLE `test`.`user2`;
--#
-- source: suite/router/t/user_id_basic.test:239
DROP TABLE `test`.`note`;
--#
-- source: suite/rpl/t/binlog_compression_semisync.test:36
CALL mtr.add_suppression("Semi-sync source failed on net_flush.*");
--#
-- source: suite/rpl/t/binlog_compression_semisync.test:40
CALL mtr.add_suppression("Semi-sync replica net_flush.*");
--#
-- source: suite/rpl/t/binlog_compression_semisync.test:52
SET SESSION binlog_transaction_compression=ON;
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_char.test:27
CREATE TABLE test_table (
  id bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  t_id char(64) NOT NULL,
  s_id char(64) NOT NULL,
  a_type char(64) NOT NULL,
  a_no char(192) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_idx_t` (`s_id`(3),`a_type`(3),`a_no`(3),`t_id`(3))
) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_char.test:44
INSERT INTO test_table VALUES (1, 1, 'aaabbb', 'bbbccc', 2);
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_char.test:47
DELETE FROM test_table WHERE id = 1;
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_char.test:57
INSERT INTO test_table VALUES (2, 1, 'aaaddd', 'bbbeee', 2);
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_char.test:68
DROP TABLE IF EXISTS test2;
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_char.test:70
CREATE TABLE test2 (
  id char(64) NOT NULL,
  did int DEFAULT NULL,
  PRIMARY KEY (`id`(3))
) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_char.test:83
INSERT INTO test2 VALUES ('aaabbb', 1);
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_char.test:86
DELETE FROM test2 WHERE did = 1;
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_char.test:89
INSERT INTO test2 VALUES ('aaabbc', 2);
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_char.test:92
DELETE FROM test2 WHERE did = 2;
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_char.test:95
INSERT INTO test2 VALUES ('aaabbf', 3);
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_char.test:98
DELETE FROM test2 WHERE did = 3;
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_char.test:113
DROP TABLE test_table;
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_char.test:114
DROP TABLE test2;
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_text.test:27
CREATE TABLE test_table (
  id bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  t_id text(64) NOT NULL,
  s_id text(64) NOT NULL,
  a_type text(64) NOT NULL,
  a_no text(192) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_idx_t` (`s_id`(3),`a_type`(3),`a_no`(3),`t_id`(3))
) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_text.test:70
CREATE TABLE test2 (
  id text(64) NOT NULL,
  did int DEFAULT NULL,
  PRIMARY KEY (`id`(3))
) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_varchar.test:27
CREATE TABLE test_table (
  id bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  t_id varchar(64) NOT NULL,
  s_id varchar(64) NOT NULL,
  a_type varchar(64) NOT NULL,
  a_no varchar(1800) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_idx_t` (`s_id`(3),`a_type`(3),`a_no`(3),`t_id`(3))
) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_varchar.test:70
CREATE TABLE test2 (
  id varchar(64) NOT NULL,
  did int DEFAULT NULL,
  PRIMARY KEY (`id`(3))
) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/default_row_format_01.test:25
CREATE TABLE tab1(a INT PRIMARY KEY, b VARCHAR(5000),KEY idx1(b(3070)))
ENGINE= InnoDB
DEFAULT CHARACTER SET latin1;
--#
-- source: suite/rpl/t/default_row_format_01.test:30
INSERT INTO tab VALUES (100,'VISWANATH',100);
--#
-- source: suite/rpl/t/default_row_format_01.test:31
INSERT INTO tab VALUES (300,'VISWANATH',200);
--#
-- source: suite/rpl/t/default_row_format_01.test:33
INSERT INTO tab1(a,b) VALUES(1,'Check with max prefix');
--#
-- source: suite/rpl/t/default_row_format_01.test:42
SELECT * FROM tab ORDER BY empno;
--#
-- source: suite/rpl/t/default_row_format_01.test:43
SELECT * FROM tab1 ORDER BY a;
--#
-- source: suite/rpl/t/default_row_format_01.test:47
CHECK TABLE tab1;
--#
-- source: suite/rpl/t/default_row_format_01.test:54
DROP TABLE tab,tab1;
--#
-- source: suite/rpl/t/default_row_format_01.test:61
CREATE TABLE tab(a INT PRIMARY KEY, b VARCHAR(5000),KEY idx1(b(768)))
ENGINE= InnoDB
DEFAULT CHARACTER SET latin1;
--#
-- source: suite/rpl/t/default_row_format_01.test:80
CREATE TABLE tab(a INT PRIMARY KEY, b VARCHAR(5000),KEY idx1(b(767)))
ENGINE= InnoDB ROW_FORMAT=COMPACT
DEFAULT CHARACTER SET latin1;
--#
-- source: suite/rpl/t/default_row_format_01.test:84
INSERT INTO tab(a,b) VALUES(1,'Check with max prefix');
--#
-- source: suite/rpl/t/rpl_000013.test:25
insert into t1 values (4),(5);
--#
-- source: suite/rpl/t/rpl_000013.test:27
insert into t2 select * from t1 as t10;
--#
-- source: suite/rpl/t/rpl_000013.test:33
sync_with_master 1;
--#
-- source: suite/rpl/t/rpl_000013.test:35
insert into t2 values(6);
--#
-- source: suite/rpl/t/rpl_000013.test:42
show status like 'Replica_open_temp_tables';
--#
-- source: suite/rpl/t/rpl_4threads_deadlock.test:38
SET @save_debug=@@global.debug;
--#
-- source: suite/rpl/t/rpl_4threads_deadlock.test:55
SET DEBUG_SYNC='now WAIT_FOR dump_thread_signal';
--#
-- source: suite/rpl/t/rpl_4threads_deadlock.test:59
SET DEBUG_SYNC='show_binlogs_after_lock_log_before_lock_index SIGNAL parked1 WAIT_FOR go_parked1';
--#
-- source: suite/rpl/t/rpl_4threads_deadlock.test:64
SET DEBUG_SYNC='now WAIT_FOR parked1';
--#
-- source: suite/rpl/t/rpl_4threads_deadlock.test:68
SET DEBUG_SYNC='purge_logs_after_lock_index_before_thread_count SIGNAL parked2 WAIT_FOR go_parked2';
--#
-- source: suite/rpl/t/rpl_4threads_deadlock.test:73
SET DEBUG_SYNC='now WAIT_FOR parked2';
--#
-- source: suite/rpl/t/rpl_4threads_deadlock.test:77
SET DEBUG_SYNC='processlist_after_LOCK_thd_list_before_LOCK_thd_data SIGNAL parked3 WAIT_FOR go_parked3';
--#
-- source: suite/rpl/t/rpl_4threads_deadlock.test:90
SET DEBUG_SYNC='now WAIT_FOR parked3';
--#
-- source: suite/rpl/t/rpl_4threads_deadlock.test:93
SET DEBUG_SYNC='now SIGNAL go_dump_thread';
--#
-- source: suite/rpl/t/rpl_4threads_deadlock.test:94
SET DEBUG_SYNC='now SIGNAL go_parked1';
--#
-- source: suite/rpl/t/rpl_4threads_deadlock.test:95
SET DEBUG_SYNC='now SIGNAL go_parked2';
--#
-- source: suite/rpl/t/rpl_4threads_deadlock.test:96
SET DEBUG_SYNC='now SIGNAL go_parked3';
--#
-- source: suite/rpl/t/rpl_DML_error.test:8
CREATE TABLE t1(c1 INT KEY) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_DML_error.test:9
CREATE TABLE t2(c1 INT KEY) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_LD_INFILE.test:18
CREATE TABLE test.t1 (a VARCHAR(255), PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_LD_INFILE.test:20
DELETE FROM test.t1 WHERE a = 'abashed';
--#
-- source: suite/rpl/t/rpl_LD_INFILE.test:25
SELECT * FROM test.t1 ORDER BY a DESC;
--#
-- source: suite/rpl/t/rpl_alter.test:4
create table mysqltest.t1 (n int PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_alter.test:5
alter table mysqltest.t1 add m int;
--#
-- source: suite/rpl/t/rpl_alter.test:6
insert into mysqltest.t1 values (1,2);
--#
-- source: suite/rpl/t/rpl_alter.test:7
create table mysqltest.t2 (n int PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_alter.test:8
insert into mysqltest.t2 values (45);
--#
-- source: suite/rpl/t/rpl_alter.test:9
rename table mysqltest.t2 to mysqltest.t3, mysqltest.t1 to mysqltest.t2;
--#
-- source: suite/rpl/t/rpl_alter.test:11
select * from mysqltest.t2;
--#
-- source: suite/rpl/t/rpl_alter.test:12
select * from mysqltest.t3;
--#
-- source: suite/rpl/t/rpl_alter_db.test:5
create database temp_db;
--#
-- source: suite/rpl/t/rpl_alter_db.test:6
use temp_db;
--#
-- source: suite/rpl/t/rpl_alter_db.test:7
show create schema temp_db;
--#
-- source: suite/rpl/t/rpl_alter_db.test:17
alter database collate latin1_bin;
--#
-- source: suite/rpl/t/rpl_alter_db.test:28
create table temp_db.t(i int);
--#
-- source: suite/rpl/t/rpl_alter_db.test:29
alter schema temp_db read only=1;
--#
-- source: suite/rpl/t/rpl_alter_db.test:31
insert into temp_db.t values(1);
--#
-- source: suite/rpl/t/rpl_alter_db.test:38
insert into temp_db.t values(2);
--#
-- source: suite/rpl/t/rpl_alter_db.test:42
alter schema temp_db read only=0;
--#
-- source: suite/rpl/t/rpl_alter_db.test:51
select * from temp_db.t;
--#
-- source: suite/rpl/t/rpl_alter_db.test:57
drop table temp_db.t;
--#
-- source: suite/rpl/t/rpl_alter_db.test:61
set sql_log_bin = 1;
--#
-- source: suite/rpl/t/rpl_alter_db.test:77
alter schema temp_db read only=1 collate utf8mb4_0900_ai_ci;
--#
-- source: suite/rpl/t/rpl_alter_db.test:92
alter schema temp_db collate latin1_bin;
--#
-- source: suite/rpl/t/rpl_alter_db.test:109
drop database temp_db;
--#
-- source: suite/rpl/t/rpl_alter_nonexisting.test:15
ALTER DATABASE does_not_exist CHARACTER SET  utf8mb3;
--#
-- source: suite/rpl/t/rpl_alter_user.test:25
SET @old_sql_mode_master= @@session.sql_mode;
--#
-- source: suite/rpl/t/rpl_alter_user.test:26
SET @@session.sql_mode= (select replace(@@session.sql_mode,'NO_BACKSLASH_ESCAPES',''));
--#
-- source: suite/rpl/t/rpl_alter_user.test:29
SET @old_sql_mode_slave= @@session.sql_mode;
--#
-- source: suite/rpl/t/rpl_alter_user.test:34
CREATE USER 'user1'@'localhost' IDENTIFIED WITH sha256_password BY 'auth_string1';
--#
-- source: suite/rpl/t/rpl_alter_user.test:71
SET @@session.sql_mode= 'NO_BACKSLASH_ESCAPES';
--#
-- source: suite/rpl/t/rpl_alter_user.test:118
CREATE USER '11544_u1'@'localhost' PASSWORD REQUIRE CURRENT OPTIONAL;
--#
-- source: suite/rpl/t/rpl_alter_user.test:119
ALTER USER '11544_u1'@'localhost' PASSWORD REQUIRE CURRENT DEFAULT;
--#
-- source: suite/rpl/t/rpl_alter_user.test:120
ALTER USER '11544_u1'@'localhost' PASSWORD REQUIRE CURRENT;
--#
-- source: suite/rpl/t/rpl_alter_user.test:122
ALTER USER '11544_u1'@'localhost' IDENTIFIED BY 'hehe';
--#
-- source: suite/rpl/t/rpl_alter_user.test:134
ALTER USER user() IDENTIFIED BY 'ahaha';
--#
-- source: suite/rpl/t/rpl_alter_user.test:136
ALTER USER '11544_u1'@'localhost' IDENTIFIED BY 'ahaha';
--#
-- source: suite/rpl/t/rpl_alter_user.test:142
ALTER USER user() IDENTIFIED BY 'ahaha' REPLACE 'xyz';
--#
-- source: suite/rpl/t/rpl_alter_user.test:144
ALTER USER '11544_u1'@'localhost' IDENTIFIED BY 'ahaha' REPLACE 'xyz';
--#
-- source: suite/rpl/t/rpl_alter_user.test:150
ALTER USER user() IDENTIFIED BY 'ahaha' REPLACE 'hehe';
--#
-- source: suite/rpl/t/rpl_alter_user.test:151
ALTER USER '11544_u1'@'localhost' IDENTIFIED BY 'hehe' REPLACE 'ahaha';
--#
-- source: suite/rpl/t/rpl_alter_user.test:177
DROP USER '11544_u1'@'localhost';
--#
-- source: suite/rpl/t/rpl_alter_user.test:233
CREATE USER u1@localhost IDENTIFIED BY 'foo' ATTRIBUTE '{"trackingId": "12345"}';
--#
-- source: suite/rpl/t/rpl_alter_user.test:234
CREATE USER u2@localhost COMMENT 'This is account is used by my private LAMP project';
--#
-- source: suite/rpl/t/rpl_alter_user.test:238
SELECT * FROM INFORMATION_SCHEMA.USER_ATTRIBUTES WHERE USER = 'u1' OR USER = 'u2';
--#
-- source: suite/rpl/t/rpl_alter_user.test:242
ALTER USER u1@localhost COMMENT 'TODO: Delete this user';
--#
-- source: suite/rpl/t/rpl_alter_user.test:246
SELECT * FROM INFORMATION_SCHEMA.USER_ATTRIBUTES WHERE USER = 'u1';
--#
-- source: suite/rpl/t/rpl_alter_user.test:259
ALTER USER u2@localhost ATTRIBUTE '{ "code": "red" }';
--#
-- source: suite/rpl/t/rpl_alter_user.test:260
ALTER USER u2@localhost COMMENT 'Change of mind';
--#
-- source: suite/rpl/t/rpl_alter_user.test:264
SELECT * FROM INFORMATION_SCHEMA.USER_ATTRIBUTES WHERE USER = 'u2';
--#
-- source: suite/rpl/t/rpl_alter_user.test:290
SET @@session.sql_mode= @old_sql_mode_slave;
--#
-- source: suite/rpl/t/rpl_alter_user.test:292
SET @@session.sql_mode= @old_sql_mode_master;
--#
-- source: suite/rpl/t/rpl_alter_user_empty_auth.test:23
ALTER USER 'rpl_empty_auth_by'@'%'
  IDENTIFIED WITH caching_sha2_password BY '';
--#
-- source: suite/rpl/t/rpl_alter_user_empty_auth.test:25
ALTER USER 'rpl_empty_auth_with'@'%'
  IDENTIFIED WITH caching_sha2_password;
--#
-- source: suite/rpl/t/rpl_alter_user_empty_auth.test:27
ALTER USER 'rpl_empty_auth_as'@'%'
  IDENTIFIED WITH caching_sha2_password AS '';
--#
-- source: suite/rpl/t/rpl_alter_user_empty_auth.test:32
SET @sql_log_bin_saved = @@sql_log_bin;
--#
-- source: suite/rpl/t/rpl_alter_user_empty_auth.test:34
CREATE TABLE test.rpl_empty_auth_master
SELECT user, host, plugin, authentication_string, password_expired
FROM mysql.user
WHERE user LIKE 'rpl_empty_auth_%'
ORDER BY user;
--#
-- source: suite/rpl/t/rpl_alter_user_empty_auth.test:39
SET sql_log_bin = @sql_log_bin_saved;
--#
-- source: suite/rpl/t/rpl_alter_user_empty_auth.test:44
CREATE TABLE test.rpl_empty_auth_slave
SELECT user, host, plugin, authentication_string, password_expired
FROM mysql.user
WHERE user LIKE 'rpl_empty_auth_%'
ORDER BY user;
--#
-- source: suite/rpl/t/rpl_alter_user_empty_auth.test:55
DROP USER 'rpl_empty_auth_by'@'%', 'rpl_empty_auth_with'@'%',
  'rpl_empty_auth_as'@'%';
--#
-- source: suite/rpl/t/rpl_alter_user_empty_auth.test:59
DROP TABLE test.rpl_empty_auth_master;
--#
-- source: suite/rpl/t/rpl_alter_user_empty_auth.test:66
DROP TABLE test.rpl_empty_auth_slave;
--#
-- source: suite/rpl/t/rpl_applier_blocked_by_backup.test:23
CREATE TABLE t1 (c1 INT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_applier_blocked_by_backup.test:56
Could not purge binary logs since another session is executing LOCK INSTANCE FOR BACKUP. Wait for that session to release the lock.
Could not purge binary logs since another session is executing LOCK INSTANCE FOR BACKUP. Wait for that session to release the lock.;
--#
-- source: suite/rpl/t/rpl_applier_blocked_by_backup.test:88
call mtr.add_suppression("Could not purge binary logs since another session is executing LOCK INSTANCE FOR BACKUP. Wait for that session to release the lock.");
--#
-- source: suite/rpl/t/rpl_applier_metrics_basic.test:100
INSERT INTO t1 (a) VALUES(1);
--#
-- source: suite/rpl/t/rpl_applier_metrics_basic.test:205
INSERT INTO t1 (a) VALUES(2);
--#
-- source: suite/rpl/t/rpl_applier_metrics_debug.test:67
SELECT CHANNEL_NAME FROM performance_schema.replication_applier_metrics ORDER BY CHANNEL_NAME;
--#
-- source: suite/rpl/t/rpl_applier_metrics_debug.test:69
SELECT CHANNEL_NAME FROM performance_schema.replication_applier_progress_by_worker ORDER BY CHANNEL_NAME;
--#
-- source: suite/rpl/t/rpl_applier_metrics_multi_source.test:56
CREATE TABLE t1(c1 INT UNSIGNED PRIMARY KEY, c2 LONGTEXT);
--#
-- source: suite/rpl/t/rpl_applier_metrics_multi_source.test:65
CREATE TABLE t3(c1 INT UNSIGNED PRIMARY KEY, c2 LONGTEXT);
--#
-- source: suite/rpl/t/rpl_applier_metrics_multi_source.test:106
INSERT INTO t1 VALUES (1, REPEAT('a', 100));
--#
-- source: suite/rpl/t/rpl_applier_metrics_multi_source.test:111
INSERT INTO t3 VALUES (1, REPEAT('a', 100));
--#
-- source: suite/rpl/t/rpl_applier_metrics_waits.test:102
UPDATE t1 SET a = 11 WHERE a = 1;
--#
-- source: suite/rpl/t/rpl_applier_metrics_waits.test:103
UPDATE t1 SET a = 21 WHERE a = 11;
--#
-- source: suite/rpl/t/rpl_applier_metrics_waits.test:151
INSERT INTO t1 (a) VALUES(3);
--#
-- source: suite/rpl/t/rpl_applier_metrics_waits.test:152
INSERT INTO t1 (a) VALUES(4);
--#
-- source: suite/rpl/t/rpl_applier_metrics_waits.test:191
CREATE TABLE t2(c1 INT UNSIGNED PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_applier_metrics_waits.test:211
SET @@session.binlog_transaction_compression = 0;
--#
-- source: suite/rpl/t/rpl_applier_metrics_waits.test:262
CREATE TABLE t4(c1 INT UNSIGNED PRIMARY KEY, c2 LONGTEXT);
--#
-- source: suite/rpl/t/rpl_applier_metrics_waits.test:287
INSERT INTO t3 VALUES (1, REPEAT('a', 550));
--#
-- source: suite/rpl/t/rpl_applier_metrics_waits.test:288
INSERT INTO t4 VALUES (1, REPEAT('a', 550));
--#
-- source: suite/rpl/t/rpl_applier_metrics_waits.test:340
INSERT INTO t2 (c1) VALUES(20000);
--#
-- source: suite/rpl/t/rpl_applier_metrics_waits.test:351
INSERT INTO t1 (a) VALUES(30000);
--#
-- source: suite/rpl/t/rpl_applier_metrics_waits.test:352
INSERT INTO t2 (c1) VALUES(40000);
--#
-- source: suite/rpl/t/rpl_applier_metrics_waits.test:379
INSERT INTO t2 VALUES (50000);
--#
-- source: suite/rpl/t/rpl_applier_processlist_info_cleanup.test:45
CREATE USER 'bug31140932'@'localhost' IDENTIFIED BY 'do-not-display';
--#
-- source: suite/rpl/t/rpl_applier_processlist_info_cleanup.test:58
DROP USER 'bug31140932'@'localhost';
--#
-- source: suite/rpl/t/rpl_atomic_ddl.test:50
call mtr.add_suppression("Operation CREATE USER failed");
--#
-- source: suite/rpl/t/rpl_atomic_ddl.test:51
call mtr.add_suppression("Operation RENAME USER failed");
--#
-- source: suite/rpl/t/rpl_atomic_ddl.test:53
call mtr.add_suppression("Replica worker thread has failed to apply an event");
--#
-- source: suite/rpl/t/rpl_atomic_ddl.test:54
call mtr.add_suppression("Error writing relay log configuration");
--#
-- source: suite/rpl/t/rpl_atomic_ddl.test:55
call mtr.add_suppression("Error 'Unknown error' on query");
--#
-- source: suite/rpl/t/rpl_atomic_ddl.test:57
call mtr.add_suppression("You need to use --log-bin to make.*work");
--#
-- source: suite/rpl/t/rpl_atomic_ddl.test:139
START REPLICA SQL_THREAD;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:19
CALL mtr.add_suppression('Following users were specified in CREATE USER');
--#
-- source: suite/rpl/t/rpl_atomic_user.test:40
RENAME USER u3 TO u33, u5 TO u55, u4 TO u44;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:42
RENAME USER u3 TO u33, u4 TO u44;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:44
RENAME USER u33 TO uu, u44 TO uu;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:49
CREATE DEFINER=u1 PROCEDURE p() SELECT host, user FROM mysql.user;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:51
GRANT SELECT ON *.* to u1;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:52
GRANT SELECT ON mysql.user to u2;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:53
GRANT SELECT ON mysql.* TO u33;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:54
GRANT SELECT (user, host) ON mysql.user TO u44;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:55
GRANT EXECUTE ON PROCEDURE mysql.p TO u55;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:56
GRANT proxy ON u1 TO u2;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:57
GRANT ALL ON *.* TO u6;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:68
CREATE TABLE test.user_1
SELECT * FROM mysql.user
WHERE user != 'root' AND user NOT LIKE 'mysql.%'
ORDER BY user;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:91
REVOKE SELECT ON *.* FROM u1;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:92
REVOKE SELECT ON mysql.user FROM u2;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:93
REVOKE SELECT ON mysql.* FROM u33;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:94
REVOKE SELECT (user, host) ON mysql.user FROM u44;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:95
REVOKE EXECUTE ON PROCEDURE mysql.p FROM u55;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:96
REVOKE PROXY ON u1 FROM u2;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:97
REVOKE ALL ON *.* FROM u6;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:107
CREATE ROLE IF NOT EXISTS r33, r44;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:108
CREATE ROLE IF NOT EXISTS r44, r55;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:136
DROP USER IF EXISTS u7, u8, u_failed;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:137
DROP USER IF EXISTS u7, u8;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:138
DROP USER IF EXISTS u_ne3, u_ne4, r55;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:139
DROP USER IF EXISTS u_ne5, u_failed1, r6, u_failed2, r7;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:143
DROP USER u1, u2, u_ne1, u_ne2;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:145
DROP ROLE r1, r2, u1, u_ne1;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:147
DROP ROLE r1, r2, u5, u6, u1_failed;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:159
CREATE TABLE test.user_2
SELECT * FROM mysql.user
WHERE user != 'root' AND user NOT LIKE 'mysql.%'
ORDER BY user;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:198
DROP ROLE IF EXISTS r1, r2, r33, r44, u1, u2, u33, u44, u55, u6;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:199
DROP TABLE test.user_1;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:200
DROP TABLE test.user_2;
--#
-- source: suite/rpl/t/rpl_auto_increment_11932.test:24
CREATE TABLE `t1` (
  `id` int(10) unsigned NOT NULL auto_increment,
  `fname` varchar(100) default NULL,
  PRIMARY KEY  (`id`)
) DEFAULT CHARSET=latin1 AUTO_INCREMENT=2 ;
--#
-- source: suite/rpl/t/rpl_auto_increment_11932.test:30
INSERT INTO `t1` VALUES (1, 'blablabla');
--#
-- source: suite/rpl/t/rpl_auto_increment_11932.test:32
CREATE TABLE `t2` (
  `id` int(10) NOT NULL auto_increment,
  `comment` varchar(255) NOT NULL default '',
  PRIMARY KEY  (`id`)
) AUTO_INCREMENT=3 ;
--#
-- source: suite/rpl/t/rpl_auto_increment_11932.test:38
INSERT INTO `t2` VALUES (1, 'testtest 1');
--#
-- source: suite/rpl/t/rpl_auto_increment_11932.test:39
INSERT INTO `t2` VALUES (2, 'test 2');
--#
-- source: suite/rpl/t/rpl_auto_increment_11932.test:42
CREATE PROCEDURE simpleproc3 ()
    NOT DETERMINISTIC
    BEGIN
    INSERT INTO t1 (fname) (SELECT t2.comment FROM t2 WHERE t2.id = '1');
    INSERT INTO t1 (fname) VALUES('test');
    END
    $
DELIMITER ;$

--disable_warnings
CALL simpleproc3();
--enable_warnings

select * from t2;

TRUNCATE TABLE `t1`;
--disable_warnings
CALL simpleproc3();
--enable_warnings

select * from t1;

--source include/rpl/sync_to_replica.inc

SET SESSION sql_log_bin= 0;
call mtr.add_suppression('Unsafe statement written to the binary log using statement format since BINLOG_FORMAT = STATEMENT.');
SET SESSION sql_log_bin= 1;

use test1;
select * from t1;

connection master;
drop database test1;
--source include/rpl/deinit.inc
--#
-- source: suite/rpl/t/rpl_auto_increment_bug45679.test:16
create table ti (b int auto_increment, a int, primary key (a,b)) engine= innodb;
--#
-- source: suite/rpl/t/rpl_auto_increment_bug45679.test:17
create table ti (b int auto_increment, a int, primary key (b,a)) engine= innodb;
--#
-- source: suite/rpl/t/rpl_auto_increment_bug45679.test:19
set @@binlog_format=statement;
--#
-- source: suite/rpl/t/rpl_auto_increment_bug45679.test:21
insert into ti set b=null, a=1;
--#
-- source: suite/rpl/t/rpl_auto_increment_bug45679_myisam.test:18
create table tm (b int auto_increment, a int, primary key (a,b)) engine= myisam;
--#
-- source: suite/rpl/t/rpl_auto_increment_bug45679_myisam.test:22
insert into tm set b=null, a=1;
--#
-- source: suite/rpl/t/rpl_auto_increment_bug45679_myisam.test:26
create function multi_part_pk_with_autoinc (arg int)
returns int
begin
  insert into tm set b=null, a=arg;
  return arg;
end//
delimiter ;//

select multi_part_pk_with_autoinc (3);
--echo *** autoincrement field is not the first in PK warning must be there: ***
show warnings;

set @@binlog_format=mixed;
insert into tm set b=null, a=2;

--source include/rpl/sync_to_replica.inc

if (`select count(*) <> 3 from tm`)
{
  --echo Wrong result from SELECT on the slave side.
  select * from tm;
  --die
}



--connection master

drop table tm;
drop function multi_part_pk_with_autoinc;

--source include/rpl/sync_to_replica.inc

--source include/rpl/deinit.inc
--#
-- source: suite/rpl/t/rpl_auto_increment_update_failure.test:66
create table t2(i1 int not null auto_increment, a int, primary key(i1)) engine=innodb;
--#
-- source: suite/rpl/t/rpl_auto_increment_update_failure.test:68
CREATE FUNCTION f1_two_inserts() RETURNS INTEGER
BEGIN
   INSERT INTO t2(a) values(2);
   INSERT INTO t2(a) values(2);
   RETURN 1;
END//
delimiter ;//
begin;
insert into t1(a) values(f1_two_inserts());

connection master1;

insert into t2(a) values(4),(5);

connection master;
commit;
insert into t1(a) values(f1_two_inserts());
commit;

connection master;
--echo 
select * from t2 ORDER BY i1;

--source include/rpl/sync_to_replica.inc
connection slave;
--echo 
select * from t2 ORDER BY i1;

connection master;
drop table t1;
drop table t2;
drop function f1_two_inserts;
--source include/rpl/sync_to_replica.inc

--echo 
connection master;
create table t1(a int) engine=innodb;
create table t2(i1 int not null auto_increment, a int, b int, primary key(i1)) engine=innodb;
delimiter;
--#
-- source: suite/rpl/t/rpl_autoextend_ddl.test:23
SELECT NAME, FILE_SIZE, AUTOEXTEND_SIZE from INFORMATION_SCHEMA.INNODB_TABLESPACES
  WHERE NAME like '%t1%';
--#
-- source: suite/rpl/t/rpl_autoextend_ddl.test:38
ALTER TABLE t1 AUTOEXTEND_SIZE 0;
--#
-- source: suite/rpl/t/rpl_autoextend_ddl.test:57
SELECT NAME, FILE_SIZE, AUTOEXTEND_SIZE from INFORMATION_SCHEMA.INNODB_TABLESPACES
  WHERE NAME like '%myspace%';
--#
-- source: suite/rpl/t/rpl_autoextend_ddl.test:77
SELECT NAME, FILE_SIZE, AUTOEXTEND_SIZE from INFORMATION_SCHEMA.INNODB_TABLESPACES
  WHERE NAME like '%tpart%';
--#
-- source: suite/rpl/t/rpl_autoextend_ddl.test:87
SELECT NAME, FILE_SIZE, AUTOEXTEND_SIZE from INFORMATION_SCHEMA.INNODB_TABLESPACES
  WHERE NAME like '%tsubpart%';
--#
-- source: suite/rpl/t/rpl_autoinc_lock_style.test:26
CREATE TABLE t (i INT AUTO_INCREMENT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_autoinc_lock_style.test:31
SET @save_debug=@@debug;
--#
-- source: suite/rpl/t/rpl_backup_locked_by_applier.test:44
SET DEBUG_SYNC = 'now WAIT_FOR reached_purge_applied_logs_after_backup_lock';
--#
-- source: suite/rpl/t/rpl_backup_locked_by_applier.test:54
SET DEBUG_SYNC = 'now SIGNAL continue_purge_applied_logs_after_backup_lock';
--#
-- source: suite/rpl/t/rpl_backup_locked_by_applier.test:76
SET SESSION lock_wait_timeout = 30;
--#
-- source: suite/rpl/t/rpl_binlog_cache_temp_file_encryption.test:47
CREATE TABLE t1 (c1 TEXT) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_binlog_cache_temp_file_encryption.test:78
INSERT INTO t1 VALUES ("567");
--#
-- source: suite/rpl/t/rpl_binlog_cache_temp_file_encryption.test:81
INSERT INTO t1 VALUES ("789");
--#
-- source: suite/rpl/t/rpl_binlog_cache_temp_file_encryption_myisam.test:48
CREATE TABLE t2 (c2 TEXT) ENGINE=MYISAM;
--#
-- source: suite/rpl/t/rpl_binlog_cache_temp_file_encryption_myisam.test:80
INSERT INTO t2 VALUES ("567");
--#
-- source: suite/rpl/t/rpl_binlog_compression_require_row_format.test:56
CHANGE REPLICATION SOURCE TO REQUIRE_ROW_FORMAT = 1 FOR CHANNEL '';
--#
-- source: suite/rpl/t/rpl_binlog_compression_require_row_format.test:67
SET @@session.binlog_transaction_compression=TRUE;
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:42
call mtr.add_suppression("Writing one row to the row-based binary log failed.*");
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:43
call mtr.add_suppression("Warning: [+-]?\d+ files and [+-]?\d+ streams is left open");
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:44
call mtr.add_suppression("Error writing file .*");
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:104
CREATE TABLE t2 (a VARCHAR(16383)) Engine=InnoDB;
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:105
CREATE TABLE t4 (a VARCHAR(16383)) Engine=MyISAM;
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:194
INSERT INTO t2 VALUES ('muse');
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:254
SET @xxx = REPEAT('xxx', 1000);
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:255
SET @yyy = REPEAT('yyy', 1000);
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:256
INSERT INTO t2 VALUES (@xxx),(@yyy);
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:291
set @aaa = repeat('aaa',1000);
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:292
set @bbb = repeat('bbb',1000);
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:293
set @ccc = repeat('ccc',1000);
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:295
INSERT INTO t2 VALUES (@aaa), (@bbb), (@ccc);
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:317
DELETE FROM t4 WHERE a IN (@xxx, @yyy) or a <> '1';
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:332
DELETE FROM t2 WHERE a IN (@aaa, @bbb, @ccc) or a <> '1';
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:357
INSERT INTO t2 VALUES ('aaa'), ('bbb'), ('ccc'), ('ddd');
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:358
INSERT INTO t4 VALUES ('eee'), ('fff'), ('ggg'), ('hhh');
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:378
call mtr.add_suppression("MYSQL_BIN_LOG::open failed to sync the index file.");
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:405
INSERT INTO t4 VALUES ('bbbbb');
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:406
INSERT INTO t2 VALUES ('aaaaa');
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:500
call mtr.add_suppression("Replica I/O for channel '': Relay log write failure: could not queue event from source.*");
--#
-- source: suite/rpl/t/rpl_binlog_failed_drop_table.test:36
CREATE DATABASE `db1`;
--#
-- source: suite/rpl/t/rpl_binlog_failed_drop_table.test:38
USE `db1`;
--#
-- source: suite/rpl/t/rpl_binlog_failed_drop_table.test:40
CREATE TABLE `t1` (`ID` bigint(20) primary key) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_binlog_failed_drop_table.test:42
CREATE TABLE `t2` (`ID` bigint(20) primary key) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_binlog_failed_drop_table.test:44
CREATE TABLE `t3` (`ID` bigint(20) primary key) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_binlog_failed_drop_table.test:52
DROP TABLE IF EXISTS `db1`.`t1`;
--#
-- source: suite/rpl/t/rpl_binlog_failed_drop_table.test:62
DROP TABLE `t3`, `t1`, `t2`;
--#
-- source: suite/rpl/t/rpl_binlog_failed_drop_table.test:76
DROP DATABASE `db1`;
--#
-- source: suite/rpl/t/rpl_binlog_failed_drop_table_myisam.test:43
CREATE TABLE `t0` (`ID` bigint(20) primary key) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_binlog_failed_drop_table_myisam.test:56
DROP TABLE `t0`, `t1`, `t2`;
--#
-- source: suite/rpl/t/rpl_binlog_grant.test:14
use d1;
--#
-- source: suite/rpl/t/rpl_binlog_grant.test:15
create table t (s1 int) engine=innodb;
--#
-- source: suite/rpl/t/rpl_binlog_grant.test:18
insert into t values (1);
--#
-- source: suite/rpl/t/rpl_binlog_grant.test:19
create user x@y;
--#
-- source: suite/rpl/t/rpl_binlog_grant.test:20
grant select on t to x@y;
--#
-- source: suite/rpl/t/rpl_binlog_grant.test:28
show grants for x@y;
--#
-- source: suite/rpl/t/rpl_binlog_grant.test:30
insert into t values (2);
--#
-- source: suite/rpl/t/rpl_binlog_grant.test:31
revoke select on t from x@y;
--#
-- source: suite/rpl/t/rpl_binlog_grant.test:40
drop user x@y;
--#
-- source: suite/rpl/t/rpl_binlog_grant.test:41
drop database d1;
--#
-- source: suite/rpl/t/rpl_binlog_sender_fseek.test:99
TRUNCATE performance_schema.file_summary_by_event_name;
--#
-- source: suite/rpl/t/rpl_binlog_sender_packet_shrink.test:24
CREATE TABLE t1 (a TEXT(1048576));
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_history_size.test:41
CREATE TABLE test.tab1 (a INT PRIMARY KEY AUTO_INCREMENT NOT NULL);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_history_size.test:42
CREATE TABLE test.tab2 (a INT);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_history_size.test:48
INSERT INTO tab1 VALUES (NULL);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_history_size.test:57
INSERT INTO tab2 VALUES (1);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_history_size.test:66
INSERT INTO tab1 VALUES (NULL), (NULL), (NULL);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_history_size.test:93
DROP TABLE test.tab1, test.tab2;
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking.test:60
INSERT INTO `tests` (`id`, `description`, `results`) VALUES
(1,  'Writeset',                  '0 1;1 2;1 3;1 4;3 5;3 6;4 7;7 8;6 9;9 10'),
(2,  'Writeset+DDL',              '0 1;1 2;1 3;1 4;4 5;5 6;6 7;7 8;4 9;7 10;10 11;9 12;12 13'),
(3,  'Writeset+rotation',         '0 1;0 2;1 3;3 4;2 5;5 6'),
(4,  'Writeset+history',          '0 1;1 2;1 3;1 4;4 5;4 6;6 7;7 8;6 9;9 10'),
(5,  'Commit_order',              '0 1;1 2;1 3;3 4;4 5;4 6;6 7;7 8;7 9;9 10'),
(6,  'Commit_order+DDL',          '0 1;1 2;1 3;3 4;4 5;5 6;6 7;7 8;4 9;9 10;10 11;10 12;12 13'),
(7,  'Commit_order+rotation',     '0 1;0 2;2 3;3 4;3 5;5 6'),
(8,  'Commit_order+history',      '0 1;1 2;1 3;3 4;4 5;4 6;6 7;7 8;7 9;9 10');
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking.test:116
CREATE TABLE `t1` (`id` int(11) NOT NULL, `val` int(11) NOT NULL,
      PRIMARY KEY (`id`)) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking.test:151
CREATE TABLE `t2` (`id` int(11) NOT NULL, `val` int(11) NOT NULL) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking.test:235
CREATE TABLE t1 (c1 int(10) NOT NULL, c2 varchar(20) NOT NULL, PRIMARY KEY (c1),
                 UNIQUE KEY (c1, c2)) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking.test:251
CREATE TABLE t1 (c1 VARCHAR(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking.test:267
CREATE TABLE t1 (c1 VARCHAR(20) NOT NULL PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking.test:271
CREATE TABLE t2 (c1 BINARY(3) NOT NULL PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking.test:291
CREATE TABLE t1 (c1 varchar(20) NOT NULL PRIMARY KEY)
ENGINE=InnoDB CHARACTER SET utf8mb3 COLLATE utf8mb3_bin;
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking.test:311
CREATE TABLE nopk (a INT);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking.test:313
CREATE TABLE child (a INT PRIMARY KEY, FOREIGN KEY (a) REFERENCES parent(a));
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking.test:337
INSERT INTO nopk VALUES (1);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking.test:368
DROP TABLE nopk;
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_filters.test:38
CREATE DATABASE nodb;
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_filters.test:41
USE nodb;
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_filters.test:41
CREATE TABLE nodbt1 (a INT PRIMARY KEY NOT NULL AUTO_INCREMENT);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_filters.test:42
CREATE TABLE db1t1 (a INT PRIMARY KEY NOT NULL AUTO_INCREMENT);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_filters.test:46
INSERT INTO db1t1 VALUES (NULL);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_filters.test:51
INSERT INTO nodbt1 VALUES (NULL);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_filters.test:61
DROP DATABASE nodb;
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_filters.test:69
SET @@SESSION.GTID_NEXT = 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa:1';
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_fk.test:72
CREATE TABLE parent1 (a INT NOT NULL PRIMARY KEY, b VARCHAR(50));
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_fk.test:73
CREATE TABLE parent2 (a INT NOT NULL PRIMARY KEY, b VARCHAR(50));
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_fk.test:77
INSERT INTO parent1 VALUES (1, 1), (2, 2);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_fk.test:113
INSERT INTO parent1 VALUES (3, 3);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_fk.test:128
INSERT INTO parent1 VALUEs (4, 4);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_fk.test:149
UPDATE parent1 SET a=5 WHERE a=1;
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_invisible_columns.test:14
CREATE TABLE t (a INT NOT NULL,
                b INT NOT NULL INVISIBLE,
                UNIQUE KEY(b));
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_invisible_columns.test:18
INSERT INTO t SET a = 1, b = 1;
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_invisible_columns.test:20
UPDATE t SET b = 2;
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_invisible_columns.test:22
INSERT INTO t SET a = 3, b = 3;
--#
-- source: suite/rpl/t/rpl_bit.test:65
LOCK TABLES test.t1 WRITE;
--#
-- source: suite/rpl/t/rpl_bit.test:66
INSERT INTO test.t1  VALUES (6,1,1,1,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,b'111111',b'111110',b'110101',4,5,5,5,5,5,5,5,5,5,3,2,1);
--#
-- source: suite/rpl/t/rpl_bit.test:67
INSERT INTO  test.t1 VALUES (1,1,1,1,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,b'111111',b'000000',b'100100',4,5,5,5,5,5,5,5,5,5,3,2,1);
--#
-- source: suite/rpl/t/rpl_bit.test:68
INSERT INTO  test.t1 VALUES (2,1,1,1,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,b'000000',b'101010',b'010101',4,5,5,5,5,5,5,5,5,5,3,2,1);
--#
-- source: suite/rpl/t/rpl_bit.test:69
INSERT INTO  test.t1 VALUES (3,1,1,1,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,b'101010',b'111111',b'000000',4,5,5,5,5,5,5,5,5,5,3,2,1);
--#
-- source: suite/rpl/t/rpl_bit.test:70
INSERT INTO  test.t1 VALUES (4,1,1,1,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,4,5,5,5,5,5,5,5,5,5,3,2,1);
--#
-- source: suite/rpl/t/rpl_bit.test:71
INSERT INTO  test.t1 VALUES (5,1,1,1,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,4,5,5,5,5,5,5,5,5,5,3,2,1);
--#
-- source: suite/rpl/t/rpl_bit.test:72
INSERT INTO  test.t1 VALUES (7,1,1,1,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,4,5,5,5,5,5,5,5,5,5,3,2,1);
--#
-- source: suite/rpl/t/rpl_bit.test:73
INSERT INTO  test.t1 VALUES (8,1,1,1,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,4,5,5,5,5,5,5,5,5,5,3,2,1);
--#
-- source: suite/rpl/t/rpl_bit.test:77
SELECT  oSupp, sSuppD, GSuppDf, VNotSupp, x034 FROM test.t1;
--#
-- source: suite/rpl/t/rpl_bit.test:78
SELECT hex(bit1) FROM test.t1 ORDER BY bit1;
--#
-- source: suite/rpl/t/rpl_bit.test:79
SELECT hex(bit2) from test.t1 ORDER BY bit2;
--#
-- source: suite/rpl/t/rpl_bit.test:80
SELECT hex(bit3) from test.t1 ORDER BY bit3;
--#
-- source: suite/rpl/t/rpl_bit_npk.test:21
CREATE TABLE test.t1 (
                dummyKey INTEGER NOT NULL,
                f01 TINYINT,
                f10 TINYINT,
                f12 TINYINT,
                f15 TINYINT,
                f16 TINYINT,
                f7 TINYINT,
                f9 TINYINT,
                f29 TINYINT,
                f0 TINYINT,
                fA1 TINYINT,
                C32 TINYINT,
                A42 TINYINT,
                CA3 TINYINT,
                A044 TINYINT,
                f001 TINYINT,
                A3002 TINYINT,
                fC003 TINYINT,
                CA300 TINYINT,
                A305 TINYINT,
                CA321 TINYINT,
                r001 TINYINT,
                bit1 BIT(6),
                bit2 BIT(6),
                bit3 BIT(6),
                State1 TINYINT,
                State2 TINYINT,
                State3 TINYINT,
                State4 TINYINT,
                SubState TINYINT,
                gState TINYINT,
                oSupp TINYINT,
                tSupp TINYINT,
                sSuppD TINYINT,
                mSuppf TINYINT,
                GSuppDf TINYINT,
                VNotSupp TINYINT,
                x034 TINYINT);
--#
-- source: suite/rpl/t/rpl_bit_npk.test:62
INSERT INTO test.t1  VALUES (6,1,1,1,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,b'111111',b'111110',b'110101',4,5,5,5,5,5,5,5,5,5,3,NULL,1);
--#
-- source: suite/rpl/t/rpl_bit_npk.test:66
INSERT INTO  test.t1 VALUES (4,1,1,1,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,b'0',1,1,4,5,5,5,5,5,5,5,5,5,3,2,1);
--#
-- source: suite/rpl/t/rpl_bit_npk.test:72
UPDATE test.t1 set x034 = 50 where bit3 = b'000000';
--#
-- source: suite/rpl/t/rpl_bit_npk.test:73
UPDATE test.t1 set VNotSupp = 33 where bit1 = b'0';
--#
-- source: suite/rpl/t/rpl_bit_npk.test:74
SELECT  oSupp, sSuppD, GSuppDf, VNotSupp, x034
    FROM test.t1
    ORDER BY oSupp, sSuppD, GSuppDf, VNotSupp, x034;
--#
-- source: suite/rpl/t/rpl_bit_npk.test:77
SELECT hex(bit1) from test.t1 ORDER BY bit1;
--#
-- source: suite/rpl/t/rpl_bit_npk.test:90
CREATE TABLE test.t2 (a INT, b BIT(1));
--#
-- source: suite/rpl/t/rpl_bit_npk.test:91
INSERT INTO test.t2 VALUES (1, b'0');
--#
-- source: suite/rpl/t/rpl_bit_npk.test:92
INSERT INTO test.t2 VALUES (1, b'1');
--#
-- source: suite/rpl/t/rpl_bit_npk.test:93
UPDATE test.t2 SET a = 2 WHERE b = b'1';
--#
-- source: suite/rpl/t/rpl_bit_npk.test:95
CREATE TABLE test.t3 (a INT, b INT);
--#
-- source: suite/rpl/t/rpl_bit_npk.test:96
INSERT INTO test.t3 VALUES (1, NULL);
--#
-- source: suite/rpl/t/rpl_bit_npk.test:97
INSERT INTO test.t3 VALUES (1, 0);
--#
-- source: suite/rpl/t/rpl_bit_npk.test:98
UPDATE test.t3 SET a = 2 WHERE b = 0;
--#
-- source: suite/rpl/t/rpl_bit_npk.test:100
SELECT a, hex(b) FROM test.t2 ORDER BY a,b;
--#
-- source: suite/rpl/t/rpl_bit_npk.test:101
SELECT * FROM test.t3 ORDER BY a,b;
--#
-- source: suite/rpl/t/rpl_bit_npk.test:110
DROP TABLE IF EXISTS test.t3;
--#
-- source: suite/rpl/t/rpl_blackhole.test:26
CREATE TABLE t2 (a INT, b INT, c INT);
--#
-- source: suite/rpl/t/rpl_blackhole.test:29
ALTER TABLE t1 ENGINE=BLACKHOLE;
--#
-- source: suite/rpl/t/rpl_blackhole.test:32
INSERT INTO t2 VALUES (1,9,1), (2,9,2), (3,9,3), (4,9,4);
--#
-- source: suite/rpl/t/rpl_blackhole.test:85
ALTER TABLE t1 DROP PRIMARY KEY, ADD KEY key_t1 (a);
--#
-- source: suite/rpl/t/rpl_bug26395.test:55
call mtr.add_suppression("The replica coordinator and worker threads are stopped, possibly leaving data in inconsistent state");
--#
-- source: suite/rpl/t/rpl_bug26395.test:57
CREATE TABLE tinnodb (a INT) ENGINE = INNODB;
--#
-- source: suite/rpl/t/rpl_bug26395.test:61
set @old_debug= @@debug;
--#
-- source: suite/rpl/t/rpl_bug26395.test:62
set @@debug= '+d,do_not_write_xid';
--#
-- source: suite/rpl/t/rpl_bug26395.test:85
sync_with_master 0;
--#
-- source: suite/rpl/t/rpl_bug26395.test:132
DROP TABLE tinnodb;
--#
-- source: suite/rpl/t/rpl_bug26395.test:133
set @@debug= @old_debug;
--#
-- source: suite/rpl/t/rpl_bug33931.test:12
call mtr.add_suppression("Failed during replica I/O thread initialization");
--#
-- source: suite/rpl/t/rpl_bug33931.test:13
call mtr.add_suppression("Replica SQL.*Failed during replica thread initialization.* MY-013117");
--#
-- source: suite/rpl/t/rpl_bug37426.test:11
CREATE TABLE char128_utf8 (i1 INT NOT NULL, c CHAR(128) CHARACTER SET utf8mb3 NOT NULL, i2 INT NOT NULL);
--#
-- source: suite/rpl/t/rpl_bug37426.test:12
INSERT INTO char128_utf8 VALUES ( 1, "123", 1 );
--#
-- source: suite/rpl/t/rpl_bug37426.test:14
SELECT * FROM char128_utf8;
--#
-- source: suite/rpl/t/rpl_bug37426.test:21
DROP TABLE char128_utf8;
--#
-- source: suite/rpl/t/rpl_bug41902.test:10
CALL mtr.add_suppression("Failed to locate old binlog or relay log files");
--#
-- source: suite/rpl/t/rpl_bug41902.test:11
CALL mtr.add_suppression('MYSQL_BIN_LOG::purge_logs was called with file ..master-bin.000001 not listed in the index.');
--#
-- source: suite/rpl/t/rpl_bug41902.test:37
CHANGE REPLICATION SOURCE to SOURCE_HOST='dummy';
--#
-- source: suite/rpl/t/rpl_bug41902.test:77
CHANGE REPLICATION SOURCE TO SOURCE_HOST = '127.0.0.1';
--#
-- source: suite/rpl/t/rpl_caching_sha2_password_digest_rounds.test:8
SELECT @@global.caching_sha2_password_digest_rounds;
--#
-- source: suite/rpl/t/rpl_caching_sha2_password_digest_rounds.test:9
CREATE USER wl_14281_7000@localhost IDENTIFIED WITH caching_sha2_password BY 'WL_14281_PASSWORD';
--#
-- source: suite/rpl/t/rpl_caching_sha2_password_digest_rounds.test:10
SELECT SUBSTRING(authentication_string, 4,3) AS length FROM mysql.user WHERE user='wl_14281_7000';
--#
-- source: suite/rpl/t/rpl_caching_sha2_password_digest_rounds.test:12
SELECT user FROM information_schema.USER_ATTRIBUTES;
--#
-- source: suite/rpl/t/rpl_caching_sha2_password_digest_rounds.test:29
DROP USER wl_14281_7000@localhost;
--#
-- source: suite/rpl/t/rpl_caching_sha2_password_multi_format_support.test:6
SELECT @@global.caching_sha2_password_storage_format INTO @saved_storage_format;
--#
-- source: suite/rpl/t/rpl_caching_sha2_password_multi_format_support.test:7
SELECT @@global.caching_sha2_password_enforce_storage_format INTO @saved_enforce_storage_format;
--#
-- source: suite/rpl/t/rpl_caching_sha2_password_multi_format_support.test:18
CREATE USER arthur IDENTIFIED WITH caching_sha2_password BY 'abcd';
--#
-- source: suite/rpl/t/rpl_caching_sha2_password_multi_format_support.test:19
CREATE USER marvin IDENTIFIED WITH caching_sha2_password BY 'efgh';
--#
-- source: suite/rpl/t/rpl_caching_sha2_password_multi_format_support.test:24
CREATE USER zaphod IDENTIFIED WITH caching_sha2_password BY 'ijkl';
--#
-- source: suite/rpl/t/rpl_caching_sha2_password_multi_format_support.test:25
CREATE USER ford IDENTIFIED WITH caching_sha2_password BY 'mnop';
--#
-- source: suite/rpl/t/rpl_caching_sha2_password_multi_format_support.test:29
SELECT user, SUBSTRING(authentication_string, 1, 7) as format FROM mysql.user WHERE user IN ('arthur', 'marvin', 'zaphod', 'ford') ORDER BY user ASC;
--#
-- source: suite/rpl/t/rpl_caching_sha2_password_multi_format_support.test:52
DROP USER arthur, marvin, zaphod, ford;
--#
-- source: suite/rpl/t/rpl_cast.test:20
CREATE TABLE wl529 (id INT PRIMARY KEY NOT NULL AUTO_INCREMENT, bt BLOB,
                    vt VARCHAR(25), tt TEXT, ft FLOAT, it INT, itu INT
                    UNSIGNED, jt JSON, dt DOUBLE, dc DECIMAL(16,8),
                    dat DATE, yt YEAR);
--#
-- source: suite/rpl/t/rpl_cast.test:25
INSERT INTO wl529(bt, vt, tt, ft, it, itu, jt, dt, dc, dat, yt) VALUES
('string', '837498713.8472812', '8240921.0982421', 09385.82471, 1234, 12984, "3980921", 98453.8324732, 4824.89247, '2011-04-03', '2012'),
('varchar', '-494804.48724', '48744.84783', 1234.1223, -1234, 938432, "9218421", 384734.84732, 589239.948091, '2010-11-11', '2010'),
('text', '7848094.874821', '48973847.8743', 3875328.9824721, 3473, 3984013, "1", -8478.89247, -402984.8742, '1980-01-01', '1980'),
('blob', '908249214.8742', '7634109.9843040', -9824821.274921, -98347, 3814031, "8742.43", -384731.837438, -4824.89247, '1970-01-01', '1970'),
('json', '4827410.7404', '-87484.874897447', -4873284.98438, 5398432, 8549, "8392", -892472.8748931, 49852.53985, '2020-02-20', '2020');
--#
-- source: suite/rpl/t/rpl_cast.test:32
CREATE TABLE wl529_insert (f1 FLOAT, f2 VARCHAR(15), f3 TEXT, f4 BLOB, f5 FLOAT,
                           f6 FLOAT, f7 DOUBLE, f8 DOUBLE, f9 DECIMAL(65,30),
                           f10 DECIMAL, f11 DECIMAL(16, 10));
--#
-- source: suite/rpl/t/rpl_cast.test:36
INSERT INTO wl529_insert SELECT CAST(bt AS FLOAT), CAST(vt AS FLOAT), CAST(tt AS FLOAT), CAST(ft AS FLOAT), CAST(it AS FLOAT), CAST(itu AS FLOAT), CAST(jt AS FLOAT), CAST(dt AS FLOAT), CAST(dc AS FLOAT), CAST(dat AS FLOAT), CAST(yt AS FLOAT) FROM wl529;
--#
-- source: suite/rpl/t/rpl_cast.test:37
INSERT INTO wl529_insert SELECT CAST(bt AS DOUBLE), CAST(vt AS DOUBLE), CAST(tt AS DOUBLE), CAST(ft AS DOUBLE), CAST(it AS DOUBLE), CAST(itu AS DOUBLE), CAST(jt AS DOUBLE), CAST(dt AS DOUBLE), CAST(dc AS DOUBLE), CAST(dat AS DOUBLE), CAST(yt AS DOUBLE) FROM wl529;
--#
-- source: suite/rpl/t/rpl_cast.test:38
INSERT INTO wl529_insert SELECT CAST(bt AS REAL), CAST(vt AS REAL), CAST(tt AS REAL), CAST(ft AS REAL), CAST(it AS REAL), CAST(itu AS REAL), CAST(jt AS REAL), CAST(dt AS REAL), CAST(dc AS REAL), CAST(dat AS REAL), CAST(yt AS REAL) FROM wl529;
--#
-- source: suite/rpl/t/rpl_cast.test:45
SELECT * FROM wl529;
--#
-- source: suite/rpl/t/rpl_cast.test:46
SELECT * FROM wl529_insert;
--#
-- source: suite/rpl/t/rpl_cast.test:56
UPDATE wl529 SET dt = CAST(vt AS DOUBLE) WHERE id = 2;
--#
-- source: suite/rpl/t/rpl_cast.test:57
UPDATE wl529 SET dt = CAST(vt AS REAL) WHERE id = 3;
--#
-- source: suite/rpl/t/rpl_cast.test:65
SELECT * FROM wl529 WHERE id < 4;
--#
-- source: suite/rpl/t/rpl_cast.test:74
DELETE FROM wl529 WHERE CAST(vt AS DOUBLE) = dt;
--#
-- source: suite/rpl/t/rpl_cast.test:92
DROP TABLE wl529, wl529_insert;
--#
-- source: suite/rpl/t/rpl_change_master_compress.test:36
CHANGE REPLICATION SOURCE TO
SOURCE_COMPRESSION_ALGORITHMS='aaaaaaaaaabbbbbbbbbbccccccccccddddddddddeeeeeee
eeeffffffffffgggggggggghhhhhhhhhhhiiiiiiiiiijjjjjjjjjjkkkkkkkkkk';
--#
-- source: suite/rpl/t/rpl_change_master_dbug.test:20
CHANGE REPLICATION SOURCE TO SOURCE_RETRY_COUNT=3, SOURCE_HOST='300.1.1.1', SOURCE_CONNECT_RETRY=1;
--#
-- source: suite/rpl/t/rpl_change_master_open_temp_tables.test:29
CREATE TEMPORARY TABLE t1(a int);
--#
-- source: suite/rpl/t/rpl_change_master_open_temp_tables.test:43
STOP REPLICA SQL_THREAD;
--#
-- source: suite/rpl/t/rpl_change_master_open_temp_tables.test:50
STOP REPLICA IO_THREAD;
--#
-- source: suite/rpl/t/rpl_change_master_open_temp_tables.test:57
CHANGE REPLICATION SOURCE TO SOURCE_HEARTBEAT_PERIOD= 10;
--#
-- source: suite/rpl/t/rpl_change_master_to_master_delay.test:31
CHANGE REPLICATION SOURCE TO SOURCE_DELAY=1;
--#
-- source: suite/rpl/t/rpl_change_master_to_master_delay.test:44
CHANGE REPLICATION SOURCE TO SOURCE_DELAY=0;
--#
-- source: suite/rpl/t/rpl_change_master_to_priv_checks_user_errors.test:72
CALL mtr.add_suppression(".PRIVILEGE_CHECKS_USER for replication channel.");
--#
-- source: suite/rpl/t/rpl_change_master_to_priv_checks_user_errors.test:100
CALL mtr.add_suppression("Access denied for user.*to database.*");
--#
-- source: suite/rpl/t/rpl_change_master_to_priv_checks_user_errors.test:129
GRANT CREATE ON *.* TO 'u1'@'localhost';
--#
-- source: suite/rpl/t/rpl_change_master_to_priv_checks_user_errors.test:171
SET sql_log_bin= 1;
--#
-- source: suite/rpl/t/rpl_change_master_to_priv_checks_user_errors.test:185
GRANT REPLICATION_APPLIER on *.* TO 'u1'@'localhost';
--#
-- source: suite/rpl/t/rpl_change_master_to_priv_checks_user_errors.test:191
CALL mtr.add_suppression(".*Access denied. you need .at least one of. the GRANT OPTION privilege.*");
--#
-- source: suite/rpl/t/rpl_change_master_to_priv_checks_user_errors.test:224
GRANT DROP ON *.* TO 'u1'@'localhost';
--#
-- source: suite/rpl/t/rpl_change_master_to_priv_checks_user_errors.test:234
CHANGE REPLICATION SOURCE TO PRIVILEGE_CHECKS_USER=NULL, REQUIRE_ROW_FORMAT=0 FOR CHANNEL '';
--#
-- source: suite/rpl/t/rpl_change_master_to_require_table_primary_key_check.test:51
CHANGE REPLICATION SOURCE TO SOURCE_HOST='fake-host';
--#
-- source: suite/rpl/t/rpl_change_master_to_require_table_primary_key_check.test:53
CHANGE REPLICATION SOURCE TO REQUIRE_TABLE_PRIMARY_KEY_CHECK = STREAM;
--#
-- source: suite/rpl/t/rpl_change_master_to_require_table_primary_key_check.test:67
CHANGE REPLICATION SOURCE TO REQUIRE_TABLE_PRIMARY_KEY_CHECK = OFF;
--#
-- source: suite/rpl/t/rpl_change_master_to_require_table_primary_key_check.test:74
CHANGE REPLICATION SOURCE TO REQUIRE_TABLE_PRIMARY_KEY_CHECK = GENERATE;
--#
-- source: suite/rpl/t/rpl_change_master_without_stopping_slave.test:47
CREATE USER replssl@localhost REQUIRE SSL;
--#
-- source: suite/rpl/t/rpl_change_master_without_stopping_slave.test:48
GRANT REPLICATION SLAVE ON *.* TO replssl@localhost;
--#
-- source: suite/rpl/t/rpl_change_master_without_stopping_slave.test:99
CHANGE REPLICATION SOURCE TO SOURCE_AUTO_POSITION= 1;
--#
-- source: suite/rpl/t/rpl_change_master_without_stopping_slave.test:140
CHANGE REPLICATION SOURCE TO ASSIGN_GTIDS_TO_ANONYMOUS_TRANSACTIONS = LOCAL;
--#
-- source: suite/rpl/t/rpl_change_master_without_stopping_slave.test:152
CHANGE REPLICATION SOURCE TO SOURCE_DELAY= 10;
--#
-- source: suite/rpl/t/rpl_change_master_without_stopping_slave.test:164
CHANGE REPLICATION SOURCE TO SOURCE_RETRY_COUNT= 1, SOURCE_DELAY=10;
--#
-- source: suite/rpl/t/rpl_change_master_without_stopping_slave.test:190
CHANGE REPLICATION SOURCE TO SOURCE_HOST= 'localhost';
--#
-- source: suite/rpl/t/rpl_change_master_without_stopping_slave.test:192
CHANGE REPLICATION SOURCE TO SOURCE_USER= 'replssl';
--#
-- source: suite/rpl/t/rpl_change_master_without_stopping_slave.test:194
CHANGE REPLICATION SOURCE TO  SOURCE_PASSWORD= '';
--#
-- source: suite/rpl/t/rpl_change_master_without_stopping_slave.test:202
CHANGE REPLICATION SOURCE TO SOURCE_CONNECT_RETRY= 20;
--#
-- source: suite/rpl/t/rpl_change_master_without_stopping_slave.test:204
CHANGE REPLICATION SOURCE TO SOURCE_RETRY_COUNT= 1;
--#
-- source: suite/rpl/t/rpl_change_master_without_stopping_slave.test:216
CHANGE REPLICATION SOURCE TO SOURCE_HEARTBEAT_PERIOD= 20;
--#
-- source: suite/rpl/t/rpl_change_master_without_stopping_slave.test:218
CHANGE REPLICATION SOURCE TO SOURCE_SSL= 1;
--#
-- source: suite/rpl/t/rpl_change_master_without_stopping_slave.test:230
CHANGE REPLICATION SOURCE TO SOURCE_SSL_VERIFY_SERVER_CERT= 1;
--#
-- source: suite/rpl/t/rpl_change_master_without_stopping_slave.test:235
CHANGE REPLICATION SOURCE TO SOURCE_DELAY=10, SOURCE_HOST= 'localhost';
--#
-- source: suite/rpl/t/rpl_change_master_without_stopping_slave.test:237
CHANGE REPLICATION SOURCE TO SOURCE_DELAY=10, SOURCE_USER= 'replssl';
--#
-- source: suite/rpl/t/rpl_change_master_without_stopping_slave.test:239
CHANGE REPLICATION SOURCE TO SOURCE_DELAY=10, SOURCE_PASSWORD= '';
--#
-- source: suite/rpl/t/rpl_change_master_without_stopping_slave.test:247
CHANGE REPLICATION SOURCE TO SOURCE_DELAY=10, SOURCE_CONNECT_RETRY= 20;
--#
-- source: suite/rpl/t/rpl_change_master_without_stopping_slave.test:249
CHANGE REPLICATION SOURCE TO SOURCE_DELAY=10, SOURCE_RETRY_COUNT= 1;
--#
-- source: suite/rpl/t/rpl_change_master_without_stopping_slave.test:261
CHANGE REPLICATION SOURCE TO SOURCE_DELAY= 10, SOURCE_HEARTBEAT_PERIOD= 20;
--#
-- source: suite/rpl/t/rpl_change_master_without_stopping_slave.test:263
CHANGE REPLICATION SOURCE TO SOURCE_DELAY=10, SOURCE_SSL=1;
--#
-- source: suite/rpl/t/rpl_change_master_without_stopping_slave.test:275
CHANGE REPLICATION SOURCE TO SOURCE_DELAY= 10, SOURCE_SSL_VERIFY_SERVER_CERT= 1;
--#
-- source: suite/rpl/t/rpl_change_master_without_stopping_slave.test:285
SOURCE_HOST= '127.0.0.1',
  SOURCE_USER= 'root',
  SOURCE_DELAY= 0,
  IGNORE_SERVER_IDS= (),
  SOURCE_SSL_CA= '',
  SOURCE_SSL_CERT= '',
  SOURCE_SSL_KEY= '',
  SOURCE_SSL_VERIFY_SERVER_CERT= 0;
--#
-- source: suite/rpl/t/rpl_change_master_without_stopping_slave.test:300
DROP USER replssl@localhost;
--#
-- source: suite/rpl/t/rpl_charset_sjis.test:9
create table t1 (a varchar(255) character set sjis);
--#
-- source: suite/rpl/t/rpl_charset_sjis.test:10
create procedure p1 (in a varchar(255) character set sjis) insert into t1 values (a);
--#
-- source: suite/rpl/t/rpl_charset_sjis.test:16
select "--- on master ---";
--#
-- source: suite/rpl/t/rpl_charset_sjis.test:17
select hex(a) from t1 ;
--#
-- source: suite/rpl/t/rpl_charset_sjis.test:20
select "--- on slave ---";
--#
-- source: suite/rpl/t/rpl_check_constraints.test:7
CALL mtr.add_suppression("Check constraint 't1_chk_2' is violated.");
--#
-- source: suite/rpl/t/rpl_check_constraints.test:8
CALL mtr.add_suppression("The replica coordinator and worker threads are stopped, possibly leaving data in inconsistent state");
--#
-- source: suite/rpl/t/rpl_check_constraints.test:10
CREATE TABLE t1 (f1 int primary key, CHECK(f1 < 100));
--#
-- source: suite/rpl/t/rpl_check_constraints.test:12
INSERT INTO t1 (f1) VALUES(20);
--#
-- source: suite/rpl/t/rpl_check_constraints.test:20
update t1 set f1 = 80;
--#
-- source: suite/rpl/t/rpl_check_constraints.test:29
insert into t1 values(90);
--#
-- source: suite/rpl/t/rpl_check_net_interrupted_error.test:30
call mtr.add_suppression("Replica I/O .*: Source command COM_REGISTER_REPLICA failed: .*");
--#
-- source: suite/rpl/t/rpl_check_sql_mode_differences.test:33
CREATE TABLE t1 (
  first DOUBLE,
  gen_col TIME(1) GENERATED ALWAYS AS (`first`) VIRTUAL,
  KEY (gen_col)
) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_check_sql_mode_differences.test:62
SET sql_mode='TIME_TRUNCATE_FRACTIONAL';
--#
-- source: suite/rpl/t/rpl_check_sql_mode_differences.test:68
INSERT INTO t1 (first) VALUES(1.55);
--#
-- source: suite/rpl/t/rpl_check_sql_mode_differences.test:74
DELETE FROM t1 WHERE gen_col="00:00:01.5";
--#
-- source: suite/rpl/t/rpl_checksum_cache.test:8
call mtr.add_suppression(".* since BINLOG_FORMAT = STATEMENT. Statement is unsafe because it uses a system function that may return a different value on the replica. Statement: insert into t2 set data=repeat.*'a', @act_size.*");
--#
-- source: suite/rpl/t/rpl_checksum_cache.test:9
call mtr.add_suppression(".* since BINLOG_FORMAT = STATEMENT. Statement is unsafe because it uses a system function that may return a different value on the replica. Statement: insert into t1 values.* NAME_CONST.*'n',.*, @data .*");
--#
-- source: suite/rpl/t/rpl_checksum_cache.test:10
call mtr.add_suppression("Replica SQL.*Request to stop replica SQL Thread received while applying a group that has non-transactional changes; waiting for completion of the group");
--#
-- source: suite/rpl/t/rpl_checksum_cache.test:14
set @save_binlog_cache_size = @@global.binlog_cache_size;
--#
-- source: suite/rpl/t/rpl_checksum_cache.test:49
show status like "binlog_cache_use";
--#
-- source: suite/rpl/t/rpl_checksum_cache.test:50
show status like "binlog_cache_disk_use";
--#
-- source: suite/rpl/t/rpl_checksum_undef.test:26
call mtr.add_suppression('The replica I/O thread was stopped because a fatal error is encountered');
--#
-- source: suite/rpl/t/rpl_chg_rpl_filter.test:14
CHANGE REPLICATION FILTER REPLICATE_DO_DB=(db1,db2,`db32`, `db,3`);
--#
-- source: suite/rpl/t/rpl_chg_rpl_filter.test:20
CHANGE REPLICATION FILTER REPLICATE_IGNORE_DB=(db3);
--#
-- source: suite/rpl/t/rpl_chg_rpl_filter.test:57
CREATE USER 'user7057' IDENTIFIED BY 'pass7057';
--#
-- source: suite/rpl/t/rpl_chg_rpl_filter.test:60
DROP USER 'user7057';
--#
-- source: suite/rpl/t/rpl_cloned_slave_relay_log_info.test:79
GRANT CREATE,INSERT,DROP ON *.* TO 'u1'@'localhost';
--#
-- source: suite/rpl/t/rpl_cloned_slave_relay_log_info.test:85
CHANGE REPLICATION SOURCE TO REQUIRE_ROW_FORMAT = 1 FOR CHANNEL 'channel_3';
--#
-- source: suite/rpl/t/rpl_cloned_slave_relay_log_info.test:264
call mtr.add_suppression("Recovery from source pos [0-9]+ and file [a-zA-Z-]+\.[0-9]+ for channel 'channel_1'*");
--#
-- source: suite/rpl/t/rpl_cloned_slave_relay_log_info.test:265
call mtr.add_suppression("Recovery from source pos [0-9]+ and file [a-zA-Z-]+\.[0-9]+ for channel 'channel_3'*");
--#
-- source: suite/rpl/t/rpl_cloned_slave_relay_log_info.test:266
call mtr.add_suppression("Applier metadata information for channel 'channel_1' was found after a clone operation. Relay log recovery*");
--#
-- source: suite/rpl/t/rpl_cloned_slave_relay_log_info.test:267
call mtr.add_suppression("Applier metadata information for channel 'channel_3' was found after a clone operation. Relay log recovery*");
--#
-- source: suite/rpl/t/rpl_cloned_slave_relay_log_info.test:268
call mtr.add_suppression("Relay log recovery on channel with GTID_ONLY=1*");
--#
-- source: suite/rpl/t/rpl_colSize.test:25
SET @saved_replica_type_conversions = @@replica_type_conversions;
--#
-- source: suite/rpl/t/rpl_colSize.test:32
a float     (47),
  b double    (143,9),
  c decimal   (65,30),
  d numeric   (4,0),
  e bit       (32),
  f char      (21),
  g varchar   (1300),
  h binary    (33),
  j varbinary (200),
  k enum      ('5','6','7', '8','9','0'),
  l set       ('1','2','3','4','5','6','7','8','9','0','11','12','13','14','15','16','17','18','19','21','22','23','24','25','26','27','28','29'),
  m TINYBLOB,
  n BLOB,
  o MEDIUMBLOB,
  p LONGBLOB,
  q TINYTEXT,
  r TEXT,
  s MEDIUMTEXT,
  t LONGTEXT
);
--#
-- source: suite/rpl/t/rpl_colSize.test:56
a float     (44),
  b double    (10,3),
  c decimal   (10,2),
  d numeric   (3,0),
  e bit       (16),
  f char      (10),
  g varchar   (100),
  h binary    (20),
  j varbinary (20),
  k enum      ('5','6','7'),
  l set       ('1','2','3','4','5','6','7','8','9','0'),
  m TINYBLOB,
  n BLOB,
  o MEDIUMBLOB,
  p LONGBLOB,
  q TINYTEXT,
  r TEXT,
  s MEDIUMTEXT,
  t LONGTEXT
);
--#
-- source: suite/rpl/t/rpl_colSize.test:137
CREATE TABLE t1 (
  a VARCHAR(50),
  b VARCHAR(100),
  c VARCHAR(300),
  d CHAR(5)
);
--#
-- source: suite/rpl/t/rpl_colSize.test:148
ALTER TABLE t1 CHANGE COLUMN a a VARCHAR(100);
--#
-- source: suite/rpl/t/rpl_colSize.test:149
ALTER TABLE t1 CHANGE COLUMN b b VARCHAR(400);
--#
-- source: suite/rpl/t/rpl_colSize.test:150
ALTER TABLE t1 CHANGE COLUMN c c VARCHAR(500);
--#
-- source: suite/rpl/t/rpl_colSize.test:151
ALTER TABLE t1 CHANGE COLUMN d d CHAR(100);
--#
-- source: suite/rpl/t/rpl_colSize.test:156
INSERT INTO t1 VALUES ("This is a test of col a.", 
                       "This is another test of col b.",
                       "This is a test of the large col c.",
                       "Col d");
--#
-- source: suite/rpl/t/rpl_colSize.test:187
CREATE TABLE t1 (
  a BIT(7),
  b BIT(8),
  c BIT(21),
  d BIT(11),
  e BIT(11)
);
--#
-- source: suite/rpl/t/rpl_colSize.test:199
CREATE TABLE t1 (
  a BIT(16),
  b BIT(22),
  c BIT(54),
  d BIT(25),
  e BIT(13)
);
--#
-- source: suite/rpl/t/rpl_colSize.test:210
INSERT INTO t1 VALUES (
  b'1010101',
  b'10101011',
  b'101010110101010101111',
  b'10101010101',
  b'10101011111'
  );
--#
-- source: suite/rpl/t/rpl_colSize.test:218
SELECT BIN(a), BIN(b), BIN(c), BIN(d), BIN(e) FROM t1;
--#
-- source: suite/rpl/t/rpl_colSize.test:255
CREATE TABLE t2(i INTEGER);
--#
-- source: suite/rpl/t/rpl_colSize.test:260
CREATE TRIGGER t1_tr BEFORE INSERT ON t1 FOR EACH ROW
BEGIN
INSERT INTO t2 VALUES(1);
END;
--#
-- source: suite/rpl/t/rpl_compress_1g.test:73
CREATE TABLE t1 (x LONGBLOB);
--#
-- source: suite/rpl/t/rpl_compress_bound.test:32
SET @@session.binlog_transaction_compression = 1;
--#
-- source: suite/rpl/t/rpl_compress_bound.test:33
CREATE TABLE t (info TEXT, data BLOB);
--#
-- source: suite/rpl/t/rpl_compress_bound.test:38
INSERT INTO t VALUES('compressible', REPEAT('a', 1024));
--#
-- source: suite/rpl/t/rpl_compress_bound.test:39
INSERT INTO t VALUES('non-compressible', RANDOM_BYTES(1024));
--#
-- source: suite/rpl/t/rpl_conditional_comments.test:40
PREPARE stmt FROM 'INSERT INTO /*!99999 blabla*/ t1 VALUES(60) /*!99999 ,(61)*/';
--#
-- source: suite/rpl/t/rpl_conditional_comments.test:52
SET @value=62;
--#
-- source: suite/rpl/t/rpl_conditional_comments.test:53
PREPARE stmt FROM 'INSERT INTO /*!99999 blabla */ t1 VALUES(?) /*!99999 ,(63)*/';
--#
-- source: suite/rpl/t/rpl_conditional_comments.test:54
EXECUTE stmt USING @value;
--#
-- source: suite/rpl/t/rpl_conditional_comments.test:73
SELECT c1 FROM /*!99999 t1 WHEREN;


--echo #
--echo # Bug#53373 Comments are not properly removed from the
--echo #           pre-processed query buffer.
--echo #
CREATE/*!*/EVENT e1 ON SCHEDULE EVERY 10 DAY DO/*!*/SELECT 'abc';
--#
-- source: suite/rpl/t/rpl_connection.test:15
CHANGE REPLICATION SOURCE TO SOURCE_USER= '', SOURCE_PASSWORD= '';
--#
-- source: suite/rpl/t/rpl_connection.test:22
CHANGE REPLICATION SOURCE TO SOURCE_USER= 'root', SOURCE_PASSWORD= '';
--#
-- source: suite/rpl/t/rpl_connection_compression.test:42
CREATE TABLE algorithms (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name TEXT NOT NULL);
--#
-- source: suite/rpl/t/rpl_connection_compression.test:45
INSERT INTO algorithms(name) VALUES
  ('default'),
  ('zlib'),
  ('zstd'),
  ('uncompressed'),
  ('zlib,zstd'),
  ('zlib,uncompressed'),
  ('zstd,uncompressed'),
  ('zlib,zstd,uncompressed');
--#
-- source: suite/rpl/t/rpl_connection_compression.test:72
CREATE TABLE levels (
  id INT AUTO_INCREMENT PRIMARY KEY COMMENT 'order in which to set option',
  level TEXT NOT NULL COMMENT 'compression level',
  position INT NOT NULL COMMENT 'expected ordinal position of achieved compression'
);
--#
-- source: suite/rpl/t/rpl_connection_compression.test:80
INSERT INTO levels(level, position) VALUES

  
  ('default', 3),
  
  
  ('22', 5);
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:38
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C1';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:39
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C1';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:44
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C2';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:45
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C2';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:50
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C3';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:51
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C3';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:57
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C4';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:58
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C4';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:64
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C5';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:65
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C5';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:71
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C6';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:72
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C6';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:79
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C7';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:80
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C7';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:87
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C8';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:88
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C8';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:95
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C9';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:96
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C9';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:103
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C10';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:104
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C10';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:111
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C11';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:112
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C11';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:118
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C12';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:119
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C12';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:125
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C13';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:126
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C13';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:132
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C14';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:133
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C14';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:139
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C15';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:140
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C15';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:146
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C16';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:147
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C16';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:152
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C17';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:153
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C17';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:174
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C21';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:175
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C21';
--#
-- source: suite/rpl/t/rpl_connection_error_message.test:100
CHANGE REPLICATION SOURCE TO SOURCE_CONNECT_RETRY = 1, SOURCE_RETRY_COUNT = 1;
--#
-- source: suite/rpl/t/rpl_connection_error_message.test:106
CHANGE REPLICATION SOURCE TO SOURCE_USER = 'foo';
--#
-- source: suite/rpl/t/rpl_connection_error_message.test:115
CHANGE REPLICATION SOURCE TO SOURCE_PORT = 1;
--#
-- source: suite/rpl/t/rpl_connection_error_message.test:124
CHANGE REPLICATION SOURCE TO SOURCE_HOST = '999.999.999.999';
--#
-- source: suite/rpl/t/rpl_corruption.test:23
call mtr.add_suppression('Found invalid event in binary log');
--#
-- source: suite/rpl/t/rpl_corruption.test:24
call mtr.add_suppression("Replica I/O for channel '': Relay log write failure: could not queue event from source");
--#
-- source: suite/rpl/t/rpl_corruption.test:25
call mtr.add_suppression('event read from binlog did not pass crc check');
--#
-- source: suite/rpl/t/rpl_corruption.test:28
call mtr.add_suppression("Replica SQL for channel '': Error initializing relay log position: I/O error reading event at position .*, Error_code: MY-013117");
--#
-- source: suite/rpl/t/rpl_corruption.test:30
SET @old_source_verify_checksum = @@source_verify_checksum;
--#
-- source: suite/rpl/t/rpl_corruption.test:41
CREATE TABLE t1 (a INT NOT NULL PRIMARY KEY, b VARCHAR(10), c VARCHAR(100));
--#
-- source: suite/rpl/t/rpl_corruption.test:86
START REPLICA IO_THREAD;
--#
-- source: suite/rpl/t/rpl_crash_on_pfs_worker_table_against_replica_stop.test:40
SET @@SESSION.debug_sync = "rpl_pfs_replication_applier_status_by_worker_after_data_lock SIGNAL signal.rpl_pfs_query_running WAIT_FOR signal.rpl_stop_reset_issued";
--#
-- source: suite/rpl/t/rpl_crash_on_pfs_worker_table_against_replica_stop.test:47
SET DEBUG_SYNC = "now WAIT_FOR signal.rpl_pfs_query_running";
--#
-- source: suite/rpl/t/rpl_crash_on_pfs_worker_table_against_replica_stop.test:73
SET DEBUG_SYNC = "now SIGNAL signal.rpl_stop_reset_issued";
--#
-- source: suite/rpl/t/rpl_crash_safe_master.test:177
INSERT INTO t1 (a) VALUES (REPEAT('a',6144));
--#
-- source: suite/rpl/t/rpl_crash_safe_master_myisam.test:45
CREATE TABLE t2(a LONGBLOB) ENGINE=MYISAM;
--#
-- source: suite/rpl/t/rpl_crash_safe_master_myisam.test:52
INSERT INTO t2 (a) VALUES (REPEAT('a',16384));
--#
-- source: suite/rpl/t/rpl_create_database.test:15
DROP DATABASE IF EXISTS mysqltest_prometheus;
--#
-- source: suite/rpl/t/rpl_create_database.test:16
DROP DATABASE IF EXISTS mysqltest_sisyfos;
--#
-- source: suite/rpl/t/rpl_create_database.test:17
DROP DATABASE IF EXISTS mysqltest_bob;
--#
-- source: suite/rpl/t/rpl_create_database.test:24
CREATE DATABASE mysqltest_prometheus;
--#
-- source: suite/rpl/t/rpl_create_database.test:25
CREATE DATABASE mysqltest_sisyfos;
--#
-- source: suite/rpl/t/rpl_create_database.test:26
CREATE DATABASE mysqltest_bob;
--#
-- source: suite/rpl/t/rpl_create_database.test:28
USE mysqltest_sisyfos;
--#
-- source: suite/rpl/t/rpl_create_database.test:30
CREATE TABLE t1 (b int);
--#
-- source: suite/rpl/t/rpl_create_database.test:33
USE mysqltest_bob;
--#
-- source: suite/rpl/t/rpl_create_database.test:40
ALTER DATABASE mysqltest_sisyfos CHARACTER SET latin1;
--#
-- source: suite/rpl/t/rpl_create_database.test:44
ALTER DATABASE mysqltest_bob CHARACTER SET latin1;
--#
-- source: suite/rpl/t/rpl_create_database.test:46
SHOW DATABASES LIKE 'mysql%';
--#
-- source: suite/rpl/t/rpl_create_database.test:52
USE mysqltest_prometheus;
--#
-- source: suite/rpl/t/rpl_create_drop_temp_table.test:37
CREATE TEMPORARY TABLE temp (i INT);
--#
-- source: suite/rpl/t/rpl_delete_no_where.test:17
SET @old_slave_concurrent_insert= @@global.concurrent_insert;
--#
-- source: suite/rpl/t/rpl_deprecations.test:32
.* is deprecated and will be removed in a future release.*
;
--#
-- source: suite/rpl/t/rpl_deprecations.test:38
The syntax '--master-retry-count' is deprecated and will be removed in a future release.*
;
--#
-- source: suite/rpl/t/rpl_deprecations.test:44
The syntax 'log_slave_updates' is deprecated and will be removed in a future release. Please use log_replica_updates instead.
;
--#
-- source: suite/rpl/t/rpl_deprecations.test:73
'--sync-relay-log-info' is deprecated and will be removed in a future release.
    ;
--#
-- source: suite/rpl/t/rpl_deprecations.test:82
'@@binlog_format' is deprecated and will be removed in a future release.
    '@@sync_relay_log_info' is deprecated and will be removed in a future release.
    ;
--#
-- source: suite/rpl/t/rpl_deprecations.test:93
'binlog_format' is deprecated and will be removed in a future release.
;
--#
-- source: suite/rpl/t/rpl_different_index_master_slave.test:28
SET @@session.sql_log_bin = 0;
--#
-- source: suite/rpl/t/rpl_different_index_master_slave.test:29
CREATE TABLE t1 (a INT, b INT, PRIMARY KEY(b));
--#
-- source: suite/rpl/t/rpl_different_index_master_slave.test:30
SET @@session.sql_log_bin = 1;
--#
-- source: suite/rpl/t/rpl_different_index_master_slave.test:32
CREATE TABLE t1 (a INT, b INT NOT NULL, UNIQUE KEY(b), PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_different_index_master_slave.test:52
DELETE FROM t1 WHERE b != 0 ORDER BY b DESC;
--#
-- source: suite/rpl/t/rpl_do_db_filter_counter.test:33
CHANGE REPLICATION FILTER REPLICATE_DO_DB = (db1);
--#
-- source: suite/rpl/t/rpl_do_db_filter_counter.test:47
ALTER DATABASE db1 CHARACTER SET latin1;
--#
-- source: suite/rpl/t/rpl_do_db_per_channel_filter.test:31
call mtr.add_suppression("There are per-channel replication filter.s. configured for channel '' which does not exist. The filter.s. have been discarded.");
--#
-- source: suite/rpl/t/rpl_do_db_per_channel_filter.test:32
call mtr.add_suppression("There are per-channel replication filter.s. configured for channel 'channel_3_2' which does not exist. The filter.s. have been discarded.");
--#
-- source: suite/rpl/t/rpl_do_db_per_channel_filter.test:66
INSERT INTO t1 values(23);
--#
-- source: suite/rpl/t/rpl_do_db_per_channel_filter.test:71
INSERT INTO t2 values(23);
--#
-- source: suite/rpl/t/rpl_do_db_per_channel_filter.test:110
CREATE DATABASE db4;
--#
-- source: suite/rpl/t/rpl_do_db_per_channel_filter.test:111
use db4;
--#
-- source: suite/rpl/t/rpl_do_db_per_channel_filter.test:158
DROP DATABASE db4;
--#
-- source: suite/rpl/t/rpl_drop_db.test:15
CREATE TABLE test1.t1 (n INT);
--#
-- source: suite/rpl/t/rpl_drop_db.test:16
INSERT INTO test1.t1 VALUES(1);
--#
-- source: suite/rpl/t/rpl_drop_db.test:20
CREATE TABLE test1.t2 (n INT);
--#
-- source: suite/rpl/t/rpl_drop_db.test:21
CREATE TABLE test1.t3 (n INT);
--#
-- source: suite/rpl/t/rpl_drop_db.test:47
CREATE TABLE test1.t5(n INT) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_drop_db.test:65
INSERT INTO t1 VALUES (1234);
--#
-- source: suite/rpl/t/rpl_drop_db_fail.test:19
CREATE TABLE a(id INT);
--#
-- source: suite/rpl/t/rpl_drop_db_fail.test:20
CREATE VIEW v AS SELECT * FROM a;
--#
-- source: suite/rpl/t/rpl_drop_db_fail.test:21
CREATE TABLE table_father(id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(20)) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_drop_db_fail.test:26
CREATE TABLE table_child(id INT PRIMARY KEY, info VARCHAR(20), father_id INT) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_drop_db_fail.test:27
ALTER TABLE table_child ADD CONSTRAINT aaa FOREIGN KEY (father_id) REFERENCES db1.table_father(id);
--#
-- source: suite/rpl/t/rpl_drop_scheduled_event.test:24
SET @saved_event_scheduler= @@GLOBAL.event_scheduler;
--#
-- source: suite/rpl/t/rpl_drop_scheduled_event.test:28
CREATE EVENT e1
  ON SCHEDULE EVERY 1 SECOND
  STARTS NOW() ENDS NOW() + INTERVAL 2 SECOND
  ON COMPLETION NOT PRESERVE
  DO SELECT 1;
--#
-- source: suite/rpl/t/rpl_drop_scheduled_event.test:51
CREATE EVENT e1
  ON SCHEDULE EVERY 1 SECOND
  STARTS NOW() ENDS NOW() + INTERVAL 3 SECOND
  ON COMPLETION NOT PRESERVE
  DO SELECT 1;
--#
-- source: suite/rpl/t/rpl_drop_temp_tbl_with_rewrite_db.test:33
CREATE DATABASE new_test;
--#
-- source: suite/rpl/t/rpl_drop_temp_tbl_with_rewrite_db.test:38
CREATE TEMPORARY TABLE t1(id int);
--#
-- source: suite/rpl/t/rpl_drop_temp_tbl_with_rewrite_db.test:46
SHOW STATUS LIKE 'Replica_open_temp_tables';
--#
-- source: suite/rpl/t/rpl_drop_temp_tbl_with_rewrite_db.test:81
DROP DATABASE new_test;
--#
-- source: suite/rpl/t/rpl_drop_view.test:9
drop view if exists v1, v2, v3, not_exist_view;
--#
-- source: suite/rpl/t/rpl_drop_view.test:13
create table t3 (c int);
--#
-- source: suite/rpl/t/rpl_drop_view.test:16
create view v3 as select * from t3;
--#
-- source: suite/rpl/t/rpl_drop_view.test:18
drop view not_exist_view;
--#
-- source: suite/rpl/t/rpl_drop_view.test:20
drop view v1, not_exist_view;
--#
-- source: suite/rpl/t/rpl_dual_pos_advance.test:31
create table t2 (n int);
--#
-- source: suite/rpl/t/rpl_dual_pos_advance.test:38
create table t3 (n int) engine=innodb;
--#
-- source: suite/rpl/t/rpl_dual_pos_advance.test:44
insert into t3 values(@a);
--#
-- source: suite/rpl/t/rpl_dual_pos_advance.test:50
insert into t3 values(2);
--#
-- source: suite/rpl/t/rpl_dual_pos_advance.test:53
insert into t3 values(4);
--#
-- source: suite/rpl/t/rpl_dual_pos_advance.test:88
create table t4 (n int);
--#
-- source: suite/rpl/t/rpl_dual_pos_advance.test:89
create table t5 (n int);
--#
-- source: suite/rpl/t/rpl_dual_pos_advance.test:90
create table t6 (n int);
--#
-- source: suite/rpl/t/rpl_dual_pos_advance.test:103
drop table t1, t2, t3, t4, t5, t6;
--#
-- source: suite/rpl/t/rpl_dump_thread_heartbeat_stress.test:41
CHANGE REPLICATION SOURCE TO SOURCE_HEARTBEAT_PERIOD=0.001;
--#
-- source: suite/rpl/t/rpl_dump_thread_heartbeat_stress.test:45
CREATE TABLE test.t(a INT);
--#
-- source: suite/rpl/t/rpl_empty_master_host.test:32
CHANGE REPLICATION SOURCE TO SOURCE_HOST="";
--#
-- source: suite/rpl/t/rpl_empty_master_host.test:39
CHANGE REPLICATION SOURCE TO SOURCE_HOST="foo";
--#
-- source: suite/rpl/t/rpl_empty_master_host.test:46
CHANGE REPLICATION SOURCE TO SOURCE_HOST="127.0.0.1";
--#
-- source: suite/rpl/t/rpl_err_ignoredtable.test:13
CALL mtr.add_suppression(
            CONCAT("Unsafe statement written to the binary log ",
                   "using statement format since BINLOG_FORMAT = STATEMENT."));
--#
-- source: suite/rpl/t/rpl_err_ignoredtable.test:22
create table t1 (a int primary key) engine = myisam;
--#
-- source: suite/rpl/t/rpl_err_ignoredtable.test:23
create table t4 (a int primary key);
--#
-- source: suite/rpl/t/rpl_err_ignoredtable.test:35
insert into t4 values (1),(2);
--#
-- source: suite/rpl/t/rpl_err_ignoredtable.test:41
SELECT * FROM test.t4 ORDER BY a;
--#
-- source: suite/rpl/t/rpl_err_ignoredtable.test:56
create table t2 (a int primary key) engine = myisam;
--#
-- source: suite/rpl/t/rpl_err_ignoredtable.test:81
insert into t4 values (3),(4);
--#
-- source: suite/rpl/t/rpl_error_on_multiple_row_update.test:30
SET @old_binlog_row_value_options= @@session.BINLOG_ROW_VALUE_OPTIONS;
--#
-- source: suite/rpl/t/rpl_error_on_multiple_row_update.test:31
SET @@session.binlog_row_value_options = 'PARTIAL_JSON';
--#
-- source: suite/rpl/t/rpl_error_on_multiple_row_update.test:35
CREATE TABLE t1 (a INT UNIQUE KEY, b JSON);
--#
-- source: suite/rpl/t/rpl_error_on_multiple_row_update.test:36
INSERT INTO t1 VALUES (1, '{ "long string": "long string", "x": 2}');
--#
-- source: suite/rpl/t/rpl_error_on_multiple_row_update.test:40
CREATE FUNCTION f () RETURNS INT BEGIN
  UPDATE t1 SET a = 3, b = JSON_SET(b, '$.x', 3);
  UPDATE t1 SET a = 2;
  UPDATE t1 SET a = 4;
  RETURN 1;
END;
--#
-- source: suite/rpl/t/rpl_error_on_multiple_row_update.test:49
INSERT INTO t2 VALUES (f());
--#
-- source: suite/rpl/t/rpl_error_on_multiple_row_update.test:61
SHOW STATUS LIKE 'Slave_rows_last_search_algorithm_used';
--#
-- source: suite/rpl/t/rpl_error_on_multiple_row_update.test:65
SET @@SESSION.BINLOG_ROW_VALUE_OPTIONS= @old_binlog_row_value_options;
--#
-- source: suite/rpl/t/rpl_event_status_on_replica_terminology.test:42
CREATE EVENT test.slave_event ON SCHEDULE EVERY 3 SECOND DISABLE ON SLAVE DO SELECT 1;
--#
-- source: suite/rpl/t/rpl_event_status_on_replica_terminology.test:47
SHOW CREATE EVENT test.slave_event;
--#
-- source: suite/rpl/t/rpl_event_status_on_replica_terminology.test:61
SET @save_terminology_use_previous = @@session.terminology_use_previous;
--#
-- source: suite/rpl/t/rpl_event_status_on_replica_terminology.test:63
SET @@session.terminology_use_previous = BEFORE_8_0_26;
--#
-- source: suite/rpl/t/rpl_event_status_on_replica_terminology.test:72
SET @@session.terminology_use_previous = BEFORE_8_2_0;
--#
-- source: suite/rpl/t/rpl_event_status_on_replica_terminology.test:79
SHOW CREATE EVENT test.replica_event;
--#
-- source: suite/rpl/t/rpl_event_status_on_replica_terminology.test:94
SET @@session.terminology_use_previous = @save_terminology_use_previous;
--#
-- source: suite/rpl/t/rpl_event_status_on_replica_terminology.test:96
DROP EVENT test.slave_event;
--#
-- source: suite/rpl/t/rpl_event_status_on_replica_terminology.test:97
DROP EVENT test.replica_event;
--#
-- source: suite/rpl/t/rpl_eventlog_psi_memory.test:61
UPDATE t1 SET c1 = 10;
--#
-- source: suite/rpl/t/rpl_events.test:11
SET @old_event_scheduler = @@global.event_scheduler;
--#
-- source: suite/rpl/t/rpl_events.test:20
CREATE TABLE t28953 (a INT);
--#
-- source: suite/rpl/t/rpl_events.test:23
CREATE EVENT event1 ON SCHEDULE EVERY 1 YEAR
DO BEGIN
	select * from t28953;
END;|
DELIMITER ;|

ALTER EVENT event1 RENAME TO event2;

--source include/rpl/sync_to_replica.inc

connection master;

DROP EVENT event2;







CREATE TABLE test.t1(details CHAR(30));

CREATE EVENT /*!50000 event44331_1 */
  ON SCHEDULE AT CURRENT_TIMESTAMP
  ON COMPLETION PRESERVE DISABLE
  DO INSERT INTO test.t1 VALUES('event event44331_1 fired - no definer');

CREATE DEFINER=CURRENT_USER /*!50000 EVENT event44331_2 */
  ON SCHEDULE AT CURRENT_TIMESTAMP
  ON COMPLETION PRESERVE DISABLE
  DO INSERT INTO test.t1 VALUES('event event44331_2 fired - DEFINER=CURRENT_USER');
            
CREATE DEFINER=CURRENT_USER() EVENT event44331_3
  ON SCHEDULE AT CURRENT_TIMESTAMP
  ON COMPLETION PRESERVE DISABLE
  DO INSERT INTO test.t1 VALUES('event event44331_3 fired - DEFINER=CURRENT_USER() function');

DELIMITER;
--#
-- source: suite/rpl/t/rpl_events.test:61
CREATE /*!50000 DEFINER='user44331' */ EVENT event44331_4
  ON SCHEDULE AT CURRENT_TIMESTAMP
  ON COMPLETION PRESERVE DISABLE
  DO INSERT INTO test.t1 VALUES('event event44331_4 fired - DEFINER=user1');


  SELECT 'ABC';
  SELECT '123'|
DELIMITER ;|

--echo 
select EVENT_SCHEMA, EVENT_NAME, DEFINER from information_schema.events
  where EVENT_NAME='event44331_1';
select EVENT_SCHEMA, EVENT_NAME, DEFINER from information_schema.events
  where EVENT_NAME='event44331_2';
select EVENT_SCHEMA, EVENT_NAME, DEFINER from information_schema.events
  where EVENT_NAME='event44331_3';
select EVENT_SCHEMA, EVENT_NAME, DEFINER from information_schema.events
  where EVENT_NAME='event44331_4';

--source include/rpl/sync_to_replica.inc
connection slave;
--echo 
select EVENT_SCHEMA, EVENT_NAME, DEFINER from information_schema.events
  where EVENT_NAME='event44331_1';
select EVENT_SCHEMA, EVENT_NAME, DEFINER from information_schema.events
  where EVENT_NAME='event44331_2';
select EVENT_SCHEMA, EVENT_NAME, DEFINER from information_schema.events
  where EVENT_NAME='event44331_3';
select EVENT_SCHEMA, EVENT_NAME, DEFINER from information_schema.events
  where EVENT_NAME='event44331_4';

connection master;
SET @@global.event_scheduler= @old_event_scheduler;
DROP TABLE t28953;
DROP TABLE t1;
DROP EVENT event44331_1;
DROP EVENT event44331_2;
DROP EVENT event44331_3;
DROP EVENT event44331_4;
--source include/rpl/sync_to_replica.inc


connection master;
DELIMITER \\;
CREATE EVENT event1 ON SCHEDULE EVERY 100 SECOND STARTS '2000-01-01 00:00:00'
ON COMPLETION PRESERVE ENABLE DO
BEGIN
   SET @dummy = 100;
END\\


CREATE PROCEDURE proc1()
BEGIN
  DECLARE dummy INT UNSIGNED;
  SET dummy = 100;
  ALTER EVENT EVENT1 ON SCHEDULE EVERY dummy SECOND
  STARTS '2000-01-01 00:00:00' ENABLE;
END \\

DELIMITER ;\\

CALL proc1();
--source include/rpl/sync_to_replica.inc


connection master;
DROP EVENT event1;
DROP PROCEDURE proc1;






connection master;
call mtr.add_suppression("Unsafe statement written to the binary log");
--disable_warnings
set @secs=100;
DELIMITER;
--#
-- source: suite/rpl/t/rpl_events.test:141
CREATE EVENT EVENT_WITH_SYSDATE_AND_VARIABLES
ON SCHEDULE EVERY @secs MINUTE STARTS sysdate()
ON COMPLETION PRESERVE
DO BEGIN
DECLARE EXIT HANDLER FOR SQLEXCEPTION
SELECT CONCAT('SAMPLE MSG');
END |

ALTER EVENT EVENT_WITH_SYSDATE_AND_VARIABLES
ON SCHEDULE
EVERY @secs HOUR
STARTS sysdate() |

DROP EVENT EVENT_WITH_SYSDATE_AND_VARIABLES |
--enable_warnings
DELIMITER ;|
--source include/rpl/deinit.inc
--#
-- source: suite/rpl/t/rpl_explicit_defaults_timestamp_generated_not_null.test:42
SET @@SESSION.explicit_defaults_for_timestamp = OFF;
--#
-- source: suite/rpl/t/rpl_explicit_defaults_timestamp_generated_not_null.test:43
CREATE TABLE `t` (
 `id_col` int NOT NULL AUTO_INCREMENT,
 `datetime_col` datetime(6) DEFAULT NULL,
 `timestamp_col2` timestamp(6) GENERATED ALWAYS AS (`datetime_col`) STORED NOT NULL, PRIMARY KEY (`id_col`)
);
--#
-- source: suite/rpl/t/rpl_explicit_defaults_timestamp_generated_not_null.test:49
insert ignore into t(datetime_col) values(NULL);
--#
-- source: suite/rpl/t/rpl_explicit_undo_tablespaces.test:8
call mtr.add_suppression("Cannot drop undo tablespace \\'undo_003\\' because it is active. Please do: ALTER UNDO TABLESPACE undo_003 SET INACTIVE");
--#
-- source: suite/rpl/t/rpl_explicit_undo_tablespaces.test:9
call mtr.add_suppression("Cannot create tablespace undo_003 because the directory is not a valid location. The UNDO DATAFILE location must be in a known directory");
--#
-- source: suite/rpl/t/rpl_explicit_undo_tablespaces.test:10
call mtr.add_suppression("\\[InnoDB\\] Log writer is waiting for checkpointer to to catch up lag: 9433600 bytes.*");
--#
-- source: suite/rpl/t/rpl_explicit_undo_tablespaces.test:20
SELECT name,space_type,state
       FROM INFORMATION_SCHEMA.INNODB_TABLESPACES
       WHERE space_type = 'Undo' ORDER BY name;
--#
-- source: suite/rpl/t/rpl_explicit_undo_tablespaces.test:94
CREATE TABLE tab2(c1 int , c2 varchar(10)) Engine=InnoDB;
--#
-- source: suite/rpl/t/rpl_explicit_undo_tablespaces.test:97
CREATE INDEX ix2 ON tab2(c2) ;
--#
-- source: suite/rpl/t/rpl_explicit_undo_tablespaces.test:159
DROP table tab2;
--#
-- source: suite/rpl/t/rpl_extra_row_data.test:28
create table raw_data(txt varchar(1000));
--#
-- source: suite/rpl/t/rpl_extra_row_data.test:36
select replace(txt, '\r', '') from raw_data where txt like '%### Extra row ndb info: data_format:%' order by txt;
--#
-- source: suite/rpl/t/rpl_extra_row_data.test:38
drop table raw_data;
--#
-- source: suite/rpl/t/rpl_extra_row_data.test:41
INSERT INTO t1 SELECT a+10 FROM t1;
--#
-- source: suite/rpl/t/rpl_extra_row_data.test:42
INSERT INTO t1 SELECT a+20 FROM t1;
--#
-- source: suite/rpl/t/rpl_extra_row_data.test:43
INSERT INTO t1 SELECT a+40 FROM t1;
--#
-- source: suite/rpl/t/rpl_extra_row_data.test:45
UPDATE t1 SET a = a+1;
--#
-- source: suite/rpl/t/rpl_extra_row_data.test:54
DELETE FROM t1 WHERE a > 390;
--#
-- source: suite/rpl/t/rpl_filter_database.test:34
CREATE DATABASE dbx DEFAULT CHARACTER SET=latin1;
--#
-- source: suite/rpl/t/rpl_filter_database.test:58
ALTER DATABASE dbx DEFAULT CHARACTER SET=latin5;
--#
-- source: suite/rpl/t/rpl_filter_database.test:81
DROP DATABASE dbx;
--#
-- source: suite/rpl/t/rpl_filter_rewrite_db_dynamic.test:29
SELECT * from db1.t1;
--#
-- source: suite/rpl/t/rpl_filter_warnings.test:34
CREATE TABLE t2 (c1 INT) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_filter_warnings.test:38
INSERT INTO test.t2 VALUES (100);
--#
-- source: suite/rpl/t/rpl_filter_warnings.test:39
INSERT INTO test.t2 VALUES (200);
--#
-- source: suite/rpl/t/rpl_filter_warnings.test:40
INSERT INTO test.t2 VALUES (300);
--#
-- source: suite/rpl/t/rpl_filter_wild_tables_dynamic.test:26
CREATE TABLE a1 (a INT);
--#
-- source: suite/rpl/t/rpl_filter_wild_tables_dynamic.test:29
CREATE TABLE b1 (a INT);
--#
-- source: suite/rpl/t/rpl_filter_wild_tables_dynamic.test:32
CREATE TABLE c1 (a INT);
--#
-- source: suite/rpl/t/rpl_filter_wild_tables_dynamic.test:34
INSERT INTO a1 VALUES (1);
--#
-- source: suite/rpl/t/rpl_filter_wild_tables_dynamic.test:35
INSERT INTO b1 VALUES (2);
--#
-- source: suite/rpl/t/rpl_filter_wild_tables_dynamic.test:36
INSERT INTO c1 VALUES (3);
--#
-- source: suite/rpl/t/rpl_filter_wild_tables_dynamic.test:41
SHOW TABLES LIKE '%1';
--#
-- source: suite/rpl/t/rpl_filter_wild_tables_dynamic.test:72
DROP TABLE IF EXISTS a1,b1,c1;
--#
-- source: suite/rpl/t/rpl_filter_with_default_channel.test:104
CREATE DATABASE db11;
--#
-- source: suite/rpl/t/rpl_filter_with_default_channel.test:139
CHANGE REPLICATION FILTER REPLICATE_DO_DB=(db1,db2,`db32`,`db,3`),
REPLICATE_DO_DB = (`:test`,my_db3,my_db4),
REPLICATE_IGNORE_DB = (my_initfiledb3) FOR CHANNEL '';
--#
-- source: suite/rpl/t/rpl_filter_with_default_channel.test:177
DROP DATABASE db11;
--#
-- source: suite/rpl/t/rpl_filters_check_counter.test:38
CHANGE REPLICATION FILTER REPLICATE_IGNORE_DB=         (nodb);
--#
-- source: suite/rpl/t/rpl_filters_check_counter.test:39
CHANGE REPLICATION FILTER REPLICATE_DO_DB=             (test, db1, db2);
--#
-- source: suite/rpl/t/rpl_filters_check_counter.test:47
SELECT FILTER_NAME, FILTER_RULE, CONFIGURED_BY FROM performance_schema.replication_applier_global_filters ORDER BY FILTER_NAME;
--#
-- source: suite/rpl/t/rpl_filters_check_counter.test:49
SELECT FILTER_NAME, FILTER_RULE, CONFIGURED_BY, COUNTER FROM performance_schema.replication_applier_filters ORDER BY FILTER_NAME;
--#
-- source: suite/rpl/t/rpl_filters_check_counter.test:56
CREATE TABLE test.t1 (a INT);
--#
-- source: suite/rpl/t/rpl_filters_check_counter.test:58
CREATE TABLE test.itable (a INT);
--#
-- source: suite/rpl/t/rpl_filters_check_counter.test:59
CREATE TABLE test.itable2 (a INT);
--#
-- source: suite/rpl/t/rpl_filters_check_counter.test:68
UPDATE test.t1 SET a=2 WHERE a=1;
--#
-- source: suite/rpl/t/rpl_filters_check_counter.test:71
UPDATE db1.t1 SET a=2 WHERE a=1;
--#
-- source: suite/rpl/t/rpl_filters_check_counter.test:73
INSERT INTO nodb.t1 VALUES (1);
--#
-- source: suite/rpl/t/rpl_filters_check_counter.test:75
INSERT INTO test.itable VALUES (1);
--#
-- source: suite/rpl/t/rpl_filters_check_counter.test:76
INSERT INTO test.itable2 SELECT * FROM nodb.t1;
--#
-- source: suite/rpl/t/rpl_filters_check_counter.test:92
DROP TABLE IF EXISTS test.t1, test.t2, test.itable, test.itable2;
--#
-- source: suite/rpl/t/rpl_filters_gcov.test:36
call mtr.add_suppression("Replica: failed in copying the global filters to its own per-channel filters on configuration for channel 'ch1'");
--#
-- source: suite/rpl/t/rpl_filters_gcov.test:37
call mtr.add_suppression("Failed to add a replication filter into filter map for channel 'ch1'");
--#
-- source: suite/rpl/t/rpl_filters_gcov.test:38
call mtr.add_suppression("Replica: failed in creating filter for channel 'ch1'");
--#
-- source: suite/rpl/t/rpl_filters_gcov.test:39
call mtr.add_suppression(".*Failed to allocate memory for connection metadata repositories..*");
--#
-- source: suite/rpl/t/rpl_filters_gcov.test:40
call mtr.add_suppression(".*Failed to allocate memory for the applier metadata structure.*");
--#
-- source: suite/rpl/t/rpl_filters_gcov.test:41
call mtr.add_suppression(".*Error creating applier metadata.*");
--#
-- source: suite/rpl/t/rpl_filters_gcov.test:43
STOP REPLICA SQL_THREAD FOR CHANNEL '';
--#
-- source: suite/rpl/t/rpl_filters_gcov.test:44
SET @saved_debug= @@GLOBAL.debug;
--#
-- source: suite/rpl/t/rpl_filters_gcov.test:52
CHANGE REPLICATION SOURCE TO SOURCE_HOST="localhost", SOURCE_PORT=11 FOR CHANNEL "ch1";
--#
-- source: suite/rpl/t/rpl_filters_gcov.test:123
CHANGE REPLICATION FILTER REPLICATE_DO_DB=(db1) FOR CHANNEL '' ;
--#
-- source: suite/rpl/t/rpl_filters_gcov.test:125
START REPLICA SQL_THREAD FOR CHANNEL '';
--#
-- source: suite/rpl/t/rpl_filters_reset_slave_cmds.test:54
SELECT FILTER_NAME, FILTER_RULE, CONFIGURED_BY, COUNTER FROM performance_schema.replication_applier_filters WHERE CHANNEL_NAME='ch1' ORDER BY FILTER_NAME;
--#
-- source: suite/rpl/t/rpl_filters_reset_slave_cmds.test:94
SELECT FILTER_NAME, FILTER_RULE, CONFIGURED_BY, COUNTER FROM performance_schema.replication_applier_filters WHERE CHANNEL_NAME='' ORDER BY FILTER_NAME;
--#
-- source: suite/rpl/t/rpl_filters_reset_slave_cmds.test:129
SELECT CHANNEL_NAME, FILTER_NAME, FILTER_RULE, CONFIGURED_BY, COUNTER FROM performance_schema.replication_applier_filters ORDER BY FILTER_NAME;
--#
-- source: suite/rpl/t/rpl_fips.test:16
CALL mtr.add_suppression("Replica SQL for channel '': Request to stop replica SQL Thread received while *");
--#
-- source: suite/rpl/t/rpl_fips.test:62
CHANGE REPLICATION SOURCE TO SOURCE_USER = 'root', SOURCE_PASSWORD = '', SOURCE_SSL=0;
--#
-- source: suite/rpl/t/rpl_flush_log_after_sync_stage.test:32
SET @save_sync_binlog = @@GLOBAL.sync_binlog;
--#
-- source: suite/rpl/t/rpl_flush_log_after_sync_stage.test:37
CREATE TABLE t1(c1 INT) ENGINE=MYISAM;
--#
-- source: suite/rpl/t/rpl_flush_log_after_sync_stage.test:38
SET DEBUG_SYNC = 'bgc_between_flush_and_sync SIGNAL parked_in_sync WAIT_FOR continue';
--#
-- source: suite/rpl/t/rpl_flush_log_after_sync_stage.test:43
SET DEBUG_SYNC = "now WAIT_FOR parked_in_sync";
--#
-- source: suite/rpl/t/rpl_flush_log_after_sync_stage.test:45
SET DEBUG_SYNC = "now SIGNAL continue";
--#
-- source: suite/rpl/t/rpl_flush_logs.test:21
flush error logs;
--#
-- source: suite/rpl/t/rpl_flush_logs.test:38
flush relay logs;
--#
-- source: suite/rpl/t/rpl_flush_logs.test:74
flush engine logs;
--#
-- source: suite/rpl/t/rpl_flush_logs.test:89
flush binary logs;
--#
-- source: suite/rpl/t/rpl_flush_logs.test:107
flush error logs, relay logs;
--#
-- source: suite/rpl/t/rpl_flushlog_loop.test:21
CREATE TABLE t1 (a INT KEY) ENGINE= MyISAM;
--#
-- source: suite/rpl/t/rpl_free_items.test:6
SET @query="INSERT INTO t2 SELECT * FROM t1 WHERE a REGEXP \"0\"";
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:20
CREATE TABLE bitwise_table(id INT PRIMARY KEY NOT NULL AUTO_INCREMENT, vbin1 VARBINARY(32), vbin2 VARBINARY(32));
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:22
INSERT INTO bitwise_table(vbin1, vbin2) VALUES
(x'59', x'6a'),
(x'5939', x'6ac3'),
(x'5939a998', x'6ac35d2a'),
(x'5939a99861154f35', x'6ac35d2a3ab34bda'),
(x'5939a99861154f3587d5440618e9b28b', x'6ac35d2a3ab34bda8ac412ea0141852c'),
(x'5939a99861154f3587d5440618e9b28b166181c5ca514ab1b8e9c970ae5e421a', x'6ac35d2a3ab34bda8ac412ea0141852c3c8e38bb19934a7092a40bb19db13a80'),
(x'5939a99861154f3587d5440618e9b28b', x'8ac412ea0141852c'),
(x'5939a99861154f35', x'6ac35d2a3ab34bda8ac412ea0141852c');
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:33
INSERT INTO bitwise_table(vbin1, vbin2)
SELECT (vbin1 & vbin2) , (vbin1 | vbin2) FROM bitwise_table WHERE id <= 6;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:36
INSERT INTO bitwise_table(vbin1, vbin2)
SELECT (vbin1 ^ vbin2) , ( ~ vbin1 ) FROM bitwise_table WHERE id <= 6;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:39
INSERT INTO bitwise_table(vbin1, vbin2)
SELECT (vbin1 >> 4 ) , ( vbin2 << 3 ) FROM bitwise_table WHERE id <= 6;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:42
INSERT INTO bitwise_table(vbin1, vbin2)
SELECT (vbin1 ^ x'6ac3'), (vbin2 & x'5939') FROM bitwise_table WHERE id = 2;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:47
INSERT INTO bitwise_table(vbin1, vbin2)
SELECT (vbin1 & vbin2) , (vbin1 | vbin2) FROM bitwise_table WHERE id = 7;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:55
SELECT HEX(vbin1), BIT_COUNT(vbin1), HEX(vbin2), BIT_COUNT(vbin2) FROM bitwise_table;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:57
SELECT (vbin1 | NULL ), (vbin2 & NULL) FROM bitwise_table;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:59
SELECT HEX(vbin1), HEX(BIT_AND(vbin1)), HEX(BIT_OR(vbin1)), HEX(BIT_XOR(vbin1)), BIT_COUNT(vbin1)  FROM bitwise_table GROUP BY id;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:61
SELECT HEX(vbin2), HEX(BIT_AND(vbin2)), HEX(BIT_OR(vbin2)), HEX(BIT_XOR(vbin2)), BIT_COUNT(vbin2)  FROM bitwise_table GROUP BY id;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:71
UPDATE bitwise_table SET vbin1 = (vbin1 | vbin2) WHERE id <= 6;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:72
UPDATE bitwise_table SET vbin2 = (vbin1 & vbin2) WHERE id <= 6;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:79
SELECT HEX(vbin1), HEX(vbin2) FROM bitwise_table WHERE id <= 6;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:87
UPDATE bitwise_table SET vbin1 = (vbin1 ^ vbin2) WHERE id <= 6;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:88
UPDATE bitwise_table SET vbin2 = (~ vbin1) WHERE id <= 6;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:105
DELETE FROM bitwise_table WHERE BIT_COUNT(vbin1) <= 8;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:112
SELECT HEX(vbin1), HEX(vbin2) FROM bitwise_table;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:123
DROP TABLE bitwise_table;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:131
SELECT * FROM bitwise_table;
--#
-- source: suite/rpl/t/rpl_func_uuid.test:24
CREATE TABLE uuid_table ( pkey INT NOT NULL PRIMARY KEY AUTO_INCREMENT, bin BINARY(16), vbn VARBINARY(16), tbl TINYBLOB, ttx TINYTEXT CHARACTER SET binary, blb BLOB );
--#
-- source: suite/rpl/t/rpl_func_uuid.test:28
INSERT INTO uuid_table VALUES( NULL, UUID_TO_BIN('12345678123456781234567812345678'),
                               UUID_TO_BIN('12345678123456781234567812345678'),
                               UUID_TO_BIN('12345678123456781234567812345678'),
                               UUID_TO_BIN('12345678123456781234567812345678'),
                               UUID_TO_BIN('12345678123456781234567812345678'));
--#
-- source: suite/rpl/t/rpl_func_uuid.test:34
INSERT INTO uuid_table VALUES( NULL, UUID_TO_BIN('12345678-1234-5678-1234-567812345678'),
                               UUID_TO_BIN('12345678-1234-5678-1234-567812345678'),
                               UUID_TO_BIN('12345678-1234-5678-1234-567812345678'),
                               UUID_TO_BIN('12345678-1234-5678-1234-567812345678'),
                               UUID_TO_BIN('12345678-1234-5678-1234-567812345678'));
--#
-- source: suite/rpl/t/rpl_func_uuid.test:40
INSERT INTO uuid_table VALUES( NULL, UUID_TO_BIN('{c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d5c7}'),
                               UUID_TO_BIN('{c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d5c7}'),
                               UUID_TO_BIN('{c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d5c7}'),
                               UUID_TO_BIN('{c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d5c7}'),
                               UUID_TO_BIN('{c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d5c7}'));
--#
-- source: suite/rpl/t/rpl_func_uuid.test:49
INSERT INTO uuid_table(bin) VALUES ( UUID_TO_BIN('{c8eb4b15cb09-48bb-bbb2-e6a0b6b4d5c7}'));
--#
-- source: suite/rpl/t/rpl_func_uuid.test:51
INSERT INTO uuid_table(bin) VALUES ( UUID_TO_BIN('{c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d5c76}'));
--#
-- source: suite/rpl/t/rpl_func_uuid.test:53
INSERT INTO uuid_table(bin) VALUES ( UUID_TO_BIN('{c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d5c}'));
--#
-- source: suite/rpl/t/rpl_func_uuid.test:55
INSERT INTO uuid_table(bin) VALUES ( UUID_TO_BIN('{c8eb4b15-cb09-48bb-bbb2e6-a0b6b4d5c7}'));
--#
-- source: suite/rpl/t/rpl_func_uuid.test:57
INSERT INTO uuid_table(bin) VALUES ( UUID_TO_BIN('{c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d}5c7'));
--#
-- source: suite/rpl/t/rpl_func_uuid.test:64
SELECT BIN_TO_UUID(bin) AS a, BIN_TO_UUID(vbn) AS b, BIN_TO_UUID(tbl) AS c, BIN_TO_UUID(ttx) AS d, BIN_TO_UUID(blb) AS e
FROM uuid_table
WHERE pkey <= 2;
--#
-- source: suite/rpl/t/rpl_func_uuid.test:68
SELECT HEX(UUID_TO_BIN(BIN_TO_UUID(bin, TRUE))) AS a, BIN_TO_UUID(vbn, TRUE) AS b, HEX(UUID_TO_BIN(BIN_TO_UUID(tbl, TRUE))) AS c, BIN_TO_UUID(ttx, IS_UUID(BIN_TO_UUID(ttx))) AS d, HEX(UUID_TO_BIN(BIN_TO_UUID(blb, FALSE))) AS e
FROM uuid_table
WHERE pkey = 3;
--#
-- source: suite/rpl/t/rpl_func_uuid.test:72
SELECT IS_UUID(BIN_TO_UUID(bin)) AS a, IS_UUID(BIN_TO_UUID(vbn)) AS b, IS_UUID(BIN_TO_UUID(tbl)) AS c, IS_UUID(BIN_TO_UUID(ttx)) AS d, IS_UUID(BIN_TO_UUID(blb)) AS e
FROM uuid_table
WHERE pkey <= 3;
--#
-- source: suite/rpl/t/rpl_func_uuid.test:85
UPDATE uuid_table SET bin = (UUID_TO_BIN('c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d5c7', IS_UUID('12345678-1234-5678-1234-567812345678')))
WHERE pkey = 1;
--#
-- source: suite/rpl/t/rpl_func_uuid.test:93
SELECT HEX(UUID_TO_BIN(BIN_TO_UUID(bin))), BIN_TO_UUID(vbn), HEX(UUID_TO_BIN(BIN_TO_UUID(tbl))), BIN_TO_UUID(ttx), HEX(UUID_TO_BIN(BIN_TO_UUID(blb)))
FROM uuid_table
WHERE pkey = 1;
--#
-- source: suite/rpl/t/rpl_func_uuid.test:105
DELETE FROM uuid_table WHERE blb = UUID_TO_BIN('{c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d5c7}');
--#
-- source: suite/rpl/t/rpl_func_uuid.test:112
SELECT * FROM uuid_table WHERE pkey = 3;
--#
-- source: suite/rpl/t/rpl_func_uuid.test:122
CREATE TABLE invalid_uuid ( pkey INT NOT NULL PRIMARY KEY AUTO_INCREMENT, col VARCHAR(50) );
--#
-- source: suite/rpl/t/rpl_func_uuid.test:124
INSERT into invalid_uuid VALUES ( NULL, '1234567812345678123456781234567' ),
                      ( NULL, '1234-5678-1234-567812345678-12345678' ),
                      ( NULL, '123456781234567812345678123456789' ),
                      ( NULL, '12345678-1234-5678-1234567812345678' ),
                      ( NULL, '{123456781234567812345678123456}78' );
--#
-- source: suite/rpl/t/rpl_func_uuid.test:137
SELECT BIN_TO_UUID(UNHEX(col)) FROM invalid_uuid;
--#
-- source: suite/rpl/t/rpl_func_uuid.test:147
CREATE TABLE uuid_gencol (col1 VARCHAR(100), gcol2 BINARY(16) AS (UUID_TO_BIN(col1)) VIRTUAL, INDEX(gcol2));
--#
-- source: suite/rpl/t/rpl_func_uuid.test:149
INSERT INTO uuid_gencol (col1) VALUES
('{12345678-1234-5678-1234-567812345678}'),
('12345679123456781234567812345678'),
('12345670-1234-5678-1234-567812345678');
--#
-- source: suite/rpl/t/rpl_func_uuid.test:159
EXPLAIN SELECT * FROM uuid_gencol WHERE gcol2=x'12345679123456781234567812345678';
