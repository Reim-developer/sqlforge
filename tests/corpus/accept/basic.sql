-- Accept corpus: statements valid in SQLite (and mostly standard SQL).
-- Every statement must parse and round-trip.

CREATE TABLE users (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE,
    age INTEGER CHECK (age >= 0),
    created TEXT DEFAULT CURRENT_TIMESTAMP,
    score REAL DEFAULT 0.0,
    data BLOB
);
CREATE TABLE posts (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL REFERENCES users (id) ON DELETE CASCADE,
    title TEXT NOT NULL,
    body TEXT,
    CONSTRAINT posts_title_len CHECK (length(title) > 0),
    UNIQUE (user_id, title)
);
CREATE TABLE kv (k TEXT PRIMARY KEY, v TEXT) WITHOUT ROWID;
CREATE TABLE strict_t (a INT, b TEXT NOT NULL) STRICT;
CREATE TEMP TABLE tmp1 (x, y, z);
CREATE TABLE IF NOT EXISTS t2 (a INTEGER PRIMARY KEY DESC ON CONFLICT REPLACE, b);
CREATE TABLE gen (a INT, b INT GENERATED ALWAYS AS (a * 2) STORED, c INT GENERATED ALWAYS AS (a + 1) VIRTUAL);
CREATE TABLE fk2 (
    a INT,
    b INT,
    FOREIGN KEY (a, b) REFERENCES posts (id, user_id) ON UPDATE SET NULL ON DELETE SET DEFAULT,
    PRIMARY KEY (a, b)
);
CREATE TABLE quoted ("select" INT, [from] TEXT, `where` REAL);
CREATE TABLE typeless (a, b VARCHAR(10), c DECIMAL(10, 2), d DOUBLE PRECISION, e UNSIGNED BIG INT);
CREATE INDEX idx_posts_user ON posts (user_id);
CREATE UNIQUE INDEX idx_users_email ON users (email) WHERE email IS NOT NULL;
CREATE INDEX idx_expr ON posts (lower(title), length(body) DESC);
CREATE INDEX idx_collate ON users (name COLLATE NOCASE ASC);
DROP INDEX idx_expr;
DROP TABLE IF EXISTS tmp1;
ALTER TABLE users ADD COLUMN nickname TEXT DEFAULT 'anon';
ALTER TABLE users DROP COLUMN nickname;
ALTER TABLE users RENAME TO people;
ALTER TABLE people RENAME COLUMN name TO full_name;
CREATE VIEW v_users AS SELECT id, full_name FROM people WHERE age > 18;
CREATE VIEW v2 (a, b) AS SELECT 1, 2;
DROP VIEW v2;
CREATE TABLE ctas AS SELECT 1 AS one, 'x' AS ex;
CREATE TABLE ctas2 (p, q) AS SELECT 1, 2;

INSERT INTO people (id, full_name, email, age) VALUES (1, 'Ada', 'ada@example.com', 36);
INSERT INTO people VALUES (2, 'Bob', 'bob@example.com', 41, '2020-01-01', 1.5, X'00FF'), (3, 'Cid', NULL, 22, NULL, 0, NULL);
INSERT INTO people (id, full_name) VALUES (4, 'Dee') RETURNING id, full_name;
INSERT OR IGNORE INTO people (id, full_name) VALUES (1, 'Dup');
INSERT OR REPLACE INTO kv (k, v) VALUES ('a', '1');
REPLACE INTO kv (k, v) VALUES ('a', '2');
INSERT INTO kv (k, v) VALUES ('b', '3') ON CONFLICT (k) DO UPDATE SET v = excluded.v;
INSERT INTO kv (k, v) VALUES ('c', '4') ON CONFLICT (k) DO NOTHING;
INSERT INTO kv (k, v) VALUES ('d', '5') ON CONFLICT (k) WHERE v IS NOT NULL DO UPDATE SET v = excluded.v WHERE kv.v <> excluded.v;
INSERT INTO ctas SELECT 2, 'y';
INSERT INTO people DEFAULT VALUES;
UPDATE people SET age = age + 1 WHERE id = 1;
UPDATE OR ABORT people SET score = score * 2, full_name = upper(full_name) RETURNING *;
UPDATE posts SET title = 'x' FROM people WHERE posts.user_id = people.id AND people.age > 30;
DELETE FROM people WHERE id IN (SELECT user_id FROM posts);
DELETE FROM people WHERE age < 18 RETURNING id;
UPDATE people SET age = 0 ORDER BY id LIMIT 1;
DELETE FROM people ORDER BY id LIMIT 1 OFFSET 1;

SELECT 1;
SELECT 1 + 2 * 3, (1 + 2) * 3, -5, +5, ~5, NOT TRUE;
SELECT 'it''s', 'a' || 'b' || 'c', X'DEADBEEF', 1.5e-3, .5, 0x1F;
SELECT NULL, TRUE, FALSE, CURRENT_DATE, CURRENT_TIME, CURRENT_TIMESTAMP;
SELECT a FROM (SELECT 1 AS a);
SELECT * FROM people;
SELECT DISTINCT age FROM people;
SELECT ALL age FROM people;
SELECT p.*, p.id FROM people AS p;
SELECT id AS "user id", full_name name FROM people p;
SELECT count(*), count(DISTINCT age), sum(age), avg(score), min(age), max(age) FROM people;
SELECT age, count(*) AS n FROM people GROUP BY age HAVING count(*) > 1 ORDER BY n DESC, age ASC LIMIT 10;
SELECT full_name FROM people WHERE age BETWEEN 18 AND 65 AND email IS NOT NULL;
SELECT full_name FROM people WHERE email NOT NULL AND age NOTNULL AND full_name ISNULL;
SELECT * FROM people WHERE full_name LIKE 'A%' ESCAPE '\';
SELECT * FROM people WHERE full_name GLOB 'A*';
SELECT * FROM people WHERE id IN (1, 2, 3) OR id NOT IN (SELECT user_id FROM posts);
SELECT * FROM people WHERE EXISTS (SELECT 1 FROM posts WHERE posts.user_id = people.id);
SELECT CASE WHEN age < 18 THEN 'minor' WHEN age < 65 THEN 'adult' ELSE 'senior' END FROM people;
SELECT CASE age WHEN 36 THEN 'a' WHEN 41 THEN 'b' ELSE 'c' END FROM people;
SELECT CAST(age AS TEXT), CAST('42' AS INTEGER), CAST(score AS NUMERIC(5, 2)) FROM people;
SELECT coalesce(email, 'none'), ifnull(score, 0), nullif(age, 0), abs(-3), length('abc') FROM people;
SELECT upper(full_name), lower(full_name), substr(full_name, 1, 2), replace(full_name, 'a', 'A') FROM people;
SELECT * FROM people WHERE age IS NOT NULL AND score ISNULL OR email NOTNULL;
SELECT 1 WHERE 1 IS 1 AND 2 IS NOT 3;
SELECT * FROM people p JOIN posts po ON po.user_id = p.id;
SELECT * FROM people p LEFT JOIN posts po ON po.user_id = p.id AND po.id > 10;
SELECT * FROM people p LEFT OUTER JOIN posts po USING (id);
SELECT * FROM people NATURAL JOIN posts;
SELECT * FROM people CROSS JOIN posts;
SELECT * FROM people, posts WHERE people.id = posts.user_id;
SELECT * FROM (SELECT id FROM people) AS sub (uid);
SELECT (SELECT max(age) FROM people);
SELECT * FROM people WHERE age > (SELECT avg(age) FROM people);
WITH adults AS (SELECT * FROM people WHERE age >= 18) SELECT * FROM adults;
WITH RECURSIVE cnt (x) AS (SELECT 1 UNION ALL SELECT x + 1 FROM cnt WHERE x < 10) SELECT x FROM cnt;
WITH a AS (SELECT 1 AS n), b AS (SELECT n + 1 AS m FROM a) SELECT * FROM b;
SELECT id FROM people UNION SELECT user_id FROM posts;
SELECT id FROM people UNION ALL SELECT user_id FROM posts ORDER BY 1;
SELECT id FROM people INTERSECT SELECT user_id FROM posts;
SELECT id FROM people EXCEPT SELECT user_id FROM posts;
(SELECT 1) UNION (SELECT 2);
SELECT * FROM people ORDER BY age DESC NULLS LAST, full_name ASC NULLS FIRST;
SELECT * FROM people LIMIT 10 OFFSET 5;
SELECT * FROM people LIMIT 5, 10;
SELECT * FROM people LIMIT -1;
SELECT row_number() OVER (PARTITION BY age ORDER BY id) FROM people;
SELECT sum(score) OVER (ORDER BY id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) FROM people;
SELECT rank() OVER w, dense_rank() OVER w FROM people WINDOW w AS (PARTITION BY age ORDER BY score DESC);
SELECT lag(age) OVER (ORDER BY id), lead(age, 1, 0) OVER (ORDER BY id) FROM people;
SELECT sum(age) FILTER (WHERE age > 18) FROM people;
SELECT group_concat(full_name, ', ') FROM people;
SELECT 1 FROM people WHERE (age, id) IN ((36, 1), (41, 2));
SELECT * FROM people WHERE (age, score) > (30, 1.0);
SELECT "quoted col" FROM t;
SELECT [bracket col] FROM t;
SELECT `backtick col` FROM t;
SELECT t.* FROM people AS t WHERE t.age > 1;
SELECT * FROM people INDEXED BY idx_users_email;
SELECT * FROM people NOT INDEXED;
SELECT json_extract(data, '$.a') FROM people;
SELECT data -> 'a', data ->> 'b' FROM people;
SELECT ?;
SELECT ?1, ?2;
SELECT :name, @other;
SELECT 1 WHERE 2 BETWEEN 1 AND 3 AND 4 NOT BETWEEN 5 AND 6;
SELECT * FROM people WHERE full_name REGEXP '^A';
SELECT * FROM people WHERE full_name MATCH 'ada';
SELECT 5 & 3, 5 | 3, 5 << 1, 5 >> 1, 5 % 3, 5 / 2;
SELECT 'x' COLLATE NOCASE = 'X';
SELECT * FROM people ORDER BY full_name COLLATE NOCASE;
SELECT 1 + 2 = 3, 1 < 2 AND 3 >= 3 OR NOT FALSE;
SELECT EXISTS (SELECT 1), NOT EXISTS (SELECT 1 WHERE 0);
SELECT iif(age > 18, 'y', 'n') FROM people;
SELECT printf('%d-%s', age, full_name) FROM people;
VALUES (1, 'a'), (2, 'b');
SELECT * FROM (VALUES (1, 'a'), (2, 'b')) AS v (n, s);
SELECT * FROM generate_series(1, 10);
SELECT * FROM pragma_table_info('people');
SELECT 1 UNION SELECT 2 INTERSECT SELECT 2;
SELECT * FROM people WHERE id IN people;
SELECT * FROM people WHERE id IN (VALUES (1), (2));

BEGIN;
BEGIN IMMEDIATE;
BEGIN EXCLUSIVE TRANSACTION;
COMMIT;
END;
ROLLBACK;
SAVEPOINT s1;
RELEASE s1;
RELEASE SAVEPOINT s1;
ROLLBACK TO s1;
ROLLBACK TO SAVEPOINT s1;
EXPLAIN SELECT * FROM people;
EXPLAIN QUERY PLAN SELECT * FROM people WHERE id = 1;
EXPLAIN INSERT INTO kv VALUES ('x', 'y');
PRAGMA foreign_keys;
PRAGMA foreign_keys = ON;
PRAGMA journal_mode = WAL;
PRAGMA table_info(people);
PRAGMA main.foreign_keys;
PRAGMA cache_size = -2000;
PRAGMA encoding = 'UTF-8';
VACUUM;
VACUUM INTO 'backup.db';
ANALYZE;
ANALYZE people;
REINDEX;
REINDEX idx_users_email;
ATTACH 'other.db' AS other;
ATTACH DATABASE 'other.db' AS other2 KEY 'secret';
DETACH other;
DETACH DATABASE other2;

CREATE TRIGGER trg1 AFTER INSERT ON people BEGIN
    UPDATE kv SET v = NEW.full_name WHERE k = 'last';
END;
CREATE TRIGGER trg2 BEFORE UPDATE OF age ON people WHEN NEW.age < 0 BEGIN
    SELECT RAISE(ABORT, 'age must be non-negative');
END;
CREATE TRIGGER trg3 INSTEAD OF INSERT ON v_users BEGIN
    INSERT INTO people (full_name) VALUES (NEW.full_name);
END;
DROP TRIGGER trg1;

CREATE TRIGGER trg4 INSERT ON people BEGIN
    SELECT 1;
END;
CREATE TRIGGER trg5 UPDATE OF age ON people BEGIN
    SELECT 1;
END;

SELECT a FROM t WHERE a = 1;
SELECT * FROM people LEFT JOIN posts;
SELECT 'a' 'b';
SELECT * FROM people WHERE id IN ();
SELECT CAST(1 AS), $abc;
