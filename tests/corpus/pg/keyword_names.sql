-- Keyword-name verdicts that PostgreSQL rejects:
-- col-name keywords as function names, reserved
-- keywords as object names, and type/function-name
-- keywords as column-identifier names. The
-- differential harness compares each verdict with
-- the oracle; the accept forms are in basic.sql.
CREATE FUNCTION between(a INT) RETURNS INT LANGUAGE sql AS 'SELECT a';
CREATE FUNCTION extract(a INT) RETURNS INT LANGUAGE sql AS 'SELECT a';
CREATE FUNCTION bigint(a INT) RETURNS INT LANGUAGE sql AS 'SELECT a';
CREATE FUNCTION select(a INT) RETURNS INT LANGUAGE sql AS 'SELECT a';
CREATE FUNCTION cast(a INT) RETURNS INT LANGUAGE sql AS 'SELECT a';
CREATE FUNCTION user(a INT) RETURNS INT LANGUAGE sql AS 'SELECT a';
CREATE FUNCTION left.f_kw(a INT) RETURNS INT LANGUAGE sql AS 'SELECT a';
CREATE TYPE left AS ENUM ('x');
CREATE DOMAIN left AS INT;
CREATE SCHEMA left;
CREATE SEQUENCE left;
CREATE EXTENSION left;
DROP FUNCTION IF EXISTS between(INT);
DROP TYPE IF EXISTS between;
DROP DOMAIN IF EXISTS between;
DROP SCHEMA IF EXISTS left;
DROP SEQUENCE IF EXISTS left;
DROP EXTENSION IF EXISTS left;
CREATE TABLE kw_left_col (left INT);
CREATE TABLE kw_cast_col (cast INT);
SELECT between(1);
SELECT left FROM accounts;
