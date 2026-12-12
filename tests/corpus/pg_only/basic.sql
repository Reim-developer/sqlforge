-- PostgreSQL-only constructs from the unified grammar.
-- Every statement must be rejected in explicit SQLite
-- mode and must parse and round-trip in PostgreSQL
-- mode (and in unified mode). One statement per
-- semicolon-terminated chunk.

CREATE TABLE accounts (id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY, tags TEXT[]);
CREATE TEMP TABLE scratch (a INT) ON COMMIT DROP;
CREATE TABLE part_t (a INT, b TEXT) TABLESPACE pg_default;
CREATE INDEX idx_meta ON accounts USING gin (tags);
CREATE INDEX idx_owner ON accounts (id) INCLUDE (tags);
CREATE INDEX idx_lower ON accounts (lower(id) varchar_pattern_ops);
ALTER TABLE accounts ALTER COLUMN id SET DATA TYPE NUMERIC(14, 2);
ALTER TABLE accounts ADD CONSTRAINT id_nonneg CHECK (id >= 0);
ALTER TABLE accounts DROP CONSTRAINT IF EXISTS id_nonneg CASCADE;
ALTER TABLE IF EXISTS accounts ADD COLUMN IF NOT EXISTS note TEXT;
DROP TABLE IF EXISTS scratch CASCADE;
DROP TRIGGER IF EXISTS trg ON accounts;
CREATE TRIGGER trg BEFORE INSERT ON accounts FOR EACH ROW EXECUTE FUNCTION f();
CREATE TRIGGER trg2 AFTER DELETE ON accounts FOR EACH STATEMENT EXECUTE PROCEDURE g('x');
INSERT INTO accounts (id) VALUES (1) ON CONFLICT ON CONSTRAINT accounts_pkey DO NOTHING;
DELETE FROM accounts USING (SELECT 1 AS id) AS dead WHERE accounts.id = dead.id;
SELECT E'esc\nape', $$dollar 'quoted'$$;
SELECT '2024-01-15'::date, 42::text;
SELECT DATE '2024-01-15' + 1, INTERVAL '3 days' * 2;
SELECT DISTINCT ON (id) id, tags FROM accounts ORDER BY id;
SELECT * FROM accounts WHERE tags @> ARRAY['x'];
SELECT meta -> 'k', meta #>> '{a,b}' FROM accounts;
SELECT * FROM accounts WHERE id ~ '^a' AND id ~* 'B';
SELECT * FROM accounts WHERE id ^@ 'ad';
SELECT tags[1] + 1, tags[1:2] || tags FROM accounts;
SELECT * FROM accounts FETCH FIRST 5 ROWS ONLY;
SELECT * FROM accounts LIMIT ALL;
SELECT extract(YEAR FROM now()) FROM accounts;
SELECT substring(id FROM 1 FOR 3) FROM accounts;
SELECT trim(BOTH ' ' FROM id) FROM accounts;
SELECT position('a' IN id), overlay(id PLACING 'X' FROM 2 FOR 1) FROM accounts;
SELECT percentile_cont(0.5) WITHIN GROUP (ORDER BY id) FROM accounts;
SELECT * FROM accounts WHERE id SIMILAR TO 'a%' ESCAPE '\';
SELECT id, sum(id) FROM accounts GROUP BY GROUPING SETS ((id), ());
SELECT id, sum(id) FROM accounts GROUP BY ROLLUP (id), ();
SELECT id, sum(id) FROM accounts GROUP BY CUBE (id), ();
SELECT id, sum(id) FROM accounts GROUP BY ();
SELECT * FROM generate_series(1, 5) WITH ORDINALITY AS g (n, ord);
SELECT * FROM LATERAL (SELECT * FROM accounts WHERE id = 1) AS sub;
SELECT f(a := 1, b => 2);
SELECT * FROM accounts WHERE id = ANY (ARRAY[1, 2, 3]);
SELECT * FROM accounts WHERE id <> ALL (SELECT id FROM accounts);
SELECT CAST(ARRAY[1, 2] AS INT[]) FROM accounts;
BEGIN TRANSACTION ISOLATION LEVEL SERIALIZABLE READ ONLY DEFERRABLE;
COMMIT AND CHAIN;
EXPLAIN (ANALYZE, COSTS OFF) SELECT * FROM accounts;
EXPLAIN ANALYZE SELECT * FROM accounts;
TABLE accounts;
CREATE TABLE accounts_copy (id, tags) AS SELECT id, tags FROM accounts;
SELECT * FROM accounts WHERE id IN (TABLE accounts);
SELECT * FROM (VALUES (1), (2)) AS v (n);
SELECT * FROM accounts WHERE id ILIKE 'a%';
SELECT * FROM accounts FOR UPDATE OF accounts NOWAIT;
SELECT * FROM accounts ORDER BY id USING >;
SELECT * FROM accounts TABLESAMPLE bernoulli (10) REPEATABLE (42);
SELECT created_at AT TIME ZONE 'UTC' FROM accounts;
SELECT (created_at, created_at) OVERLAPS (created_at, created_at) FROM accounts;
WITH RECURSIVE x(n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM x WHERE n < 3) SEARCH DEPTH FIRST BY n SET seq CYCLE n SET cyc USING path SELECT * FROM x;
SELECT accounts.* AS x FROM accounts;
SELECT count(accounts.*) FROM accounts;
