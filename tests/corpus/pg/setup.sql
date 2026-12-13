-- Setup schema for the PostgreSQL differential harness
-- (tools/pg_differential.py). Executed once in a scratch
-- schema; every corpus case then runs under a savepoint
-- that is rolled back. The tables mirror the names the
-- hand-written corpus uses so name resolution succeeds
-- and syntax verdicts are not masked by missing objects.
CREATE TABLE accounts (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    owner TEXT NOT NULL,
    balance NUMERIC(12, 2) NOT NULL DEFAULT 0,
    tags TEXT[] DEFAULT '{}',
    meta JSONB,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
INSERT INTO accounts (owner, balance) VALUES ('ada', 10.5), ('bob', 0);
CREATE TABLE account_ids (id BIGINT);
CREATE TABLE people (
    id INT PRIMARY KEY,
    name TEXT,
    age INT,
    email TEXT,
    a INT, b INT, c INT, x INT, y INT, z INT, n INT, s TEXT, v INT
);
CREATE TABLE t (
    a INT, b INT, c INT, id INT, x INT, y INT, z INT,
    n INT, s TEXT, v INT, name TEXT, title TEXT, body TEXT,
    owner TEXT, balance NUMERIC, meta JSONB, tags TEXT[]
);
CREATE TABLE u (a INT, b INT, c INT, id INT, x INT, y INT, z INT, n INT, s TEXT, v INT);
CREATE TABLE t1 (a INT, b INT, c INT, id INT, x INT, y INT, z INT, n INT, s TEXT, v INT);
CREATE TABLE t2 (a INT, b INT, c INT, id INT, x INT, y INT, z INT, n INT, s TEXT, v INT);
CREATE TABLE posts (id INT PRIMARY KEY, user_id INT, title TEXT, body TEXT);
CREATE FUNCTION check_owner() RETURNS trigger
    LANGUAGE plpgsql AS $$ BEGIN RETURN NEW; END; $$;
CREATE FUNCTION log_delete() RETURNS trigger
    LANGUAGE plpgsql AS $$ BEGIN RETURN OLD; END; $$;
CREATE TYPE comp_t AS (x INT, y TEXT);
CREATE TABLE arr_t (a INT[], c comp_t, k INT PRIMARY KEY, v TEXT);
PREPARE p1 AS SELECT 1 AS x, 'a' AS y;
CREATE TYPE complex;
CREATE FUNCTION complex_in(cstring) RETURNS complex LANGUAGE internal AS 'int4in' IMMUTABLE STRICT;
CREATE FUNCTION complex_out(complex) RETURNS cstring LANGUAGE internal AS 'int4out' IMMUTABLE STRICT;
CREATE TYPE base_t;
CREATE FUNCTION base_in(cstring) RETURNS base_t LANGUAGE internal AS 'int4in' IMMUTABLE STRICT;
CREATE FUNCTION base_out(base_t) RETURNS cstring LANGUAGE internal AS 'int4out' IMMUTABLE STRICT;
CREATE FUNCTION base_recv(internal) RETURNS base_t LANGUAGE internal AS 'int4recv' IMMUTABLE STRICT;
CREATE FUNCTION base_send(base_t) RETURNS bytea LANGUAGE internal AS 'int4send' IMMUTABLE STRICT;
CREATE TYPE like_t;
CREATE FUNCTION like_in(cstring) RETURNS like_t LANGUAGE internal AS 'int4in' IMMUTABLE STRICT;
CREATE FUNCTION like_out(like_t) RETURNS cstring LANGUAGE internal AS 'int4out' IMMUTABLE STRICT;
CREATE MATERIALIZED VIEW mv AS SELECT a FROM t;
