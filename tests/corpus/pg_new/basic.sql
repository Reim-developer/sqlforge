-- PostgreSQL constructs added through the dialect
-- plugin hooks: SELECT INTO and data-modifying CTEs.
-- Every statement must parse and round-trip in
-- PostgreSQL mode only; SQLite mode and unified mode
-- reject them.

SELECT id, tags INTO accounts_copy FROM accounts;
SELECT id INTO TEMP TABLE tmp_ids FROM accounts;
SELECT id INTO TEMPORARY TABLE tmp_ids2 FROM accounts;
SELECT id INTO UNLOGGED TABLE tmp_ids3 FROM accounts;
SELECT id INTO TABLE tmp_ids4 FROM accounts;
WITH moved AS (DELETE FROM accounts WHERE id = 1 RETURNING id) SELECT * FROM moved;
WITH ins AS (INSERT INTO accounts (id) VALUES (1) RETURNING id) SELECT * FROM ins;
WITH upd AS (UPDATE accounts SET tags = ARRAY['x'] WHERE id = 2 RETURNING id) SELECT * FROM upd;
WITH del AS (DELETE FROM accounts WHERE id = 3) SELECT 1;
WITH ins AS (INSERT INTO accounts (id) VALUES (4) RETURNING id), sel AS (SELECT id FROM ins) SELECT * FROM sel;
WITH moved AS (WITH src AS (SELECT 1 AS id) DELETE FROM accounts WHERE id IN (SELECT id FROM src) RETURNING id) SELECT * FROM moved;
