-- SQLite TCL test corpus: statements extracted from
-- SQLite's public test/*.test files by
-- tools/extract_sqlite_tcl.py. One statement per
-- chunk, separated by --# lines.
--#
CREATE TABLE peoplew(
    name TEXT PRIMARY KEY,
    role TEXT NOT NULL,
    height INT NOT NULL, -- in cm
    CHECK( role IN ('student','teacher') )
  ) WITHOUT ROWID;
--#
CREATE INDEX peoplew_idx1 ON peoplew(role, height);
--#
INSERT INTO peoplew(name,role,height)
     SELECT name, role, height FROM  people;
--#
SELECT name FROM peoplew WHERE height>=180 ORDER BY +name;
--#
SELECT name FROM peoplew
   WHERE role IN (SELECT DISTINCT role FROM peoplew)
     AND height>=180 ORDER BY +name;
--#
SELECT name FROM peoplew WHERE role='teacher' AND height>=180
  UNION ALL
  SELECT name FROM peoplew WHERE role='student' AND height>=180
  ORDER BY 1;
--#
EXPLAIN QUERY PLAN
  SELECT name FROM peoplew WHERE height>=180 ORDER BY +name;
--#
CREATE TABLE t3(a, b, c, PRIMARY KEY(a, b)) WITHOUT ROWID;
--#
CREATE TABLE t1(a,b,c,d,PRIMARY KEY(a,b,c));
--#
WITH RECURSIVE
    c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<1000)
  INSERT INTO t1(a,b,c,d)
    SELECT 1, 1, x, printf('x%04d',x) FROM c;
--#
EXPLAIN QUERY PLAN SELECT d FROM t1 WHERE +a=1 AND c=32;
--#
SELECT d FROM t1 WHERE +a=1 AND c=32;
--#
EXPLAIN QUERY PLAN SELECT d FROM t1 WHERE a=1 AND c=32;
--#
SELECT d FROM t1 WHERE a=1 AND c=32;
--#
CREATE TABLE t2(a,b,c,d,PRIMARY KEY(a,b,c)) WITHOUT ROWID;
--#
WITH RECURSIVE
    c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<1000)
  INSERT INTO t2(a,b,c,d)
    SELECT 1, 1, x, printf('x%04d',x) FROM c;
--#
EXPLAIN QUERY PLAN SELECT d FROM t2 WHERE +a=1 AND c=32;
--#
SELECT d FROM t2 WHERE +a=1 AND c=32;
--#
EXPLAIN QUERY PLAN SELECT d FROM t2 WHERE a=1 AND c=32;
--#
SELECT d FROM t2 WHERE a=1 AND c=32;
--#
CREATE TABLE t2(a TEXT, b TEXT, c TEXT COLLATE test_collate, d TEXT);
--#
CREATE TABLE t1(
    aa int,
    bb int,
    cc int,
    dd int,
    ee int
  );
--#
CREATE INDEX ix on t1(aa, bb, cc,  dd DESC);
--#
INSERT INTO sqlite_stat1 VALUES('t1','ix','2695116 1347558 264 18 2');
--#
INSERT INTO sqlite_stat4 VALUES('t1','ix','2677151 196859 196859 32 1','0 15043 15043 92468 92499','0 19 286 81846 92499',X'0609010804031552977BD725BD28');
--#
INSERT INTO sqlite_stat4 VALUES('t1','ix','2677151 14687 161 1 1','0 289067 299306 299457 299457','0 199 6772 273984 299457',X'060902020403013406314D67456415B819');
--#
INSERT INTO sqlite_stat4 VALUES('t1','ix','2677151 19313 19308 22 1','0 325815 325815 343725 343746','0 261 9545 315009 343746',X'060902080403018A49B0A3AD1ED931');
--#
INSERT INTO sqlite_stat4 VALUES('t1','ix','2677151 25047 9051 15 1','0 350443 350443 356590 356604','0 266 9795 325519 356604',X'06090208040301914C2DD2E91F93CF');
--#
INSERT INTO sqlite_stat4 VALUES('t1','ix','2677151 42327 9906 7 1','0 376381 376381 380291 380297','0 268 10100 344232 380297',X'06090208040301934BF672511F7ED3');
--#
INSERT INTO sqlite_stat4 VALUES('t1','ix','2677151 24513 2237 1 1','0 455150 467779 470015 470015','0 286 10880 425401 470015',X'06090202040301A703464A28F2611EF1EE');
--#
INSERT INTO sqlite_stat4 VALUES('t1','ix','2677151 18730 18724 15 1','0 479663 479663 498271 498285','0 287 10998 450793 498285',X'06090208040301A8494AF3A41EC50C');
--#
INSERT INTO sqlite_stat4 VALUES('t1','ix','2677151 119603 47125 1 1','0 572425 572425 598915 598915','0 404 14230 546497 598915',X'06090208040302474FD1929A03194F');
--#
INSERT INTO sqlite_stat4 VALUES('t1','ix','2677151 1454 1454 1 1','0 898346 898346 898373 898373','0 952 31165 827562 898373',X'06090208040304FD53F6A2A2097F64');
--#
INSERT INTO sqlite_stat4 VALUES('t1','ix','2677151 57138 7069 1 1','0 1122389 1122389 1129457 1129457','0 1967 46801 1045943 1129457',X'06090208040309884BC4C52F1F6EB7');
--#
INSERT INTO sqlite_stat4 VALUES('t1','ix','2677151 285 11 1 1','0 1197683 1197824 1197831 1197831','0 2033 50990 1112280 1197831',X'06090202040309D80346503FE2A9038E4F');
--#
INSERT INTO sqlite_stat4 VALUES('t1','ix','2677151 25365 9773 1 1','0 1301013 1301013 1310785 1310785','0 2561 58806 1217877 1310785',X'0609020804030C5F4C8F88AB0AF2A2');
--#
INSERT INTO sqlite_stat4 VALUES('t1','ix','2677151 45180 7222 1 1','0 1326378 1326378 1333599 1333599','0 2562 59921 1240187 1333599',X'0609020804030C604CAB75490B0351');
--#
INSERT INTO sqlite_stat4 VALUES('t1','ix','2677151 8537 41 1 1','0 1496959 1497288 1497289 1497289','0 3050 68246 1394126 1497289',X'0609020204030EA0057F527459B0257C4B');
--#
INSERT INTO sqlite_stat4 VALUES('t1','ix','2677151 26139 26131 17 1','0 1507977 1507977 1520578 1520594','0 3074 69188 1416111 1520594',X'0609020804030EB95169453423D4EA');
--#
INSERT INTO sqlite_stat4 VALUES('t1','ix','2677151 102894 29678 1 1','0 1537421 1550467 1564894 1564894','0 3109 69669 1459820 1564894',X'0609020204030EE3183652A6ED3006EBCB');
--#
INSERT INTO sqlite_stat4 VALUES('t1','ix','2677151 319 3 1 1','0 1796728 1796746 1796747 1796747','0 3650 86468 1682243 1796747',X'0609020204031163033550D0C41018C28D');
--#
INSERT INTO sqlite_stat4 VALUES('t1','ix','2677151 127 127 1 1','0 2096194 2096194 2096205 2096205','0 5145 106437 1951535 2096205',X'060902080403180F53BB1AF727EE50');
--#
INSERT INTO sqlite_stat4 VALUES('t1','ix','2677151 66574 5252 1 1','0 2230524 2265961 2271212 2271212','0 5899 114976 2085829 2271212',X'0609020204031B8A05195009976D223B90');
--#
INSERT INTO sqlite_stat4 VALUES('t1','ix','2677151 19440 19440 1 1','0 2391680 2391680 2395663 2395663','0 6718 123714 2184781 2395663',X'0609020804031F7452E00A7B07431A');
--#
INSERT INTO sqlite_stat4 VALUES('t1','ix','2677151 18321 2177 1 1','0 2522928 2523231 2525407 2525407','0 7838 139084 2299958 2525407',X'06090201040324A7475231103B1AA7B8');
--#
INSERT INTO sqlite_stat4 VALUES('t1','ix','2677151 22384 1361 1 1','0 2541249 2544834 2546194 2546194','0 7839 139428 2308416 2546194',X'06090202040324A8011652323D4B1AA9EB');
--#
INSERT INTO sqlite_stat4 VALUES('t1','ix','2677151 18699 855 1 1','0 2563633 2578178 2579032 2579032','0 7840 139947 2321671 2579032',X'06090202040324A9077452323D7D1052C5');
--#
INSERT INTO sqlite_stat4 VALUES('t1','ix','17965 1579 1579 1 1','2677151 2690666 2690666 2692244 2692244','1 9870 153959 2418294 2692244',X'060102080403021B8A4FE1AB84032B35');
--#
EXPLAIN QUERY PLAN
  SELECT COUNT(*)
    FROM t1
   WHERE bb=21
     AND aa=1
     AND dd BETWEEN 1413833728 and 1413837331;
--#
DROP INDEX ix;
--#
CREATE INDEX good on t1(bb, aa, dd DESC);
--#
CREATE INDEX bad on t1(aa, bb, cc,  dd DESC);
--#
INSERT INTO sqlite_stat1 VALUES('t1','good','2695116 299 264 2');
--#
INSERT INTO sqlite_stat1 VALUES('t1','bad','2695116 1347558 264 18 2');
--#
INSERT INTO sqlite_stat4 VALUES('t1','good','197030 196859 32 1','15086 15086 92511 92536','19 25 81644 92536',X'05010904031552977BD725BD22');
--#
INSERT INTO sqlite_stat4 VALUES('t1','good','14972 14687 1 1','289878 289878 299457 299457','199 244 267460 299457',X'050209040301344F7E569402C419');
--#
INSERT INTO sqlite_stat4 VALUES('t1','good','19600 19313 22 1','327127 327127 346222 346243','261 319 306884 346243',X'0502090403018A49503BC01EC577');
--#
INSERT INTO sqlite_stat4 VALUES('t1','good','25666 25047 15 1','352087 352087 372692 372706','266 327 325601 372706',X'050209040301914C2DD2E91F93CF');
--#
INSERT INTO sqlite_stat4 VALUES('t1','good','42392 42327 26 1','378657 378657 382547 382572','268 331 333529 382572',X'05020904030193533B2FE326ED48');
--#
INSERT INTO sqlite_stat4 VALUES('t1','good','24619 24513 11 1','457872 457872 461748 461758','286 358 399322 461758',X'050209040301A752B1557825EA7C');
--#
INSERT INTO sqlite_stat4 VALUES('t1','good','18969 18730 15 1','482491 482491 501105 501119','287 360 433605 501119',X'050209040301A8494AF3A41EC50C');
--#
INSERT INTO sqlite_stat4 VALUES('t1','good','119710 119603 1 1','576500 576500 598915 598915','404 505 519877 598915',X'05020904030247539A7A7912F617');
--#
INSERT INTO sqlite_stat4 VALUES('t1','good','11955 11946 1 1','889796 889796 898373 898373','938 1123 794694 898373',X'050209040304EF4DF9C4150BBB28');
--#
INSERT INTO sqlite_stat4 VALUES('t1','good','57197 57138 24 1','1129865 1129865 1151492 1151515','1967 2273 1027048 1151515',X'05020904030988533510BC26E20A');
--#
INSERT INTO sqlite_stat4 VALUES('t1','good','3609 3543 1 1','1196265 1196265 1197831 1197831','2002 2313 1070108 1197831',X'050209040309B050E95CD718D94D');
--#
INSERT INTO sqlite_stat4 VALUES('t1','good','25391 25365 13 1','1309378 1309378 1315567 1315579','2561 2936 1178358 1315579',X'05020904030C5F53DF9E13283570');
--#
INSERT INTO sqlite_stat4 VALUES('t1','good','45232 45180 17 1','1334769 1334769 1337946 1337962','2562 2938 1198998 1337962',X'05020904030C60541CACEE28BCAC');
--#
INSERT INTO sqlite_stat4 VALUES('t1','good','5496 5493 1 1','1495882 1495882 1497289 1497289','3043 3479 1348695 1497289',X'05020904030E99515C62AD0F0B34');
--#
INSERT INTO sqlite_stat4 VALUES('t1','good','26348 26139 17 1','1517381 1517381 1529990 1530006','3074 3519 1378320 1530006',X'05020904030EB95169453423D4EA');
--#
INSERT INTO sqlite_stat4 VALUES('t1','good','102927 102894 10 1','1547088 1547088 1649950 1649959','3109 3559 1494260 1649959',X'05020904030EE34D309F671FFA47');
--#
INSERT INTO sqlite_stat4 VALUES('t1','good','3602 3576 1 1','1793873 1793873 1796747 1796747','3601 4128 1630783 1796747',X'050209040311294FE88B432219B9');
--#
INSERT INTO sqlite_stat4 VALUES('t1','good','154 154 1 1','2096059 2096059 2096205 2096205','5037 5779 1893039 2096205',X'050209040317994EFF05A016DCED');
--#
INSERT INTO sqlite_stat4 VALUES('t1','good','68153 66574 60 1','2244039 2244039 2268892 2268951','5899 6749 2027553 2268951',X'05020904031B8A532DBC5A26D2BA');
--#
INSERT INTO sqlite_stat4 VALUES('t1','good','321 321 1 1','2395618 2395618 2395663 2395663','6609 7528 2118435 2395663',X'05020904031EFA54078EEE1E2D65');
--#
INSERT INTO sqlite_stat4 VALUES('t1','good','19449 19440 22 1','2407769 2407769 2426049 2426070','6718 7651 2146904 2426070',X'05020904031F7450E6118C2336BD');
--#
INSERT INTO sqlite_stat4 VALUES('t1','good','18383 18321 56 1','2539949 2539949 2551080 2551135','7838 8897 2245459 2551135',X'050209040324A752EA2E1E2642B2');
--#
INSERT INTO sqlite_stat4 VALUES('t1','good','22479 22384 60 1','2558332 2558332 2565233 2565292','7839 8899 2251202 2565292',X'050209040324A853926538279A5F');
--#
INSERT INTO sqlite_stat4 VALUES('t1','good','18771 18699 63 1','2580811 2580811 2596914 2596976','7840 8901 2263572 2596976',X'050209040324A9526C1DE9256E72');
--#
INSERT INTO sqlite_stat4 VALUES('t1','bad','2677151 196859 196859 32 1','0 15043 15043 92468 92499','0 19 286 81846 92499',X'0609010804031552977BD725BD28');
--#
INSERT INTO sqlite_stat4 VALUES('t1','bad','2677151 14687 161 1 1','0 289067 299306 299457 299457','0 199 6772 273984 299457',X'060902020403013406314D67456415B819');
--#
INSERT INTO sqlite_stat4 VALUES('t1','bad','2677151 19313 19308 22 1','0 325815 325815 343725 343746','0 261 9545 315009 343746',X'060902080403018A49B0A3AD1ED931');
--#
INSERT INTO sqlite_stat4 VALUES('t1','bad','2677151 25047 9051 15 1','0 350443 350443 356590 356604','0 266 9795 325519 356604',X'06090208040301914C2DD2E91F93CF');
--#
INSERT INTO sqlite_stat4 VALUES('t1','bad','2677151 42327 9906 7 1','0 376381 376381 380291 380297','0 268 10100 344232 380297',X'06090208040301934BF672511F7ED3');
--#
INSERT INTO sqlite_stat4 VALUES('t1','bad','2677151 24513 2237 1 1','0 455150 467779 470015 470015','0 286 10880 425401 470015',X'06090202040301A703464A28F2611EF1EE');
--#
INSERT INTO sqlite_stat4 VALUES('t1','bad','2677151 18730 18724 15 1','0 479663 479663 498271 498285','0 287 10998 450793 498285',X'06090208040301A8494AF3A41EC50C');
--#
INSERT INTO sqlite_stat4 VALUES('t1','bad','2677151 119603 47125 1 1','0 572425 572425 598915 598915','0 404 14230 546497 598915',X'06090208040302474FD1929A03194F');
--#
INSERT INTO sqlite_stat4 VALUES('t1','bad','2677151 1454 1454 1 1','0 898346 898346 898373 898373','0 952 31165 827562 898373',X'06090208040304FD53F6A2A2097F64');
--#
INSERT INTO sqlite_stat4 VALUES('t1','bad','2677151 57138 7069 1 1','0 1122389 1122389 1129457 1129457','0 1967 46801 1045943 1129457',X'06090208040309884BC4C52F1F6EB7');
--#
INSERT INTO sqlite_stat4 VALUES('t1','bad','2677151 285 11 1 1','0 1197683 1197824 1197831 1197831','0 2033 50990 1112280 1197831',X'06090202040309D80346503FE2A9038E4F');
--#
INSERT INTO sqlite_stat4 VALUES('t1','bad','2677151 25365 9773 1 1','0 1301013 1301013 1310785 1310785','0 2561 58806 1217877 1310785',X'0609020804030C5F4C8F88AB0AF2A2');
--#
INSERT INTO sqlite_stat4 VALUES('t1','bad','2677151 45180 7222 1 1','0 1326378 1326378 1333599 1333599','0 2562 59921 1240187 1333599',X'0609020804030C604CAB75490B0351');
--#
INSERT INTO sqlite_stat4 VALUES('t1','bad','2677151 8537 41 1 1','0 1496959 1497288 1497289 1497289','0 3050 68246 1394126 1497289',X'0609020204030EA0057F527459B0257C4B');
--#
INSERT INTO sqlite_stat4 VALUES('t1','bad','2677151 26139 26131 17 1','0 1507977 1507977 1520578 1520594','0 3074 69188 1416111 1520594',X'0609020804030EB95169453423D4EA');
--#
INSERT INTO sqlite_stat4 VALUES('t1','bad','2677151 102894 29678 1 1','0 1537421 1550467 1564894 1564894','0 3109 69669 1459820 1564894',X'0609020204030EE3183652A6ED3006EBCB');
--#
INSERT INTO sqlite_stat4 VALUES('t1','bad','2677151 319 3 1 1','0 1796728 1796746 1796747 1796747','0 3650 86468 1682243 1796747',X'0609020204031163033550D0C41018C28D');
--#
INSERT INTO sqlite_stat4 VALUES('t1','bad','2677151 127 127 1 1','0 2096194 2096194 2096205 2096205','0 5145 106437 1951535 2096205',X'060902080403180F53BB1AF727EE50');
--#
INSERT INTO sqlite_stat4 VALUES('t1','bad','2677151 66574 5252 1 1','0 2230524 2265961 2271212 2271212','0 5899 114976 2085829 2271212',X'0609020204031B8A05195009976D223B90');
--#
INSERT INTO sqlite_stat4 VALUES('t1','bad','2677151 19440 19440 1 1','0 2391680 2391680 2395663 2395663','0 6718 123714 2184781 2395663',X'0609020804031F7452E00A7B07431A');
--#
INSERT INTO sqlite_stat4 VALUES('t1','bad','2677151 18321 2177 1 1','0 2522928 2523231 2525407 2525407','0 7838 139084 2299958 2525407',X'06090201040324A7475231103B1AA7B8');
--#
INSERT INTO sqlite_stat4 VALUES('t1','bad','2677151 22384 1361 1 1','0 2541249 2544834 2546194 2546194','0 7839 139428 2308416 2546194',X'06090202040324A8011652323D4B1AA9EB');
--#
INSERT INTO sqlite_stat4 VALUES('t1','bad','2677151 18699 855 1 1','0 2563633 2578178 2579032 2579032','0 7840 139947 2321671 2579032',X'06090202040324A9077452323D7D1052C5');
--#
INSERT INTO sqlite_stat4 VALUES('t1','bad','17965 1579 1579 1 1','2677151 2690666 2690666 2692244 2692244','1 9870 153959 2418294 2692244',X'060102080403021B8A4FE1AB84032B35');
--#
CREATE TABLE t3(a, b, c, d);
--#
CREATE INDEX t3_ba ON t3(b, a, c);
--#
CREATE INDEX t3_a ON t3(a);
--#
WITH d(a, b) AS (
    SELECT 1, 1 
    UNION ALL
    SELECT a+1, (a+1) % 5 FROM d WHERE a<100
  )
  INSERT INTO t3 SELECT a, b, 'c', 'd' FROM d;
--#
CREATE INDEX t2_a ON t2(a);
--#
CREATE INDEX t2_ba ON t2(b, a, c);
--#
SELECT * FROM sqlite_stat1 ORDER BY +idx;
--#
CREATE TABLE t3(i, j);
--#
INSERT INTO t3 VALUES('o', 't');
--#
INSERT INTO t3 VALUES('t', 'f');
--#
CREATE TABLE x1(x, xx, xxx);
--#
INSERT INTO x1 VALUES('z', 'zz', 'zzz');
--#
INSERT INTO t1 VALUES(11);
--#
INSERT INTO t1 VALUES(12);
--#
INSERT INTO t1 VALUES(13);
--#
DELETE FROM t1 WHERE a>6
--#
INSERT INTO t1 VALUES('c', 'd');
--#
INSERT INTO t2 VALUES('g', 'h');
--#
COMMIT ; BEGIN ; SELECT * FROM t2
--#
INSERT INTO t3 VALUES('f', 's');
--#
INSERT INTO t3 VALUES('s', 'e');
--#
INSERT INTO t3 VALUES('n', 't');
--#
INSERT INTO t3 VALUES('e', 't');
--#
INSERT INTO x1 VALUES('a', 'aa', 'aaa');
--#
BEGIN ; PRAGMA application_id
--#
INSERT INTO t1 VALUES(14);
--#
INSERT INTO t1 VALUES('x','y')
--#
INSERT INTO t2 VALUES('def');
--#
INSERT INTO t2 VALUES('ghi');
--#
INSERT INTO t1 VALUES(7, 8, 9)
--#
INSERT INTO t1 VALUES(10, 11, 12)
--#
INSERT INTO t1 VALUES('e', 'f')
--#
PRAGMA aux.journal_mode = delete;
--#
PRAGMA wal_checkpoint = RESTART
--#
INSERT INTO t2 VALUES('jkl')
--#
SELECT * FROM t2 ; END
--#
CREATE TABLE t1(y);
--#
PRAGMA wal_checkpoint = truncate
--#
SELECT * FROM t1; END
--#
WITH s(i) AS (
    SELECT 2 UNION ALL SELECT i+1 FROM s WHERE i<100
  ) 
  INSERT INTO t1 SELECT i, randomblob(400) FROM s;
--#
CREATE TABLE t1(zzz);
--#
INSERT INTO t1 VALUES('def');
--#
INSERT INTO t1 VALUES(randomblob( 500 * 9500 ));
--#
PRAGMA user_version = 211;
--#
INSERT INTO t1 VALUES(randomblob( 5000 ));
--#
INSERT INTO t1 VALUES(1, randomblob(500), randomblob(500));
--#
INSERT INTO t1 VALUES(2, randomblob(500), randomblob(500));
--#
INSERT INTO t1 VALUES(3, randomblob(500), randomblob(500));
--#
UPDATE t1 SET b=randomblob(501), c=randomblob(501) WHERE a=1;
--#
INSERT INTO t1 VALUES(4, randomblob(500), randomblob(500));
--#
INSERT INTO t1 VALUES(5, randomblob(500), randomblob(500));
--#
INSERT INTO t1 VALUES(6, randomblob(500), randomblob(500));
--#
INSERT INTO t1 VALUES(13, 14, 15);
--#
INSERT INTO t1 VALUES(16, 17, 18)
--#
INSERT INTO t1 VALUES(19, 20, 21)
--#
PRAGMA wal_checkpoint = restart
--#
PRAGMA soft_heap_limit
--#
PRAGMA soft_heap_limit=123456; PRAGMA soft_heap_limit;
--#
PRAGMA soft_heap_limit(-1); PRAGMA soft_heap_limit;
--#
PRAGMA soft_heap_limit(0); PRAGMA soft_heap_limit;
--#
SELECT a, b FROM t10 ORDER BY a;
--#
SELECT * FROM sqlite_master ORDER BY sql;
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<50)
                           -- increase to 5000 for actual test data ----^^
    INSERT INTO t1(a,b,c) SELECT x, random()%5000, random()%5000 FROM c;
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<500)
                         -- increase to 50000 for actual test data -----^^^
    INSERT INTO t2(d,e,f) SELECT
       NULLIF(0, random()%2), random()%5000, random()%5000
       FROM c;
--#
UPDATE sqlite_stat1 SET stat='50000' WHERE tbl='t2';
--#
UPDATE sqlite_stat1 SET stat='5000' WHERE tbl='t1';
--#
EXPLAIN QUERY PLAN
  SELECT a FROM t1 JOIN t2
   WHERE a IN (1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20)
     AND a=CASE WHEN d IS NOT NULL THEN e ELSE f END
   ORDER BY a;
--#
INSERT INTO t1 VALUES(1, NULL, 3);
--#
INSERT INTO t1 VALUES(NULL, 2, 3);
--#
INSERT INTO t1 VALUES(1, 2, NULL);
--#
CREATE UNIQUE INDEX i1 ON t1(b, a, c);
--#
CREATE TABLE t1(
       n int,
       v varchar(10),
       log int,
       roman varchar(10),
       flt real
    );
--#
INSERT INTO t1 VALUES(1,'one',0,'I',3.141592653);
--#
INSERT INTO t1 VALUES(2,'two',1,'II',2.15);
--#
INSERT INTO t1 VALUES(3,'three',1,'III',4221.0);
--#
INSERT INTO t1 VALUES(4,'four',2,'IV',-0.0013442);
--#
INSERT INTO t1 VALUES(5,'five',2,'V',-11);
--#
INSERT INTO t1 VALUES(6,'six',2,'VI',0.123);
--#
INSERT INTO t1 VALUES(7,'seven',2,'VII',123.0);
--#
INSERT INTO t1 VALUES(8,'eight',3,'VIII',-1.6);
--#
SELECT n FROM t1 ORDER BY n
--#
SELECT n FROM t1 ORDER BY n ASC
--#
SELECT ALL n FROM t1 ORDER BY n ASC
--#
SELECT n FROM t1 ORDER BY n DESC
--#
SELECT v FROM t1 ORDER BY v
--#
SELECT n FROM t1 ORDER BY v
--#
SELECT n FROM t1 ORDER BY v DESC
--#
SELECT flt FROM t1 ORDER BY flt
--#
SELECT flt FROM t1 ORDER BY flt DESC
--#
SELECT roman FROM t1 ORDER BY roman
--#
SELECT n FROM t1 ORDER BY log, flt
--#
SELECT n FROM t1 ORDER BY log asc, flt
--#
SELECT n FROM t1 ORDER BY log, flt ASC
--#
SELECT n FROM t1 ORDER BY log ASC, flt asc
--#
SELECT n FROM t1 ORDER BY log, flt DESC
--#
SELECT n FROM t1 ORDER BY log ASC, flt DESC
--#
SELECT n FROM t1 ORDER BY log DESC, flt
--#
SELECT n FROM t1 ORDER BY log DESC, flt DESC
--#
UPDATE t1 SET v='x' || -flt;
--#
UPDATE t1 SET v='x-2b' where v=='x-0.123';
--#
SELECT v FROM t1 ORDER BY v;
--#
SELECT v FROM t1 ORDER BY substr(v,2,999);
--#
SELECT v FROM t1 ORDER BY substr(v,2,999)+0.0;
--#
SELECT v FROM t1 ORDER BY substr(v,2,999) DESC;
--#
SELECT v FROM t1 ORDER BY substr(v,2,999)+0.0 DESC;
--#
INSERT INTO t2 VALUES('AGLIENTU',1);
--#
INSERT INTO t2 VALUES('AGLIE`',2);
--#
INSERT INTO t2 VALUES('AGNA',3);
--#
SELECT a, b FROM t2 ORDER BY a;
--#
SELECT a, b FROM t2 ORDER BY a DESC;
--#
INSERT INTO t2 VALUES('aglientu',1);
--#
INSERT INTO t2 VALUES('aglie`',2);
--#
INSERT INTO t2 VALUES('agna',3);
--#
INSERT INTO t1 VALUES(9,'x2.7',3,'IX',4.0e5);
--#
INSERT INTO t1 VALUES(10,'x5.0e10',3,'X',-4.0e5);
--#
INSERT INTO t1 VALUES(11,'x-4.0e9',3,'XI',4.1e4);
--#
INSERT INTO t1 VALUES(12,'x01234567890123456789',3,'XII',-4.2e3);
--#
SELECT n FROM t1 ORDER BY n;
--#
SELECT n||'' FROM t1 ORDER BY 1;
--#
SELECT n+0 FROM t1 ORDER BY 1;
--#
SELECT n||'' FROM t1 ORDER BY 1 DESC;
--#
SELECT n+0 FROM t1 ORDER BY 1 DESC;
--#
SELECT v FROM t1 ORDER BY 1;
--#
SELECT v FROM t1 ORDER BY 1 DESC;
--#
SELECT substr(v,2,99) FROM t1 ORDER BY 1;
--#
create table t3(a,b);
--#
insert into t3 values(5,NULL);
--#
insert into t3 values(6,NULL);
--#
insert into t3 values(3,NULL);
--#
insert into t3 values(4,'cd');
--#
insert into t3 values(1,'ab');
--#
insert into t3 values(2,NULL);
--#
select a from t3 order by b, a;
--#
select a from t3 order by b, a desc;
--#
select a from t3 order by b desc, a;
--#
select a from t3 order by b desc, a desc;
--#
create index i3 on t3(b,a);
--#
CREATE TABLE t4(
      a INTEGER,
      b VARCHAR(30)
    );
--#
INSERT INTO t4 VALUES(1,1);
--#
INSERT INTO t4 VALUES(2,2);
--#
INSERT INTO t4 VALUES(11,11);
--#
INSERT INTO t4 VALUES(12,12);
--#
SELECT a FROM t4 ORDER BY 1;
--#
SELECT b FROM t4 ORDER BY 1
--#
SELECT a FROM v4 ORDER BY 1;
--#
SELECT b FROM v4 ORDER BY 1;
--#
SELECT a FROM t4 UNION SELECT a FROM v4 ORDER BY 1;
--#
SELECT b FROM t4 UNION SELECT a FROM v4 ORDER BY 1;
--#
SELECT a FROM t4 UNION SELECT b FROM v4 ORDER BY 1;
--#
SELECT b FROM t4 UNION SELECT b FROM v4 ORDER BY 1;
--#
CREATE TABLE t5(a real, b text);
--#
INSERT INTO t5 VALUES(100,'A1');
--#
INSERT INTO t5 VALUES(100.0,'A2');
--#
SELECT * FROM t5 ORDER BY a, b;
--#
INSERT INTO t6 VALUES(2,'1');
--#
INSERT INTO t6 VALUES(3,x'31');
--#
INSERT INTO t6 VALUES(4,NULL);
--#
SELECT x FROM t6 ORDER BY y;
--#
SELECT x FROM t6 ORDER BY y DESC;
--#
SELECT x FROM t6 WHERE y<1
--#
SELECT x FROM t6 WHERE y<'1'
--#
SELECT x FROM t6 WHERE y<x'31'
--#
SELECT x FROM t6 WHERE y>1
--#
SELECT x FROM t6 WHERE y>'1'
--#
CREATE TABLE t7(c INTEGER PRIMARY KEY);
--#
INSERT INTO t7 VALUES(2);
--#
INSERT INTO t7 VALUES(3);
--#
INSERT INTO t7 VALUES(4);
--#
SELECT c FROM t7 WHERE c<=3 ORDER BY c DESC;
--#
SELECT c FROM t7 WHERE c<3 ORDER BY c DESC;
--#
create table t8(a unique, b, c);
--#
insert into t8 values(1,2,3);
--#
insert into t8 values(2,3,4);
--#
create table t9(x,y);
--#
insert into t9 values(2,4);
--#
insert into t9 values(2,3);
--#
select y from t8, t9 where a=1 order by a, y;
--#
create table a (id integer primary key);
--#
create table b (id integer primary key, aId integer, text);
--#
insert into a values (1);
--#
insert into b values (2, 1, 'xxx');
--#
insert into b values (1, 1, 'zzz');
--#
insert into b values (3, 1, 'yyy');
--#
select a.id, b.id, b.text from a join b on (a.id = b.aId)
      order by a.id, b.text;
--#
PRAGMA cache_size = 5
--#
SELECT a, b FROM t10 ORDER BY a, b
--#
WITH r(x,y) AS (
      SELECT 1, randomblob(100)
      UNION ALL
      SELECT x+1, randomblob(100) FROM r
      LIMIT 100000
    )
    SELECT count(x), length(y) FROM r GROUP BY (x%5)
--#
WITH r(x,y) AS (
      SELECT 1, randomblob(100)
      UNION ALL
      SELECT x+1, randomblob(100) FROM r
      LIMIT 10000
    ) INSERT INTO t1 SELECT * FROM r;
--#
CREATE UNIQUE INDEX i1 ON t1(b, a);
--#
CREATE UNIQUE INDEX i2 ON t1(a);
--#
WITH r(x,y) AS (
          SELECT 1, randomblob(100)
          UNION ALL
          SELECT x+1, randomblob(100) FROM r
          LIMIT 1000000
          )
        SELECT count(x), length(y) FROM r GROUP BY (x%5)
--#
PRAGMA threads=7
--#
CREATE TABLE t11(a, b);
--#
INSERT INTO t11 VALUES(randomblob(5000), NULL);
--#
INSERT INTO t11 SELECT randomblob(5000), NULL FROM t11; --2
--#
INSERT INTO t11 SELECT randomblob(5000), NULL FROM t11; --3
--#
INSERT INTO t11 SELECT randomblob(5000), NULL FROM t11; --4
--#
INSERT INTO t11 SELECT randomblob(5000), NULL FROM t11; --5
--#
INSERT INTO t11 SELECT randomblob(5000), NULL FROM t11; --6
--#
INSERT INTO t11 SELECT randomblob(5000), NULL FROM t11; --7
--#
INSERT INTO t11 SELECT randomblob(5000), NULL FROM t11; --8
--#
INSERT INTO t11 SELECT randomblob(5000), NULL FROM t11; --9
--#
UPDATE t11 SET b = cksum(a);
--#
WITH r(x,y) AS (
        SELECT 1, randomblob(1000)
        UNION ALL
        SELECT x+1, randomblob(1000) FROM r
        LIMIT 20000
    )
    SELECT count(*), sum(length(y)) FROM r GROUP BY (x%5);
--#
PRAGMA cache_size = 20000;
--#
WITH r(x,y) AS (
    SELECT 1, randomblob(1000)
    UNION ALL
    SELECT x+1, randomblob(1000) FROM r
    LIMIT 2200000
  )
  SELECT count(*), sum(length(y)) FROM r GROUP BY (x%5);
--#
SELECT * FROM t11 ORDER BY b
--#
PRAGMA threads=5
--#
PRAGMA threads
--#
PRAGMA mmap_size = 10000000;
--#
PRAGMA temp_store = 1
--#
WITH x(i, j) AS (
        SELECT 1, randomblob(100)
        UNION ALL
        SELECT i+1, randomblob(100) FROM x WHERE i<10000
      )
      SELECT * FROM x ORDER BY j;
--#
ALTER TABLE t1 ADD COLUMN d DEFAULT 'string';
--#
INSERT INTO t1 VALUES(7, 8, 9, 'text');
--#
CREATE TABLE t2(c, d, PRIMARY KEY(c)) WITHOUT ROWID;
--#
SELECT * FROM t1 LEFT JOIN t2 ON (a=c) ORDER BY b;
--#
INSERT INTO t1 SELECT
        ((a<<3) + b) & 2147483647,
        ((b<<3) + c) & 2147483647,
        ((c<<3) + a) & 2147483647
      FROM t1 ORDER BY rowid DESC LIMIT 1;
--#
CREATE UNIQUE INDEX i1 ON t1(a,b,c)
--#
PRAGMA cache_size=8192;
--#
CREATE TABLE t1(a INTEGER, b INTEGER, c TEXT);
--#
CREATE TABLE t2(a INTEGER, b INTEGER, c TEXT);
--#
SELECT name FROM sqlite_master ORDER BY 1;
--#
SELECT c FROM t1 ORDER BY random() LIMIT 50000
--#
PRAGMA cache_size=500;
--#
CREATE TABLE main.t1(a INTEGER, b TEXT, c INTEGER);
--#
CREATE TABLE aux.t1(a INTEGER, b TEXT, c INTEGER);
--#
SELECT name FROM aux.sqlite_master ORDER BY 1;
--#
SELECT count(*) FROM main.t1;
--#
SELECT count(*) FROM aux.t1;
--#
PRAGMA main.auto_vacuum;
--#
PRAGMA aux.auto_vacuum;
--#
INSERT INTO aux.t1 SELECT * FROM main.t1
--#
PRAGMA main.cache_size = 200000;
--#
PRAGMA main.auto_vacuum = 'incremental';
--#
ATTACH 'test2.db' AS 'aux';
--#
PRAGMA aux.auto_vacuum = 'none';
--#
PRAGMA incremental_vacuum(500000)
--#
CREATE TABLE t1(rowid INTEGER PRIMARY KEY, i INTEGER, t TEXT);
--#
CREATE TABLE t2(rowid INTEGER PRIMARY KEY, i INTEGER, t TEXT);
--#
CREATE TABLE t3(rowid INTEGER PRIMARY KEY, i INTEGER, t TEXT);
--#
CREATE VIEW v1 AS SELECT rowid, i, t FROM t1;
--#
CREATE VIEW v2 AS SELECT rowid, i, t FROM t2;
--#
CREATE VIEW v3 AS SELECT rowid, i, t FROM t3;
--#
CREATE INDEX i1 ON t1(t);
--#
CREATE INDEX i2 ON t2(t);
--#
CREATE INDEX i3 ON t3(t);
--#
CREATE TABLE log(op TEXT, r INTEGER, i INTEGER, t TEXT);
--#
CREATE TABLE t4(rowid INTEGER PRIMARY KEY, i INTEGER, t TEXT);
--#
CREATE TRIGGER t4_trigger1 AFTER INSERT ON t4 BEGIN
    INSERT INTO log VALUES('INSERT INTO t4', new.rowid, new.i, new.t);
  END;
--#
CREATE TRIGGER t4_trigger2 AFTER UPDATE ON t4 BEGIN
    INSERT INTO log VALUES('UPDATE OF t4', new.rowid, new.i, new.t);
  END;
--#
CREATE TRIGGER t4_trigger3 AFTER DELETE ON t4 BEGIN
    INSERT INTO log VALUES('DELETE OF t4', old.rowid, old.i, old.t);
  END;
--#
DROP TABLE log;
--#
CREATE TABLE t5(t TEXT PRIMARY KEY, i INTEGER);
--#
SELECT t FROM t5
--#
SELECT next_char('re','vocab','w');
--#
SELECT next_char('re','(SELECT w AS x FROM vocab)','x');
--#
SELECT next_char('r','vocab','w');
--#
SELECT next_char('','vocab','w');
--#
CREATE TABLE vocab2(w TEXT);
--#
CREATE INDEX vocab2w ON vocab2(w COLLATE nocase);
--#
INSERT INTO vocab2 VALUES('abc'), ('ABD'), ('aBe'), ('AbF');
--#
SELECT next_char('ab', 'vocab2', 'w', null, 'nocase');
--#
SELECT next_char('ab','vocab2','w',null,null);
--#
SELECT next_char('AB','vocab2','w',null,'NOCASE');
--#
SELECT next_char('ab','vocab2','w',null,'binary');
--#
SELECT rowid FROM t1 WHERE word='rabbit';
--#
UPDATE t1 SET rowid=2000 WHERE word='rabbit';
--#
INSERT INTO t1(rowid, word) VALUES(3000,'melody');
--#
SELECT rowid, word, matchlen FROM t1 WHERE word MATCH 'melotti'
   ORDER BY score LIMIT 3;
--#
CREATE VIRTUAL TABLE t2 USING spellfix1;
--#
INSERT INTO t2 (word, soundslike) VALUES('school', 'skuul');
--#
INSERT INTO t2 (word, soundslike) VALUES('psalm', 'sarm');
--#
SELECT word, matchlen FROM t2 WHERE word MATCH 'sar*' LIMIT 5;
--#
SELECT word, matchlen FROM t2 WHERE word MATCH 'skol*' LIMIT 5;
--#
CREATE TABLE costs(iLang, cFrom, cTo, iCost);
--#
INSERT INTO costs VALUES(0, 'a', 'e', 1);
--#
INSERT INTO costs VALUES(0, 'e', 'i', 1);
--#
INSERT INTO costs VALUES(0, 'i', 'o', 1);
--#
INSERT INTO costs VALUES(0, 'o', 'u', 1);
--#
INSERT INTO costs VALUES(0, 'u', 'a', 1);
--#
CREATE VIRTUAL TABLE t3 USING spellfix1(edit_cost_table=costs);
--#
INSERT INTO t3(command) VALUES('edit_cost_table=NULL');
--#
CREATE TABLE costs2(iLang, cFrom, cTo, iCost);
--#
INSERT INTO costs2 VALUES(0, 'a', 'o', 1);
--#
INSERT INTO costs2 VALUES(0, 'e', 'o', 4);
--#
INSERT INTO costs2 VALUES(0, 'i', 'o', 8);
--#
INSERT INTO costs2 VALUES(0, 'u', 'o', 16);
--#
INSERT INTO t3(command) VALUES('edit_cost_table="costs2"');
--#
SELECT word FROM t3 WHERE rowid = 10;
--#
SELECT word, distance FROM t3 WHERE rowid = 10;
--#
SELECT word, distance FROM t3 WHERE rowid = 10 AND word MATCH 'kiiner';
--#
CREATE VIRTUAL TABLE t4 USING spellfix1;
--#
INSERT INTO t4(rowid, word) VALUES(1, 'Archilles');
--#
INSERT INTO t4(rowid, word) VALUES(2, 'Pluto');
--#
INSERT INTO t4(rowid, word) VALUES(3, 'Atrides');
--#
INSERT OR REPLACE INTO t4(rowid, word) VALUES(2, 'Apollo');
--#
SELECT rowid, word FROM t4;
--#
INSERT OR IGNORE INTO t4(rowid, word) VALUES(3, 'Zeus');
--#
UPDATE OR REPLACE t4 SET rowid=3 WHERE rowid=1;
--#
UPDATE OR IGNORE t4 SET rowid=3 WHERE rowid=2;
--#
INSERT INTO t4(rowid, word) VALUES(10, 'Agamemnon');
--#
INSERT INTO t4(rowid, word) VALUES(20, 'Patroclus');
--#
INSERT INTO t4(rowid, word) VALUES(30, 'Chryses');
--#
CREATE TABLE t5(i, w);
--#
INSERT INTO t5 VALUES(5,  'Poseidon');
--#
INSERT INTO t5 VALUES(20, 'Chronos');
--#
INSERT INTO t5 VALUES(30, 'Hera');
--#
SELECT rowid, word FROM t4
--#
INSERT OR ABORT INTO t4(rowid, word) VALUES(1, 'Leto');
--#
INSERT OR ROLLBACK INTO t4(rowid, word) VALUES(3, 'Zeus');
--#
INSERT OR FAIL INTO t4(rowid, word) VALUES(3, 'Zeus');
--#
UPDATE OR ABORT t4 SET rowid=3 WHERE rowid=2;
--#
UPDATE OR ROLLBACK t4 SET rowid=3 WHERE rowid=2;
--#
UPDATE OR FAIL t4 SET rowid=3 WHERE rowid=2;
--#
CREATE VIRTUAL TABLE t1 USING spellfix1
--#
SELECT next_char('','xyzzy','a')
--#
INSERT INTO t1(rowid, word) VALUES(3000,'garden');
--#
CREATE TABLE vocab(w TEXT PRIMARY KEY);
--#
INSERT INTO vocab SELECT word FROM t1;
--#
CREATE VIRTUAL TABLE demo USING spellfix1;
--#
INSERT INTO demo(word) VALUES ('amsterdam');
--#
INSERT INTO demo(word) VALUES ('amsterdammetje');
--#
INSERT INTO demo(word) VALUES ('amsterdamania');
--#
INSERT INTO demo(word) VALUES ('amsterdamweg');
--#
INSERT INTO demo(word) VALUES ('amsterdamsestraat');
--#
INSERT INTO demo(word) VALUES ('amsterdamlaan');
--#
SELECT word, distance, matchlen FROM demo 
  WHERE word MATCH 'amstedam*' AND top=3
  ORDER BY +word;
--#
SELECT word, distance, matchlen FROM demo WHERE 
  word MATCH 'amstedam*' AND top=3 AND distance <= 100
  ORDER BY +word;
--#
SELECT word, distance, matchlen FROM demo WHERE 
  word MATCH 'amstedam*' AND distance <= 100
  ORDER BY +word;
--#
SELECT count(*) FROM demo WHERE word MATCH 'amstedam*' AND distance <= 100;
--#
SELECT count(*) FROM demo 
  WHERE word MATCH 'amstedam*' AND distance <= 100 AND top=20;
--#
SELECT word, distance, matchlen FROM demo 
  WHERE word MATCH 'amstedam*' AND distance <= 100
  ORDER BY distance, word;
--#
SELECT word, distance, matchlen FROM demo 
  WHERE word MATCH 'amstedam*' AND distance <= 100 AND top=20
  ORDER BY distance, word;
--#
SELECT spellfix1_scriptcode('And God said, “Let there be light”');
--#
SELECT spellfix1_scriptcode('Бог сказал: "Да будет свет"');
--#
SELECT spellfix1_scriptcode('και ειπεν ο θεος γενηθητω φως και εγενετο φως');
--#
SELECT spellfix1_scriptcode('וַיֹּ֥אמֶר אֱלֹהִ֖ים יְהִ֣י א֑וֹר וַֽיְהִי־אֽוֹר׃');
--#
SELECT spellfix1_scriptcode('فِي ذَلِكَ الوَقتِ، قالَ اللهُ: لِيَكُنْ نُورٌ. فَصَارَ نُورٌ.');
--#
SELECT spellfix1_scriptcode('+3.14159');
--#
SELECT spellfix1_scriptcode('And God said: "Да будет свет"');
--#
SELECT spellfix1_scriptcode('+3.14159 light');
--#
SELECT spellfix1_scriptcode('+3.14159 свет');
--#
SELECT spellfix1_scriptcode('וַיֹּ֥אמֶר +3.14159');
--#
CREATE TABLE cost1(iLang, cFrom, cTo, iCost);
--#
INSERT INTO cost1 VALUES
    (0, '', '?',  97),
    (0, '?', '',  98),
    (0, '?', '?', 99),
    (0, 'm', 'n', 50),
    (0, 'n', 'm', 50)
  ;
--#
SELECT editdist3('cost1');
--#
SELECT editdist3('anchor','amchor');
--#
SELECT editdist3('anchor','anchoxr');
--#
SELECT editdist3('anchor','xanchor');
--#
SELECT editdist3('anchor','anchorx');
--#
SELECT editdist3('anchor','anchr');
--#
SELECT editdist3('anchor','ancho');
--#
SELECT editdist3('anchor','nchor');
--#
SELECT editdist3('anchor','anchur');
--#
SELECT editdist3('anchor','onchor');
--#
SELECT editdist3('anchor','anchot');
--#
SELECT editdist3('anchor','omchor');
--#
INSERT INTO cost1 VALUES
    (0, 'a', 'ä', 5),
    (0, 'ss', 'ß', 8)
  ;
--#
SELECT editdist3('strasse','straße');
--#
SELECT editdist3('straße','strasse');
--#
SELECT editdist3('baume','bäume');
--#
SELECT editdist3('baum','bäume');
--#
INSERT INTO cost1 VALUES
    (0, 'ä', 'a', 5),
    (0, 'ß', 'ss', 8)
  ;
--#
DELETE FROM cost1;
--#
INSERT INTO cost1 VALUES
    (0, '', '?',  97),
    (0, '?', '',  98),
    (0, '?', '?', 99),
    (0, 'a', 'e', 50),
    (0, 'a', 'i', 70),
    (0, 'a', 'o', 75),
    (0, 'a', 'u', 81),
    (0, 'e', 'a', 50),
    (0, 'e', 'i', 52),
    (0, 'e', 'o', 72),
    (0, 'e', 'u', 82),
    (0, 'i', 'a', 70),
    (0, 'i', 'e', 52),
    (0, 'i', 'o', 75),
    (0, 'i', 'u', 83),
    (0, 'o', 'a', 75),
    (0, 'o', 'e', 72),
    (0, 'o', 'i', 75),
    (0, 'o', 'u', 40),
    (0, 'u', 'a', 81),
    (0, 'u', 'e', 82),
    (0, 'u', 'i', 83),
    (0, 'u', 'o', 40),
    (0, 'm', 'n', 45),
    (0, 'n', 'm', 45)
  ;
--#
CREATE TABLE words(x TEXT);
--#
INSERT INTO words VALUES
   ('abraham'),
   ('action'),
   ('africa'),
   ('aladdin'),
   ('alert'),
   ('alien'),
   ('amazon'),
   ('analog'),
   ('animal'),
   ('apollo'),
   ('archive'),
   ('arnold'),
   ('aspirin'),
   ('august'),
   ('average'),
   ('bahama'),
   ('bambino'),
   ('barcode'),
   ('bazooka'),
   ('belgium'),
   ('between'),
   ('biology'),
   ('blonde'),
   ('border'),
   ('brave'),
   ('british'),
   ('bucket'),
   ('button'),
   ('caesar'),
   ('camilla'),
   ('cannon'),
   ('caramel'),
   ('carpet'),
   ('catalog'),
   ('century'),
   ('chaos'),
   ('chef'),
   ('china'),
   ('circus'),
   ('classic'),
   ('clinic'),
   ('coconut'),
   ('combine'),
   ('complex'),
   ('congo'),
   ('convert'),
   ('cosmos'),
   ('crack'),
   ('crown'),
   ('cyclone'),
   ('deal'),
   ('delete'),
   ('denver'),
   ('detail'),
   ('diana'),
   ('direct'),
   ('dolby'),
   ('double'),
   ('dublin'),
   ('echo'),
   ('edition'),
   ('electra'),
   ('emotion'),
   ('enjoy'),
   ('escape'),
   ('everest'),
   ('exile'),
   ('express'),
   ('family'),
   ('ferrari'),
   ('filter'),
   ('fish'),
   ('florida'),
   ('ford'),
   ('forum'),
   ('frank'),
   ('frozen'),
   ('gallery'),
   ('garlic'),
   ('geneva'),
   ('gibson'),
   ('gloria'),
   ('gordon'),
   ('gravity'),
   ('ground'),
   ('habitat'),
   ('harlem'),
   ('hazard'),
   ('herbert'),
   ('hobby'),
   ('house'),
   ('icon'),
   ('immune'),
   ('india'),
   ('inside'),
   ('isotope'),
   ('jamaica'),
   ('jazz'),
   ('joker'),
   ('juliet'),
   ('jupiter'),
   ('kevin'),
   ('korea'),
   ('latin'),
   ('legal'),
   ('lexicon'),
   ('limbo'),
   ('lithium'),
   ('logo'),
   ('lucas'),
   ('madrid'),
   ('major'),
   ('manual'),
   ('mars'),
   ('maximum'),
   ('medical'),
   ('mental'),
   ('meter'),
   ('miguel'),
   ('mimosa'),
   ('miranda'),
   ('modern'),
   ('money'),
   ('morgan'),
   ('motor'),
   ('mystic'),
   ('nebula'),
   ('network'),
   ('nice'),
   ('nitro'),
   ('norway'),
   ('nurse'),
   ('octavia'),
   ('olympic'),
   ('opus'),
   ('orient'),
   ('othello'),
   ('pacific'),
   ('panama'),
   ('paper'),
   ('parking'),
   ('pasta'),
   ('paul'),
   ('people'),
   ('permit'),
   ('phrase'),
   ('pilgrim'),
   ('planet'),
   ('pocket'),
   ('police'),
   ('popular'),
   ('prefer'),
   ('presto'),
   ('private'),
   ('project'),
   ('proxy'),
   ('python'),
   ('quota'),
   ('rainbow'),
   ('raymond'),
   ('region'),
   ('report'),
   ('reward'),
   ('risk'),
   ('robot'),
   ('rose'),
   ('russian'),
   ('sailor'),
   ('salt'),
   ('saturn'),
   ('scorpio'),
   ('second'),
   ('seminar'),
   ('shadow'),
   ('shave'),
   ('shock'),
   ('silence'),
   ('sinatra'),
   ('sleep'),
   ('social'),
   ('sonata'),
   ('spain'),
   ('sphere'),
   ('spray'),
   ('state'),
   ('stone'),
   ('strong'),
   ('sugar'),
   ('supreme'),
   ('swing'),
   ('talent'),
   ('telecom'),
   ('thermos'),
   ('tina'),
   ('tommy'),
   ('torso'),
   ('trade'),
   ('trick'),
   ('tropic'),
   ('turtle'),
   ('uniform'),
   ('user'),
   ('vega'),
   ('vertigo'),
   ('village'),
   ('visible'),
   ('vocal'),
   ('voyage'),
   ('weekend'),
   ('winter'),
   ('year'),
   ('zipper')
  ;
--#
SELECT editdist3(a.x,b.x), a.x, b.x
    FROM words a, words b
   WHERE a.x<b.x
   ORDER BY 1, 2
   LIMIT 20
--#
SELECT md5sum(ed||'/'||sx||'/'||sy||',') FROM (
      SELECT editdist3(a.x,b.x) AS ed, a.x AS sx, b.x AS sy
        FROM words a, words b
       WHERE a.x<b.x
       ORDER BY 1, 2
  )
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<100)
    INSERT INTO t1(a,b) SELECT x, printf('abc-%d-xyz',x) FROM c;
--#
ATTACH 'test2.db' AS x2;
--#
DELETE FROM x2.t1 WHERE a=49;
--#
DELETE FROM x2.t2 WHERE a=48;
--#
INSERT INTO x2.t1(a,b) VALUES(1234,'hello');
--#
INSERT INTO x2.t2(a,b) VALUES(50.5,'xyzzy');
--#
INSERT INTO x2.t2(a,b) VALUES(51.5,'');
--#
INSERT INTO x2.t2(a,b) VALUES(52.5,''||X'0d0a');
--#
INSERT INTO x2.t2(a,b) VALUES(53.5,'one'||X'0a0d');
--#
INSERT INTO x2.t2(a,b) VALUES(54.5,'one'||X'0a'||'two');
--#
CREATE TABLE x2.t3(a,b,c);
--#
INSERT INTO x2.t3 VALUES(111,222,333);
--#
CREATE TABLE main.t4(x,y,z);
--#
SELECT *,*,*,*,*,*,*,* FROM (
  SELECT *,*,*,*,*,*,*,* FROM (
  SELECT *,*,*,*,*,*,*,* FROM (
  SELECT *,*,*,*,*,*,*,* FROM (
  SELECT *,*,*,*,*,*,*,* FROM (
    SELECT 1,2,3,4,5,6,7,8,9,10
  )
  ))))
--#
CREATE TABLE b1(x);
--#
INSERT INTO b1 VALUES(1), (2), (3), (4), (5), (6), (7), (8), (9), (10), (11);
--#
INSERT INTO b1 VALUES(1), (2), (3), (4), (5), (6), (7), (8), (9), (10)
    UNION VALUES(11);
--#
INSERT INTO t4 SELECT 2+x FROM t4;
--#
PRAGMA max_page_count = 1000;
--#
CREATE TABLE trig (a INTEGER, b INTEGER);
--#
CREATE TRIGGER update_b BEFORE UPDATE ON trig
      FOR EACH ROW BEGIN
        INSERT INTO trig VALUES (65, 'update_b');
      END;
--#
CREATE TRIGGER update_a AFTER UPDATE ON trig
      FOR EACH ROW BEGIN
        INSERT INTO trig VALUES (65, 'update_a');
      END;
--#
CREATE TRIGGER insert_b BEFORE INSERT ON trig
      FOR EACH ROW BEGIN
        UPDATE trig SET a = 1;
      END;
--#
CREATE TRIGGER insert_a AFTER INSERT ON trig
      FOR EACH ROW BEGIN
        UPDATE trig SET a = 1;
      END;
--#
INSERT INTO trig VALUES (1,1);
--#
SELECT COUNT(*) FROM trig;
--#
PRAGMA max_page_count = 1000000;
--#
INSERT INTO abc SELECT a||b||c, b||c||a, c||a||b FROM abc;
--#
INSERT INTO abc SELECT a, b, c FROM abc;
--#
INSERT INTO abc SELECT b, a, c FROM abc;
--#
INSERT INTO abc SELECT c, b, a FROM abc;
--#
DROP VIEW IF EXISTS v1
--#
PRAGMA max_page_count = 1000000;  -- 1 GB
--#
CREATE TABLE v0(a);
--#
INSERT INTO v0 VALUES(1);
--#
SELECT randomblob(2147483647)
--#
SELECT zeroblob(2147483647)
--#
SELECT zeroblob(-1)
--#
SELECT group_concat(hex(randomblob(20000))) FROM t4;
--#
INSERT INTO trig VALUES (1,10);
--#
SELECT a FROM v199
--#
CREATE TABLE t1(
  a01 INT, a02 INT, a03 INT, a04 INT, a05 INT, a06 INT, a07 INT, a08 INT,
  a09 INT, a10 INT, a11 INT, a12 INT, a13 INT, a14 INT, a15 INT, a16 INT,
  a17 INT, a18 INT, a19 INT, a20 INT, a21 INT, a22 INT, a23 INT, a24 INT,
  a25 INT, a26 INT, a27 INT, a28 INT, a29 INT, a30 INT, a31 INT, a32 INT,
  a33 INT, a34 INT, a35 INT, a36 INT, a37 INT, a38 INT, a39 INT, a40 INT,
  a41 INT, a42 INT, a43 INT, a44 INT, a45 INT, a46 INT, a47 INT, a48 INT,
  a49 INT, a50 INT, a51 INT, a52 INT, a53 INT, a54 INT, a55 INT, a56 INT,
  a57 INT, a58 INT, a59 INT, a60 INT, a61 INT, a62 INT, a63 INT, d TEXT);
--#
CREATE TABLE x01(b01 INT, c01 TEXT);
--#
CREATE TABLE x02(b02 INT, c02 TEXT);
--#
CREATE TABLE x03(b03 INT, c03 TEXT);
--#
CREATE TABLE x04(b04 INT, c04 TEXT);
--#
CREATE TABLE x05(b05 INT, c05 TEXT);
--#
CREATE TABLE x06(b06 INT, c06 TEXT);
--#
CREATE TABLE x07(b07 INT, c07 TEXT);
--#
CREATE TABLE x08(b08 INT, c08 TEXT);
--#
CREATE TABLE x09(b09 INT, c09 TEXT);
--#
CREATE TABLE x10(b10 INT, c10 TEXT);
--#
CREATE TABLE x11(b11 INT, c11 TEXT);
--#
CREATE TABLE x12(b12 INT, c12 TEXT);
--#
CREATE TABLE x13(b13 INT, c13 TEXT);
--#
CREATE TABLE x14(b14 INT, c14 TEXT);
--#
CREATE TABLE x15(b15 INT, c15 TEXT);
--#
CREATE TABLE x16(b16 INT, c16 TEXT);
--#
CREATE TABLE x17(b17 INT, c17 TEXT);
--#
CREATE TABLE x18(b18 INT, c18 TEXT);
--#
CREATE TABLE x19(b19 INT, c19 TEXT);
--#
CREATE TABLE x20(b20 INT, c20 TEXT);
--#
CREATE TABLE x21(b21 INT, c21 TEXT);
--#
CREATE TABLE x22(b22 INT, c22 TEXT);
--#
CREATE TABLE x23(b23 INT, c23 TEXT);
--#
CREATE TABLE x24(b24 INT, c24 TEXT);
--#
CREATE TABLE x25(b25 INT, c25 TEXT);
--#
CREATE TABLE x26(b26 INT, c26 TEXT);
--#
CREATE TABLE x27(b27 INT, c27 TEXT);
--#
CREATE TABLE x28(b28 INT, c28 TEXT);
--#
CREATE TABLE x29(b29 INT, c29 TEXT);
--#
CREATE TABLE x30(b30 INT, c30 TEXT);
--#
CREATE TABLE x31(b31 INT, c31 TEXT);
--#
CREATE TABLE x32(b32 INT, c32 TEXT);
--#
CREATE TABLE x33(b33 INT, c33 TEXT);
--#
CREATE TABLE x34(b34 INT, c34 TEXT);
--#
CREATE TABLE x35(b35 INT, c35 TEXT);
--#
CREATE TABLE x36(b36 INT, c36 TEXT);
--#
CREATE TABLE x37(b37 INT, c37 TEXT);
--#
CREATE TABLE x38(b38 INT, c38 TEXT);
--#
CREATE TABLE x39(b39 INT, c39 TEXT);
--#
CREATE TABLE x40(b40 INT, c40 TEXT);
--#
CREATE TABLE x41(b41 INT, c41 TEXT);
--#
CREATE TABLE x42(b42 INT, c42 TEXT);
--#
CREATE TABLE x43(b43 INT, c43 TEXT);
--#
CREATE TABLE x44(b44 INT, c44 TEXT);
--#
CREATE TABLE x45(b45 INT, c45 TEXT);
--#
CREATE TABLE x46(b46 INT, c46 TEXT);
--#
CREATE TABLE x47(b47 INT, c47 TEXT);
--#
CREATE TABLE x48(b48 INT, c48 TEXT);
--#
CREATE TABLE x49(b49 INT, c49 TEXT);
--#
CREATE TABLE x50(b50 INT, c50 TEXT);
--#
CREATE TABLE x51(b51 INT, c51 TEXT);
--#
CREATE TABLE x52(b52 INT, c52 TEXT);
--#
CREATE TABLE x53(b53 INT, c53 TEXT);
--#
CREATE TABLE x54(b54 INT, c54 TEXT);
--#
CREATE TABLE x55(b55 INT, c55 TEXT);
--#
CREATE TABLE x56(b56 INT, c56 TEXT);
--#
CREATE TABLE x57(b57 INT, c57 TEXT);
--#
CREATE TABLE x58(b58 INT, c58 TEXT);
--#
CREATE TABLE x59(b59 INT, c59 TEXT);
--#
CREATE TABLE x60(b60 INT, c60 TEXT);
--#
CREATE TABLE x61(b61 INT, c61 TEXT);
--#
CREATE TABLE x62(b62 INT, c62 TEXT);
--#
CREATE TABLE x63(b63 INT, c63 TEXT);
--#
/****  Uncomment to generate actual data ************************************
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<172800)
  INSERT INTO t1
    SELECT stmtrand()%12, stmtrand()%13, stmtrand()%14, stmtrand()%15,
           stmtrand()%16, stmtrand()%17, stmtrand()%18, stmtrand()%19,
           stmtrand()%20, stmtrand()%21, stmtrand()%22, stmtrand()%23,
           stmtrand()%24, stmtrand()%25, stmtrand()%26, stmtrand()%27,
           stmtrand()%28, stmtrand()%29, stmtrand()%30, stmtrand()%31,
           stmtrand()%32, stmtrand()%33, stmtrand()%34, stmtrand()%35,
           stmtrand()%36, stmtrand()%37, stmtrand()%38, stmtrand()%39,
           stmtrand()%40, stmtrand()%41, stmtrand()%42, stmtrand()%43,
           stmtrand()%28, stmtrand()%29, stmtrand()%30, stmtrand()%31,
           stmtrand()%32, stmtrand()%33, stmtrand()%34, stmtrand()%35,
           stmtrand()%36, stmtrand()%37, stmtrand()%38, stmtrand()%39,
           stmtrand()%40, stmtrand()%41, stmtrand()%42, stmtrand()%43,
           stmtrand()%28, stmtrand()%29, stmtrand()%30, stmtrand()%31,
           stmtrand()%32, stmtrand()%33, stmtrand()%34, stmtrand()%35,
           stmtrand()%36, stmtrand()%37, stmtrand()%38, stmtrand()%39,
           stmtrand()%40, stmtrand()%41, stmtrand()%42, stmtrand() FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<8)
  INSERT INTO x01 SELECT n%4, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<12)
  INSERT INTO x02 SELECT n%6, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<16)
  INSERT INTO x03 SELECT n%8, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<20)
  INSERT INTO x04 SELECT n%10, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<24)
  INSERT INTO x05 SELECT n%12, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<32)
  INSERT INTO x06 SELECT n%16, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<36)
  INSERT INTO x07 SELECT n%18, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<40)
  INSERT INTO x08 SELECT n%20, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<44)
  INSERT INTO x09 SELECT n%22, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<48)
  INSERT INTO x10 SELECT n%24, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<52)
  INSERT INTO x11 SELECT n%26, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<56)
  INSERT INTO x12 SELECT n%28, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<60)
  INSERT INTO x13 SELECT n%30, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<64)
  INSERT INTO x14 SELECT n%32, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<72)
  INSERT INTO x15 SELECT n%36, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<80)
  INSERT INTO x16 SELECT n%40, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<8)
  INSERT INTO x17 SELECT n%4, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<12)
  INSERT INTO x18 SELECT n%6, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<16)
  INSERT INTO x19 SELECT n%8, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<20)
  INSERT INTO x20 SELECT n%10, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<24)
  INSERT INTO x21 SELECT n%12, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<32)
  INSERT INTO x22 SELECT n%16, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<36)
  INSERT INTO x23 SELECT n%18, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<40)
  INSERT INTO x24 SELECT n%20, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<44)
  INSERT INTO x25 SELECT n%22, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<48)
  INSERT INTO x26 SELECT n%24, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<52)
  INSERT INTO x27 SELECT n%26, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<56)
  INSERT INTO x28 SELECT n%28, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<60)
  INSERT INTO x29 SELECT n%30, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<64)
  INSERT INTO x30 SELECT n%32, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<72)
  INSERT INTO x31 SELECT n%36, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<80)
  INSERT INTO x32 SELECT n%40, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<8)
  INSERT INTO x33 SELECT n%4, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<12)
  INSERT INTO x34 SELECT n%6, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<16)
  INSERT INTO x35 SELECT n%8, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<20)
  INSERT INTO x36 SELECT n%10, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<24)
  INSERT INTO x37 SELECT n%12, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<32)
  INSERT INTO x38 SELECT n%16, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<36)
  INSERT INTO x39 SELECT n%18, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<40)
  INSERT INTO x40 SELECT n%20, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<44)
  INSERT INTO x41 SELECT n%22, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<48)
  INSERT INTO x42 SELECT n%24, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<52)
  INSERT INTO x43 SELECT n%26, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<56)
  INSERT INTO x44 SELECT n%28, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<60)
  INSERT INTO x45 SELECT n%30, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<64)
  INSERT INTO x46 SELECT n%32, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<72)
  INSERT INTO x47 SELECT n%36, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<80)
  INSERT INTO x48 SELECT n%40, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<8)
  INSERT INTO x49 SELECT n%4, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<12)
  INSERT INTO x50 SELECT n%6, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<16)
  INSERT INTO x51 SELECT n%8, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<20)
  INSERT INTO x52 SELECT n%10, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<24)
  INSERT INTO x53 SELECT n%12, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<32)
  INSERT INTO x54 SELECT n%16, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<36)
  INSERT INTO x55 SELECT n%18, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<40)
  INSERT INTO x56 SELECT n%20, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<44)
  INSERT INTO x57 SELECT n%22, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<48)
  INSERT INTO x58 SELECT n%24, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<52)
  INSERT INTO x59 SELECT n%26, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<56)
  INSERT INTO x60 SELECT n%28, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<60)
  INSERT INTO x61 SELECT n%30, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<64)
  INSERT INTO x62 SELECT n%32, format('%d-or-0x%04x',n,n) FROM c;
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<72)
  INSERT INTO x63 SELECT n%36, format('%d-or-0x%04x',n,n) FROM c;
****************************************************************************/
CREATE INDEX t1a01 ON t1(a01);
--#
CREATE INDEX t1a02 ON t1(a02);
--#
CREATE INDEX t1a03 ON t1(a03);
--#
CREATE INDEX t1a04 ON t1(a04);
--#
CREATE INDEX t1a05 ON t1(a05);
--#
CREATE INDEX t1a06 ON t1(a06);
--#
CREATE INDEX t1a07 ON t1(a07);
--#
CREATE INDEX t1a08 ON t1(a08);
--#
CREATE INDEX t1a09 ON t1(a09);
--#
CREATE INDEX t1a10 ON t1(a10);
--#
CREATE INDEX t1a11 ON t1(a11);
--#
CREATE INDEX t1a12 ON t1(a12);
--#
CREATE INDEX t1a13 ON t1(a13);
--#
CREATE INDEX t1a14 ON t1(a14);
--#
CREATE INDEX t1a15 ON t1(a15);
--#
CREATE INDEX t1a16 ON t1(a16);
--#
CREATE INDEX t1a17 ON t1(a17);
--#
CREATE INDEX t1a18 ON t1(a18);
--#
CREATE INDEX t1a19 ON t1(a19);
--#
CREATE INDEX t1a20 ON t1(a20);
--#
CREATE INDEX t1a21 ON t1(a21);
--#
CREATE INDEX t1a22 ON t1(a22);
--#
CREATE INDEX t1a23 ON t1(a23);
--#
CREATE INDEX t1a24 ON t1(a24);
--#
CREATE INDEX t1a25 ON t1(a25);
--#
CREATE INDEX t1a26 ON t1(a26);
--#
CREATE INDEX t1a27 ON t1(a27);
--#
CREATE INDEX t1a28 ON t1(a28);
--#
CREATE INDEX t1a29 ON t1(a29);
--#
CREATE INDEX t1a30 ON t1(a30);
--#
CREATE INDEX t1a31 ON t1(a31);
--#
CREATE INDEX t1a32 ON t1(a32);
--#
CREATE INDEX t1a33 ON t1(a33);
--#
CREATE INDEX t1a34 ON t1(a34);
--#
CREATE INDEX t1a35 ON t1(a35);
--#
CREATE INDEX t1a36 ON t1(a36);
--#
CREATE INDEX t1a37 ON t1(a37);
--#
CREATE INDEX t1a38 ON t1(a38);
--#
CREATE INDEX t1a39 ON t1(a39);
--#
CREATE INDEX t1a40 ON t1(a40);
--#
CREATE INDEX t1a41 ON t1(a41);
--#
CREATE INDEX t1a42 ON t1(a42);
--#
CREATE INDEX t1a43 ON t1(a43);
--#
CREATE INDEX t1a44 ON t1(a44);
--#
CREATE INDEX t1a45 ON t1(a45);
--#
CREATE INDEX t1a46 ON t1(a46);
--#
CREATE INDEX t1a47 ON t1(a47);
--#
CREATE INDEX t1a48 ON t1(a48);
--#
CREATE INDEX t1a49 ON t1(a49);
--#
CREATE INDEX t1a50 ON t1(a50);
--#
CREATE INDEX t1a51 ON t1(a51);
--#
CREATE INDEX t1a52 ON t1(a52);
--#
CREATE INDEX t1a53 ON t1(a53);
--#
CREATE INDEX t1a54 ON t1(a54);
--#
CREATE INDEX t1a55 ON t1(a55);
--#
CREATE INDEX t1a56 ON t1(a56);
--#
CREATE INDEX t1a57 ON t1(a57);
--#
CREATE INDEX t1a58 ON t1(a58);
--#
CREATE INDEX t1a59 ON t1(a59);
--#
CREATE INDEX t1a60 ON t1(a60);
--#
CREATE INDEX t1a61 ON t1(a61);
--#
CREATE INDEX t1a62 ON t1(a62);
--#
CREATE INDEX t1a63 ON t1(a63);
--#
CREATE INDEX x01x ON x01(b01);
--#
CREATE INDEX x02x ON x02(b02);
--#
CREATE INDEX x03x ON x03(b03);
--#
CREATE INDEX x04x ON x04(b04);
--#
CREATE INDEX x05x ON x05(b05);
--#
CREATE INDEX x06x ON x06(b06);
--#
CREATE INDEX x07x ON x07(b07);
--#
CREATE INDEX x08x ON x08(b08);
--#
CREATE INDEX x09x ON x09(b09);
--#
CREATE INDEX x10x ON x10(b10);
--#
CREATE INDEX x11x ON x11(b11);
--#
CREATE INDEX x12x ON x12(b12);
--#
CREATE INDEX x13x ON x13(b13);
--#
CREATE INDEX x14x ON x14(b14);
--#
CREATE INDEX x15x ON x15(b15);
--#
CREATE INDEX x16x ON x16(b16);
--#
CREATE INDEX x17x ON x17(b17);
--#
CREATE INDEX x18x ON x18(b18);
--#
CREATE INDEX x19x ON x19(b19);
--#
CREATE INDEX x20x ON x20(b20);
--#
CREATE INDEX x21x ON x21(b21);
--#
CREATE INDEX x22x ON x22(b22);
--#
CREATE INDEX x23x ON x23(b23);
--#
CREATE INDEX x24x ON x24(b24);
--#
CREATE INDEX x25x ON x25(b25);
--#
CREATE INDEX x26x ON x26(b26);
--#
CREATE INDEX x27x ON x27(b27);
--#
CREATE INDEX x28x ON x28(b28);
--#
CREATE INDEX x29x ON x29(b29);
--#
CREATE INDEX x30x ON x30(b30);
--#
CREATE INDEX x31x ON x31(b31);
--#
CREATE INDEX x32x ON x32(b32);
--#
CREATE INDEX x33x ON x33(b33);
--#
CREATE INDEX x34x ON x34(b34);
--#
CREATE INDEX x35x ON x35(b35);
--#
CREATE INDEX x36x ON x36(b36);
--#
CREATE INDEX x37x ON x37(b37);
--#
CREATE INDEX x38x ON x38(b38);
--#
CREATE INDEX x39x ON x39(b39);
--#
CREATE INDEX x40x ON x40(b40);
--#
CREATE INDEX x41x ON x41(b41);
--#
CREATE INDEX x42x ON x42(b42);
--#
CREATE INDEX x43x ON x43(b43);
--#
CREATE INDEX x44x ON x44(b44);
--#
CREATE INDEX x45x ON x45(b45);
--#
CREATE INDEX x46x ON x46(b46);
--#
CREATE INDEX x47x ON x47(b47);
--#
CREATE INDEX x48x ON x48(b48);
--#
CREATE INDEX x49x ON x49(b49);
--#
CREATE INDEX x50x ON x50(b50);
--#
CREATE INDEX x51x ON x51(b51);
--#
CREATE INDEX x52x ON x52(b52);
--#
CREATE INDEX x53x ON x53(b53);
--#
CREATE INDEX x54x ON x54(b54);
--#
CREATE INDEX x55x ON x55(b55);
--#
CREATE INDEX x56x ON x56(b56);
--#
CREATE INDEX x57x ON x57(b57);
--#
CREATE INDEX x58x ON x58(b58);
--#
CREATE INDEX x59x ON x59(b59);
--#
CREATE INDEX x60x ON x60(b60);
--#
CREATE INDEX x61x ON x61(b61);
--#
CREATE INDEX x62x ON x62(b62);
--#
CREATE INDEX x63x ON x63(b63);
--#
INSERT INTO sqlite_stat1(tbl,idx,stat) VALUES
  ('t1','t1a01','172800 14400'),
  ('t1','t1a02','172800 13293'),
  ('t1','t1a03','172800 12343'),
  ('t1','t1a04','172800 11520'),
  ('t1','t1a05','172800 10800'),
  ('t1','t1a06','172800 10165'),
  ('t1','t1a07','172800 9600'),
  ('t1','t1a08','172800 9095'),
  ('t1','t1a09','172800 8640'),
  ('t1','t1a10','172800 8229'),
  ('t1','t1a11','172800 7855'),
  ('t1','t1a12','172800 7514'),
  ('t1','t1a13','172800 7200'),
  ('t1','t1a14','172800 6912'),
  ('t1','t1a15','172800 6647'),
  ('t1','t1a16','172800 6400'),
  ('t1','t1a17','172800 6172'),
  ('t1','t1a18','172800 5959'),
  ('t1','t1a19','172800 5760'),
  ('t1','t1a20','172800 5575'),
  ('t1','t1a21','172800 5400'),
  ('t1','t1a22','172800 5237'),
  ('t1','t1a23','172800 5083'),
  ('t1','t1a24','172800 4938'),
  ('t1','t1a25','172800 4800'),
  ('t1','t1a26','172800 4671'),
  ('t1','t1a27','172800 4548'),
  ('t1','t1a28','172800 4431'),
  ('t1','t1a29','172800 4320'),
  ('t1','t1a30','172800 4215'),
  ('t1','t1a31','172800 4115'),
  ('t1','t1a32','172800 4019'),
  ('t1','t1a33','172800 6172'),
  ('t1','t1a34','172800 5959'),
  ('t1','t1a35','172800 5760'),
  ('t1','t1a36','172800 5575'),
  ('t1','t1a37','172800 5400'),
  ('t1','t1a38','172800 5237'),
  ('t1','t1a39','172800 5083'),
  ('t1','t1a40','172800 4938'),
  ('t1','t1a41','172800 4800'),
  ('t1','t1a42','172800 4671'),
  ('t1','t1a43','172800 4548'),
  ('t1','t1a44','172800 4431'),
  ('t1','t1a45','172800 4320'),
  ('t1','t1a46','172800 4215'),
  ('t1','t1a47','172800 4115'),
  ('t1','t1a48','172800 4019'),
  ('t1','t1a49','172800 6172'),
  ('t1','t1a50','172800 5959'),
  ('t1','t1a51','172800 5760'),
  ('t1','t1a52','172800 5575'),
  ('t1','t1a53','172800 5400'),
  ('t1','t1a54','172800 5237'),
  ('t1','t1a55','172800 5083'),
  ('t1','t1a56','172800 4938'),
  ('t1','t1a57','172800 4800'),
  ('t1','t1a58','172800 4671'),
  ('t1','t1a59','172800 4548'),
  ('t1','t1a60','172800 4431'),
  ('t1','t1a61','172800 4320'),
  ('t1','t1a62','172800 4215'),
  ('t1','t1a63','172800 4115'),
  ('x01','x01x','80 2'),
  ('x02','x02x','120 2'),
  ('x03','x03x','160 2'),
  ('x04','x04x','20 2'),
  ('x05','x05x','24 2'),
  ('x06','x06x','32 2'),
  ('x07','x07x','36 2'),
  ('x08','x08x','40 2'),
  ('x09','x09x','44 2'),
  ('x10','x10x','48 2'),
  ('x11','x11x','52 2'),
  ('x12','x12x','56 2'),
  ('x13','x13x','60 2'),
  ('x14','x14x','64 2'),
  ('x15','x15x','72 2'),
  ('x16','x16x','80 2'),
  ('x17','x17x','80 2'),
  ('x18','x18x','120 2'),
  ('x19','x19x','160 2'),
  ('x20','x20x','20 2'),
  ('x21','x21x','24 2'),
  ('x22','x22x','32 2'),
  ('x23','x23x','36 2'),
  ('x24','x24x','40 2'),
  ('x25','x25x','44 2'),
  ('x26','x26x','48 2'),
  ('x27','x27x','52 2'),
  ('x28','x28x','56 2'),
  ('x29','x29x','60 2'),
  ('x30','x30x','64 2'),
  ('x31','x31x','72 2'),
  ('x32','x32x','80 2'),
  ('x33','x33x','80 2'),
  ('x34','x34x','120 2'),
  ('x35','x35x','160 2'),
  ('x36','x36x','20 2'),
  ('x37','x37x','24 2'),
  ('x38','x38x','32 2'),
  ('x39','x39x','36 2'),
  ('x40','x40x','40 2'),
  ('x41','x41x','44 2'),
  ('x42','x42x','48 2'),
  ('x43','x43x','52 2'),
  ('x44','x44x','56 2'),
  ('x45','x45x','60 2'),
  ('x46','x46x','64 2'),
  ('x47','x47x','72 2'),
  ('x48','x48x','80 2'),
  ('x49','x49x','80 2'),
  ('x50','x50x','120 2'),
  ('x51','x51x','160 2'),
  ('x52','x52x','20 2'),
  ('x53','x53x','24 2'),
  ('x54','x54x','32 2'),
  ('x55','x55x','36 2'),
  ('x56','x56x','40 2'),
  ('x57','x57x','44 2'),
  ('x58','x58x','48 2'),
  ('x59','x59x','52 2'),
  ('x60','x60x','56 2'),
  ('x61','x61x','60 2'),
  ('x62','x62x','64 2'),
  ('x63','x63x','72 2');
--#
EXPLAIN QUERY PLAN
  SELECT c01, c02, c03
    FROM t1, x01, x02, x03
   WHERE a01=b01 AND a02=b02 AND a03=b03;
--#
EXPLAIN QUERY PLAN
  SELECT c01, c02, c03, c04
    FROM t1, x01, x02, x03, x04
   WHERE a01=b01 AND a02=b02 AND a03=b03 AND a04=b04;
--#
EXPLAIN QUERY PLAN
  SELECT c01, c02, c03, c04, c05
    FROM t1, x01, x02, x03, x04, x05
   WHERE a01=b01 AND a02=b02 AND a03=b03 AND a04=b04 AND a05=b05;
--#
EXPLAIN QUERY PLAN
  SELECT c01, c02, c03, c04, c05, c06
    FROM t1, x01, x02, x03, x04, x05, x06
   WHERE a01=b01 AND a02=b02 AND a03=b03 AND a04=b04 AND a05=b05
     AND a06=b06;
--#
EXPLAIN QUERY PLAN
  SELECT c01, c02, c03, c04, c05, c06, c07
    FROM t1, x01, x02, x03, x04, x05, x06, x07
   WHERE a01=b01 AND a02=b02 AND a03=b03 AND a04=b04 AND a05=b05
     AND a06=b06 AND a07=b07;
--#
EXPLAIN QUERY PLAN
  SELECT c01, c02, c03, c04, c05, c06, c07, c08
    FROM t1, x01, x02, x03, x04, x05, x06, x07, x08
   WHERE a01=b01 AND a02=b02 AND a03=b03 AND a04=b04 AND a05=b05
     AND a06=b06 AND a07=b07 AND a08=b08;
--#
EXPLAIN QUERY PLAN
  SELECT c01, c02, c03, c04, c05, c06, c07, c08,
         c09, c10, c11, c12, c13, c14, c15, c16,
         c17, c18, c19, c20, c21, c22, c23, c24,
         c25, c26, c27, c28, c29, c30, c31, c32
    FROM t1, x01, x02, x03, x04, x05, x06, x07, x08,
             x09, x10, x11, x12, x13, x14, x15, x16,
             x17, x18, x19, x20, x21, x22, x23, x24,
             x25, x26, x27, x28, x29, x30, x31, x32
   WHERE a01=b01 AND a02=b02 AND a03=b03 AND a04=b04 AND a05=b05 AND a06=b06
     AND a07=b07 AND a08=b08 AND a09=b09 AND a10=b10 AND a11=b11 AND a12=b12
     AND a13=b13 AND a14=b14 AND a15=b15 AND a16=b16 AND a17=b17 AND a18=b18
     AND a19=b19 AND a20=b20 AND a21=b21 AND a22=b22 AND a23=b23 AND a24=b24
     AND a25=b25 AND a26=b26 AND a27=b27 AND a28=b28 AND a29=b29 AND a30=b30
     AND a31=b31 AND a32=b32;
--#
EXPLAIN QUERY PLAN
  SELECT c01, c02, c03, c04, c05, c06, c07, c08,
         c09, c10, c11, c12, c13, c14, c15, c16,
         c17, c18, c19, c20, c21, c22, c23, c24,
         c25, c26, c27, c28, c29, c30, c31, c32,
         c33, c34, c35, c36, c37, c38, c39, c40,
         c41, c42, c43, c44, c45, c46, c47, c48,
         c49, c50, c51, c52, c53, c54, c55, c56,
         c57, c58, c59, c60, c61, c62, c63
    FROM t1, x01, x02, x03, x04, x05, x06, x07, x08,
             x09, x10, x11, x12, x13, x14, x15, x16,
             x17, x18, x19, x20, x21, x22, x23, x24,
             x25, x26, x27, x28, x29, x30, x31, x32,
             x33, x34, x35, x36, x37, x38, x39, x40,
             x41, x42, x43, x44, x45, x46, x47, x48,
             x49, x50, x51, x52, x53, x54, x55, x56,
             x57, x58, x59, x60, x61, x62, x63
   WHERE a01=b01 AND a02=b02 AND a03=b03 AND a04=b04 AND a05=b05 AND a06=b06
     AND a07=b07 AND a08=b08 AND a09=b09 AND a10=b10 AND a11=b11 AND a12=b12
     AND a13=b13 AND a14=b14 AND a15=b15 AND a16=b16 AND a17=b17 AND a18=b18
     AND a19=b19 AND a20=b20 AND a21=b21 AND a22=b22 AND a23=b23 AND a24=b24
     AND a25=b25 AND a26=b26 AND a27=b27 AND a28=b28 AND a29=b29 AND a30=b30
     AND a31=b31 AND a32=b32 AND a33=b33 AND a34=b34 AND a35=b35 AND a36=b36
     AND a37=b37 AND a38=b38 AND a39=b39 AND a40=b40 AND a41=b41 AND a42=b42
     AND a43=b43 AND a44=b44 AND a45=b45 AND a46=b46 AND a47=b47 AND a48=b48
     AND a49=b49 AND a50=b50 AND a51=b51 AND a52=b52 AND a53=b53 AND a54=b54
     AND a55=b55 AND a56=b56 AND a57=b57 AND a58=b58 AND a59=b59 AND a60=b60
     AND a61=b61 AND a62=b62 AND a63=b63;
--#
PRAGMA table_info(dbstat);
--#
PRAGMA table_info=dbstat;
--#
CREATE VIRTUAL TABLE temp.stat USING dbstat;
--#
SELECT * FROM stat;
--#
SELECT name, path, pageno, pagetype, ncell, payload, unused, mx_payload
      FROM stat;
--#
CREATE TABLE t3(a PRIMARY KEY, b);
--#
INSERT INTO t3(rowid, a, b) VALUES(2, a_string(111), a_string(222));
--#
INSERT INTO t3 SELECT a_string(110+rowid), a_string(221+rowid) FROM t3
   ORDER BY rowid;
--#
SELECT name, path, pageno, pagetype, ncell, payload, unused, mx_payload
    FROM stat WHERE name != 'sqlite_schema' ORDER BY name;
--#
SELECT * FROM dbstat WHERE aggregate=TRUE ORDER BY name;
--#
UPDATE t3 SET a=a||hex(randomblob(700));
--#
SELECT pageno FROM stat EXCEPT SELECT pageno-1 FROM stat;
--#
DROP TABLE t3; VACUUM;
--#
CREATE INDEX i4 ON t4(x);
--#
INSERT INTO t4(rowid, x) VALUES(2, a_string(7777));
--#
SELECT *, '|' FROM dbstat WHERE aggregate=TRUE ORDER BY name;
--#
CREATE INDEX i5 ON t5(x);
--#
SELECT name, path, pageno, pagetype, ncell, payload, unused, mx_payload
    FROM stat WHERE name = 't5' OR name = 'i5';
--#
CREATE TABLE tx(y);
--#
CREATE VIRTUAL TABLE temp.stat USING dbstat(aux1);
--#
CREATE TABLE aux1.t1(x);
--#
INSERT INTO t1 VALUES(zeroblob(1513));
--#
INSERT INTO t1 VALUES(zeroblob(1514));
--#
SELECT name, path, pageno, pagetype, ncell, payload, unused, mx_payload
    FROM stat WHERE name = 't1';
--#
SELECT name, quote(path), pageno, quote(pagetype), ncell, payload,
         unused, mx_payload, '|' FROM dbstat('main',1);
--#
SELECT name, quote(path), pageno, quote(pagetype), ncell, payload,
         unused, mx_payload, '|' FROM dbstat('aux1',1);
--#
ATTACH 'test.db2' AS '123';
--#
PRAGMA "123".auto_vacuum = OFF;
--#
CREATE TABLE "123".x1(a, b);
--#
SELECT * FROM dbstat('123');
--#
SELECT * FROM dbstat(123);
--#
CREATE VIRTUAL TABLE x2 USING dbstat('123');
--#
CREATE VIRTUAL TABLE x3 USING dbstat(123);
--#
SELECT * FROM x3;
--#
DETACH 123;
--#
DROP TABLE x2;
--#
ATTACH 'test.db2' AS '123corp';
--#
SELECT * FROM dbstat('123corp');
--#
CREATE VIRTUAL TABLE x2 USING dbstat('123corp');
--#
CREATE VIRTUAL TABLE st4 USING dbstat;
--#
SELECT * FROM st4 WHERE st4.aggregate = NULL;
--#
SELECT aggregate=1 FROM st4 WHERE aggregate = 5
--#
SELECT * FROM st4 WHERE name = NULL;
--#
SELECT * FROM st4 WHERE schema = NULL;
--#
DROP TABLE dbstat;
--#
CREATE VIRTUAL TABLE temp.s2 USING dbstat(mainx);
--#
SELECT * FROM dbstat(123corp);
--#
CREATE VIRTUAL TABLE x3 USING dbstat(123corp);
--#
CREATE TABLE dbstat(x, y);
--#
DROP TABLE nosuchdb.dbstat;
--#
INSERT INTO t1(rowid, a, b) VALUES(2, 2, 3);
--#
INSERT INTO t1(rowid, a, b) VALUES(3, 4, 5);
--#
SELECT name, path, pageno, pagetype, ncell, payload, unused, mx_payload
      FROM stat WHERE name = 'i1';
--#
SELECT name, path, pageno, pagetype, ncell, payload, unused, mx_payload
      FROM stat WHERE name = 'sqlite_schema';
--#
CREATE TABLE t1(a, b UNIQUE);
--#
INSERT INTO t1 VALUES(1, randomblob(500));
--#
INSERT INTO t1 VALUES(randomblob(500), 1);
--#
INSERT INTO t1 VALUES(2, randomblob(250));
--#
INSERT INTO t1 VALUES(randomblob(250), 2);
--#
CREATE VIRTUAL TABLE sss USING dbstat;
--#
SELECT count(*) FROM sss
--#
SELECT * FROM sss
--#
SELECT randomblob(5000)
--#
CREATE TABLE t1(a integer primary key, b INTEGER NOT NULL)
--#
PRAGMA temp_store = file;
--#
INSERT INTO t1 SELECT a+1, b+1 FROM t1;
--#
INSERT INTO t1 SELECT a+2, b+2 FROM t1;
--#
INSERT INTO t1 SELECT a+4, b+4 FROM t1
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<30)
  SELECT stmtrand()%10 FROM c
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<30)
  SELECT stmtrand(0)%10 FROM c
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<30)
  SELECT stmtrand(1)%10 FROM c
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<30)
  SELECT stmtrand(x)%10 FROM c
--#
SELECT count(*) FROM sqlite_stmt WHERE NOT busy;
--#
SELECT count(*) FROM sqlite_stmt WHERE mem>5000;
--#
SELECT * FROM sqlite_stmt WHERE NOT busy;
--#
SELECT mem, sql FROM sqlite_stmt
--#
CREATE TABLE t1(
    a INT,
    b INTEGER,
    c BLOB,
    d TEXT,
    e REAL
  ) STRICT;
--#
SELECT strict FROM pragma_table_list('t1');
--#
INSERT INTO t1(a, b) VALUES(1,2),('3','4'),(5.0, 6.0),(null,null);
--#
INSERT INTO t1(c) VALUES(x'313233'), (NULL);
--#
SELECT typeof(c), c FROM t1;
--#
INSERT INTO t1(d) VALUES('xyz'),(4),(5.5),(NULL);
--#
SELECT typeof(d), d FROM t1;
--#
INSERT INTO t1(e) VALUES(1),(2.5),('3'),('4.5'),(6.0),(NULL);
--#
SELECT typeof(e), e FROM t1;
--#
CREATE TABLE t4(
      a INT AS (b*2) VIRTUAL,
      b INT AS (c*2) STORED,
      c INT PRIMARY KEY
    ) STRICT;
--#
INSERT INTO t4(c) VALUES(1);
--#
CREATE TABLE csv_import_table (
    "debit" TEXT,
    "credit" TEXT
  );
--#
INSERT INTO csv_import_table VALUES ('', '250.00');
--#
CREATE TABLE IF NOT EXISTS transactions (
      debit REAL,
      credit REAL,
      amount REAL GENERATED ALWAYS AS (ifnull(credit, 0.0) - ifnull(debit, 0.0))
  ) STRICT;
--#
INSERT INTO transactions
  SELECT
      nullif(debit, '') AS debit,
      nullif(credit, '') AS credit
  FROM csv_import_table;
--#
SELECT * FROM transactions;
--#
CREATE TABLE t1(x REAL, y REAL AS (x)) STRICT;
--#
INSERT INTO t1 VALUES(5),(4611686018427387904);
--#
CREATE TABLE t1(a) STRICT;
--#
CREATE TABLE t1(a PRIMARY KEY) STRICT, WITHOUT ROWID;
--#
CREATE TABLE t1(a PRIMARY KEY) WITHOUT ROWID, STRICT;
--#
CREATE TABLE t1(a BANJO PRIMARY KEY) WITHOUT ROWID, STRICT;
--#
CREATE TABLE t1(a TEXT PRIMARY KEY, b INT, c INTEGER, d REAL, e BLOB, f DATE) strict;
--#
CREATE TABLE t1(a TEXT PRIMARY KEY, b INT, c INTEGER, d REAL, e BLOB, f TEXT(50)) WITHOUT ROWID, STRICT;
--#
INSERT INTO t1(b) VALUES('xyz');
--#
INSERT INTO t1(c) VALUES('xyz');
--#
INSERT INTO t1(d) VALUES(x'3142536475');
--#
INSERT INTO t1(e) VALUES('xyz');
--#
INSERT INTO t1(a) VALUES(1.2);
--#
INSERT INTO t1(a) VALUES(x'313233');
--#
INSERT INTO t1(b) VALUES(1.2);
--#
INSERT INTO t1(b) VALUES(x'313233');
--#
INSERT INTO t1(c) VALUES('456');
--#
INSERT INTO t1(d) VALUES(x'4567');
--#
INSERT INTO t1(e) VALUES(x'3456');
--#
ALTER TABLE t4 ADD COLUMN d VARCHAR;
--#
ALTER TABLE t4 ADD COLUMN d;
--#
CREATE TABLE t1(
    a INT,
    b INTEGER,
    c TEXT,
    d REAL,
    e BLOB
  ) STRICT;
--#
CREATE TABLE t1nn(
    a INT NOT NULL,
    b INTEGER NOT NULL,
    c TEXT NOT NULL,
    d REAL NOT NULL,
    e BLOB NOT NULL
  ) STRICT;
--#
CREATE TABLE t2(a,b,c,d,e);
--#
INSERT INTO t1(a,b,c,d,e) VALUES(1,1,'one',1.0,x'b1'),(2,2,'two',2.25,x'b2b2b2');
--#
UPDATE sqlite_schema SET rootpage=(SELECT rootpage FROM sqlite_schema WHERE name='t1');
--#
PRAGMA quick_check('t1');
--#
UPDATE t2 SET a=2.5 WHERE b=2;
--#
UPDATE t2 SET a='xyz' WHERE b=2;
--#
UPDATE t2 SET a=x'445566' WHERE b=2;
--#
PRAGMA quick_check('t1nn');
--#
UPDATE t2 SET a=2 WHERE b=2;
--#
UPDATE t2 SET b=2.5 WHERE a=2;
--#
UPDATE t2 SET b='two' WHERE a=2;
--#
UPDATE t2 SET b=x'b0b1b2b3b4' WHERE a=2;
--#
UPDATE t2 SET b=NULL WHERE a=2;
--#
UPDATE t2 SET b=2 WHERE a=2;
--#
UPDATE t2 SET c=9 WHERE a=2;
--#
UPDATE t2 SET c=9.5 WHERE a=2;
--#
UPDATE t2 SET c=x'b0b1b2b3b4' WHERE a=2;
--#
UPDATE t2 SET c='two' WHERE a=2;
--#
UPDATE t2 SET d=9 WHERE a=2;
--#
UPDATE t2 SET d='nine' WHERE a=2;
--#
UPDATE t2 SET d=x'b0b1b2b3b4' WHERE a=2;
--#
UPDATE t2 SET d=2.5 WHERE a=2;
--#
UPDATE t2 SET e=9 WHERE a=2;
--#
UPDATE t2 SET e=9.5 WHERE a=2;
--#
UPDATE t2 SET e='hello' WHERE a=2;
--#
CREATE TABLE t2(a INT, b ANY) STRICT;
--#
INSERT INTO t2(a,b) VALUES(1,2),(3,4.5),(5,'six'),(7,x'8888'),(9,NULL);
--#
CREATE TABLE t1(id ANY PRIMARY KEY, x TEXT);
--#
INSERT INTO t1 VALUES(1,2),('three','four'),(x'5555','six'),(NULL,'eight');
--#
UPDATE sqlite_schema SET sql=(sql||'STRICT') WHERE name='t1';
--#
CREATE TABLE t2(a BLOB);
--#
WITH s(i) AS (
    SELECT 1 UNION ALL SELECT i+1 FROM s WHERE i<100
  ) INSERT INTO t2 SELECT randomblob(500) FROM s;
--#
UPDATE t2 SET a=randomblob(499);
--#
UPDATE t2 SET a=randomblob(498);
--#
CREATE TABLE t8(a TEXT, b INT);
--#
SELECT (SELECT 0 FROM (SELECT * FROM t1)) AS x WHERE x;
--#
SELECT (SELECT 0 FROM (SELECT * FROM (SELECT 0))) AS x WHERE x;
--#
INSERT INTO t1 VALUES(1),(1),(1);
--#
SELECT (SELECT DISTINCT x FROM t1 ORDER BY +x LIMIT 1 OFFSET 100) FROM t1;
--#
SELECT (SELECT DISTINCT x FROM t1 ORDER BY +x LIMIT 1 OFFSET 0) FROM t1;
--#
SELECT (SELECT DISTINCT x FROM t1 ORDER BY +x LIMIT 1 OFFSET 1) FROM t1;
--#
SELECT (SELECT DISTINCT x FROM t1 ORDER BY +x LIMIT 1 OFFSET 2) FROM t1;
--#
CREATE TABLE t1(aa TEXT, bb INT, cc TEXT);
--#
CREATE INDEX x11 on t1(bb);
--#
CREATE INDEX x12 on t1(aa);
--#
CREATE TABLE t2(aa TEXT, xx INT);
--#
INSERT INTO sqlite_stat1(tbl, idx, stat) VALUES('t1', 'x11', '156789 28');
--#
INSERT INTO sqlite_stat1(tbl, idx, stat) VALUES('t1', 'x12', '156789 1');
--#
CREATE TABLE blob(
    rid INTEGER PRIMARY KEY,
    size INT,
    uuid TEXT
  );
--#
CREATE TABLE delta(
    rid INTEGER PRIMARY KEY,
    srcid INT
  );
--#
CREATE INDEX delta_i1 ON delta(srcid);
--#
CREATE TABLE t1(ix INT, rx REAL, bx BLOB, tx TEXT, ax);
--#
INSERT INTO t1 VALUES(1,1.0,x'31','x',NULL);
--#
WITH c(a) AS (SELECT 'y' UNION SELECT tx FROM t1) SELECT affinity(a) FROM c;
--#
WITH c(a) AS (SELECT tx FROM t1 UNION SELECT 'y') SELECT affinity(a) FROM c;
--#
WITH c(a) AS (SELECT 2 UNION SELECT tx FROM t1) SELECT affinity(a) FROM c;
--#
WITH c(a) AS (SELECT tx FROM t1 UNION SELECT 2) SELECT affinity(a) FROM c;
--#
WITH c(a) AS (SELECT 2.0 UNION SELECT tx FROM t1) SELECT affinity(a) FROM c;
--#
WITH c(a) AS (SELECT tx FROM t1 UNION SELECT 2.0) SELECT affinity(a) FROM c;
--#
WITH c(a) AS (SELECT null UNION SELECT tx FROM t1) SELECT affinity(a) FROM c;
--#
WITH c(a) AS (SELECT tx FROM t1 UNION SELECT null) SELECT affinity(a) FROM c;
--#
WITH c(a) AS (SELECT x'32' UNION SELECT tx FROM t1) SELECT affinity(a) FROM c;
--#
WITH c(a) AS (SELECT tx FROM t1 UNION SELECT x'32') SELECT affinity(a) FROM c;
--#
WITH c(a) AS (SELECT 3 UNION SELECT ix FROM t1) SELECT affinity(a) FROM c;
--#
WITH c(a) AS (SELECT ix FROM t1 UNION SELECT 3) SELECT affinity(a) FROM c;
--#
WITH c(a) AS (SELECT 3.0 UNION SELECT ix FROM t1) SELECT affinity(a) FROM c;
--#
WITH c(a) AS (SELECT ix FROM t1 UNION SELECT 3.0) SELECT affinity(a) FROM c;
--#
WITH c(a) AS (SELECT '3' UNION SELECT ix FROM t1) SELECT affinity(a) FROM c;
--#
WITH c(a) AS (SELECT ix FROM t1 UNION SELECT '3') SELECT affinity(a) FROM c;
--#
WITH c(a) AS (SELECT x'32' UNION SELECT ix FROM t1) SELECT affinity(a) FROM c;
--#
WITH c(a) AS (SELECT ix FROM t1 UNION SELECT x'32') SELECT affinity(a) FROM c;
--#
WITH c(a) AS (SELECT 4 UNION SELECT rx FROM t1) SELECT affinity(a) FROM c;
--#
WITH c(a) AS (SELECT rx FROM t1 UNION SELECT 4) SELECT affinity(a) FROM c;
--#
WITH c(a) AS (SELECT '4' UNION SELECT rx FROM t1) SELECT affinity(a) FROM c;
--#
WITH c(a) AS (SELECT rx FROM t1 UNION SELECT '4') SELECT affinity(a) FROM c;
--#
WITH c(a) AS (SELECT null UNION SELECT rx FROM t1) SELECT affinity(a) FROM c;
--#
WITH c(a) AS (SELECT rx FROM t1 UNION SELECT null) SELECT affinity(a) FROM c;
--#
WITH c(a) AS (SELECT x'b4' UNION SELECT rx FROM t1) SELECT affinity(a) FROM c;
--#
WITH c(a) AS (SELECT rx FROM t1 UNION SELECT x'b4') SELECT affinity(a) FROM c;
--#
INSERT INTO t1 VALUES(7,8);
--#
INSERT INTO t2 VALUES(3,9);
--#
INSERT INTO t2 VALUES(5,25);
--#
INSERT INTO t2 VALUES(7,49);
--#
SELECT a, (SELECT y FROM t2 WHERE x=a) FROM t1 WHERE b<8
--#
UPDATE t1 SET b=b+(SELECT y FROM t2 WHERE x=a);
--#
SELECT b FROM t1 WHERE EXISTS(SELECT * FROM t2 WHERE y=a)
--#
SELECT b FROM t1 WHERE NOT EXISTS(SELECT * FROM t2 WHERE y=a)
--#
SELECT a, x FROM t1, t2 WHERE t1.a = (SELECT x);
--#
SELECT a, x FROM t2, t1 WHERE t1.a = (SELECT x);
--#
SELECT count(*) FROM t1 WHERE a > (SELECT count(*) FROM t2);
--#
SELECT (y*2)>b FROM t1, t2 WHERE a=x;
--#
SELECT a FROM t1 WHERE (SELECT (y*2)>b FROM t2 WHERE a=x);
--#
SELECT (SELECT a), b FROM t1;
--#
SELECT * FROM (SELECT (SELECT a), b FROM t1);
--#
SELECT * FROM (SELECT (SELECT sum(a) FROM t1));
--#
CREATE TABLE t5 (val int, period text PRIMARY KEY);
--#
INSERT INTO t5 VALUES(5, '2001-3');
--#
INSERT INTO t5 VALUES(10, '2001-4');
--#
INSERT INTO t5 VALUES(15, '2002-1');
--#
INSERT INTO t5 VALUES(5, '2002-2');
--#
INSERT INTO t5 VALUES(10, '2002-3');
--#
INSERT INTO t5 VALUES(15, '2002-4');
--#
INSERT INTO t5 VALUES(10, '2003-1');
--#
INSERT INTO t5 VALUES(5, '2003-2');
--#
INSERT INTO t5 VALUES(25, '2003-3');
--#
INSERT INTO t5 VALUES(5, '2003-4');
--#
SELECT period, vsum
    FROM (SELECT 
      a.period,
      (select sum(val) from t5 where period between a.period and '2002-4') vsum
      FROM t5 a where a.period between '2002-1' and '2002-4')
    WHERE vsum < 45 ;
--#
SELECT period, vsum from
      (select a.period,
      (select sum(val) from t5 where period between a.period and '2002-4') vsum
    FROM t5 a where a.period between '2002-1' and '2002-4') 
    WHERE vsum < 45 ;
--#
SELECT (SELECT 10);
--#
INSERT INTO t3 VALUES(3, 1);
--#
SELECT * FROM t3 WHERE a IN (SELECT b FROM t3);
--#
CREATE TABLE t3(a TEXT);
--#
INSERT INTO t3 VALUES('10');
--#
SELECT a IN (10.0, 20) FROM t3;
--#
INSERT INTO t3 VALUES('XX');
--#
SELECT count(*) FROM t3 WHERE a IN (SELECT 'XX')
--#
INSERT INTO t4 VALUES('10.0');
--#
SELECT * FROM t4 WHERE x IN (SELECT a FROM t3);
--#
CREATE INDEX t4i ON t4(x);
--#
EXPLAIN QUERY PLAN
    SELECT * FROM t4 WHERE x IN (SELECT a FROM t3);
--#
CREATE VIEW v1 AS SELECT b FROM t1 WHERE a>0;
--#
CREATE TABLE t2(p,q);
--#
INSERT INTO t2 VALUES(2,9);
--#
SELECT * FROM v1 WHERE EXISTS(SELECT * FROM t2 WHERE p=v1.b);
--#
SELECT * FROM v1 WHERE EXISTS(SELECT 1);
--#
SELECT (SELECT t1.a) FROM t1;
--#
SELECT a, (SELECT b) FROM t1 GROUP BY a;
--#
SELECT a, (SELECT d FROM t2 WHERE a=c) FROM t1 GROUP BY a;
--#
SELECT max(a), (SELECT d FROM t2 WHERE a=c) FROM t1;
--#
SELECT a, (SELECT (SELECT d FROM t2 WHERE a=c)) FROM t1 GROUP BY a;
--#
SELECT a, (SELECT count(*) FROM t2 WHERE a=c) FROM t1;
--#
CREATE TABLE t34(x,y);
--#
INSERT INTO t34 VALUES(106,4), (107,3), (106,5), (107,5);
--#
SELECT a.x, avg(a.y)
      FROM t34 AS a
     GROUP BY a.x
     HAVING NOT EXISTS( SELECT b.x, avg(b.y)
                          FROM t34 AS b
                         GROUP BY b.x
                         HAVING avg(a.y) > avg(b.y));
--#
SELECT a.x, avg(a.y) AS avg1
      FROM t34 AS a
     GROUP BY a.x
     HAVING NOT EXISTS( SELECT b.x, avg(b.y) AS avg2
                          FROM t34 AS b
                         GROUP BY b.x
                         HAVING avg1 > avg2);
--#
SELECT
       a.x,
       avg(a.y),
       NOT EXISTS ( SELECT b.x, avg(b.y)
                      FROM t34 AS b
                      GROUP BY b.x
                     HAVING avg(a.y) > avg(b.y)),
       EXISTS ( SELECT c.x, avg(c.y)
                  FROM t34 AS c
                  GROUP BY c.x
                 HAVING avg(a.y) > avg(c.y))
      FROM t34 AS a
     GROUP BY a.x
     ORDER BY a.x;
--#
CREATE TABLE t35a(x); INSERT INTO t35a VALUES(1),(2),(3);
--#
CREATE TABLE t35b(y); INSERT INTO t35b VALUES(98), (99);
--#
SELECT max((SELECT avg(y) FROM t35b)) FROM t35a;
--#
SELECT max((SELECT count(y) FROM t35b)) FROM t35a;
--#
SELECT max((SELECT count() FROM t35b)) FROM t35a;
--#
SELECT max((SELECT a FROM (SELECT count(y) AS a FROM t35b))) FROM t35a;
--#
SELECT (SELECT a FROM t1);
--#
CREATE TABLE t3(a PRIMARY KEY);
--#
INSERT INTO t3 VALUES((SELECT max(a) FROM t3)+1)
--#
INSERT INTO t4 VALUES('one',1);
--#
INSERT INTO t4 VALUES('two',2);
--#
INSERT INTO t4 VALUES('three',3);
--#
INSERT INTO t4 VALUES('four',4);
--#
INSERT INTO t5 VALUES(1,11);
--#
INSERT INTO t5 VALUES(2,22);
--#
INSERT INTO t5 VALUES(3,33);
--#
INSERT INTO t5 VALUES(4,44);
--#
SELECT b FROM t5 WHERE a IN 
       (SELECT callcnt(y)+0 FROM t4 WHERE x='two')
--#
SELECT x FROM t4 WHERE 1 IN (SELECT callcnt(count(*)) FROM t5 WHERE a=y)
--#
SELECT x FROM t4 WHERE 1 IN (SELECT callcnt(count(*)) FROM t5 WHERE a=1)
--#
CREATE TABLE t7(c7);
--#
CREATE TABLE t8(c8);
--#
INSERT INTO t8 VALUES(100);
--#
INSERT INTO t8 VALUES(200);
--#
INSERT INTO t8 VALUES(300);
--#
CREATE TABLE t9(c9);
--#
INSERT INTO t9 VALUES(10000);
--#
INSERT INTO t9 VALUES(20000);
--#
INSERT INTO t9 VALUES(30000);
--#
SELECT (SELECT c7+c8 FROM t7) FROM t8;
--#
SELECT (SELECT max(c7)+c8 FROM t7) FROM t8;
--#
SELECT (SELECT c7+max(c8) FROM t8) FROM t7
--#
SELECT (SELECT max(c7)+max(c8) FROM t8) FROM t7
--#
SELECT (SELECT c8 FROM t8 WHERE rowid=max(c7)) FROM t7
--#
SELECT (SELECT (SELECT max(c7+c8+c9) FROM t9) FROM t8) FROM t7
--#
SELECT (SELECT (SELECT c7+max(c8+c9) FROM t9) FROM t8) FROM t7
--#
SELECT (SELECT (SELECT max(c7)+c8+c9 FROM t9) FROM t8) FROM t7
--#
SELECT (SELECT (SELECT c7+max(c8)+c9 FROM t9) FROM t8) FROM t7
--#
SELECT (SELECT (SELECT c7+c8+max(c9) FROM t9) FROM t8) FROM t7
--#
SELECT (SELECT (SELECT max(c7)+max(c8)+max(c9) FROM t9) FROM t8) FROM t7
--#
SELECT max((SELECT count(x) FROM t35b)) FROM t35a;
--#
SELECT max((SELECT a FROM (SELECT count(x) AS a FROM t35b))) FROM t35a;
--#
INSERT INTO t5 VALUES(3, 5);
--#
INSERT INTO t4 VALUES(1, 1);
--#
INSERT INTO t4 VALUES(2, 3);
--#
INSERT INTO t4 VALUES(3, 6);
--#
INSERT INTO t4 VALUES(4, 10);
--#
INSERT INTO t4 VALUES(5, 15);
--#
SELECT * 
  FROM (SELECT * FROM t4 ORDER BY a LIMIT -1 OFFSET 1) 
  LIMIT (SELECT a FROM t5)
--#
CREATE TABLE t1 (id INTEGER PRIMARY KEY, data TEXT);
--#
INSERT INTO t1(id,data) VALUES(9,'nine-a');
--#
INSERT INTO t1(id,data) VALUES(10,'ten-a');
--#
INSERT INTO t1(id,data) VALUES(11,'eleven-a');
--#
CREATE TABLE t2 (id INTEGER PRIMARY KEY, data TEXT);
--#
INSERT INTO t2(id,data) VALUES(9,'nine-b');
--#
INSERT INTO t2(id,data) VALUES(10,'ten-b');
--#
INSERT INTO t2(id,data) VALUES(11,'eleven-b');
--#
SELECT id FROM (
    SELECT id,data FROM (
       SELECT * FROM t1 UNION ALL SELECT * FROM t2
    )
    WHERE id=10 ORDER BY data
  );
--#
SELECT data FROM (
     SELECT 'dummy', data FROM (
       SELECT data FROM t1 UNION ALL SELECT data FROM t1
     ) ORDER BY data
  );
--#
CREATE TABLE t3(id INTEGER, data TEXT);
--#
CREATE TABLE t4(id INTEGER, data TEXT);
--#
INSERT INTO t3 VALUES(4, 'a'),(2,'c');
--#
INSERT INTO t4 VALUES(3, 'b'),(1,'d');
--#
SELECT data, id FROM (
    SELECT id, data FROM (
       SELECT * FROM t3 UNION ALL SELECT * FROM t4
    ) ORDER BY data
  );
--#
INSERT INTO t1 VALUES('ALFKI');
--#
INSERT INTO t1 VALUES('ANATR');
--#
CREATE INDEX t2y ON t2 (y);
--#
INSERT INTO t2 VALUES('ANATR', '1997-08-08 00:00:00');
--#
INSERT INTO t2 VALUES('ALFKI', '1997-08-25 00:00:00');
--#
SELECT ( SELECT y FROM t2 WHERE x = y ORDER BY y, z) FROM t1;
--#
INSERT INTO t3 VALUES(1,1);
--#
INSERT INTO t3 VALUES(3,27);
--#
INSERT INTO t3 VALUES(5,125);
--#
INSERT INTO t3 VALUES(7,343);
--#
SELECT a FROM t1
     WHERE b IN (SELECT x+1 FROM (SELECT DISTINCT f/(a*a) AS x FROM t3));
--#
SELECT a FROM t1
     WHERE +b=(SELECT x+1 FROM (SELECT DISTINCT f/(a*a) AS x FROM t3));
--#
SELECT a FROM t1
     WHERE b=(SELECT x+1 FROM (SELECT DISTINCT f/(a*a) AS x FROM t3));
--#
SELECT a FROM t1
     WHERE +b=(SELECT x+1 FROM 
                 (SELECT DISTINCT f/d AS x FROM t2 JOIN t3 ON d*a=f))
--#
SELECT a FROM t1
     WHERE b=(SELECT x+1 FROM 
                 (SELECT DISTINCT f/d AS x FROM t2 JOIN t3 ON d*a=f))
--#
SELECT * FROM t1 WHERE a = (SELECT count(*) FROM t1)
--#
SELECT * FROM t1 WHERE a = (SELECT * FROM t1)
--#
SELECT b from t1 where a = (SELECT a FROM t1 WHERE b=2)
--#
SELECT b from t1 where a = (SELECT a FROM t1 WHERE b=4)
--#
SELECT b from t1 where a = (SELECT a FROM t1 WHERE b=6)
--#
SELECT b from t1 where a = (SELECT a FROM t1 WHERE b=8)
--#
SELECT b FROM t1
       WHERE a = (SELECT a FROM t1 UNION SELECT b FROM t1 ORDER BY 1);
--#
SELECT b from t1 where a = coalesce((SELECT a FROM t1 WHERE b=5),1)
--#
INSERT INTO t2 VALUES(3,8);
--#
INSERT INTO t2 VALUES(4,16);
--#
SELECT y from t2 
    WHERE x = (SELECT sum(b) FROM t1 where a notnull) - (SELECT sum(a) FROM t1)
--#
DELETE FROM t2 WHERE x < 0.5*(SELECT max(x) FROM t2)
--#
SELECT x FROM t2 ORDER BY x
--#
SELECT (SELECT a FROM t1 ORDER BY a), (SELECT a FROM t1 ORDER BY a DESC)
--#
SELECT 1 IN (SELECT a FROM t1 ORDER BY a);
--#
SELECT 2 IN (SELECT a FROM t1 ORDER BY a DESC);
--#
CREATE TABLE t3(x int);
--#
INSERT INTO t3 SELECT a FROM t1 UNION ALL SELECT b FROM t1;
--#
INSERT INTO t3 SELECT b FROM t1;
--#
SELECT sum(x) FROM (SELECT x FROM t3 ORDER BY x LIMIT 2);
--#
SELECT sum(x) FROM (SELECT x FROM t3 ORDER BY x DESC LIMIT 2);
--#
SELECT (SELECT x FROM t3 ORDER BY x);
--#
SELECT (SELECT x FROM t3 ORDER BY x DESC);
--#
SELECT (SELECT x FROM t3 ORDER BY x LIMIT 1);
--#
SELECT (SELECT x FROM t3 ORDER BY x DESC LIMIT 1);
--#
SELECT (SELECT x FROM t3 ORDER BY x LIMIT 1 OFFSET 2);
--#
SELECT (SELECT x FROM t3 ORDER BY x DESC LIMIT 1 OFFSET 2);
--#
SELECT x FROM t3 WHERE x IN
       (SELECT x FROM t3 ORDER BY x DESC LIMIT 1 OFFSET 2);
--#
CREATE TABLE t4(a TEXT, b TEXT);
--#
INSERT INTO t4 VALUES('a','1');
--#
INSERT INTO t4 VALUES('b','2');
--#
INSERT INTO t4 VALUES('c','3');
--#
SELECT a FROM t4 WHERE b IN (SELECT b FROM t4 ORDER BY b);
--#
SELECT a FROM t4 WHERE b IN (SELECT b FROM t4 ORDER BY b LIMIT 1);
--#
SELECT a FROM t4 WHERE b IN (SELECT b FROM t4 ORDER BY b DESC LIMIT 1);
--#
CREATE TABLE t1(t text, b blob)
--#
SELECT ifnull(substr(NULL,1,1),'nil')
--#
SELECT ifnull(substr(NULL,1),'nil')
--#
SELECT ifnull(substr('abcdefg',NULL,1),'nil')
--#
SELECT ifnull(substring('abcdefg',NULL),'nil')
--#
SELECT ifnull(substr('abcdefg',1,NULL),'nil')
--#
SELECT test_getsubtype('hello');
--#
SELECT test_getsubtype(test_setsubtype('hello',123));
--#
SELECT typeof(test_setsubtype('hello',123));
--#
SELECT test_setsubtype('hello',123);
--#
CREATE TABLE t1(a); INSERT INTO t1 VALUES ('x');
--#
CREATE VIEW t2(b) AS SELECT json(TRUE);
--#
CREATE TABLE t3(b); INSERT INTO t3 VALUES(json(TRUE));
--#
SELECT * FROM t3, t1 WHERE NOT json_quote(b);
--#
SELECT * FROM t2, t1 WHERE NOT json_quote(b);
--#
WITH t4(a) AS MATERIALIZED (SELECT json(1)) SELECT subtype(a) FROM t4;
--#
WITH t4(a) AS NOT MATERIALIZED (SELECT json(1)) SELECT subtype(a) FROM t4;
--#
INSERT INTO t0 VALUES ('1');
--#
CREATE VIEW v0(c0) AS SELECT CASE WHEN 1 THEN json_patch('1', '1') END 
                        FROM t0 GROUP BY t0.c0;
--#
SELECT * FROM v0 WHERE json_quote(v0.c0) != '1';
--#
SELECT *, json_quote(y) FROM (SELECT +json('1') AS y);
--#
SELECT *, json_quote(y) FROM (SELECT +json('1') AS y)
   WHERE json_quote(y)='"1"';
--#
WITH t400(id,j) AS (VALUES
    (1,'{a:{x:1,y:2},b:{x:3,y:4}}'),
    (2,'not json')
  )
  SELECT id, subtype(if(json_valid(j,6),j->'a')) FROM t400;
--#
INSERT INTO aux.t2 VALUES('a', 'b');
--#
PRAGMA schema_version = 450;
--#
PRAGMA main.journal_mode = wal;
--#
CREATE TABLE t0(a INTEGER PRIMARY KEY, b TEXT);
--#
WITH s(i) AS ( SELECT 1 UNION ALL SELECT i+1 FROM s WHERE i<400) 
  INSERT INTO t0 SELECT i, hex(randomblob(50)) FROM s;
--#
CREATE TABLE dir(f, t, imin, imax);
--#
DROP TABLE s1;
--#
CREATE VIRTUAL TABLE temp.s1 USING swarmvtab('SELECT * FROM dir');
--#
SELECT count(*) FROM s1 WHERE rowid<50;
--#
SELECT count(*) FROM s1 a, s1 b WHERE b.rowid<=200;
--#
SELECT count(*) FROM s1 a, s1 b, s1 c 
  WHERE a.rowid=b.rowid AND b.rowid=c.rowid;
--#
ATTACH 'test.db1' AS aux;
--#
INSERT INTO aux.t1 VALUES(1, NULL);
--#
INSERT INTO aux.t1 VALUES(2, NULL);
--#
INSERT INTO aux.t1 VALUES(9, NULL);
--#
CREATE VIRTUAL TABLE temp.xyz USING swarmvtab(
    'VALUES
        (''test.db1'', ''t1'', 1, 10),
        (''test.db2'', ''t1'', 11, 20)
    ', 'fetch_db'
  );
--#
SELECT * FROM s1 WHERE rowid BETWEEN 1 AND 100;
--#
SELECT * FROM s1 WHERE rowid BETWEEN 101 AND 200;
--#
SELECT * FROM s1 WHERE rowid BETWEEN 201 AND 300;
--#
CREATE VIRTUAL TABLE temp.x1 USING swarmvtab('SELECT * FROMdir');
--#
CREATE VIRTUAL TABLE temp.x1 USING swarmvtab('SELECT * FROMdir', 'fetchdb');
--#
CREATE VIRTUAL TABLE temp.xyz USING swarmvtab(
    'VALUES
        (''test.db1'', ''t1'', 1, 10),
        (''test.db2'', ''t1'', 11, 20)
    ', 'fetch_db_no_such_function'
  );
--#
SELECT * FROM xyz
--#
DELETE FROM t0 WHERE rowid<=200
--#
DROP TABLE t15
--#
DROP TABLE t25;
--#
CREATE TABLE t25(x, y, z PRIMARY KEY);
--#
CREATE TABLE t1(filename, tablename, istart, iend);
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<99)
  INSERT INTO t1 SELECT printf('test%03d.db',x),'t2',x*1000,x*1000+999 FROM c;
--#
CREATE VIRTUAL TABLE temp.v1 USING swarmvtab(
    'SELECT * FROM t1', 'create_database'
  );
--#
SELECT b FROM v1 WHERE a=3875;
--#
SELECT b FROM v1 WHERE a BETWEEN 3999 AND 4000 ORDER BY a;
--#
SELECT b FROM v1 WHERE a>=99998;
--#
CREATE TEMP TABLE swarm(id, tbl, minval, maxval);
--#
SELECT b FROM s WHERE a<10;
--#
SELECT b FROM s WHERE (b%10)=0;
--#
DROP TABLE IF EXISTS swarm;
--#
CREATE TEMP TABLE swarm(file, tbl, minval, maxval, ctx);
--#
DROP TABLE IF EXISTS s
--#
SELECT a FROM xyz
--#
CREATE VIRTUAL TABLE temp.xyz USING swarmvtab(
        'VALUES
        ("test.db1", "t1", 1, 10),
        ("test.db2", "t1", 11, 20)
        ', 'fetch_db'
    );
--#
CREATE TABLE xyz(x, y, z);
--#
ATTACH 'test.db2' AS aux1;
--#
INSERT INTO t1 VALUES(1,9999);
--#
SELECT x, y FROM t1;
--#
PRAGMA fullfsync=OFF;
--#
CREATE TABLE db2.t2(x,y);
--#
PRAGMA main.synchronous=on;
--#
PRAGMA db2.synchronous=on;
--#
PRAGMA main.synchronous=full;
--#
PRAGMA db2.synchronous=full;
--#
PRAGMA main.synchronous=off;
--#
PRAGMA db2.synchronous=off;
--#
PRAGMA main.synchronous = NORMAL
--#
PRAGMA main.synchronous
--#
PRAGMA main.synchronous = OFF
--#
PRAGMA main.synchronous = FULL
--#
PRAGMA main.synchronous=off
--#
PRAGMA temp.cache_size = 10;
--#
CREATE TABLE temp.tt(a, b);
--#
INSERT INTO tt VALUES(randomblob(500), randomblob(600));
--#
INSERT INTO tt SELECT randomblob(500), randomblob(600) FROM tt;
--#
CREATE TABLE t1(a, b, c, PRIMARY KEY(a));
--#
INSERT INTO t1 VALUES('abc', 'def', 'ghi');
--#
ATTACH 'test.db2' AS 'aux';
--#
INSERT INTO t1 VALUES(randomblob(10000), randomblob(10000));
--#
SELECT length(a) + length(b) FROM t1;
--#
INSERT INTO t2 VALUES('y');
--#
INSERT INTO t1 VALUES('jkl', 'mno', 'pqr');
--#
INSERT INTO t1 VALUES(randomblob(10000), 0, 0);
--#
UPDATE t2 SET x = 2;
--#
DELETE FROM t1 WHERE length(a)>3;
--#
SELECT *, '|' FROM generate_series WHERE start=1 AND stop=9 AND step=2;
--#
PRAGMA table_xinfo(generate_series);
--#
SELECT *, '|' FROM generate_series(0) LIMIT 5;
--#
SELECT * FROM generate_series(1,9,2);
--#
SELECT * FROM generate_series(1,9);
--#
SELECT * FROM generate_series(1,10) WHERE step=3;
--#
SELECT * FROM generate_series(0,32,5) ORDER BY rowid DESC;
--#
SELECT rowid, * FROM generate_series(0,32,5) ORDER BY value DESC;
--#
SELECT rowid, * FROM generate_series(0,32,5) ORDER BY +value DESC;
--#
CREATE VIEW v1(a,b) AS VALUES(1,2),(3,4);
--#
CREATE VIEW v2(x) AS SELECT value FROM generate_series(1,5);
--#
CREATE TABLE t0(x);
--#
INSERT INTO t0(x) VALUES(123),(456),(789);
--#
SELECT * FROM t0 ORDER BY x;
--#
INSERT INTO t1(x) VALUES(2),(3);
--#
SELECT *, '|' FROM t1, generate_series(1,x) ORDER BY 1, 2
--#
SELECT *, '|' FROM (SELECT x FROM t1) AS y, generate_series(1,y.x)
  ORDER BY 1, 2;
--#
SELECT * FROM generate_series(0) LIMIT 5;
--#
SELECT DISTINCT value FROM generate_series(1,x), t1 ORDER BY 1;
--#
SELECT * FROM main.generate_series(1,4)
--#
SELECT * FROM temp.generate_series(1,4)
--#
CREATE TABLE aux1.t1(a,b,c);
--#
SELECT * FROM aux1.generate_series(1,4)
--#
SELECT * FROM (generate_series(1,5,2)) AS x LIMIT 10;
--#
SELECT value
    FROM generate_series(60,73,6)
   WHERE value=66;
--#
SELECT value
    FROM generate_series(73,60,-6)
   WHERE value=67;
--#
SELECT value FROM generate_series(1,10) WHERE value<5.5;
--#
SELECT value FROM generate_series(1,10) WHERE value<5.0;
--#
SELECT value FROM generate_series(1,10) WHERE value<=5.5;
--#
SELECT value FROM generate_series(1,10) WHERE value<=5.0;
--#
SELECT value FROM generate_series(1,10) WHERE value>5.5;
--#
SELECT value FROM generate_series(1,10) WHERE value>5.0;
--#
SELECT value FROM generate_series(1,10) WHERE value>=5.5;
--#
SELECT value FROM generate_series(1,10) WHERE value>=5.0;
--#
SELECT value FROM generate_series(10,1,-1) WHERE value<5.5;
--#
SELECT value FROM generate_series(10,1,-1) WHERE value<5.0;
--#
SELECT value FROM generate_series(10,1,-1) WHERE value<=5.5;
--#
SELECT value FROM generate_series(10,1,-1) WHERE value<=5.0;
--#
SELECT value FROM generate_series(10,1,-1) WHERE value>5.5;
--#
SELECT value FROM generate_series(10,1,-1) WHERE value>5.0;
--#
SELECT value FROM generate_series(10,1,-1) WHERE value>=5.5;
--#
SELECT value FROM generate_series(10,1,-1) WHERE value>=5.0;
--#
SELECT value FROM generate_series(1,10) WHERE value==5.5;
--#
SELECT value FROM generate_series(1,10) WHERE value==5.0;
--#
SELECT * FROM generate_series WHERE start IN (1,7) AND stop=20 AND step=10
  ORDER BY +1;
--#
CREATE TABLE t600(a INTEGER PRIMARY KEY, b TEXT);
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<100)
    INSERT INTO t600(a,b) SELECT x, printf('(%03d)',x) FROM c;
--#
SELECT b FROM t600 WHERE a IN generate_series(2,52,10);
--#
SELECT * FROM (
    SELECT * FROM generate_series(1,10)
    UNION ALL
    SELECT * FROM generate_series(101,104)
  ) LIMIT 10 OFFSET 5;
--#
SELECT * FROM (
    SELECT * FROM generate_series(1,10)
    UNION ALL
    SELECT * FROM generate_series(101,104)
  ) LIMIT -1 OFFSET 5;
--#
SELECT * FROM (
    SELECT * FROM generate_series(1,10)
    UNION ALL
    SELECT * FROM generate_series(101,104)
  ) LIMIT -1 OFFSET 0;
--#
select 1 as c_0
    from        
    generate_series(1, 1) as ref_3
    where (ref_3.value) in (select 1);
--#
CREATE TABLE t1(value INT);
--#
INSERT INTO t1 VALUES (1),(2),(3);
--#
SELECT t1.value, t2.value
    FROM t1 RIGHT JOIN generate_series(1,3,1) AS t2 USING(value);
--#
SELECT *, '|' FROM generate_series LIMIT 5;
--#
SELECT *, '|' FROM generate_series(value) LIMIT 5;
--#
CREATE VIRTUAL TABLE t1 USING generate_series;
--#
SELECT * FROM generate_series(1,9,2,11);
--#
SELECT * FROM v1(55);
--#
SELECT * FROM v1();
--#
SELECT * FROM v2(55);
--#
SELECT * FROM v2();
--#
SELECT * FROM t0(55) ORDER BY x;
--#
WITH w0 AS (SELECT * FROM t0)
  INSERT INTO t0(x) SELECT * FROM w0()
--#
ALTER TABLE generate_series ADD COLUMN col2;
--#
ALTER TABLE generate_series RENAME TO flubber;
--#
ALTER TABLE generate_series RENAME  start TO flubber;
--#
ALTER TABLE generate_series DROP COLUMN start;
--#
ALTER TABLE pragma_compile_options ADD COLUMN col2;
--#
ALTER TABLE pragma_compile_options RENAME TO flubber;
--#
ALTER TABLE pragma_compile_options RENAME  start TO flubber;
--#
ALTER TABLE pragma_compile_options DROP COLUMN start;
--#
CREATE TABLE t16(x DEFAULT(max(1)));
--#
INSERT INTO t16(x) VALUES(123);
--#
SELECT rowid, x FROM t16;
--#
DROP TABLE t16;
--#
CREATE TABLE t16(x DEFAULT(abs(1)));
--#
INSERT INTO t16(rowid) VALUES(4);
--#
CREATE TABLE t2(x TEXT, y TEXT);
--#
INSERT INTO t2(x,y) VALUES(3,4);
--#
CREATE TABLE t3 AS
    SELECT a AS p, coalesce(y,a) AS q FROM t1 LEFT JOIN t2 ON a=x;
--#
SELECT p, q, '|' FROM t3 ORDER BY p;
--#
CREATE TABLE t19 AS SELECT * FROM sqlite_master;
--#
SELECT name FROM t19 ORDER BY name;
--#
CREATE TABLE t16(x DEFAULT(avg(1)));
--#
INSERT INTO t16(rowid) VALUES(123);
--#
CREATE TABLE t16(x DEFAULT(count()));
--#
CREATE TABLE t16(x DEFAULT(string_agg('x',',')));
--#
INSERT INTO t16 DEFAULT VALUES;
--#
CREATE TABLE t1 AS SELECT zeroblob(2e20);
--#
CREATE TABLE test1 (
      one varchar(10),
      two text
    )
--#
SELECT sql FROM sqlite_master WHERE type!='meta'
--#
SELECT name, tbl_name, type FROM sqlite_master WHERE type!='meta'
--#
SELECT name, tbl_name, type from sqlite_master WHERE type!='meta'
--#
SELECT * FROM sqlite_master WHERE type!='meta'
--#
CREATE TABLE "create" (f1 int)
--#
DROP TABLE "create"
--#
SELECT name FROM "sqlite_master" WHERE type!='meta'
--#
CREATE TABLE test1("f1 ho" int)
--#
SELECT name as "X" FROM sqlite_master WHERE type!='meta'
--#
DROP TABLE "TEST1"
--#
CREATE TABLE TEST2(one text)
--#
CREATE TABLE sqlite_master(two text)
--#
DROP TABLE test2; SELECT name FROM sqlite_master WHERE type!='meta'
--#
CREATE TABLE test2(one text)
--#
CREATE INDEX test3 ON test2(one)
--#
CREATE TABLE test3(two text)
--#
DROP INDEX test3
--#
DROP TABLE test2; DROP TABLE test3
--#
SELECT sql FROM sqlite_master WHERE type=='table'
--#
CREATE TABLE BIG(xyz foo)
--#
CREATE TABLE biG(xyz foo)
--#
CREATE TABLE bIg(xyz foo)
--#
CREATE TABLE Big(xyz foo)
--#
DROP TABLE big
--#
pragma vdbe_trace=on
--#
EXPLAIN CREATE TABLE test1(f1 int)
--#
CREATE TABLE test1(f1 int)
--#
EXPLAIN DROP TABLE test1
--#
CREATE TABLE 'Spaces In This Name!'(x int)
--#
INSERT INTO 'spaces in this name!' VALUES(1)
--#
CREATE TABLE weird(
      desc text,
      asc text,
      key int,
      [14_vac] boolean,
      fuzzy_dog_12 varchar(10),
      begin blob,
      end clob
    )
--#
INSERT INTO weird VALUES('a','b',9,0,'xyz','hi','y''all');
--#
SELECT * FROM weird;
--#
CREATE TABLE savepoint(release);
--#
INSERT INTO savepoint(release) VALUES(10);
--#
UPDATE savepoint SET release = 5;
--#
SELECT release FROM savepoint;
--#
CREATE TABLE "t3""xyz"(a,b,c);
--#
INSERT INTO [t3"xyz] VALUES(1,2,3);
--#
SELECT * FROM [t3"xyz];
--#
SELECT sql FROM sqlite_master WHERE name='t4"abc'
--#
CREATE TABLE t10("col.1" [char.3]);
--#
CREATE TABLE t11 AS SELECT * FROM t10;
--#
SELECT sql FROM sqlite_master WHERE name = 't11';
--#
CREATE TABLE t12(
      a INTEGER,
      b VARCHAR(10),
      c VARCHAR(1,10),
      d VARCHAR(+1,-10),
      e VARCHAR (+1,-10),
      f "VARCHAR (+1,-10, 5)",
      g BIG INTEGER
    );
--#
CREATE TABLE t13 AS SELECT * FROM t12;
--#
SELECT sql FROM sqlite_master WHERE name = 't13';
--#
CREATE TABLE t7(
       a integer primary key,
       b number(5,10),
       c character varying (8),
       d VARCHAR(9),
       e clob,
       f BLOB,
       g Text,
       h
    );
--#
SELECT typeof(a), typeof(b), typeof(c), typeof(d),
           typeof(e), typeof(f), typeof(g), typeof(h)
    FROM t7 LIMIT 1;
--#
SELECT typeof(a+b), typeof(a||b), typeof(c+d), typeof(c||d)
    FROM t7 LIMIT 1;
--#
CREATE TABLE t8 AS SELECT b, h, a as i, (SELECT f FROM t7) as j FROM t7;
--#
CREATE TABLE t8 AS SELECT b, h, a as i, f as j FROM t7;
--#
SELECT sql FROM sqlite_master WHERE tbl_name = 't8'
--#
CREATE TABLE tablet8(
       a integer primary key,
       tm text DEFAULT CURRENT_TIME,
       dt text DEFAULT CURRENT_DATE,
       dttm text DEFAULT CURRENT_TIMESTAMP
    );
--#
SELECT * FROM tablet8;
--#
CREATE TABLE test2(two text default 'hi')
--#
CREATE TABLE "test2" (two)
--#
CREATE TABLE IF NOT EXISTS test2(x,y)
--#
CREATE TABLE IF NOT EXISTS test2(x UNIQUE, y TEXT PRIMARY KEY)
--#
DROP TABLE test009
--#
DROP TABLE IF EXISTS test009
--#
DROP TABLE IF EXISTS sqlite_master
--#
CREATE TABLE t5 AS SELECT * FROM no_such_table;
--#
CREATE TABLE t6(a,b,a);
--#
CREATE TABLE t6(a varchar(100), b blob, a integer);
--#
CREATE TABLE t6(a REFERENCES t4(a) NOT NULL);
--#
CREATE TABLE t6(a REFERENCES t4(a) MATCH PARTIAL);
--#
CREATE TABLE t6(a REFERENCES t4 MATCH FULL ON DELETE SET NULL NOT NULL);
--#
CREATE TABLE t6(a REFERENCES t4 MATCH FULL ON UPDATE SET DEFAULT DEFAULT 1);
--#
CREATE TABLE t6(a NOT NULL NOT DEFERRABLE INITIALLY IMMEDIATE);
--#
CREATE TABLE t6(a NOT NULL DEFERRABLE INITIALLY DEFERRED);
--#
CREATE TABLE t6(a,
      FOREIGN KEY (a) REFERENCES t4(b) DEFERRABLE INITIALLY DEFERRED
    );
--#
CREATE TABLE t6(a,b,c,
      FOREIGN KEY (b,c) REFERENCES t4(x,y) MATCH PARTIAL
        ON UPDATE SET NULL ON DELETE CASCADE DEFERRABLE INITIALLY DEFERRED
    );
--#
CREATE TABLE t6(a,b,c,
      FOREIGN KEY (b,c) REFERENCES t4(x)
    );
--#
CREATE TABLE t6(a,b,c,
      FOREIGN KEY (b,c) REFERENCES t4(x,y,z)
    );
--#
CREATE TABLE t6(a,b, c REFERENCES t4(x,y));
--#
CREATE TABLE t6(a,b,c,
      FOREIGN KEY (b,x) REFERENCES t4(x,y)
    );
--#
CREATE TABLE t6(a,b,c,
      FOREIGN KEY (x,b) REFERENCES t4(x,y)
    );
--#
DROP TABLE IF EXISTS sqlite_stat1;
--#
DROP TABLE IF EXISTS sqlite_stat2;
--#
SELECT name FROM sqlite_master WHERE name GLOB 'sqlite_stat*';
--#
CREATE INDEX t ON t0(a);
--#
UPDATE sqlite_master SET sql='CREATE TABLE a.b(a UNIQUE';
--#
DROP TABLE IF EXISTS t99;
--#
SELECT * FROM tablet8 LIMIT 1
--#
CREATE TABLE t9(a, b, c)
--#
CREATE TABLE aux.t1(a, b, c)
--#
INSERT INTO t1 VALUES(1,2,3),(2,3,4);
--#
SELECT c FROM t1 WHERE a IN (1,2) ORDER BY b;
--#
CREATE TABLE without(x INTEGER PRIMARY KEY, without TEXT);
--#
INSERT INTO without VALUES(1, 'xyzzy'), (2, 'fizzle');
--#
SELECT * FROM without WHERE without='xyzzy';
--#
CREATE TABLE t1(a,b) WITHOUT rowid;
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY AUTOINCREMENT,b) WITHOUT rowid;
--#
CREATE TABLE t1(a,b) WITHOUT unknown2;
--#
SELECT _rowid_, * FROM t1;
--#
SELECT oid, * FROM t1;
--#
INSERT INTO t1 VALUES(1,2),(2,NULL),(3,'xyz');
--#
SELECT quote( add_i(2, 3) );
--#
SELECT quote( add_r(2, 3) );
--#
SELECT quote( add_t(2, 3) );
--#
SELECT quote( add_b(2, 3) );
--#
SELECT quote( add_a(2, 3) );
--#
SELECT quote( add_i(2.2, 3.3) );
--#
SELECT quote( add_r(2.2, 3.3) );
--#
SELECT quote( add_t(2.2, 3.3) );
--#
SELECT quote( add_b(2.2, 3.3) );
--#
SELECT quote( add_a(2.2, 3.3) );
--#
SELECT quote( ret_i(2.5) );
--#
SELECT quote( ret_r(2.5) );
--#
SELECT quote( ret_t(2.5) );
--#
SELECT quote( ret_b(2.5) );
--#
SELECT quote( ret_a(2.5) );
--#
SELECT quote( ret_i('2.5') );
--#
SELECT quote( ret_r('2.5') );
--#
SELECT quote( ret_t('2.5') );
--#
SELECT quote( ret_b('2.5') );
--#
SELECT quote( ret_a('2.5') );
--#
SELECT quote( ret_i('abc') );
--#
SELECT quote( ret_r('abc') );
--#
SELECT quote( ret_t('abc') );
--#
SELECT quote( ret_b('abc') );
--#
SELECT quote( ret_a('abc') );
--#
SELECT quote( ret_i(X'616263') );
--#
SELECT quote( ret_r(X'616263') );
--#
SELECT quote( ret_t(X'616263') );
--#
SELECT quote( ret_b(X'616263') );
--#
SELECT quote( ret_a(X'616263') );
--#
INSERT INTO t1 VALUES(10,20)
--#
INSERT INTO t1 SELECT a*2, b*2 FROM t1;
--#
INSERT INTO t1 SELECT a*2+1, b*2+1 FROM t1;
--#
INSERT INTO t1 SELECT a*2+3, b*2+3 FROM t1;
--#
INSERT INTO t1 VALUES(99,510)
--#
CREATE TABLE t3(a,b,c)
--#
SELECT typeof(a), typeof(b), typeof(c) FROM t3
--#
INSERT INTO t1 VALUES(30,NULL)
--#
SELECT typeof(ret_str())
--#
SELECT typeof(ret_dbl())
--#
SELECT typeof(ret_int())
--#
SELECT r1(10)
--#
SELECT r1(100)
--#
SELECT * FROM t1 WHERE b IS NULL
--#
SELECT concat('a', b, 'z') FROM t1 WHERE b is NULL
--#
INSERT INTO t4 VALUES(1)
--#
INSERT INTO t4 VALUES(2)
--#
INSERT INTO t4 VALUES(3)
--#
INSERT INTO t4 VALUES(4)
--#
INSERT INTO t4 VALUES(5)
--#
INSERT INTO t4 VALUES(6)
--#
INSERT INTO t4 VALUES(7)
--#
INSERT INTO t4 VALUES('one');
--#
INSERT INTO t4 VALUES('two')
--#
INSERT INTO t4 VALUES('three')
--#
BEGIN ; COMMIT
--#
INSERT INTO t4 VALUES('two');
--#
INSERT INTO t4 VALUES('four')
--#
INSERT INTO t4 VALUES('A');
--#
INSERT INTO t4 VALUES('B')
--#
INSERT INTO t4 VALUES('C')
--#
INSERT INTO t4 VALUES('five')
--#
CREATE TABLE t5(x BLOB)
--#
SELECT typeof(x) FROM t5
--#
INSERT INTO t5 VALUES(@x);
--#
SELECT typeof(x) FROM t5;
--#
INSERT INTO t5 VALUES(@y);
--#
SELECT hex(x), typeof(x) FROM t5
--#
CREATE TABLE t1(a); INSERT INTO t1 VALUES(1),(2),(3);
--#
SELECT quote(@def), typeof(@def)
--#
SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3
--#
SELECT closedb(),func1() UNION ALL SELECT 20,30 UNION ALL SELECT 30,40
--#
SELECT 1 2 3;
--#
CREATE TABLE t1 (a PRIMARY KEY, b, c);
--#
CREATE TABLE t2 (a, b, c);
--#
PRAGMA temp_store = 'memory';
--#
INSERT INTO t1
    SELECT CASE WHEN y IS NULL THEN test_error('oops', 11) ELSE y END
      FROM t2;
--#
INSERT INTO t1 SELECT * FROM t2
--#
INSERT INTO t1 VALUES(1, int2str(1));
--#
INSERT INTO t1 VALUES(2, int2str(1));
--#
INSERT INTO t1 VALUES(3, int2str(1));
--#
WITH c(x) AS ( VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<100 ) 
    INSERT INTO t2 SELECT x, int2str(x) FROM c;
--#
UPDATE t1 SET b=int2str(2);
--#
SELECT b=int2str(2) FROM t1
--#
UPDATE t2 SET b=int2str(a+1);
--#
PRAGMA cache_size = -100;
--#
WITH c(x) AS ( VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<100 ) 
    INSERT INTO t1 SELECT x, int2str(x) FROM c;
--#
INSERT INTO t1 VALUES(10001, int2str(1001) || int2str(1001) || int2str(1001));
--#
SELECT b FROM t1 WHERE a = 10001;
--#
UPDATE t1 SET a = randomblob(99)
--#
WITH x(i) AS (SELECT 1 UNION ALL SELECT i+1 FROM x WHERE i<100)
          INSERT INTO t1 SELECT randomblob(100), randomblob(100) FROM x;
--#
UPDATE t1 SET a = randomblob(99);
--#
UPDATE t1 SET a = randomblob(98) WHERE (rowid%10)==0;
--#
UPDATE t1 SET a = randomblob(97) WHERE (rowid%5)==0;
--#
WITH x(i) AS (SELECT 1 UNION ALL SELECT i+1 FROM x WHERE i<50)
    INSERT INTO t1 SELECT randomblob(100), randomblob(100) FROM x;
--#
CREATE TEMPORARY TABLE t2(x,y);
--#
SELECT name FROM sqlite_master WHERE type='index';
--#
SELECT y FROM t2 WHERE x=1;
--#
INSERT INTO t2 VALUES(10,20);
--#
INSERT INTO t2 VALUES(9,8,7);
--#
CREATE TEMP TABLE t2(x unique,y);
--#
CREATE TABLE t2(x unique, y);
--#
CREATE TEMP TABLE mask(a,b,c)
--#
CREATE INDEX mask ON t2(x);
--#
SELECT y FROM t2 WHERE x=3
--#
INSERT INTO t8 VALUES('xyzzy');
--#
SELECT * FROM t8;
--#
CREATE TEMP TABLE tbl2(a, b);
--#
SELECT * FROM tbl
--#
CREATE TEMP TABLE tbl(a, b);
--#
INSERT INTO t2 VALUES(8,9,0);
--#
SELECT * FROM main.t2;
--#
SELECT name FROM main.sqlite_master WHERE type='table';
--#
DROP TABLE t2;     -- should drop TEMP
--#
SELECT * FROM t2;  -- data should be from MAIN
--#
DROP TABLE t2;     -- drops TEMP.T2
--#
SELECT * FROM t2;  -- uses MAIN.T2
--#
CREATE TEMP TABLE t9(x,y);
--#
INSERT INTO t9 VALUES(1,2);
--#
SELECT * FROM t9;
--#
INSERT INTO t8 VALUES('hello');
--#
SELECT * FROM t8,t9;
--#
ATTACH 'test2.db' AS two;
--#
CREATE TEMP TABLE two.abc(x,y);
--#
SELECT * FROM t2 ORDER BY x
--#
DELETE FROM t2 WHERE x==8
--#
INSERT INTO t2 VALUES(7,6,5);
--#
INSERT INTO t2 VALUES(4,3,2);
--#
WITH x(i) AS ( SELECT 1 UNION ALL SELECT i+1 FROM x WHERE i<100000 )
  INSERT INTO t1 SELECT randomblob(100), randomblob(100) FROM X;
--#
PRAGMA temp.integrity_check;
--#
WITH x(i) AS ( SELECT 1 UNION ALL SELECT i+1 FROM x WHERE i<1000 )
  INSERT INTO t1 SELECT randomblob(100), randomblob(100) FROM x;
--#
UPDATE t1 SET b=randomblob(100) WHERE (rowid%10)==0;
--#
UPDATE t1 SET b=randomblob(100) WHERE (rowid%10)==1;
--#
UPDATE t1 SET b=randomblob(100) WHERE (rowid%10)==2;
--#
WITH x(i) AS ( SELECT 1 UNION ALL SELECT i+1 FROM x WHERE i<10 )
  INSERT INTO t1 SELECT randomblob(100), randomblob(100) FROM x;
--#
UPDATE t1 SET b=randomblob(100);
--#
WITH x(i) AS ( SELECT 1 UNION ALL SELECT i+1 FROM x WHERE i<500 )
  INSERT INTO t2 SELECT randomblob(100), randomblob(100) FROM x;
--#
UPDATE t1 SET a=2;
--#
UPDATE t2 SET a=randomblob(100);
--#
UPDATE t1 SET x='two';             -- step 1
--#
UPDATE t2 SET a=randomblob(100); -- step 2
--#
SELECT * FROM t1;                -- step 3
--#
ROLLBACK;                          -- step 4
--#
INSERT INTO t1 VALUES(zeroblob(900));
--#
INSERT INTO t1 SELECT x FROM t1;
--#
PRAGMA incremental_vacuum(4);
--#
WITH x(i) AS ( SELECT 1 UNION ALL SELECT i+1 FROM x WHERE i<20 )
  INSERT INTO t2 SELECT randomblob(100), randomblob(100) FROM x ORDER BY 1, 2;
--#
PRAGMA cache_size = 15;
--#
CREATE INDEX i1 ON tx(a);
--#
CREATE INDEX i2 ON tx(b);
--#
WITH x(i) AS ( SELECT 1 UNION ALL SELECT i+1 FROM x WHERE i<1000 )
      INSERT INTO tx SELECT randomblob(100), randomblob(100) FROM x;
--#
DELETE FROM tx WHERE (random()%3)==0
--#
WITH x(i) AS ( SELECT 1 UNION ALL SELECT i+1 FROM x WHERE i<400 )
          INSERT INTO tx SELECT randomblob(100), randomblob(100) FROM x;
--#
DELETE FROM tx WHERE (random()%3)==0;
--#
WITH x(i) AS ( SELECT 1 UNION ALL SELECT i+1 FROM x WHERE i<500 )
        INSERT INTO tx SELECT randomblob(100), randomblob(100) FROM x;
--#
PRAGMA cache_size = 50;
--#
CREATE TABLE t1(a, b, PRIMARY KEY(a)) WITHOUT ROWID;
--#
WITH x(i) AS ( SELECT 1 UNION ALL SELECT i+1 FROM x WHERE i<500 )
      INSERT INTO t1 SELECT randomblob(100), randomblob(100) FROM x;
--#
PRAGMA mmap_size = 512000
--#
WITH x(i) AS ( SELECT 1 UNION ALL SELECT i+1 FROM x WHERE i<100 )
    INSERT INTO t1 SELECT randomblob(100), randomblob(100) FROM x ORDER BY 1, 2;
--#
INSERT INTO t1 VALUES( randomblob(800) );
--#
CREATE TEMP TRIGGER tr1 BEFORE INSERT ON t1 BEGIN
    SELECT 1,2,3;
  END;
--#
SELECT * FROM temp.sqlite_master;
--#
CREATE TEMP TRIGGER tr1 BEFORE INSERT ON t1 BEGIN 
    SELECT raise(ABORT, 'error'); 
  END;
--#
SELECT type,name,tbl_name,sql FROM aux.sqlite_master;
--#
INSERT INTO aux.t1 VALUES(1,2,3);
--#
INSERT INTO main.t1 VALUES(1);
--#
CREATE TEMP TABLE tt1(a, b);
--#
CREATE TEMP TRIGGER tr1 AFTER INSERT ON t1 BEGIN
      INSERT INTO tt1 VALUES(new.a, new.b);
    END;
--#
SELECT * FROM tt1
--#
BEGIN; CREATE TABLE t3(a, b); ROLLBACK;
--#
DROP TRIGGER tr1
--#
INSERT INTO t1 VALUES(10, 20);
--#
SELECT * FROM tt1;
--#
INSERT INTO t1 VALUES(30, 40);
--#
CREATE TEMP TABLE tt2(a, b);
--#
CREATE TEMP TRIGGER tr2 AFTER INSERT ON aux.t2 BEGIN
      INSERT INTO tt2 VALUES(new.a, new.b);
    END;
--#
INSERT INTO aux.t2 VALUES(1, 2);
--#
SELECT * FROM tt2
--#
INSERT INTO aux.t2 VALUES(3, 4);
--#
DROP TRIGGER tr2
--#
CREATE TABLE ab(a INTEGER PRIMARY KEY, b);
--#
CREATE INDEX ab_i ON ab(b);
--#
INSERT INTO ab SELECT NULL, md5sum(a, b) FROM ab;
--#
SELECT count(*) FROM ab;
--#
SELECT 
        (SELECT md5sum(a, b) FROM ab WHERE a < (SELECT max(a) FROM ab)) ==
        (SELECT b FROM ab WHERE a = (SELECT max(a) FROM ab))
--#
SELECT 
            (SELECT md5sum(a, b) FROM ab WHERE +a < (SELECT max(a) FROM ab)) ==
            (SELECT b FROM ab WHERE a = (SELECT max(a) FROM ab))
--#
INSERT INTO ab SELECT NULL, md5sum(a, b) FROM ab
--#
DROP TABLE ab;
--#
CREATE TABLE t1(k, v);
--#
CREATE INDEX t1_i ON t1(v);
--#
INSERT INTO t1(v) VALUES(1.0);
--#
SELECT * FROM aux1.t1
--#
INSERT INTO aux1.t1(v) SELECT sum(v) FROM aux2.t1
--#
SELECT * FROM aux2.t1
--#
INSERT INTO aux2.t1(v) SELECT sum(v) FROM aux3.t1
--#
SELECT * FROM aux3.t1
--#
INSERT INTO aux3.t1(v) SELECT sum(v) FROM aux1.t1
--#
CREATE TABLE IF NOT EXISTS aux1.t2(a,b)
--#
DROP TABLE IF EXISTS aux1.t2
--#
CREATE TABLE aux.t1(a INTEGER PRIMARY KEY, b UNIQUE);
--#
SELECT count(*) FROM t1 WHERE b IS NULL
--#
INSERT INTO t1 VALUES(1,'abcdefgh');
--#
INSERT INTO t1 SELECT a+4, b||b FROM t1;
--#
SELECT count(*), max(length(b)) FROM t1;
--#
SELECT * FROM (SELECT a FROM t1 LIMIT 1) UNION ALL SELECT 3;
--#
CREATE TABLE t0(c0 COLLATE NOCASE);
--#
INSERT INTO t0(c0) VALUES ('B');
--#
CREATE VIEW v0(c0, c1) AS SELECT DISTINCT t0.c0, 'a' FROM t0;
--#
SELECT count(*) FROM v0 WHERE c1 >= c0;
--#
SELECT count(*) FROM v0 WHERE NOT NOT (c1 >= c0);
--#
SELECT count(*) FROM v0 WHERE ((c1 >= c0) OR 0+0);
--#
CREATE TABLE t8(b TEXT, c TEXT);
--#
INSERT INTO t8 VALUES('a',  'one');
--#
INSERT INTO t8 VALUES('b',  'two');
--#
INSERT INTO t8 VALUES(NULL, 'three');
--#
INSERT INTO t8 VALUES(NULL, 'four');
--#
SELECT coalesce(b, 'null') || '/' || c FROM t8 x ORDER BY x.b, x.c
--#
CREATE UNIQUE INDEX i1 ON t8(b);
--#
CREATE UNIQUE INDEX i1 ON t8(b, c);
--#
CREATE TABLE t2(a, b NOT NULL, c);
--#
CREATE UNIQUE INDEX t2ab ON t2(a, b);
--#
CREATE UNIQUE INDEX t2ba ON t2(b, a);
--#
INSERT INTO t3 VALUES(NULL, randomblob(500));
--#
INSERT INTO t3 SELECT NULL, b||b FROM t3;     -- 2
--#
INSERT INTO t3 SELECT NULL, b||b FROM t3;     -- 4
--#
INSERT INTO t3 SELECT NULL, b||b FROM t3;     -- 8
--#
INSERT INTO t3 SELECT NULL, b||b FROM t3;     -- 16
--#
INSERT INTO t3 SELECT NULL, b||b FROM t3;     -- 32
--#
INSERT INTO t3 SELECT NULL, b||b FROM t3;     -- 64
--#
INSERT INTO t3 SELECT NULL, b||b FROM t3;     -- 128
--#
INSERT INTO t4 VALUES('xyz');
--#
SELECT * FROM t4 WHERE a = 'xyz'
--#
CREATE TABLE t2(x,y UNIQUE);
--#
SELECT 'A', * FROM t2 WHERE y=4;
--#
SELECT 'B', * FROM t1;
--#
SELECT 'C', * FROM t1;
--#
INSERT INTO t2 SELECT value, randomblob(1000) FROM nums
                 WHERE value BETWEEN 1 AND 1000;
--#
SELECT sum(length(y)) FROM t2;
--#
INSERT INTO t1 VALUES(3,'ghi');
--#
SELECT a FROM t1 WHERE length(b)<10 AND b<>'def' ORDER BY a;
--#
INSERT INTO t1 VALUES(222);
--#
INSERT INTO t2 VALUES(333);
--#
INSERT INTO t2 VALUES(444);
--#
SELECT * FROM t1, t2
     WHERE (x=111 AND y!=444) OR x=222
     ORDER BY x, y;
--#
CREATE TABLE t3(v,w);
--#
CREATE TABLE t5(z);
--#
INSERT INTO t3 VALUES(111,222);
--#
INSERT INTO t3 VALUES(333,444);
--#
INSERT INTO t4 VALUES(222,333);
--#
INSERT INTO t4 VALUES(444,555);
--#
INSERT INTO t5 VALUES(888);
--#
INSERT INTO t5 VALUES(999);
--#
SELECT * FROM t3, t4, t5
     WHERE (v=111 AND x=w AND z!=999) OR (v=333 AND x=444)
     ORDER BY v, w, x, y, z;
--#
CREATE TABLE t2(e,f);
--#
INSERT INTO t1 VALUES(1,2,3,4);
--#
INSERT INTO t2 VALUES(10,-8);
--#
CREATE TABLE t3(g);
--#
CREATE TABLE t4(h);
--#
INSERT INTO t4 VALUES(5);
--#
SELECT * FROM t3 LEFT JOIN t1 ON d=g LEFT JOIN t4 ON c=h
     WHERE (a=1 AND h=4)
         OR (b IN (
               SELECT x FROM (SELECT e+f AS x, e FROM t2 ORDER BY 1 LIMIT 2)
               GROUP BY e
            ));
--#
SELECT * FROM t3 LEFT JOIN t1 ON d=g LEFT JOIN t4 ON c=h
     WHERE (a=1 AND h=4)
         OR (b=2 AND b NOT IN (
               SELECT x+1 FROM (SELECT e+f AS x, e FROM t2 ORDER BY 1 LIMIT 2)
               GROUP BY e
            ));
--#
SELECT * FROM t3 LEFT JOIN t1 ON d=g LEFT JOIN t4 ON c=h
     WHERE (+a=1 AND h=4)
         OR (b IN (
               SELECT x FROM (SELECT e+f AS x, e FROM t2 ORDER BY 1 LIMIT 2)
               GROUP BY e
            ));
--#
SELECT * FROM t3 LEFT JOIN t1 ON d=g LEFT JOIN t4 ON c=h
     WHERE (a=1 AND h=4)
         OR (+b IN (
               SELECT x FROM (SELECT e+f AS x, e FROM t2 ORDER BY 1 LIMIT 2)
               GROUP BY e
            ));
--#
CREATE TABLE t5(a,b,c,d,e,f);
--#
CREATE TABLE t6(g,h);
--#
CREATE TRIGGER t6r AFTER INSERT ON t6 BEGIN
      INSERT INTO t5    
        SELECT * FROM t3 LEFT JOIN t1 ON d=g LEFT JOIN t4 ON c=h
         WHERE (a=1 AND h=4)
            OR (b IN (
               SELECT x FROM (SELECT e+f AS x, e FROM t2 ORDER BY 1 LIMIT 2)
               GROUP BY e
            ));
    END;
--#
INSERT INTO t6 VALUES(88,99);
--#
INSERT INTO t1 VALUES(2,4,3,4);
--#
INSERT INTO t1 VALUES(99,101,3,4);
--#
INSERT INTO t1 VALUES(98,97,3,4);
--#
SELECT * FROM t3 LEFT JOIN t1 ON d=g LEFT JOIN t4 ON c=h
     WHERE (a=1 AND h=4)
         OR (b IN (
               SELECT x+a FROM (SELECT e+f AS x, e FROM t2 ORDER BY 1 LIMIT 2)
               GROUP BY e
            ));
--#
SELECT * FROM t3 LEFT JOIN t1 ON d=g LEFT JOIN t4 ON c=h
     WHERE (a=1 AND h=4)
         OR (b IN (
               SELECT x FROM (SELECT e+f+a AS x, e FROM t2 ORDER BY 1 LIMIT 2)
               GROUP BY e
            ));
--#
INSERT INTO t1 VALUES(randomblob(400), randomblob(400));
--#
INSERT INTO t1 SELECT randomblob(400), randomblob(400) FROM t1;
--#
SELECT min(rowid) FROM t1
--#
UPDATE t1 SET a = randomblob(399)
--#
SELECT DISTINCT x, y FROM t1
--#
CREATE UNIQUE INDEX i1 ON t1(x, y)
--#
CREATE TABLE t2(x, y NOT NULL);
--#
CREATE TABLE t1(x, y REAL);
--#
INSERT INTO t1 VALUES(1, '1.0');
--#
INSERT INTO t1 VALUES(2, '.125');
--#
INSERT INTO t1 VALUES(3, '123.');
--#
INSERT INTO t1 VALUES(4, '123.e+2');
--#
INSERT INTO t1 VALUES(5, '.125e+3');
--#
INSERT INTO t1 VALUES(6, '123e4');
--#
INSERT INTO t1 VALUES(11, '  1.0');
--#
INSERT INTO t1 VALUES(12, '  .125');
--#
INSERT INTO t1 VALUES(13, '  123.');
--#
INSERT INTO t1 VALUES(14, '  123.e+2');
--#
INSERT INTO t1 VALUES(15, '  .125e+3');
--#
INSERT INTO t1 VALUES(16, '  123e4');
--#
INSERT INTO t1 VALUES(21, '1.0  ');
--#
INSERT INTO t1 VALUES(22, '.125  ');
--#
INSERT INTO t1 VALUES(23, '123.  ');
--#
INSERT INTO t1 VALUES(24, '123.e+2  ');
--#
INSERT INTO t1 VALUES(25, '.125e+3  ');
--#
INSERT INTO t1 VALUES(26, '123e4  ');
--#
SELECT x FROM t1 WHERE typeof(y)=='real' ORDER BY x;
--#
CREATE TABLE t1(t1_id INTEGER PRIMARY KEY, t1_title TEXT);
--#
CREATE TABLE t2(t2_id INTEGER PRIMARY KEY, t2_title TEXT);
--#
CREATE TABLE t3(t3_id INTEGER PRIMARY KEY, t3_title TEXT);
--#
INSERT INTO t1 (t1_id, t1_title) VALUES (888, 'ABCDEF');
--#
INSERT INTO t2 (t2_id, t2_title) VALUES (999, 'ABCDEF');
--#
INSERT INTO t3 (t3_id, t3_title) VALUES (999, 'ABCDEF');
--#
SELECT t1_title, t2_title
  FROM t1 LEFT JOIN t2
  WHERE
    t2_id = (SELECT t3_id FROM
     ( SELECT t3_id FROM t3 WHERE t3_title=t1_title LIMIT 500 )
  )
--#
CREATE TABLE [Beginnings] (
    [Id] INTEGER PRIMARY KEY AUTOINCREMENT,[Title] TEXT, [EndingId] INTEGER
  );
--#
CREATE TABLE [Endings] (Id INT,Title TEXT,EndingId INT);
--#
INSERT INTO Beginnings (Id, Title, EndingId) VALUES (1, 'FACTOR', 18);
--#
INSERT INTO Beginnings (Id, Title, EndingId) VALUES (2, 'SWIMM', 18);
--#
INSERT INTO Endings (Id, Title, EndingId) VALUES (1, 'ING', 18);
--#
SELECT
    SrcWord, Beginnings.Title
    FROM 
      (SELECT 'FACTORING' AS SrcWord UNION SELECT 'SWIMMING' AS SrcWord )
    LEFT JOIN 
      Beginnings
    WHERE Beginnings.Id= (
      SELECT BeginningId FROM (
        SELECT SrcWord, B.Id as BeginningId, B.Title || E.Title As Connected
        FROM Beginnings B LEFT JOIN Endings E ON B.EndingId=E.EndingId
        WHERE Connected=SrcWord LIMIT 1
      )
    )
--#
CREATE TABLE t1(i INT PRIMARY KEY, a, b);
--#
INSERT INTO t1 VALUES(NULL,'one','i');
--#
SELECT (SELECT 1
            FROM (SELECT 1 FROM t1 WHERE a=1 OR b='i')
           WHERE a='o'
              OR b IN (SELECT a=('b' IN (SELECT 'a'))))
    FROM t1;
--#
INSERT INTO t1 VALUES(hex_to_utf16be('D800'));
--#
SELECT hex(x) FROM t1;
--#
INSERT INTO t1 VALUES(hex_to_utf16le('00D8'));
--#
INSERT INTO t1 VALUES(hex_to_utf16be('DFFF'));
--#
INSERT INTO t1 VALUES(hex_to_utf16le('FFDF'));
--#
CREATE TABLE t1(
      a INTEGER PRIMARY KEY ON CONFLICT REPLACE,
      b UNIQUE ON CONFLICT FAIL
    );
--#
CREATE TABLE nodes(
     local_relpath  TEXT PRIMARY KEY,
     moved_to  TEXT
  );
--#
INSERT INTO nodes VALUES('A',NULL);
--#
INSERT INTO nodes VALUES('A/B',NULL);
--#
INSERT INTO nodes VALUES('',NULL);
--#
INSERT INTO nodes VALUES('A/B/C-move',NULL);
--#
INSERT INTO nodes VALUES('A/B/C','A/B/C-move');
--#
INSERT INTO nodes VALUES('A/B-move',NULL);
--#
INSERT INTO nodes VALUES('A/B-move/C-move',NULL);
--#
INSERT INTO nodes VALUES('A/B-move/C','x');
--#
SELECT local_relpath, moved_to
   FROM nodes
  WHERE (local_relpath = 'A/B' OR
           ((local_relpath > 'A/B/') AND (local_relpath < 'A/B0')))
    AND moved_to IS NOT NULL;
--#
CREATE TABLE t1(x TEXT UNIQUE, y TEXT UNIQUE, z);
--#
INSERT INTO t1 VALUES('ghi','jkl','y');
--#
SELECT * FROM t1 WHERE (x='ghi' OR y='jkl') AND z IS NOT NULL;
--#
INSERT INTO t1 VALUES (3), (4), (2), (1), (5), (6);
--#
DROP INDEX IF EXISTS i1;
--#
SELECT x FROM t1 WHERE x IN(2, 4, 5) ORDER BY x ASC;
--#
SELECT x FROM t1 WHERE x IN(2, 4, 5) ORDER BY x DESC;
--#
INSERT INTO t2 VALUES (5, 3), (5, 4), (5, 2), (5, 1), (5, 5), (5, 6);
--#
INSERT INTO t2 VALUES (1, 3), (1, 4), (1, 2), (1, 1), (1, 5), (1, 6);
--#
INSERT INTO t2 VALUES (3, 3), (3, 4), (3, 2), (3, 1), (3, 5), (3, 6);
--#
INSERT INTO t2 VALUES (2, 3), (2, 4), (2, 2), (2, 1), (2, 5), (2, 6);
--#
INSERT INTO t2 VALUES (4, 3), (4, 4), (4, 2), (4, 1), (4, 5), (4, 6);
--#
INSERT INTO t2 VALUES (6, 3), (6, 4), (6, 2), (6, 1), (6, 5), (6, 6);
--#
INSERT INTO t3 VALUES (2, 2), (4, 4), (5, 5);
--#
CREATE UNIQUE INDEX t3i1 ON t3(a ASC);
--#
CREATE UNIQUE INDEX t3i2 ON t3(b DESC);
--#
INSERT INTO t7 VALUES (1), (2), (3);
--#
CREATE INDEX i7 ON t7(x);
--#
CREATE TABLE t8(y);
--#
INSERT INTO t8 VALUES (1), (2), (3);
--#
CREATE TABLE w(a);
--#
CREATE TABLE x(a);
--#
CREATE TABLE y(a);
--#
CREATE TABLE z(a);
--#
INSERT INTO x(a) VALUES(5);
--#
INSERT INTO y(a) VALUES(10);
--#
CREATE TRIGGER t AFTER INSERT ON w BEGIN
    INSERT INTO z
    SELECT (SELECT x.a + y.a FROM y) FROM x;
  END;
--#
INSERT INTO w VALUES('incorrect');
--#
SELECT * FROM z;
--#
CREATE TABLE x(b);
--#
INSERT INTO x(b) VALUES(5);
--#
CREATE TRIGGER t AFTER INSERT ON w BEGIN
    INSERT INTO z
    SELECT (SELECT x.b + y.a FROM y) FROM x;
  END;
--#
INSERT INTO w VALUES('assert');
--#
CREATE TRIGGER t AFTER INSERT ON x BEGIN
    SELECT * FROM x WHERE abc.a = 1;
  END;
--#
INSERT INTO x VALUES('assert');
--#
CREATE TABLE t2(b INTEGER PRIMARY KEY);
--#
INSERT INTO t2 SELECT b+2 FROM t2;
--#
INSERT INTO t2 SELECT b+4 FROM t2;
--#
INSERT INTO t2 SELECT b+8 FROM t2;
--#
INSERT INTO t2 SELECT b+16 FROM t2;
--#
CREATE TABLE t3(c INTEGER PRIMARY KEY);
--#
SELECT 'test-2', t3.c, (
          SELECT count(*) 
          FROM t1 JOIN (SELECT DISTINCT t3.c AS p FROM t2) AS x ON t1.a=x.p
    )
    FROM t3;
--#
INSERT INTO t4 VALUES('a', 1, 'one');
--#
INSERT INTO t4 VALUES('a', 2, 'two');
--#
INSERT INTO t4 VALUES('b', 1, 'three');
--#
INSERT INTO t4 VALUES('b', 2, 'four');
--#
SELECT ( 
      SELECT c FROM (
        SELECT * FROM t4 WHERE a=out.a ORDER BY b LIMIT 10 OFFSET 1
      ) WHERE b=out.b
    ) FROM t4 AS out;
--#
INSERT INTO t3 VALUES(randomblob(500 + 1024*248));
--#
INSERT INTO t1 VALUES(randomblob(1500));
--#
INSERT INTO t2 VALUES(randomblob(500 + 1024*248));
--#
PRAGMA incremental_vacuum(248)
--#
SELECT rowid, x FROM t1 ORDER BY x
--#
UPDATE t1 SET x=x+1 WHERE rowid=:rowid
--#
INSERT INTO t1 VALUES(1,randomblob(400));
--#
INSERT INTO t1 VALUES(2,randomblob(400));
--#
INSERT INTO t1 SELECT x+2, randomblob(400) FROM t1;
--#
INSERT INTO t1 SELECT x+4, randomblob(400) FROM t1;
--#
INSERT INTO t1 SELECT x+8, randomblob(400) FROM t1;
--#
INSERT INTO t1 SELECT x+16, randomblob(400) FROM t1;
--#
INSERT INTO t1 SELECT x+32, randomblob(400) FROM t1;
--#
INSERT INTO t1 SELECT x+64, randomblob(400) FROM t1 WHERE x<10;
--#
CREATE TRIGGER r1 AFTER INSERT ON t1 WHEN new.x=74 BEGIN
      DELETE FROM t1;
      INSERT INTO t1 VALUES(75, randomblob(400));
      INSERT INTO t1 VALUES(76, randomblob(400));
    END;
--#
INSERT INTO t1 VALUES(74, randomblob(400));
--#
SELECT x, length(y) FROM t1 ORDER BY x;
--#
CREATE TABLE "test" ("letter" VARCHAR(1) PRIMARY KEY, "number" INTEGER NOT NULL);
--#
INSERT INTO "test" ("letter", "number") VALUES('b', 1);
--#
INSERT INTO "test" ("letter", "number") VALUES('a', 2);
--#
INSERT INTO "test" ("letter", "number") VALUES('c', 2);
--#
SELECT DISTINCT "number" FROM (SELECT "letter", "number" FROM "test" ORDER BY "letter", "number" LIMIT 1) AS "test";
--#
CREATE TABLE ""("" UNIQUE, x CHAR(100));
--#
INSERT INTO ""("") VALUES(1);
--#
SELECT * FROM "", t2;
--#
PRAGMA table_info("");
--#
CREATE INDEX i1 ON ""("" COLLATE nocase);
--#
DROP TABLE "";
--#
CREATE INDEX "" ON t2(x);
--#
EXPLAIN QUERY PLAN SELECT * FROM t2 WHERE x=5;
--#
DROP INDEX "";
--#
EXPLAIN QUERY PLAN SELECT * FROM t2 WHERE x=2;
--#
EXPLAIN QUERY PLAN SELECT "" FROM "" WHERE "" LIKE '1e5%';
--#
CREATE TABLE t1 (a INTEGER PRIMARY KEY);
--#
CREATE TABLE t2 (a INTEGER PRIMARY KEY, b INTEGER);
--#
CREATE TABLE t2x (b INTEGER PRIMARY KEY);
--#
SELECT t1.a FROM ((t1 JOIN t2 ON t1.a=t2.a) AS x JOIN t2x ON x.b=t2x.b) as y;
--#
INSERT INTO t2 VALUES('one', 'I');
--#
INSERT INTO t2 VALUES('two', 'II');
--#
INSERT INTO t2 VALUES('three', 'III');
--#
CREATE TABLE t3(t3_a PRIMARY KEY, t3_d);
--#
CREATE TRIGGER t3t AFTER INSERT ON t3 WHEN new.t3_d IS NULL BEGIN
    UPDATE t3 SET t3_d = (
      SELECT d FROM 
        (SELECT * FROM t2 WHERE (new.t3_a%2)=(rowid%2) LIMIT 10),
        (SELECT * FROM t1 WHERE (new.t3_a%2)=(rowid%2) LIMIT 10)
      WHERE a = new.t3_a AND b = c
    ) WHERE t3_a = new.t3_a;
  END;
--#
INSERT INTO t3(t3_a) VALUES(1);
--#
INSERT INTO t3(t3_a) VALUES(2);
--#
INSERT INTO t3(t3_a) VALUES(3);
--#
INSERT INTO t3(t3_a) SELECT 1 UNION SELECT 2 UNION SELECT 3;
--#
CREATE TABLE InventoryControl (
    InventoryControlId INTEGER PRIMARY KEY AUTOINCREMENT,
    SKU INTEGER NOT NULL,
    Variant INTEGER NOT NULL DEFAULT 0,
    ControlDate DATE NOT NULL,
    ControlState INTEGER NOT NULL DEFAULT -1,
    DeliveredQty VARCHAR(30)
  );
--#
CREATE TRIGGER TGR_InventoryControl_AfterInsert
  AFTER INSERT ON InventoryControl 
  FOR EACH ROW WHEN NEW.ControlState=-1 BEGIN 

  INSERT OR REPLACE INTO InventoryControl(
        InventoryControlId,SKU,Variant,ControlDate,ControlState,DeliveredQty
  ) SELECT
          T1.InventoryControlId AS InventoryControlId,
          T1.SKU AS SKU,
          T1.Variant AS Variant,
          T1.ControlDate AS ControlDate,
          1 AS ControlState,
          COALESCE(T2.DeliveredQty,0) AS DeliveredQty
      FROM (
          SELECT
              NEW.InventoryControlId AS InventoryControlId,
              II.SKU AS SKU,
              II.Variant AS Variant,
              COALESCE(LastClosedIC.ControlDate,NEW.ControlDate) AS ControlDate
          FROM
              InventoryItem II
          LEFT JOIN
              InventoryControl LastClosedIC
              ON  LastClosedIC.InventoryControlId IN ( SELECT 99999 )
          WHERE
              II.SKU=NEW.SKU AND
              II.Variant=NEW.Variant
      )   T1
      LEFT JOIN (
          SELECT
              TD.SKU AS SKU,
              TD.Variant AS Variant,
              10 AS DeliveredQty
          FROM
              TransactionDetail TD
          WHERE
              TD.SKU=NEW.SKU AND
              TD.Variant=NEW.Variant
      )   T2
      ON  T2.SKU=T1.SKU AND
          T2.Variant=T1.Variant;
  END;
--#
CREATE TABLE InventoryItem (
    SKU INTEGER NOT NULL,
    Variant INTEGER NOT NULL DEFAULT 0,
    DeptCode INTEGER NOT NULL,
    GroupCode INTEGER NOT NULL,
    ItemDescription VARCHAR(120) NOT NULL,
    PRIMARY KEY(SKU, Variant)
  );
--#
INSERT INTO InventoryItem VALUES(220,0,1,170,'Scoth Tampon Recurer');
--#
INSERT INTO InventoryItem VALUES(31,0,1,110,'Fromage');
--#
CREATE TABLE TransactionDetail (
    TransactionId INTEGER NOT NULL,
    SKU INTEGER NOT NULL,
    Variant INTEGER NOT NULL DEFAULT 0,
    PRIMARY KEY(TransactionId, SKU, Variant)
  );
--#
INSERT INTO TransactionDetail(TransactionId, SKU, Variant) VALUES(44, 31, 0);
--#
INSERT INTO InventoryControl(SKU, Variant, ControlDate) SELECT 
      II.SKU AS SKU, II.Variant AS Variant, '2011-08-30' AS ControlDate 
      FROM InventoryItem II;
--#
SELECT SKU, DeliveredQty FROM InventoryControl WHERE SKU=31
--#
SELECT CASE WHEN DeliveredQty=10 THEN 'TEST PASSED!' ELSE 'TEST FAILED!' END 
  FROM InventoryControl WHERE SKU=31;
--#
INSERT INTO t2 VALUES('D', 'E');
--#
SELECT * FROM t1, t2 WHERE
    (a='A' AND d='E') OR
    (b='B' AND c IN ('C', 'D', 'E'))
--#
SELECT * FROM t1, t2 WHERE
    (a='A' AND d='E') OR
    (b='B' AND c IN (SELECT c FROM t1))
--#
SELECT * FROM t1, t2 WHERE
      (a='A' AND d='E') OR
      (b='B' AND c IN (SELECT 'B' UNION SELECT 'C' UNION SELECT 'D'))
--#
SELECT * FROM t1, t2 WHERE
    (b='B' AND c IN ('C', 'D', 'E')) OR
    (a='A' AND d='E')
--#
SELECT * FROM t1, t2 WHERE
    (b='B' AND c IN (SELECT c FROM t1)) OR
    (a='A' AND d='E')
--#
SELECT * FROM t1, t2 WHERE
      (b='B' AND c IN (SELECT 'B' UNION SELECT 'C' UNION SELECT 'D')) OR
      (a='A' AND d='E')
--#
INSERT INTO t2 VALUES('B');
--#
INSERT INTO t3 VALUES('C');
--#
SELECT * FROM t1, t2
     WHERE (a='A' AND b='X')
        OR (a='A' AND EXISTS (SELECT * FROM t3 WHERE c='C'));
--#
EXPLAIN 
    SELECT * FROM t1, t2
     WHERE (a='A' AND b='X')
        OR (a='A' AND EXISTS (SELECT * FROM t3 WHERE c='C'));
--#
CREATE TABLE entry_types (
                        id     integer primary key,
                        name   text
                    );
--#
INSERT INTO "entry_types" VALUES(100,'cli_command');
--#
INSERT INTO "entry_types" VALUES(300,'object_change');
--#
CREATE TABLE object_changes (
                        change_id    integer primary key,
                        system_id    int,
                        obj_id       int,
                        obj_context  text,
                        change_type  int,
                        command_id   int
                    );
--#
INSERT INTO "object_changes" VALUES(1551,1,114608,'exported_pools',1,2114);
--#
INSERT INTO "object_changes" VALUES(2048,1,114608,'exported_pools',2,2319);
--#
CREATE TABLE timeline (
                        rowid        integer primary key,
                        timestamp    text,
                        system_id    int,
                        entry_type   int,
                        entry_id     int
                    );
--#
INSERT INTO "timeline" VALUES(6735,'2010-11-21 17:08:27.000',1,300,2048);
--#
INSERT INTO "timeline" VALUES(6825,'2010-11-21 17:09:21.000',1,300,2114);
--#
SELECT entry_type,
           entry_types.name,
           entry_id
      FROM timeline JOIN entry_types ON entry_type = entry_types.id
     WHERE (entry_types.name = 'cli_command' AND entry_id=2114)
        OR (entry_types.name = 'object_change'
             AND entry_id IN (SELECT change_id
                              FROM object_changes
                               WHERE obj_context = 'exported_pools'));
--#
CREATE INDEX timeline_entry_id_idx on timeline(entry_id);
--#
SELECT 1 IN ()
--#
SELECT 1 IN (2)
--#
SELECT 1 IN (2,3,4,5,6,7,8,9)
--#
SELECT 1 NOT IN ()
--#
SELECT 1 NOT IN (2)
--#
SELECT 1 NOT IN (2,3,4,5,6,7,8,9)
--#
SELECT null IN ()
--#
SELECT null NOT IN ()
--#
SELECT 1 IN t1;
--#
SELECT 1 NOT IN t1
--#
SELECT null IN t1
--#
SELECT null NOT IN t1
--#
CREATE TABLE t2(y INTEGER PRIMARY KEY);
--#
SELECT 1 IN t2;
--#
SELECT 1 NOT IN t2
--#
SELECT null IN t2
--#
SELECT null NOT IN t2
--#
CREATE TABLE t3(z INT UNIQUE);
--#
SELECT 1 IN t3;
--#
SELECT 1 NOT IN t3
--#
SELECT null IN t3
--#
SELECT null NOT IN t3
--#
SELECT 1 IN (SELECT x+y FROM t1, t2)
--#
SELECT 1 NOT IN (SELECT x+y FROM t1,t2)
--#
SELECT null IN (SELECT x+y FROM t1,t2)
--#
SELECT null NOT IN (SELECT x+y FROM t1,t2)
--#
SELECT 1.23 IN ()
--#
SELECT 1.23 NOT IN ()
--#
SELECT 1.23 IN t1
--#
SELECT 1.23 NOT IN t1
--#
SELECT 'hello' IN ()
--#
SELECT 'hello' NOT IN ()
--#
SELECT 'hello' IN t1
--#
SELECT 'hello' NOT IN t1
--#
SELECT x'303132' IN ()
--#
SELECT x'303132' NOT IN ()
--#
SELECT x'303132' IN t1
--#
SELECT x'303132' NOT IN t1
--#
SELECT 1 IN (2,3,4)
--#
SELECT 1 NOT IN (2,3,4)
--#
SELECT 'a' IN ('b','c','d')
--#
SELECT 'a' NOT IN ('b','c','d')
--#
SELECT 1 NOT IN t4
--#
SELECT 1 IN t5
--#
SELECT 1 NOT IN t5
--#
SELECT 1 IN t6
--#
SELECT 1 NOT IN t6
--#
SELECT 'a' IN t7
--#
SELECT 'a' NOT IN t7
--#
SELECT 'a' IN t8
--#
SELECT 'a' NOT IN t8
--#
SELECT 2 IN (2,3,4,null)
--#
SELECT 3 NOT IN (2,3,4,null)
--#
SELECT 4 IN (2,3,4)
--#
SELECT 2 NOT IN (2,3,4)
--#
SELECT 'b' IN ('b','c','d')
--#
SELECT 'c' NOT IN ('b','c','d')
--#
SELECT 'd' IN ('b','c',null,'d')
--#
SELECT 'b' NOT IN (null,'b','c','d')
--#
SELECT 2 IN t4
--#
SELECT 3 NOT IN t4
--#
SELECT 4 IN t4n
--#
SELECT 2 NOT IN t4n
--#
SELECT 2 IN t5
--#
SELECT 3 NOT IN t5
--#
SELECT 2 IN t6
--#
SELECT 3 NOT IN t6
--#
SELECT 4 IN t6n
--#
SELECT 2 NOT IN t6n
--#
SELECT 'b' IN t7
--#
SELECT 'c' NOT IN t7
--#
SELECT 'c' IN t7n
--#
SELECT 'd' NOT IN t7n
--#
SELECT 'b' IN t8
--#
SELECT 'c' NOT IN t8
--#
SELECT 'c' IN t8n
--#
SELECT 'd' NOT IN t8n
--#
SELECT 'a' IN (NULL,'a')
--#
SELECT 'a' IN (NULL,'b')
--#
SELECT 'a' NOT IN (NULL,'a')
--#
SELECT 'a' NOT IN (NULL,'b')
--#
SELECT 1 IN (2,3,4,null)
--#
SELECT 1 NOT IN (2,3,4,null)
--#
SELECT 'a' IN ('b','c',null,'d')
--#
SELECT 'a' NOT IN (null,'b','c','d')
--#
SELECT 1 IN t4n
--#
SELECT 5 NOT IN t4n
--#
SELECT 6 IN t6n
--#
SELECT 7 NOT IN t6n
--#
SELECT 'a' IN t7n
--#
SELECT 'e' NOT IN t7n
--#
SELECT 'f' IN t8n
--#
SELECT 'g' NOT IN t8n
--#
SELECT null IN (2,3,4,null)
--#
SELECT null NOT IN (2,3,4,null)
--#
SELECT null IN (2,3,4)
--#
SELECT null NOT IN (2,3,4)
--#
SELECT null IN ('b','c','d')
--#
SELECT null NOT IN ('b','c','d')
--#
SELECT null IN ('b','c',null,'d')
--#
SELECT null NOT IN (null,'b','c','d')
--#
SELECT null IN t4
--#
SELECT null NOT IN t4
--#
SELECT null IN t4n
--#
SELECT null NOT IN t4n
--#
SELECT null IN t5
--#
SELECT null NOT IN t5
--#
SELECT null IN t6
--#
SELECT null NOT IN t6
--#
SELECT null IN t6n
--#
SELECT null NOT IN t6n
--#
SELECT null IN t7
--#
SELECT null NOT IN t7
--#
SELECT null IN t7n
--#
SELECT null NOT IN t7n
--#
SELECT null IN t8
--#
SELECT null NOT IN t8
--#
SELECT null IN t8n
--#
SELECT null NOT IN t8n
--#
SELECT 1 IN t4
--#
CREATE TABLE t4(a UNIQUE);
--#
CREATE TABLE t5(b INTEGER PRIMARY KEY);
--#
CREATE TABLE t6(c);
--#
INSERT INTO t4 VALUES(3);
--#
INSERT INTO t4 VALUES(4);
--#
INSERT INTO t5 SELECT * FROM t4;
--#
INSERT INTO t6 SELECT * FROM t4;
--#
CREATE TABLE t4n(a UNIQUE);
--#
CREATE TABLE t6n(c);
--#
INSERT INTO t4n SELECT * FROM t4;
--#
INSERT INTO t4n VALUES(null);
--#
INSERT INTO t6n SELECT * FROM t4n;
--#
CREATE TABLE t7(a UNIQUE);
--#
CREATE TABLE t8(c);
--#
INSERT INTO t7 VALUES('b');
--#
INSERT INTO t7 VALUES('c');
--#
INSERT INTO t7 VALUES('d');
--#
INSERT INTO t8 SELECT * FROM t7;
--#
CREATE TABLE t7n(a UNIQUE);
--#
CREATE TABLE t8n(c);
--#
INSERT INTO t7n SELECT * FROM t7;
--#
INSERT INTO t7n VALUES(null);
--#
INSERT INTO t8n SELECT * FROM t7n;
--#
ALTER TABLE t1 ADD COLUMN b TEXT DEFAULT -123.0;
--#
SELECT b, typeof(b) FROM t1;
--#
ALTER TABLE t1 ADD COLUMN c TEXT DEFAULT -123.5;
--#
SELECT c, typeof(c) FROM t1;
--#
ALTER TABLE t1 ADD COLUMN d TEXT DEFAULT -'hello';
--#
SELECT d, typeof(d) FROM t1;
--#
ALTER TABLE t1 ADD COLUMN e DEFAULT -123.0;
--#
SELECT e, typeof(e) FROM t1;
--#
ALTER TABLE t1 ADD COLUMN f DEFAULT -123.5;
--#
SELECT f, typeof(f) FROM t1;
--#
ALTER TABLE t1 ADD COLUMN g DEFAULT -9223372036854775808;
--#
SELECT g, typeof(g) FROM t1;
--#
ALTER TABLE t1 ADD COLUMN h DEFAULT 9223372036854775807;
--#
SELECT h, typeof(h) FROM t1;
--#
CREATE TABLE p (
    id INTEGER PRIMARY KEY,
    uid VARCHAR(36),
    t INTEGER
  );
--#
CREATE TABLE pa (
    id INTEGER PRIMARY KEY,
    a_uid VARCHAR(36)
  );
--#
CREATE TABLE a (
    id INTEGER PRIMARY KEY,
    uid VARCHAR(36),
    t INTEGER
  );
--#
INSERT INTO pa VALUES(1,'1234');
--#
INSERT INTO pa VALUES(2,'2345');
--#
INSERT INTO p VALUES(3,'1234',97);
--#
INSERT INTO p VALUES(4,'1234',98);
--#
INSERT INTO a VALUES(5,'1234',98);
--#
INSERT INTO a VALUES(6,'1234',99);
--#
SELECT DISTINCT pa.id, p.id, a.id
  FROM
    pa
    LEFT JOIN p ON p.uid='1234'
    LEFT JOIN a ON a.uid=pa.a_uid
  WHERE
    a.t=p.t
  ;
--#
SELECT DISTINCT pa.id, p.id, a.id
  FROM
    pa
    LEFT JOIN p ON p.uid='1234'
    LEFT JOIN a ON a.uid=pa.a_uid AND a.t=p.t
  ORDER BY 1, 2, 3
  ;
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b, c, d, e);
--#
INSERT INTO t1 VALUES(1,20,30,40,50),(3,60,70,80,90);
--#
INSERT INTO t3 VALUES(2),(2),(2),(2);
--#
SELECT a, b+c FROM t1
  UNION ALL
  SELECT x, 5 FROM t2 JOIN t3 ON z=x WHERE x=2
  ORDER BY a;
--#
SELECT a, b+c+d FROM t1
  UNION ALL
  SELECT x, 5 FROM t2 JOIN t3 ON z=x WHERE x=2
  ORDER BY a;
--#
SELECT a, b+c+d+e FROM t1
  UNION ALL
  SELECT x, 5 FROM t2 JOIN t3 ON z=x WHERE x=2
  ORDER BY a;
--#
CREATE TABLE t1(x INTEGER, y REAL);
--#
INSERT INTO t1 VALUES(11, 11);
--#
SELECT x/10, y/10 FROM t1;
--#
SELECT x/10, y/10 FROM (SELECT * FROM t1);
--#
SELECT x/10, y/10 FROM (SELECT * FROM t1 LIMIT 5 OFFSET 0);
--#
SELECT x/10, y/10 FROM (SELECT * FROM t1 LIMIT 5 OFFSET 0) LIMIT 5 OFFSET 0;
--#
SELECT a.x/10, a.y/10 FROM 
    (SELECT * FROM t1 LIMIT 5 OFFSET 0) AS a, t1 AS b WHERE a.x = b.x
  LIMIT 5 OFFSET 0;
--#
CREATE VIEW v1 AS SELECT * FROM t1 LIMIT 5;
--#
SELECT a.x/10, a.y/10 FROM v1 AS a, t1 AS b WHERE a.x = b.x LIMIT 5 OFFSET 0;
--#
SELECT a,
         SUM(1)                              AS t1,
         SUM(CASE WHEN b->>'x'=1 THEN 1 END) AS t2,
         SUM(c)                              AS t3,
         SUM(CASE WHEN b->>'x'=1 THEN c END) AS t4
    FROM t1
   WHERE d BETWEEN 0 and 10
   GROUP BY a;
--#
EXPLAIN
  SELECT a,
         SUM(1)                              AS t1,
         SUM(CASE WHEN b->>'x'=1 THEN 1 END) AS t2,
         SUM(c)                              AS t3,
         SUM(CASE WHEN b->>'x'=1 THEN c END) AS t4
    FROM t1
   WHERE d BETWEEN 0 and 10
   GROUP BY a;
--#
SELECT a,
         SUM(1)                              AS t1,
         SUM(CASE WHEN b->>'x'=1 THEN 1 END) AS t2,
         SUM(c)                              AS t3,
         SUM(CASE WHEN b->>'x'=1 THEN c END) AS t4
    FROM t1
   WHERE d BETWEEN 0 and 10
   GROUP BY +a;
--#
EXPLAIN
  SELECT a,
         SUM(1)                              AS t1,
         SUM(CASE WHEN b->>'x'=1 THEN 1 END) AS t2,
         SUM(c)                              AS t3,
         SUM(CASE WHEN b->>'x'=1 THEN c END) AS t4
    FROM t1
   WHERE d BETWEEN 0 and 10
   GROUP BY +a;
--#
CREATE INDEX t1x ON t1(a, d, b->>'x', c);
--#
CREATE INDEX i1 ON t1(a,a=a);
--#
INSERT INTO t1 VALUES(1),(2),(3),(4);
--#
SELECT * FROM t1 NATURAL JOIN t1 
   WHERE a==1
      OR (
           (SELECT avg(
                (SELECT sum((SELECT 1 FROM t1 NATURAL RIGHT JOIN t1 WHERE a=a)))) AS xyz
           )
           AND a==2
         );
--#
INSERT INTO t0(w) VALUES(1);
--#
CREATE INDEX t1x ON t1(x > 0);
--#
CREATE VIEW t2(y) AS SELECT avg(w) FROM t0 GROUP BY w>1;
--#
CREATE VIEW t3(z) AS SELECT count(*) FROM t2 WHERE y BETWEEN 0 and 0;
--#
SELECT count(*) FROM t1 NOT INDEXED WHERE (SELECT z FROM t3);
--#
SELECT count(*) FROM t1 INDEXED BY t1x WHERE (SELECT z FROM t3);
--#
CREATE TABLE t3(x REAL);
--#
INSERT INTO t3 VALUES(1.0);
--#
CREATE TABLE t4(x REAL);
--#
INSERT INTO t4 VALUES(1.11);
--#
INSERT INTO t5 VALUES('1', 'one');
--#
INSERT INTO t5 VALUES(1, 'two');
--#
INSERT INTO t5 VALUES('1.0', 'three');
--#
INSERT INTO t5 VALUES(1.0, 'four');
--#
SELECT x FROM t1 WHERE x IN (1);
--#
SELECT x FROM t1 WHERE x IN (1.0);
--#
SELECT x FROM t1 WHERE x IN ('1');
--#
SELECT x FROM t1 WHERE x IN ('1.0');
--#
SELECT x FROM t1 WHERE 1 IN (x);
--#
SELECT x FROM t1 WHERE 1.0 IN (x);
--#
SELECT x FROM t1 WHERE '1' IN (x);
--#
SELECT x FROM t1 WHERE '1.0' IN (x);
--#
SELECT x FROM t2 WHERE x IN (1);
--#
SELECT x FROM t2 WHERE x IN (1.0);
--#
SELECT x FROM t2 WHERE x IN ('1');
--#
SELECT x FROM t2 WHERE x IN ('1.0');
--#
SELECT x FROM t2 WHERE 1 IN (x);
--#
SELECT x FROM t2 WHERE 1.0 IN (x);
--#
SELECT x FROM t2 WHERE '1' IN (x);
--#
SELECT x FROM t2 WHERE '1.0' IN (x);
--#
SELECT x FROM t3 WHERE x IN (1);
--#
SELECT x FROM t3 WHERE x IN (1.0);
--#
SELECT x FROM t3 WHERE x IN ('1');
--#
SELECT x FROM t3 WHERE x IN ('1.0');
--#
SELECT x FROM t3 WHERE 1 IN (x);
--#
SELECT x FROM t3 WHERE 1.0 IN (x);
--#
SELECT x FROM t3 WHERE '1' IN (x);
--#
SELECT x FROM t3 WHERE '1.0' IN (x);
--#
SELECT x FROM t4 WHERE x IN (1);
--#
SELECT x FROM t4 WHERE x IN (1.0);
--#
SELECT x FROM t4 WHERE x IN ('1');
--#
SELECT x FROM t4 WHERE x IN ('1.0');
--#
SELECT x FROM t4 WHERE x IN (1.11);
--#
SELECT x FROM t4 WHERE x IN ('1.11');
--#
SELECT x FROM t4 WHERE 1 IN (x);
--#
SELECT x FROM t4 WHERE 1.0 IN (x);
--#
SELECT x FROM t4 WHERE '1' IN (x);
--#
SELECT x FROM t4 WHERE '1.0' IN (x);
--#
SELECT x FROM t4 WHERE 1.11 IN (x);
--#
SELECT x FROM t4 WHERE '1.11' IN (x);
--#
SELECT x, y FROM t5 WHERE x IN (1);
--#
SELECT x, y FROM t5 WHERE x IN (1.0);
--#
SELECT x, y FROM t5 WHERE x IN ('1');
--#
SELECT x, y FROM t5 WHERE x IN ('1.0');
--#
SELECT x, y FROM t5 WHERE 1 IN (x);
--#
SELECT x, y FROM t5 WHERE 1.0 IN (x);
--#
SELECT x, y FROM t5 WHERE '1' IN (x);
--#
SELECT x, y FROM t5 WHERE '1.0' IN (x);
--#
INSERT INTO t5 VALUES(randomblob(1500));
--#
INSERT INTO t8 VALUES('hello world');
--#
CREATE TABLE t1(a,b,c,d,e, PRIMARY KEY(a,b,c,d,e));
--#
SELECT * FROM t1 WHERE a=? AND b=? AND c=? AND d=? AND e=?;
--#
CREATE TABLE "a" (
      "b" integer NOT NULL,
      "c" integer NOT NULL,
      PRIMARY KEY ("b", "c")
      );
--#
CREATE TABLE "d" (
      "e" integer NOT NULL,
      "g" integer NOT NULL,
      "f" integer NOT NULL,
      "h" integer NOT NULL,
      "i" character(10) NOT NULL,
      "j" int,
      PRIMARY KEY ("e", "g", "f", "h")
      );
--#
CREATE TABLE "d_to_a" (
      "f_e" integer NOT NULL,
      "f_g" integer NOT NULL,
      "f_f" integer NOT NULL,
      "f_h" integer NOT NULL,
      "t_b" integer NOT NULL,
      "t_c" integer NOT NULL,
      "r" character NOT NULL,
      "s" integer,
      PRIMARY KEY ("f_e", "f_g", "f_f", "f_h", "t_b", "t_c")
      );
--#
INSERT INTO d (g, e, h, f, j, i) VALUES ( 1, 1, 1, 1, 1, 1 );
--#
INSERT INTO a (b, c) VALUES ( 1, 1 );
--#
INSERT INTO d_to_a VALUES (1, 1, 1, 1, 1, 1, 1, 1);
--#
DELETE FROM d_to_a 
  WHERE f_g = 1 AND f_e = 1 AND f_h = 1 AND f_f = 1 AND t_b = 1 AND t_c = 1;
--#
SELECT * FROM d_to_a;
--#
CREATE TABLE t1(a,b,c,d,e, PRIMARY KEY(a,b,c,d,e))
--#
SELECT 1 FROM sqlite_master
--#
SELECT * FROM t1,t2 WHERE a=? AND b=? AND c=? AND d=? AND e=?
--#
INSERT INTO t1 VALUES(0,'first'),(99,'fuzzy');
--#
SELECT (t1.a==0) AS x, b
      FROM t1
     WHERE a=0 OR x;
--#
SELECT a, (t1.b='fuzzy') AS x
      FROM t1
     WHERE x
--#
SELECT (a=99) AS x, (t1.b='fuzzy') AS y, *
      FROM t1
     WHERE x AND y
--#
SELECT (a=99) AS x, (t1.b='first') AS y, *
      FROM t1
     WHERE x OR y
     ORDER BY a
--#
SELECT (M.a=99) AS x, M.b, (N.b='first') AS y, N.b
      FROM t1 M, t1 N
     WHERE x OR y
     ORDER BY M.a, N.a
--#
SELECT (M.a=99) AS x, M.b, (N.b='first') AS y, N.b
      FROM t1 M, t1 N
     WHERE x AND y
     ORDER BY M.a, N.a
--#
SELECT (M.a=99) AS x, M.b, (N.b='first') AS y, N.b
      FROM t1 M JOIN t1 N ON x AND y
     ORDER BY M.a, N.a
--#
SELECT (M.a=99) AS x, M.b, (N.b='first') AS y, N.b
      FROM t1 M JOIN t1 N ON x
     ORDER BY M.a, N.a
--#
CREATE TABLE t0(xyz INTEGER);
--#
INSERT INTO t0(xyz) VALUES(456);
--#
CREATE VIEW v2(a, B) AS 
        SELECT 'a', 'B' COLLATE NOCASE FROM t0;
--#
CREATE TABLE t2(a, B COLLATE NOCASE);
--#
INSERT INTO t2 VALUES('a', 'B');
--#
CREATE VIEW v3(a, B) AS
        SELECT 'a' COLLATE BINARY, 'B' COLLATE NOCASE FROM t0;
--#
CREATE VIEW v4(a, B) AS
        SELECT 'a', +CAST('B' COLLATE NOCASE AS TEXT) FROM t0;
--#
CREATE VIEW v5(a, B) AS
        SELECT 'a', ('B' COLLATE NOCASE) || '' FROM t0;
--#
SELECT a   >= B FROM t2;
--#
SELECT 'a' >= 'B' COLLATE NOCASE
--#
SELECT a   >= B FROM v2
--#
SELECT a   >= B FROM v3
--#
SELECT a   >= B FROM v4
--#
SELECT a   >= B FROM v5
--#
SELECT B   < a FROM t2
--#
SELECT 'B' COLLATE NOCASE < 'a'
--#
SELECT B   < a FROM v2
--#
SELECT B   < a FROM v3
--#
SELECT a  < B FROM v4
--#
SELECT a  < B FROM v5
--#
CREATE TABLE t5(a, b COLLATE NOCASE);
--#
INSERT INTO t5 VALUES(1, 'XYZ');
--#
SELECT xyz==b FROM ( SELECT a, 'xyz' AS xyz FROM t5 ), t5;
--#
SELECT 'xyz'==b FROM ( SELECT a, 'xyz' AS xyz FROM t5 ), t5;
--#
INSERT INTO t0(c0) VALUES('');
--#
CREATE VIEW v2(c0, c1) AS 
        SELECT 'B' COLLATE NOCASE, 'a' FROM t0 ORDER BY t0.c0;
--#
SELECT SUM(count) FROM (
      SELECT v2.c1 BETWEEN v2.c0 AND v2.c1 as count FROM v2
    );
--#
SELECT v2.c1 BETWEEN v2.c0 AND v2.c1 as count FROM v2;
--#
CREATE TABLE t(x,y);
--#
INSERT INTO t VALUES('1','1');
--#
SELECT typeof(x), typeof(y) FROM t WHERE 1=x+0 AND y=='1';
--#
SELECT typeof(x), typeof(y) FROM t WHERE 1=x-0 AND y=='1';
--#
SELECT typeof(x), typeof(y) FROM t WHERE 1=x*1 AND y=='1';
--#
SELECT typeof(x), typeof(y) FROM t WHERE 1=x/1 AND y=='1';
--#
SELECT typeof(x), typeof(y) FROM t WHERE 1=x%4 AND y=='1';
--#
UPDATE t SET x='1xyzzy';
--#
UPDATE t SET x='1.0';
--#
SELECT 1+1.;
--#
SELECT '1.23e64'/'1.0000e+62';
--#
SELECT '100x'+'-2y';
--#
SELECT '100x'+'4.5y';
--#
SELECT '-9223372036854775807x'-'1x';
--#
SELECT '9223372036854775806x'+'1x';
--#
SELECT '1234x'/'10y', '1234x'/'10.y', '1234x'/'1e1y';
--#
CREATE TABLE pp(x PRIMARY KEY);
--#
CREATE TABLE cc(y REFERENCES pp DEFERRABLE INITIALLY DEFERRED);
--#
INSERT INTO pp VALUES('abc');
--#
INSERT INTO cc VALUES('abc');
--#
CREATE TABLE cc(
    y INTEGER PRIMARY KEY REFERENCES pp DEFERRABLE INITIALLY DEFERRED
  );
--#
INSERT INTO pp VALUES(5);
--#
INSERT INTO cc VALUES(5);
--#
CREATE TABLE pp1(x PRIMARY KEY);
--#
CREATE TABLE cc1(y REFERENCES pp1 DEFERRABLE INITIALLY DEFERRED);
--#
CREATE TABLE pp2(x PRIMARY KEY);
--#
CREATE TABLE cc2(y REFERENCES pp1 DEFERRABLE INITIALLY DEFERRED);
--#
INSERT INTO pp1 VALUES(2200);
--#
INSERT INTO cc1 VALUES(NULL);
--#
INSERT INTO pp2 VALUES(2200);
--#
INSERT INTO cc2 VALUES(2200);
--#
DELETE FROM pp2;
--#
DROP TABLE pp1;
--#
DROP TABLE cc1;
--#
DROP TABLE cc2;
--#
CREATE table t1(a,b);
--#
INSERT INTO t1 VALUES('name1','This is a test');
--#
INSERT INTO t1 VALUES('name2','xyz');
--#
INSERT INTO t2 SELECT a, CASE b WHEN 'xyz' THEN null ELSE b END FROM t1;
--#
INSERT INTO t2 SELECT a, coalesce(b,a) FROM t1;
--#
SELECT x, y BETWEEN 'xy' AND 'xz' FROM t2 ORDER BY x;
--#
CREATE TABLE IF NOT EXISTS t4(q)
--#
INSERT INTO t2 SELECT x+2 FROM t1;
--#
INSERT INTO t2 SELECT x+4 FROM t1;
--#
SELECT CASE WHEN y=3 THEN y+100 WHEN y==4 THEN runsql()+200
                ELSE 300+y END FROM t2
    UNION ALL
    SELECT * FROM t1;
--#
CREATE TABLE t1 (x, y);
--#
INSERT INTO t1 VALUES (1, 3);
--#
INSERT INTO t1 VALUES (2, 2);
--#
INSERT INTO t1 VALUES (3, 1);
--#
INSERT INTO t1 VALUES (3, 'a');
--#
INSERT INTO t1 VALUES (1, 'a');
--#
INSERT INTO t1 VALUES (2, 'b');
--#
INSERT INTO t1 VALUES (2, 'a');
--#
INSERT INTO t1 VALUES (3, 'b');
--#
INSERT INTO t1 VALUES (1, 'b');
--#
drop table if exists t1;
--#
create table t1(id int);
--#
insert into t1(id) values(1),(2),(3),(4),(5);
--#
create index t1_idx_id on t1(id asc);
--#
select * from t1 group by id order by id;
--#
select * from t1 group by id order by id asc;
--#
select * from t1 group by id order by id desc;
--#
SELECT datetime('now', 'localtime')
--#
SELECT datetime('now', 'utc')
--#
SELECT datetime('2000-01-01', 'utc')
--#
INSERT INTO t2 VALUES('a b c')
--#
SELECT offsets(t2) FROM t2 WHERE t2 MATCH 'a AND d OR b' ORDER BY docid ASC
--#
SELECT snippet(t2,'[',']') FROM t2 WHERE t2 MATCH 'a AND d OR b' 
    ORDER BY docid ASC
--#
INSERT INTO t2 VALUES('a c d')
--#
INSERT INTO t3 VALUES('a c d')
--#
SELECT offsets(t3) FROM t3 WHERE t3 MATCH 'a AND d OR b' ORDER BY docid DESC
--#
SELECT snippet(t3,'[',']') FROM t3 WHERE t3 MATCH 'a AND d OR b'
      ORDER BY docid DESC
--#
DROP TABLE IF EXISTS t2
--#
DROP TABLE IF EXISTS t3
--#
INSERT INTO t1 VALUES('one'  , 1);
--#
INSERT INTO t1 VALUES('two'  , 5);
--#
INSERT INTO t1 VALUES('two'  , 2);
--#
INSERT INTO t1 VALUES('three', 3);
--#
CREATE TABLE t2(d INTEGER PRIMARY KEY,e,f);
--#
INSERT INTO t1(a) VALUES(1),(2),(3),(4);
--#
SELECT a FROM t1 WHERE NOT EXISTS(SELECT 1 FROM t2 WHERE d=a)
--#
CREATE INDEX t2e ON t2(e);
--#
SELECT tbl,idx,string_agg(s(sample),' ') 
    FROM vvv 
    WHERE idx = 't1_x' 
    GROUP BY tbl,idx
--#
SELECT tbl,idx,group_concat(s(sample),' ') 
    FROM vvv 
    WHERE idx = 't1_x' 
    GROUP BY tbl,idx
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b TEXT UNIQUE NOT NULL);
--#
CREATE INDEX t1_x ON t1(b);
--#
INSERT INTO t1 VALUES (NULL, '');
--#
INSERT INTO t1 VALUES (NULL, 'A');
--#
INSERT INTO t1 VALUES (NULL, 'B');
--#
INSERT INTO t1 VALUES (NULL, 'C');
--#
INSERT INTO t1 VALUES (NULL, 'D');
--#
INSERT INTO t1 VALUES (NULL, 'E');
--#
INSERT INTO t1 VALUES (NULL, 'F');
--#
INSERT INTO t1 VALUES (NULL, 'G');
--#
INSERT INTO t1 VALUES (NULL, 'H');
--#
INSERT INTO t1 VALUES (NULL, 'I');
--#
CREATE VIEW vvv AS 
    SELECT tbl,idx,neq,nlt,ndlt,test_extract(sample,0) AS sample
    FROM sqlite_stat4;
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b BLOB UNIQUE NOT NULL);
--#
INSERT INTO t1 VALUES(NULL, X'');
--#
INSERT INTO t1 VALUES(NULL, X'41');
--#
INSERT INTO t1 VALUES(NULL, X'42');
--#
INSERT INTO t1 VALUES(NULL, X'43');
--#
INSERT INTO t1 VALUES(NULL, X'44');
--#
INSERT INTO t1 VALUES(NULL, X'45');
--#
INSERT INTO t1 VALUES(NULL, X'46');
--#
INSERT INTO t1 VALUES(NULL, X'47');
--#
INSERT INTO t1 VALUES(NULL, X'48');
--#
INSERT INTO t1 VALUES(NULL, X'49');
--#
UPDATE t1 set x = x+10000;
--#
SAVEPOINT tr;
--#
ROLLBACK TO tr;
--#
RELEASE tr;
--#
CREATE TABLE t1(id1 INTEGER PRIMARY KEY);
--#
INSERT INTO t1 VALUES(9999);
--#
CREATE TABLE t2(id2 INTEGER PRIMARY KEY);
--#
INSERT INTO t2 VALUES(12345);
--#
INSERT INTO t2 VALUES(54321);
--#
SELECT DISTINCT id1 AS x, id1 AS y FROM t1, t2;
--#
SELECT count(*) FROM t1, t2 GROUP BY id1, id1;
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY AUTOINCREMENT, b);
--#
INSERT INTO t1 VALUES(null,'abc');
--#
INSERT INTO t1 VALUES(null,'def');
--#
INSERT INTO t1 VALUES(null,'ghi');
--#
CREATE TEMP TABLE t2(a INTEGER PRIMARY KEY AUTOINCREMENT, b);
--#
INSERT INTO t2 VALUES(null,'jkl');
--#
INSERT INTO t2 VALUES(null,'mno');
--#
INSERT INTO t2 VALUES(null,'pqr');
--#
SELECT 'main', * FROM main.sqlite_sequence
    UNION ALL
    SELECT 'temp', * FROM temp.sqlite_sequence
    ORDER BY 2
--#
SELECT * FROM temp.t3 JOIN main.t3;
--#
CREATE TABLE t3(y,z);
--#
INSERT INTO t3 VALUES(8,9);
--#
CREATE TABLE aux.t2(c, d);
--#
ALTER TABLE t1 ADD COLUMN b DEFAULT 2;
--#
DROP TABLE t1; DROP TABLE t2
--#
EXPLAIN INSERT INTO t1 SELECT * FROM t2
--#
CREATE TEMP TABLE t1(x UNIQUE);
--#
CREATE TEMP TABLE t3(w, z);
--#
SELECT ins() AS x FROM t2 UNION ALL SELECT ins() AS x FROM t1
--#
CREATE TABLE xyzzy(abc);
--#
SELECT x, force_rollback(), EXISTS(SELECT 1 FROM t3 WHERE w=x) FROM t2;
--#
SELECT x, force_rollback(), EXISTS(SELECT 1 FROM t3 WHERE w=x) FROM t2
--#
INSERT OR ROLLBACK INTO t1 VALUES(1)
--#
INSERT INTO t3 VALUES('hello')
--#
CREATE TABLE t(c1 INTEGER, c2 INTEGER);
--#
INSERT INTO t VALUES(5, 5);
--#
INSERT INTO t VALUES(5, 4);
--#
SELECT * FROM t WHERE c1 = 5 AND c2>0 AND c2<='2' ORDER BY c2 DESC
--#
SELECT * FROM t WHERE c1 = 5 AND c2>0 AND c2<=5 ORDER BY c2 DESC
--#
SELECT * FROM t WHERE c1 = 5 AND c2>0 AND c2<='5' ORDER BY c2 DESC
--#
SELECT * FROM t WHERE c1 = 5 AND c2>'0' AND c2<=5 ORDER BY c2 DESC
--#
SELECT * FROM t WHERE c1 = 5 AND c2>'0' AND c2<='5' ORDER BY c2 DESC
--#
SELECT * FROM t WHERE c1 = 5 AND c2>0 AND c2<='2' ORDER BY c2 ASC
--#
SELECT * FROM t WHERE c1 = 5 AND c2>0 AND c2<=5 ORDER BY c2 ASC
--#
SELECT * FROM t WHERE c1 = 5 AND c2>0 AND c2<='5' ORDER BY c2 ASC
--#
SELECT * FROM t WHERE c1 = 5 AND c2>'0' AND c2<=5 ORDER BY c2 ASC
--#
SELECT * FROM t WHERE c1 = 5 AND c2>'0' AND c2<='5' ORDER BY c2 ASC
--#
INSERT INTO t1 VALUES ('a');
--#
INSERT INTO t1 VALUES ('A');
--#
SELECT count(CASE WHEN x='a' THEN 1 END),
           count(CASE WHEN x='A' THEN 1 END)
      FROM t1;
--#
INSERT INTO t1 SELECT randomblob(200), randomblob(300);
--#
INSERT INTO t1 SELECT randomblob(200), randomblob(300) FROM t1; --  2
--#
INSERT INTO t1 SELECT randomblob(200), randomblob(300) FROM t1; --  4
--#
INSERT INTO t1 SELECT randomblob(200), randomblob(300) FROM t1; --  8
--#
INSERT INTO t1 SELECT randomblob(200), randomblob(300) FROM t1; -- 16
--#
INSERT INTO t1 SELECT randomblob(200), randomblob(300) FROM t1; -- 32
--#
INSERT INTO t1 SELECT randomblob(200), randomblob(300) FROM t1; -- 64
--#
UPDATE t1 SET b = randomblob(400);
--#
UPDATE t1 SET a = randomblob(201);
--#
CREATE TABLE t(textid TEXT);
--#
INSERT INTO t VALUES('12');
--#
INSERT INTO t VALUES('34');
--#
CREATE TABLE i(intid INTEGER PRIMARY KEY);
--#
INSERT INTO i VALUES(12);
--#
INSERT INTO i VALUES(34);
--#
PRAGMA automatic_index=ON
--#
PRAGMA automatic_index=OFF
--#
CREATE TABLE Instances(
    	instanceId INTEGER PRIMARY KEY,
    	troveName STR,
    	versionId INT,
    	flavorId INT,
    	timeStamps STR,
    	isPresent INT,
    	pinned BOOLEAN
    );
--#
INSERT INTO "Instances"
       VALUES(1, 'libhello:runtime', 1, 1, 1126929880.094, 1, 1);
--#
INSERT INTO "Instances"
       VALUES(2, 'libhello:user', 1, 1, 1126929880.094, 1, 0);
--#
INSERT INTO "Instances"
       VALUES(3, 'libhello:script', 1, 1, 1126929880.094, 1, 0);
--#
INSERT INTO "Instances"
       VALUES(4, 'libhello', 1, 1, 1126929880.094, 1, 0);
--#
CREATE TABLE Versions(versionId INTEGER PRIMARY KEY,version STR UNIQUE);
--#
INSERT INTO "Versions" VALUES(0, NULL);
--#
INSERT INTO "Versions" VALUES(1, '/localhost@rpl:linux/0-1-1');
--#
CREATE TABLE Flavors(flavorId integer primary key, flavor str unique);
--#
INSERT INTO "Flavors" VALUES(0, NULL);
--#
INSERT INTO "Flavors" VALUES(1, '1#x86');
--#
CREATE TEMPORARY TABLE tlList (
       row INTEGER PRIMARY KEY,
       name STRING,
       version STRING,
       flavor STRING
    );
--#
INSERT INTO tlList 
      values(NULL, 'libhello:script', '/localhost@rpl:linux/0-1-1', '1#x86');
--#
INSERT INTO tlList 
      values(NULL, 'libhello:user', '/localhost@rpl:linux/0-1-1', '1#x86');
--#
INSERT INTO tlList 
      values(NULL, 'libhello:runtime', '/localhost@rpl:linux/0-1-1', '1#x86');
--#
select row, pinned from tlList, Instances, Versions, Flavors
        where
            Instances.troveName = tlList.name
        and Versions.version = tlList.version
        and Instances.versionId = Versions.versionId
        and (    Flavors.flavor = tlList.flavor or Flavors.flavor is NULL
             and tlList.flavor = '')
        and Instances.flavorId = Flavors.flavorId
    order by row asc;
--#
CREATE INDEX InstancesNameIdx ON Instances(troveName);
--#
CREATE UNIQUE INDEX InstancesIdx 
      ON Instances(troveName, versionId, flavorId);
--#
CREATE TABLE Items(
    	itemId integer primary key,
    	 item str unique
    );
--#
INSERT INTO "Items" VALUES(0, 'ALL');
--#
INSERT INTO "Items" VALUES(1, 'double:source');
--#
INSERT INTO "Items" VALUES(2, 'double');
--#
INSERT INTO "Items" VALUES(3, 'double:runtime');
--#
INSERT INTO "Items" VALUES(4, '.*:runtime');
--#
CREATE TABLE Labels(
    	labelId INTEGER PRIMARY KEY,
    	label STR UNIQUE
    );
--#
INSERT INTO "Labels" VALUES(0, 'ALL');
--#
INSERT INTO "Labels" VALUES(1, 'localhost@rpl:linux');
--#
INSERT INTO "Labels" VALUES(2, 'localhost@rpl:branch');
--#
CREATE TABLE LabelMap(
    	itemId INTEGER,
    	labelId INTEGER,
    	branchId integer
    );
--#
INSERT INTO "LabelMap" VALUES(1, 1, 1);
--#
INSERT INTO "LabelMap" VALUES(2, 1, 1);
--#
INSERT INTO "LabelMap" VALUES(3, 1, 1);
--#
INSERT INTO "LabelMap" VALUES(1, 2, 2);
--#
INSERT INTO "LabelMap" VALUES(2, 2, 3);
--#
INSERT INTO "LabelMap" VALUES(3, 2, 3);
--#
CREATE TABLE Users (
    	userId INTEGER PRIMARY KEY,
    	user STRING UNIQUE,
    	salt BINARY,
    	password STRING
    );
--#
INSERT INTO "Users" VALUES(1, 'test', 'æ$d',
               '43ba0f45014306bd6df529551ffdb3df');
--#
INSERT INTO "Users" VALUES(2, 'limited', 'ª>S',
               'cf07c8348fdf675cc1f7696b7d45191b');
--#
CREATE TABLE UserGroups (
    	userGroupId INTEGER PRIMARY KEY,
    	userGroup STRING UNIQUE
    );
--#
INSERT INTO "UserGroups" VALUES(1, 'test');
--#
INSERT INTO "UserGroups" VALUES(2, 'limited');
--#
CREATE TABLE UserGroupMembers (
    	userGroupId INTEGER,
    	userId INTEGER
    );
--#
INSERT INTO "UserGroupMembers" VALUES(1, 1);
--#
INSERT INTO "UserGroupMembers" VALUES(2, 2);
--#
CREATE TABLE Permissions (
    	userGroupId INTEGER,
    	labelId INTEGER NOT NULL,
    	itemId INTEGER NOT NULL,
    	write INTEGER,
    	capped INTEGER,
    	admin INTEGER
    );
--#
INSERT INTO "Permissions" VALUES(1, 0, 0, 1, 0, 1);
--#
INSERT INTO "Permissions" VALUES(2, 2, 4, 0, 0, 0);
--#
select distinct
        Items.Item as trove, UP.pattern as pattern
    from
       ( select
           Permissions.labelId as labelId,
           PerItems.item as pattern
         from
           Users, UserGroupMembers, Permissions
           left outer join Items as PerItems
                 on Permissions.itemId = PerItems.itemId
         where
               Users.user = 'limited'
           and Users.userId = UserGroupMembers.userId
           and UserGroupMembers.userGroupId = Permissions.userGroupId
       ) as UP join LabelMap on ( UP.labelId = 0 or
                                  UP.labelId = LabelMap.labelId ),
       Labels, Items
    where
        Labels.label = 'localhost@rpl:branch'
    and Labels.labelId = LabelMap.labelId
    and LabelMap.itemId = Items.itemId
    ORDER BY +trove, +pattern
--#
CREATE UNIQUE INDEX PermissionsIdx
         ON Permissions(userGroupId, labelId, itemId);
--#
CREATE TABLE DemoTable (x INTEGER, TextKey TEXT, DKey Real);
--#
CREATE INDEX DemoTableIdx ON DemoTable (TextKey);
--#
INSERT INTO DemoTable VALUES(9,8,7);
--#
INSERT INTO DemoTable VALUES(1,2,3);
--#
CREATE VIEW DemoView AS SELECT * FROM DemoTable ORDER BY TextKey;
--#
SELECT * FROM DemoTable UNION ALL SELECT * FROM DemoView ORDER BY 1;
--#
SELECT * FROM DemoTable UNION ALL SELECT * FROM DemoView;
--#
DROP VIEW DemoView;
--#
CREATE VIEW DemoView AS SELECT * FROM DemoTable;
--#
CREATE TABLE ACLS(ISSUEID text(50) not null, OBJECTID text(50) not null, PARTICIPANTID text(50) not null, PERMISSIONBITS int not null, constraint PK_ACLS primary key (ISSUEID, OBJECTID, PARTICIPANTID));
--#
CREATE TABLE ACTIONITEMSTATUSES(CLASSID int null, SEQNO int not null, LASTMODONNODEID text(50) not null, PREVMODONNODEID text(50) null, ISSUEID text(50) not null, OBJECTID text(50) not null, REVISIONNUM int not null, CONTAINERID text(50) not null, AUTHORID text(50) not null, CREATIONDATE text(25) null, LASTMODIFIEDDATE text(25) null, UPDATENUMBER int null, PREVREVISIONNUM int null, LASTCMD int null, LASTCMDACLVERSION int null, USERDEFINEDFIELD text(300) null, LASTMODIFIEDBYID text(50) null, FRIENDLYNAME text(100) not null, REVISION int not null, SHORTNAME text(30) not null, LONGNAME text(200) not null, ATTACHMENTHANDLING int not null, RESULT int not null, NOTIFYCREATOR text(1) null, NOTIFYASSIGNEE text(1) null, NOTIFYFYI text(1) null, NOTIFYCLOSURETEAM text(1) null, NOTIFYCOORDINATORS text(1) null, COMMENTREQUIRED text(1) not null, constraint PK_ACTIONITEMSTATUSES primary key (ISSUEID, OBJECTID));
--#
CREATE TABLE ACTIONITEMTYPES(CLASSID int null, SEQNO int not null, LASTMODONNODEID text(50) not null, PREVMODONNODEID text(50) null, ISSUEID text(50) not null, OBJECTID text(50) not null, REVISIONNUM int not null, CONTAINERID text(50) not null, AUTHORID text(50) not null, CREATIONDATE text(25) null, LASTMODIFIEDDATE text(25) null, UPDATENUMBER int null, PREVREVISIONNUM int null, LASTCMD int null, LASTCMDACLVERSION int null, USERDEFINEDFIELD text(300) null, LASTMODIFIEDBYID text(50) null, REVISION int not null, LABEL text(200) not null, INSTRUCTIONS text not null, EMAILINSTRUCTIONS text null, ALLOWEDSTATUSES text not null, INITIALSTATUS text(100) not null, COMMENTREQUIRED text(1) not null, ATTACHMENTHANDLING int not null, constraint PK_ACTIONITEMTYPES primary key (ISSUEID, OBJECTID));
--#
CREATE TABLE ATTACHMENTS(TQUNID text(36) not null, OBJECTID text(50) null, ISSUEID text(50) null, DATASTREAM blob not null, CONTENTENCODING text(50) null, CONTENTCHARSET text(50) null, CONTENTTYPE text(100) null, CONTENTID text(100) null, CONTENTLOCATION text(100) null, CONTENTNAME text(100) not null, constraint PK_ATTACHMENTS primary key (TQUNID));
--#
CREATE TABLE COMPLIANCEPOLICIES(CLASSID int null, SEQNO int not null, LASTMODONNODEID text(50) not null, PREVMODONNODEID text(50) null, ISSUEID text(50) not null, OBJECTID text(50) not null, REVISIONNUM int not null, CONTAINERID text(50) not null, AUTHORID text(50) not null, CREATIONDATE text(25) null, LASTMODIFIEDDATE text(25) null, UPDATENUMBER int null, PREVREVISIONNUM int null, LASTCMD int null, LASTCMDACLVERSION int null, USERDEFINEDFIELD text(300) null, LASTMODIFIEDBYID text(50) null, BODY text null, constraint PK_COMPLIANCEPOLICIES primary key (ISSUEID, OBJECTID));
--#
CREATE TABLE DBHISTORY(DATETIME text(25) not null, OPERATION text(20) not null, KUBIVERSION text(100) not null, FROMVERSION int null, TOVERSION int null);
--#
CREATE TABLE DBINFO(FINGERPRINT text(32) not null, VERSION int not null);
--#
CREATE TABLE DETACHEDATTACHMENTS (TQUNID text(36) not null, ISSUEID text(50) not null, OBJECTID text(50) not null, PATH text(300) not null, DETACHEDFILELASTMODTIMESTAMP text(25) null, CONTENTID text(100) not null, constraint PK_DETACHEDATTACHMENTS primary key (TQUNID));
--#
CREATE TABLE DOCREFERENCES(CLASSID int null, SEQNO int not null, LASTMODONNODEID text(50) not null, PREVMODONNODEID text(50) null, ISSUEID text(50) not null, OBJECTID text(50) not null, REVISIONNUM int not null, CONTAINERID text(50) not null, AUTHORID text(50) not null, CREATIONDATE text(25) null, LASTMODIFIEDDATE text(25) null, UPDATENUMBER int null, PREVREVISIONNUM int null, LASTCMD int null, LASTCMDACLVERSION int null, USERDEFINEDFIELD text(300) null, LASTMODIFIEDBYID text(50) null, REFERENCEDOCUMENTID text(50) null, constraint PK_DOCREFERENCES primary key (ISSUEID, OBJECTID));
--#
CREATE TABLE DQ (TQUNID text(36) not null, ISSUEID text(50) not null, DEPENDSID text(50) null, DEPENDSTYPE int null, DEPENDSCOMMANDSTREAM blob null, DEPENDSNODEIDSEQNOKEY text(100) null, DEPENDSACLVERSION int null, constraint PK_DQ primary key (TQUNID));
--#
CREATE TABLE EMAILQ(TIMEQUEUED int not null, NODEID text(50) not null, MIME blob not null, TQUNID text(36) not null);
--#
CREATE TABLE ENTERPRISEDATA(CLASSID int null, SEQNO int not null, LASTMODONNODEID text(50) not null, PREVMODONNODEID text(50) null, ISSUEID text(50) not null, OBJECTID text(50) not null, REVISIONNUM int not null, CONTAINERID text(50) not null, AUTHORID text(50) not null, CREATIONDATE text(25) null, LASTMODIFIEDDATE text(25) null, UPDATENUMBER int null, PREVREVISIONNUM int null, LASTCMD int null, LASTCMDACLVERSION int null, USERDEFINEDFIELD text(300) null, LASTMODIFIEDBYID text(50) null, DATE1 text(25) null, DATE2 text(25) null, DATE3 text(25) null, DATE4 text(25) null, DATE5 text(25) null, DATE6 text(25) null, DATE7 text(25) null, DATE8 text(25) null, DATE9 text(25) null, DATE10 text(25) null, VALUE1 int null, VALUE2 int null, VALUE3 int null, VALUE4 int null, VALUE5 int null, VALUE6 int null, VALUE7 int null, VALUE8 int null, VALUE9 int null, VALUE10 int null, VALUE11 int null, VALUE12 int null, VALUE13 int null, VALUE14 int null, VALUE15 int null, VALUE16 int null, VALUE17 int null, VALUE18 int null, VALUE19 int null, VALUE20 int null, STRING1 text(300) null, STRING2 text(300) null, STRING3 text(300) null, STRING4 text(300) null, STRING5 text(300) null, STRING6 text(300) null, STRING7 text(300) null, STRING8 text(300) null, STRING9 text(300) null, STRING10 text(300) null, LONGSTRING1 text null, LONGSTRING2 text null, LONGSTRING3 text null, LONGSTRING4 text null, LONGSTRING5 text null, LONGSTRING6 text null, LONGSTRING7 text null, LONGSTRING8 text null, LONGSTRING9 text null, LONGSTRING10 text null, constraint PK_ENTERPRISEDATA primary key (ISSUEID, OBJECTID));
--#
CREATE TABLE FILEMORGUE(TQUNID text(36) not null, PATH text(300) not null, DELETEFOLDERWHENEMPTY text(1) null, constraint PK_FILEMORGUE primary key (TQUNID));
--#
CREATE TABLE FILES(CLASSID int null, SEQNO int not null, LASTMODONNODEID text(50) not null, PREVMODONNODEID text(50) null, ISSUEID text(50) not null, OBJECTID text(50) not null, REVISIONNUM int not null, CONTAINERID text(50) not null, AUTHORID text(50) not null, CREATIONDATE text(25) null, LASTMODIFIEDDATE text(25) null, UPDATENUMBER int null, PREVREVISIONNUM int null, LASTCMD int null, LASTCMDACLVERSION int null, USERDEFINEDFIELD text(300) null, LASTMODIFIEDBYID text(50) null, PARENTENTITYID text(50) null, BODY text null, BODYCONTENTTYPE text(100) null, ISOBSOLETE text(1) null, FILENAME text(300) not null, VISIBLENAME text(300) not null, VERSIONSTRING text(300) not null, DOCUMENTHASH text(40) not null, ISFINAL text(1) null, DOCREFERENCEID text(50) not null, constraint PK_FILES primary key (ISSUEID, OBJECTID));
--#
CREATE TABLE FOLDERS(CLASSID int null, SEQNO int not null, LASTMODONNODEID text(50) not null, PREVMODONNODEID text(50) null, ISSUEID text(50) not null, OBJECTID text(50) not null, REVISIONNUM int not null, CONTAINERID text(50) not null, AUTHORID text(50) not null, CREATIONDATE text(25) null, LASTMODIFIEDDATE text(25) null, UPDATENUMBER int null, PREVREVISIONNUM int null, LASTCMD int null, LASTCMDACLVERSION int null, USERDEFINEDFIELD text(300) null, LASTMODIFIEDBYID text(50) null, CONTAINERNAME text(300) null, CONTAINERACLSETTINGS text null, constraint PK_FOLDERS primary key (ISSUEID, OBJECTID));
--#
CREATE TABLE GLOBALSETTINGS(CLASSID int null, SEQNO int not null, LASTMODONNODEID text(50) not null, PREVMODONNODEID text(50) null, ISSUEID text(50) not null, OBJECTID text(50) not null, REVISIONNUM int not null, CONTAINERID text(50) not null, AUTHORID text(50) not null, CREATIONDATE text(25) null, LASTMODIFIEDDATE text(25) null, UPDATENUMBER int null, PREVREVISIONNUM int null, LASTCMD int null, LASTCMDACLVERSION int null, USERDEFINEDFIELD text(300) null, LASTMODIFIEDBYID text(50) null, SINGULARPROJECTLABEL text(30) not null, PLURALPROJECTLABEL text(30) not null, PROJECTREQUIRED text(1) not null, CUSTOMPROJECTSALLOWED text(1) not null, ACTIONITEMSPECXML text null, PROJECTLISTXML text null, ENTERPRISEDATALABELS text null, ENTERPRISEDATATABXSL text null, constraint PK_GLOBALSETTINGS primary key (ISSUEID, OBJECTID));
--#
CREATE TABLE GLOBALSTRINGPROPERTIES(ID int not null, VALUE text(300) not null, constraint PK_GLOBALSTRINGPROPERTIES primary key (ID));
--#
CREATE TABLE IMQ(TQUNID text(36) not null, DATETIMEQUEUED text(25) not null, ISSUEID text(50) not null, KUBIBUILD text(30) not null, FAILCOUNT int not null, LASTRUN text(25) null, ENVELOPESTREAM blob not null, PAYLOADSTREAM blob not null, constraint PK_IMQ primary key (TQUNID));
--#
CREATE TABLE INVITATIONNODES(INVITATIONID text(50) not null, RECIPIENTNODEID text(50) not null, DATECREATED text(25) not null, constraint PK_INVITATIONNODES primary key (INVITATIONID, RECIPIENTNODEID));
--#
CREATE TABLE INVITATIONS (INVITATIONID text(50) not null, SENDERNODEID text(50) not null, RECIPIENTEMAILADDR text(200) not null, RECIPIENTUSERID text(50) null, RECIPIENTNODES text null, ISSUEID text(50) not null, ENVELOPE text not null, MESSAGEBLOB blob not null, INVITATIONSTATE int not null, TQUNID text(36) not null, DATECREATED text(25) not null);
--#
CREATE TABLE ISSUES (CLASSID int null, SEQNO int not null, LASTMODONNODEID text(50) not null, PREVMODONNODEID text(50) null, ISSUEID text(50) not null, OBJECTID text(50) not null, REVISIONNUM int not null, CONTAINERID text(50) not null, AUTHORID text(50) not null, CREATIONDATE text(25) null, LASTMODIFIEDDATE text(25) null, UPDATENUMBER int null, PREVREVISIONNUM int null, LASTCMD int null, LASTCMDACLVERSION int null, USERDEFINEDFIELD text(300) null, LASTMODIFIEDBYID text(50) null, CONTAINERNAME text(300) null, CONTAINERACLSETTINGS text null, ISINITIALIZED text(1) null, BLINDINVITES text null, ISSYSTEMISSUE text(1) not null, ISSUETYPE int not null, ACTIVITYTYPEID text(50) null, ISINCOMPLETE text(1) not null, constraint PK_ISSUES primary key (ISSUEID, OBJECTID));
--#
CREATE TABLE ISSUESETTINGS (CLASSID int null, SEQNO int not null, LASTMODONNODEID text(50) not null, PREVMODONNODEID text(50) null, ISSUEID text(50) not null, OBJECTID text(50) not null, REVISIONNUM int not null, CONTAINERID text(50) not null, AUTHORID text(50) not null, CREATIONDATE text(25) null, LASTMODIFIEDDATE text(25) null, UPDATENUMBER int null, PREVREVISIONNUM int null, LASTCMD int null, LASTCMDACLVERSION int null, USERDEFINEDFIELD text(300) null, LASTMODIFIEDBYID text(50) null, ISSUENAME text(300) not null, ISSUEACLSETTINGS text not null, ISSUEDUEDATE text(25) null, ISSUEPRIORITY int null, ISSUESTATUS int null, DESCRIPTION text null, PROJECTID text(100) null, PROJECTNAME text null, PROJECTNAMEISCUSTOM text(1) null, ISSYSTEMISSUE text(1) not null, ACTIONITEMREVNUM int not null, constraint PK_ISSUESETTINGS primary key (ISSUEID, OBJECTID));
--#
CREATE TABLE KMTPMSG (MSGID integer not null, SENDERID text(50) null, RECIPIENTIDLIST text not null, ISSUEID text(50) null, MESSAGETYPE int not null, ENVELOPE text null, MESSAGEBLOB blob not null, RECEIVEDDATE text(25) not null, constraint PK_KMTPMSG primary key (MSGID));
--#
CREATE TABLE KMTPNODEQ(NODEID text(50) not null, MSGID int not null, RECEIVEDDATE text(25) not null, SENDCOUNT int not null);
--#
CREATE TABLE KMTPQ(MSGID integer not null, SENDERID text(50) null, RECIPIENTIDLIST text not null, ISSUEID text(50) null, MESSAGETYPE int not null, ENVELOPE text null, MESSAGEBLOB blob not null, constraint PK_KMTPQ primary key (MSGID));
--#
CREATE TABLE LOGENTRIES(CLASSID int null, SEQNO int not null, LASTMODONNODEID text(50) not null, PREVMODONNODEID text(50) null, ISSUEID text(50) not null, OBJECTID text(50) not null, REVISIONNUM int not null, CONTAINERID text(50) not null, AUTHORID text(50) not null, CREATIONDATE text(25) null, LASTMODIFIEDDATE text(25) null, UPDATENUMBER int null, PREVREVISIONNUM int null, LASTCMD int null, LASTCMDACLVERSION int null, USERDEFINEDFIELD text(300) null, LASTMODIFIEDBYID text(50) null, PARENTENTITYID text(50) null, BODY text null, BODYCONTENTTYPE text(100) null, ISOBSOLETE text(1) null, ACTIONTYPE int not null, ASSOCIATEDOBJECTIDS text null, OLDENTITIES text null, NEWENTITIES text null, OTHERENTITIES text null, constraint PK_LOGENTRIES primary key (ISSUEID, OBJECTID));
--#
CREATE TABLE LSBI(TQUNID text(36) not null, ISSUEID text(50) not null, TABLEITEMID text(50) null, TABLENODEID text(50) null, TABLECMD int null, TABLECONTAINERID text(50) null, TABLESEQNO int null, DIRTYCONTENT text null, STUBBED text(1) null, ENTITYSTUBDATA text null, UPDATENUMBER int not null, constraint PK_LSBI primary key (TQUNID));
--#
CREATE TABLE LSBN(TQUNID text(36) not null, ISSUEID text(50) not null, NODEID text(50) not null, STORESEQNO int not null, SYNCSEQNO int not null, LASTMSGDATE text(25) null, constraint PK_LSBN primary key (TQUNID));
--#
CREATE TABLE MMQ(TQUNID text(36) not null, ISSUEID text(50) not null, TABLEREQUESTNODE text(50) null, MMQENTRYINDEX text(60) null, DIRECTION int null, NODEID text(50) null, TABLEFIRSTSEQNO int null, TABLELASTSEQNO int null, NEXTRESENDTIMEOUT text(25) null, TABLETIMEOUTMULTIPLIER int null, constraint PK_MMQ primary key (TQUNID));
--#
CREATE TABLE NODEREG(NODEID text(50) not null, USERID text(50) null, CREATETIME text(25) not null, TQUNID text(36) not null);
--#
CREATE TABLE NODES (NODEID text(50) not null, USERID text(50) null, NODESTATE int not null, NODECERT text null, KUBIVERSION int not null, KUBIBUILD text(30) not null, TQUNID text(36) not null, LASTBINDDATE text(25) null, LASTUNBINDDATE text(25) null, LASTBINDIP text(15) null, NUMBINDS int not null, NUMSENDS int not null, NUMPOLLS int not null, NUMRECVS int not null);
--#
CREATE TABLE PARTICIPANTNODES(ISSUEID text(50) not null, OBJECTID text(50) not null, NODEID text(50) not null, USERID text(50) null, NODESTATE int not null, NODECERT text null, KUBIVERSION int not null, KUBIBUILD text(30) not null, TQUNID text(36) not null);
--#
CREATE TABLE PARTICIPANTS(CLASSID int null, SEQNO int not null, LASTMODONNODEID text(50) not null, PREVMODONNODEID text(50) null, ISSUEID text(50) not null, OBJECTID text(50) not null, REVISIONNUM int not null, CONTAINERID text(50) not null, AUTHORID text(50) not null, CREATIONDATE text(25) null, LASTMODIFIEDDATE text(25) null, UPDATENUMBER int null, PREVREVISIONNUM int null, LASTCMD int null, LASTCMDACLVERSION int null, USERDEFINEDFIELD text(300) null, LASTMODIFIEDBYID text(50) null, PARTICIPANTSTATE int not null, PARTICIPANTROLE int not null, PARTICIPANTTEAM int not null, ISREQUIREDMEMBER text(1) null, USERID text(50) null, ISAGENT text(1) null, NAME text(150) not null, EMAILADDRESS text(200) not null, ISEMAILONLY text(1) not null, INVITATION text null, ACCEPTRESENDCOUNT int null, ACCEPTRESENDTIMEOUT text(25) null, ACCEPTLASTSENTTONODEID text(50) null, constraint PK_PARTICIPANTS primary key (ISSUEID, OBJECTID));
--#
CREATE TABLE PARTICIPANTSETTINGS(CLASSID int null, SEQNO int not null, LASTMODONNODEID text(50) not null, PREVMODONNODEID text(50) null, ISSUEID text(50) not null, OBJECTID text(50) not null, REVISIONNUM int not null, CONTAINERID text(50) not null, AUTHORID text(50) not null, CREATIONDATE text(25) null, LASTMODIFIEDDATE text(25) null, UPDATENUMBER int null, PREVREVISIONNUM int null, LASTCMD int null, LASTCMDACLVERSION int null, USERDEFINEDFIELD text(300) null, LASTMODIFIEDBYID text(50) null, PARTICIPANTID text(50) not null, TASKPIMSYNC text(1) null, MOBILESUPPORT text(1) null, NOTIFYBYEMAIL text(1) null, MARKEDCRITICAL text(1) null, constraint PK_PARTICIPANTSETTINGS primary key (ISSUEID, OBJECTID));
--#
CREATE TABLE PARTITIONS(PARTITIONID text(50) not null, NAME text(100) not null, LDAPDN text(300) not null, SERVERNODEID text(50) not null, TQUNID text(36) not null);
--#
CREATE TABLE PROJECTS(CLASSID int null, SEQNO int not null, LASTMODONNODEID text(50) not null, PREVMODONNODEID text(50) null, ISSUEID text(50) not null, OBJECTID text(50) not null, REVISIONNUM int not null, CONTAINERID text(50) not null, AUTHORID text(50) not null, CREATIONDATE text(25) null, LASTMODIFIEDDATE text(25) null, UPDATENUMBER int null, PREVREVISIONNUM int null, LASTCMD int null, LASTCMDACLVERSION int null, USERDEFINEDFIELD text(300) null, LASTMODIFIEDBYID text(50) null, NAME text(100) not null, ID text(100) null, constraint PK_PROJECTS primary key (ISSUEID, OBJECTID));
--#
CREATE TABLE TASKCOMPLETIONS(CLASSID int null, SEQNO int not null, LASTMODONNODEID text(50) not null, PREVMODONNODEID text(50) null, ISSUEID text(50) not null, OBJECTID text(50) not null, REVISIONNUM int not null, CONTAINERID text(50) not null, AUTHORID text(50) not null, CREATIONDATE text(25) null, LASTMODIFIEDDATE text(25) null, UPDATENUMBER int null, PREVREVISIONNUM int null, LASTCMD int null, LASTCMDACLVERSION int null, USERDEFINEDFIELD text(300) null, LASTMODIFIEDBYID text(50) null, PARENTENTITYID text(50) null, BODY text null, BODYCONTENTTYPE text(100) null, ISOBSOLETE text(1) null, TASKID text(50) not null, DISPOSITION int not null, STATUSID text(50) not null, SHORTNAME text(30) not null, LONGNAME text(200) not null, constraint PK_TASKCOMPLETIONS primary key (ISSUEID, OBJECTID));
--#
CREATE TABLE TASKS(CLASSID int null, SEQNO int not null, LASTMODONNODEID text(50) not null, PREVMODONNODEID text(50) null, ISSUEID text(50) not null, OBJECTID text(50) not null, REVISIONNUM int not null, CONTAINERID text(50) not null, AUTHORID text(50) not null, CREATIONDATE text(25) null, LASTMODIFIEDDATE text(25) null, UPDATENUMBER int null, PREVREVISIONNUM int null, LASTCMD int null, LASTCMDACLVERSION int null, USERDEFINEDFIELD text(300) null, LASTMODIFIEDBYID text(50) null, PARENTENTITYID text(50) null, BODY text null, BODYCONTENTTYPE text(100) null, ISOBSOLETE text(1) null, DUETIME text(25) null, ASSIGNEDTO text(50) not null, TARGETOBJECTIDS text null, RESPONSEID text(50) not null, TYPEID text(50) not null, LABEL text(200) not null, INSTRUCTIONS text not null, ALLOWEDSTATUSES text not null, ISSERIALREVIEW text(1) null, DAYSTOREVIEW int null, REVIEWERIDS text(500) null, REVIEWTYPE int null, REVIEWGROUP text(300) null, constraint PK_TASKS primary key (ISSUEID, OBJECTID));
--#
CREATE TABLE USERS (USERID text(50) not null, USERSID text(100) not null, ENTERPRISEUSER text(1) not null, USEREMAILADDRESS text(200) null, EMAILVALIDATED text(1) null, VALIDATIONCOOKIE text(50) null, CREATETIME text(25) not null, TQUNID text(36) not null, PARTITIONID text(50) null);
--#
CREATE VIEW CRITICALISSUES as 
    
   
   		select
    			USERID, ISSUEID, ISSUENAME, min(DATE1) DATE1
    			from (
    			select p.USERID USERID, p.ISSUEID ISSUEID, iset.ISSUENAME ISSUENAME, t.DUETIME DATE1
    				from PARTICIPANTS p
    				join TASKS t on t.ASSIGNEDTO = p.OBJECTID
    				join TASKCOMPLETIONS tc on tc.TASKID = t.OBJECTID
    				join ISSUESETTINGS iset on iset.ISSUEID = p.ISSUEID
    				where (t.ISOBSOLETE = 'n' or t.ISOBSOLETE is null)
    				and tc.DISPOSITION = 1
    				and iset.ISSUESTATUS = 1
    			union
    			select p.USERID USERID, p.ISSUEID ISSUEID, iset.ISSUENAME ISSUENAME, iset.ISSUEDUEDATE DATE1
    				from PARTICIPANTS p
    				join PARTICIPANTSETTINGS ps on ps.PARTICIPANTID = p.OBJECTID
    				join ISSUESETTINGS iset on iset.ISSUEID = p.ISSUEID
    				where ps.MARKEDCRITICAL = 'y'
    				and iset.ISSUESTATUS = 1
    			) as CRITICALDATA
    			group by USERID, ISSUEID, ISSUENAME;
--#
CREATE VIEW CURRENTFILES as 
    
   
   		select
    			d.ISSUEID as ISSUEID,
    			d.REFERENCEDOCUMENTID as OBJECTID,
    			f.VISIBLENAME as VISIBLENAME
    			from
    				DOCREFERENCES d
    				join FILES f on f.OBJECTID = d.REFERENCEDOCUMENTID;
--#
CREATE VIEW ISSUEDATA as 
    
   
   		select
    			ISSUES.OBJECTID as ISSUEID,
    			ISSUES.CREATIONDATE as CREATIONDATE,
    			ISSUES.AUTHORID as AUTHORID,
    			ISSUES.LASTMODIFIEDDATE as LASTMODIFIEDDATE,
    			ISSUES.LASTMODIFIEDBYID as LASTMODIFIEDBYID,
    			ISSUESETTINGS.ISSUENAME as ISSUENAME,
    			ISSUES.ISINITIALIZED as ISINITIALIZED,
    			ISSUES.ISSYSTEMISSUE as ISSYSTEMISSUE,
    			ISSUES.ISSUETYPE as ISSUETYPE,
    			ISSUES.ISINCOMPLETE as ISINCOMPLETE,
    			ISSUESETTINGS.REVISIONNUM as ISSUESETTINGS_REVISIONNUM,
    			ISSUESETTINGS.LASTMODIFIEDDATE as ISSUESETTINGS_LASTMODIFIEDDATE,
    			ISSUESETTINGS.LASTMODIFIEDBYID as ISSUESETTINGS_LASTMODIFIEDBYID,
    			ISSUESETTINGS.ISSUEDUEDATE as ISSUEDUEDATE,
    			ISSUESETTINGS.ISSUEPRIORITY as ISSUEPRIORITY,
    			ISSUESETTINGS.ISSUESTATUS as ISSUESTATUS,
    			ISSUESETTINGS.DESCRIPTION as DESCRIPTION,
    			ISSUESETTINGS.PROJECTID as PROJECTID,
    			ISSUESETTINGS.PROJECTNAME as PROJECTNAME,
    			ISSUESETTINGS.PROJECTNAMEISCUSTOM as PROJECTNAMEISCUSTOM,
    			ENTERPRISEDATA.REVISIONNUM as ENTERPRISEDATA_REVISIONNUM,
    			ENTERPRISEDATA.CREATIONDATE as ENTERPRISEDATA_CREATIONDATE,
    			ENTERPRISEDATA.AUTHORID as ENTERPRISEDATA_AUTHORID,
    			ENTERPRISEDATA.LASTMODIFIEDDATE as ENTERPRISEDATA_LASTMODIFIEDDATE,
    			ENTERPRISEDATA.LASTMODIFIEDBYID as ENTERPRISEDATA_LASTMODIFIEDBYID,
    			ENTERPRISEDATA.DATE1 as DATE1,
    			ENTERPRISEDATA.DATE2 as DATE2,
    			ENTERPRISEDATA.DATE3 as DATE3,
    			ENTERPRISEDATA.DATE4 as DATE4,
    			ENTERPRISEDATA.DATE5 as DATE5,
    			ENTERPRISEDATA.DATE6 as DATE6,
    			ENTERPRISEDATA.DATE7 as DATE7,
    			ENTERPRISEDATA.DATE8 as DATE8,
    			ENTERPRISEDATA.DATE9 as DATE9,
    			ENTERPRISEDATA.DATE10 as DATE10,
    			ENTERPRISEDATA.VALUE1 as VALUE1,
    			ENTERPRISEDATA.VALUE2 as VALUE2,
    			ENTERPRISEDATA.VALUE3 as VALUE3,
    			ENTERPRISEDATA.VALUE4 as VALUE4,
    			ENTERPRISEDATA.VALUE5 as VALUE5,
    			ENTERPRISEDATA.VALUE6 as VALUE6,
    			ENTERPRISEDATA.VALUE7 as VALUE7,
    			ENTERPRISEDATA.VALUE8 as VALUE8,
    			ENTERPRISEDATA.VALUE9 as VALUE9,
    			ENTERPRISEDATA.VALUE10 as VALUE10,
    			ENTERPRISEDATA.VALUE11 as VALUE11,
    			ENTERPRISEDATA.VALUE12 as VALUE12,
    			ENTERPRISEDATA.VALUE13 as VALUE13,
    			ENTERPRISEDATA.VALUE14 as VALUE14,
    			ENTERPRISEDATA.VALUE15 as VALUE15,
    			ENTERPRISEDATA.VALUE16 as VALUE16,
    			ENTERPRISEDATA.VALUE17 as VALUE17,
    			ENTERPRISEDATA.VALUE18 as VALUE18,
    			ENTERPRISEDATA.VALUE19 as VALUE19,
    			ENTERPRISEDATA.VALUE20 as VALUE20,
    			ENTERPRISEDATA.STRING1 as STRING1,
    			ENTERPRISEDATA.STRING2 as STRING2,
    			ENTERPRISEDATA.STRING3 as STRING3,
    			ENTERPRISEDATA.STRING4 as STRING4,
    			ENTERPRISEDATA.STRING5 as STRING5,
    			ENTERPRISEDATA.STRING6 as STRING6,
    			ENTERPRISEDATA.STRING7 as STRING7,
    			ENTERPRISEDATA.STRING8 as STRING8,
    			ENTERPRISEDATA.STRING9 as STRING9,
    			ENTERPRISEDATA.STRING10 as STRING10,
    			ENTERPRISEDATA.LONGSTRING1 as LONGSTRING1,
    			ENTERPRISEDATA.LONGSTRING2 as LONGSTRING2,
    			ENTERPRISEDATA.LONGSTRING3 as LONGSTRING3,
    			ENTERPRISEDATA.LONGSTRING4 as LONGSTRING4,
    			ENTERPRISEDATA.LONGSTRING5 as LONGSTRING5,
    			ENTERPRISEDATA.LONGSTRING6 as LONGSTRING6,
    			ENTERPRISEDATA.LONGSTRING7 as LONGSTRING7,
    			ENTERPRISEDATA.LONGSTRING8 as LONGSTRING8,
    			ENTERPRISEDATA.LONGSTRING9 as LONGSTRING9,
    			ENTERPRISEDATA.LONGSTRING10 as LONGSTRING10
    		from
    			ISSUES 
    			join ISSUESETTINGS on ISSUES.OBJECTID = ISSUESETTINGS.ISSUEID
    			left outer join ENTERPRISEDATA on ISSUES.OBJECTID = ENTERPRISEDATA.ISSUEID;
--#
CREATE VIEW ITEMS as 
    
   select 'FILES' as TABLENAME, CLASSID, SEQNO, LASTMODONNODEID, PREVMODONNODEID, ISSUEID, OBJECTID, REVISIONNUM, CONTAINERID, AUTHORID, CREATIONDATE, LASTMODIFIEDDATE, UPDATENUMBER, PREVREVISIONNUM, LASTCMD, LASTCMDACLVERSION, USERDEFINEDFIELD, LASTMODIFIEDBYID, PARENTENTITYID, BODY, BODYCONTENTTYPE, ISOBSOLETE, FILENAME, VISIBLENAME, VERSIONSTRING, DOCUMENTHASH, ISFINAL, DOCREFERENCEID, NULL as ACTIONTYPE, NULL as ASSOCIATEDOBJECTIDS, NULL as OLDENTITIES, NULL as NEWENTITIES, NULL as OTHERENTITIES, NULL as TQUNID, NULL as TABLEITEMID, NULL as TABLENODEID, NULL as TABLECMD, NULL as TABLECONTAINERID, NULL as TABLESEQNO, NULL as DIRTYCONTENT, NULL as STUBBED, NULL as ENTITYSTUBDATA, NULL as PARTICIPANTSTATE, NULL as PARTICIPANTROLE, NULL as PARTICIPANTTEAM, NULL as ISREQUIREDMEMBER, NULL as USERID, NULL as ISAGENT, NULL as NAME, NULL as EMAILADDRESS, NULL as ISEMAILONLY, NULL as INVITATION, NULL as ACCEPTRESENDCOUNT, NULL as ACCEPTRESENDTIMEOUT, NULL as ACCEPTLASTSENTTONODEID, NULL as TASKID, NULL as DISPOSITION, NULL as STATUSID, NULL as SHORTNAME, NULL as LONGNAME, NULL as DUETIME, NULL as ASSIGNEDTO, NULL as TARGETOBJECTIDS, NULL as RESPONSEID, NULL as TYPEID, NULL as LABEL, NULL as INSTRUCTIONS, NULL as ALLOWEDSTATUSES, NULL as ISSERIALREVIEW, NULL as DAYSTOREVIEW, NULL as REVIEWERIDS, NULL as REVIEWTYPE, NULL as REVIEWGROUP from FILES
    union all
    select 'LOGENTRIES' as TABLENAME, CLASSID, SEQNO, LASTMODONNODEID, PREVMODONNODEID, ISSUEID, OBJECTID, REVISIONNUM, CONTAINERID, AUTHORID, CREATIONDATE, LASTMODIFIEDDATE, UPDATENUMBER, PREVREVISIONNUM, LASTCMD, LASTCMDACLVERSION, USERDEFINEDFIELD, LASTMODIFIEDBYID, PARENTENTITYID, BODY, BODYCONTENTTYPE, ISOBSOLETE, NULL as FILENAME, NULL as VISIBLENAME, NULL as VERSIONSTRING, NULL as DOCUMENTHASH, NULL as ISFINAL, NULL as DOCREFERENCEID, ACTIONTYPE, ASSOCIATEDOBJECTIDS, OLDENTITIES, NEWENTITIES, OTHERENTITIES, NULL as TQUNID, NULL as TABLEITEMID, NULL as TABLENODEID, NULL as TABLECMD, NULL as TABLECONTAINERID, NULL as TABLESEQNO, NULL as DIRTYCONTENT, NULL as STUBBED, NULL as ENTITYSTUBDATA, NULL as PARTICIPANTSTATE, NULL as PARTICIPANTROLE, NULL as PARTICIPANTTEAM, NULL as ISREQUIREDMEMBER, NULL as USERID, NULL as ISAGENT, NULL as NAME, NULL as EMAILADDRESS, NULL as ISEMAILONLY, NULL as INVITATION, NULL as ACCEPTRESENDCOUNT, NULL as ACCEPTRESENDTIMEOUT, NULL as ACCEPTLASTSENTTONODEID, NULL as TASKID, NULL as DISPOSITION, NULL as STATUSID, NULL as SHORTNAME, NULL as LONGNAME, NULL as DUETIME, NULL as ASSIGNEDTO, NULL as TARGETOBJECTIDS, NULL as RESPONSEID, NULL as TYPEID, NULL as LABEL, NULL as INSTRUCTIONS, NULL as ALLOWEDSTATUSES, NULL as ISSERIALREVIEW, NULL as DAYSTOREVIEW, NULL as REVIEWERIDS, NULL as REVIEWTYPE, NULL as REVIEWGROUP from LOGENTRIES
    union all
    select 'LSBI' as TABLENAME, NULL as CLASSID, NULL as SEQNO, NULL as LASTMODONNODEID, NULL as PREVMODONNODEID, ISSUEID, NULL as OBJECTID, NULL as REVISIONNUM, NULL as CONTAINERID, NULL as AUTHORID, NULL as CREATIONDATE, NULL as LASTMODIFIEDDATE, UPDATENUMBER, NULL as PREVREVISIONNUM, NULL as LASTCMD, NULL as LASTCMDACLVERSION, NULL as USERDEFINEDFIELD, NULL as LASTMODIFIEDBYID, NULL as PARENTENTITYID, NULL as BODY, NULL as BODYCONTENTTYPE, NULL as ISOBSOLETE, NULL as FILENAME, NULL as VISIBLENAME, NULL as VERSIONSTRING, NULL as DOCUMENTHASH, NULL as ISFINAL, NULL as DOCREFERENCEID, NULL as ACTIONTYPE, NULL as ASSOCIATEDOBJECTIDS, NULL as OLDENTITIES, NULL as NEWENTITIES, NULL as OTHERENTITIES, TQUNID, TABLEITEMID, TABLENODEID, TABLECMD, TABLECONTAINERID, TABLESEQNO, DIRTYCONTENT, STUBBED, ENTITYSTUBDATA, NULL as PARTICIPANTSTATE, NULL as PARTICIPANTROLE, NULL as PARTICIPANTTEAM, NULL as ISREQUIREDMEMBER, NULL as USERID, NULL as ISAGENT, NULL as NAME, NULL as EMAILADDRESS, NULL as ISEMAILONLY, NULL as INVITATION, NULL as ACCEPTRESENDCOUNT, NULL as ACCEPTRESENDTIMEOUT, NULL as ACCEPTLASTSENTTONODEID, NULL as TASKID, NULL as DISPOSITION, NULL as STATUSID, NULL as SHORTNAME, NULL as LONGNAME, NULL as DUETIME, NULL as ASSIGNEDTO, NULL as TARGETOBJECTIDS, NULL as RESPONSEID, NULL as TYPEID, NULL as LABEL, NULL as INSTRUCTIONS, NULL as ALLOWEDSTATUSES, NULL as ISSERIALREVIEW, NULL as DAYSTOREVIEW, NULL as REVIEWERIDS, NULL as REVIEWTYPE, NULL as REVIEWGROUP from LSBI where TABLECMD=3
    union all
    select 'PARTICIPANTS' as TABLENAME, CLASSID, SEQNO, LASTMODONNODEID, PREVMODONNODEID, ISSUEID, OBJECTID, REVISIONNUM, CONTAINERID, AUTHORID, CREATIONDATE, LASTMODIFIEDDATE, UPDATENUMBER, PREVREVISIONNUM, LASTCMD, LASTCMDACLVERSION, USERDEFINEDFIELD, LASTMODIFIEDBYID, NULL as PARENTENTITYID, NULL as BODY, NULL as BODYCONTENTTYPE, NULL as ISOBSOLETE, NULL as FILENAME, NULL as VISIBLENAME, NULL as VERSIONSTRING, NULL as DOCUMENTHASH, NULL as ISFINAL, NULL as DOCREFERENCEID, NULL as ACTIONTYPE, NULL as ASSOCIATEDOBJECTIDS, NULL as OLDENTITIES, NULL as NEWENTITIES, NULL as OTHERENTITIES, NULL as TQUNID, NULL as TABLEITEMID, NULL as TABLENODEID, NULL as TABLECMD, NULL as TABLECONTAINERID, NULL as TABLESEQNO, NULL as DIRTYCONTENT, NULL as STUBBED, NULL as ENTITYSTUBDATA, PARTICIPANTSTATE, PARTICIPANTROLE, PARTICIPANTTEAM, ISREQUIREDMEMBER, USERID, ISAGENT, NAME, EMAILADDRESS, ISEMAILONLY, INVITATION, ACCEPTRESENDCOUNT, ACCEPTRESENDTIMEOUT, ACCEPTLASTSENTTONODEID, NULL as TASKID, NULL as DISPOSITION, NULL as STATUSID, NULL as SHORTNAME, NULL as LONGNAME, NULL as DUETIME, NULL as ASSIGNEDTO, NULL as TARGETOBJECTIDS, NULL as RESPONSEID, NULL as TYPEID, NULL as LABEL, NULL as INSTRUCTIONS, NULL as ALLOWEDSTATUSES, NULL as ISSERIALREVIEW, NULL as DAYSTOREVIEW, NULL as REVIEWERIDS, NULL as REVIEWTYPE, NULL as REVIEWGROUP from PARTICIPANTS
    union all
    select 'TASKCOMPLETIONS' as TABLENAME, CLASSID, SEQNO, LASTMODONNODEID, PREVMODONNODEID, ISSUEID, OBJECTID, REVISIONNUM, CONTAINERID, AUTHORID, CREATIONDATE, LASTMODIFIEDDATE, UPDATENUMBER, PREVREVISIONNUM, LASTCMD, LASTCMDACLVERSION, USERDEFINEDFIELD, LASTMODIFIEDBYID, PARENTENTITYID, BODY, BODYCONTENTTYPE, ISOBSOLETE, NULL as FILENAME, NULL as VISIBLENAME, NULL as VERSIONSTRING, NULL as DOCUMENTHASH, NULL as ISFINAL, NULL as DOCREFERENCEID, NULL as ACTIONTYPE, NULL as ASSOCIATEDOBJECTIDS, NULL as OLDENTITIES, NULL as NEWENTITIES, NULL as OTHERENTITIES, NULL as TQUNID, NULL as TABLEITEMID, NULL as TABLENODEID, NULL as TABLECMD, NULL as TABLECONTAINERID, NULL as TABLESEQNO, NULL as DIRTYCONTENT, NULL as STUBBED, NULL as ENTITYSTUBDATA, NULL as PARTICIPANTSTATE, NULL as PARTICIPANTROLE, NULL as PARTICIPANTTEAM, NULL as ISREQUIREDMEMBER, NULL as USERID, NULL as ISAGENT, NULL as NAME, NULL as EMAILADDRESS, NULL as ISEMAILONLY, NULL as INVITATION, NULL as ACCEPTRESENDCOUNT, NULL as ACCEPTRESENDTIMEOUT, NULL as ACCEPTLASTSENTTONODEID, TASKID, DISPOSITION, STATUSID, SHORTNAME, LONGNAME, NULL as DUETIME, NULL as ASSIGNEDTO, NULL as TARGETOBJECTIDS, NULL as RESPONSEID, NULL as TYPEID, NULL as LABEL, NULL as INSTRUCTIONS, NULL as ALLOWEDSTATUSES, NULL as ISSERIALREVIEW, NULL as DAYSTOREVIEW, NULL as REVIEWERIDS, NULL as REVIEWTYPE, NULL as REVIEWGROUP from TASKCOMPLETIONS
    union all
    select 'TASKS' as TABLENAME, CLASSID, SEQNO, LASTMODONNODEID, PREVMODONNODEID, ISSUEID, OBJECTID, REVISIONNUM, CONTAINERID, AUTHORID, CREATIONDATE, LASTMODIFIEDDATE, UPDATENUMBER, PREVREVISIONNUM, LASTCMD, LASTCMDACLVERSION, USERDEFINEDFIELD, LASTMODIFIEDBYID, PARENTENTITYID, BODY, BODYCONTENTTYPE, ISOBSOLETE, NULL as FILENAME, NULL as VISIBLENAME, NULL as VERSIONSTRING, NULL as DOCUMENTHASH, NULL as ISFINAL, NULL as DOCREFERENCEID, NULL as ACTIONTYPE, NULL as ASSOCIATEDOBJECTIDS, NULL as OLDENTITIES, NULL as NEWENTITIES, NULL as OTHERENTITIES, NULL as TQUNID, NULL as TABLEITEMID, NULL as TABLENODEID, NULL as TABLECMD, NULL as TABLECONTAINERID, NULL as TABLESEQNO, NULL as DIRTYCONTENT, NULL as STUBBED, NULL as ENTITYSTUBDATA, NULL as PARTICIPANTSTATE, NULL as PARTICIPANTROLE, NULL as PARTICIPANTTEAM, NULL as ISREQUIREDMEMBER, NULL as USERID, NULL as ISAGENT, NULL as NAME, NULL as EMAILADDRESS, NULL as ISEMAILONLY, NULL as INVITATION, NULL as ACCEPTRESENDCOUNT, NULL as ACCEPTRESENDTIMEOUT, NULL as ACCEPTLASTSENTTONODEID, NULL as TASKID, NULL as DISPOSITION, NULL as STATUSID, NULL as SHORTNAME, NULL as LONGNAME, DUETIME, ASSIGNEDTO, TARGETOBJECTIDS, RESPONSEID, TYPEID, LABEL, INSTRUCTIONS, ALLOWEDSTATUSES, ISSERIALREVIEW, DAYSTOREVIEW, REVIEWERIDS, REVIEWTYPE, REVIEWGROUP from TASKS;
--#
CREATE VIEW TASKINFO as 
    
   
   		select
    			t.ISSUEID as ISSUEID,
    			t.OBJECTID as OBJECTID,
    			t.ASSIGNEDTO as ASSIGNEDTO,
    			t.TARGETOBJECTIDS as TARGETOBJECTIDS,
    			t.DUETIME as DUETIME,
    			t.ISOBSOLETE as ISOBSOLETE,
    			tc.DISPOSITION as DISPOSITION
    			from
    				TASKS t
    				join TASKCOMPLETIONS tc on tc.TASKID = t.OBJECTID;
--#
CREATE INDEX DQ_ISSUEID_DEPENDSID on DQ (ISSUEID, DEPENDSID);
--#
CREATE INDEX EMAILQ_TIMEQUEUED on EMAILQ (TIMEQUEUED);
--#
CREATE INDEX FOLDERS_CONTAINERID_ISSUEID on FOLDERS (CONTAINERID, ISSUEID);
--#
CREATE INDEX IMQ_DATETIMEQUEUED on IMQ (DATETIMEQUEUED);
--#
CREATE INDEX INVITATIONS_RECIPIENTUSERID_INVITATIONID on INVITATIONS (RECIPIENTUSERID, INVITATIONID);
--#
CREATE INDEX INVITATIONS_TQUNID on INVITATIONS (TQUNID);
--#
CREATE INDEX ISSUESETTINGS_CONTAINERID on ISSUESETTINGS (CONTAINERID);
--#
CREATE INDEX KMTPMSG_RECEIVEDDATE on KMTPMSG (RECEIVEDDATE desc);
--#
CREATE INDEX KMTPNODEQ_MSGID on KMTPNODEQ (MSGID);
--#
CREATE INDEX KMTPNODEQ_NODEID_MSGID on KMTPNODEQ (NODEID, MSGID);
--#
CREATE INDEX KMTPNODEQ_RECEIVEDDATE on KMTPNODEQ (RECEIVEDDATE desc);
--#
CREATE INDEX LSBI_ISSUEID_TABLEITEMID on LSBI (ISSUEID, TABLEITEMID);
--#
CREATE INDEX LSBN_ISSUEID_NODEID on LSBN (ISSUEID, NODEID);
--#
CREATE INDEX MMQ_ISSUEID_MMQENTRYINDEX on MMQ (ISSUEID, MMQENTRYINDEX);
--#
CREATE INDEX NODEREG_NODEID_USERID on NODEREG (NODEID, USERID);
--#
CREATE INDEX NODEREG_TQUNID on NODEREG (TQUNID);
--#
CREATE INDEX NODEREG_USERID_NODEID on NODEREG (USERID, NODEID);
--#
CREATE INDEX NODES_NODEID on NODES (NODEID);
--#
CREATE INDEX NODES_TQUNID on NODES (TQUNID);
--#
CREATE INDEX PARTICIPANTNODES_ISSUEID_OBJECTID_NODEID on PARTICIPANTNODES (ISSUEID, OBJECTID, NODEID);
--#
CREATE INDEX PARTICIPANTNODES_TQUNID on PARTICIPANTNODES (TQUNID);
--#
CREATE INDEX PARTICIPANTSETTINGS_PARTICIPANTID on PARTICIPANTSETTINGS (PARTICIPANTID);
--#
CREATE INDEX PARTITIONS_LDAPDN on PARTITIONS (LDAPDN);
--#
CREATE INDEX PARTITIONS_PARTITIONID_SERVERNODEID on PARTITIONS (PARTITIONID, SERVERNODEID);
--#
CREATE INDEX PARTITIONS_SERVERNODEID_PARTITIONID on PARTITIONS (SERVERNODEID, PARTITIONID);
--#
CREATE INDEX PARTITIONS_TQUNID on PARTITIONS (TQUNID);
--#
CREATE INDEX TASKCOMPLETIONS_TASKID on TASKCOMPLETIONS (TASKID);
--#
CREATE INDEX TASKS_ASSIGNEDTO on TASKS (ASSIGNEDTO);
--#
CREATE INDEX USERS_PARTITIONID_USERID on USERS (PARTITIONID, USERID);
--#
CREATE INDEX USERS_TQUNID on USERS (TQUNID);
--#
CREATE INDEX USERS_USERID_PARTITIONID on USERS (USERID, PARTITIONID);
--#
CREATE INDEX USERS_USERSID_USERID on USERS (USERSID, USERID);
--#
select NEWENTITIES from ITEMS where ((ISSUEID = 'x') and (OBJECTID = 'y'))
--#
SELECT 1 FROM t1 WHERE a=1 UNION ALL SELECT 2 FROM t1 WHERE b=0
--#
SELECT 1 FROM t1 WHERE a=1 UNION SELECT 2 FROM t1 WHERE b=0
--#
SELECT 1 FROM t1 WHERE a=1 UNION ALL SELECT 2 FROM t1 WHERE b=4
--#
SELECT 1 FROM t1 WHERE a=1 UNION SELECT 2 FROM t1 WHERE b=4
--#
SELECT 1 FROM t1 WHERE a=0 UNION ALL SELECT 2 FROM t1 WHERE b=4
--#
SELECT 1 FROM t1 WHERE a=0 UNION SELECT 2 FROM t1 WHERE b=4
--#
SELECT 1 FROM t1 WHERE a=0 UNION ALL SELECT 2 FROM t1 WHERE b=0
--#
SELECT 1 FROM t1 WHERE a=0 UNION SELECT 2 FROM t1 WHERE b=0
--#
SELECT (SELECT 1 FROM t1 WHERE a=1 UNION ALL SELECT 2 FROM t1 WHERE b=0)
--#
SELECT (SELECT 1 FROM t1 WHERE a=1 UNION SELECT 2 FROM t1 WHERE b=0)
--#
SELECT (SELECT 1 FROM t1 WHERE a=1 UNION ALL SELECT 2 FROM t1 WHERE b=4)
--#
SELECT (SELECT 1 FROM t1 WHERE a=1 UNION SELECT 2 FROM t1 WHERE b=4)
--#
SELECT (SELECT 1 FROM t1 WHERE a=0 UNION ALL SELECT 2 FROM t1 WHERE b=4)
--#
SELECT (SELECT 1 FROM t1 WHERE a=0 UNION SELECT 2 FROM t1 WHERE b=4)
--#
SELECT (SELECT 1 FROM t1 WHERE a=0 UNION ALL SELECT 2 FROM t1 WHERE b=0)
--#
SELECT (SELECT 1 FROM t1 WHERE a=0 UNION SELECT 2 FROM t1 WHERE b=0)
--#
SELECT EXISTS
      (SELECT 1 FROM t1 WHERE a=1 UNION ALL SELECT 2 FROM t1 WHERE b=0)
--#
SELECT EXISTS
      (SELECT 1 FROM t1 WHERE a=1 UNION SELECT 2 FROM t1 WHERE b=0)
--#
SELECT EXISTS
      (SELECT 1 FROM t1 WHERE a=1 UNION ALL SELECT 2 FROM t1 WHERE b=4)
--#
SELECT EXISTS
      (SELECT 1 FROM t1 WHERE a=1 UNION SELECT 2 FROM t1 WHERE b=4)
--#
SELECT EXISTS
      (SELECT 1 FROM t1 WHERE a=0 UNION ALL SELECT 2 FROM t1 WHERE b=4)
--#
SELECT EXISTS
      (SELECT 1 FROM t1 WHERE a=0 UNION SELECT 2 FROM t1 WHERE b=4)
--#
SELECT EXISTS
      (SELECT 1 FROM t1 WHERE a=0 UNION ALL SELECT 2 FROM t1 WHERE b=0)
--#
SELECT EXISTS
      (SELECT 1 FROM t1 WHERE a=0 UNION SELECT 2 FROM t1 WHERE b=0)
--#
INSERT INTO t2 SELECT x+2, y+2 FROM t2;
--#
INSERT INTO t2 SELECT x+4, y+4 FROM t2;
--#
INSERT INTO t2 SELECT x+8, y+8 FROM t2;
--#
INSERT INTO t2 SELECT x+16, y+16 FROM t2;
--#
INSERT INTO t2 SELECT x+32, y+32 FROM t2;
--#
INSERT INTO t2 SELECT x+64, y+64 FROM t2;
--#
SELECT count(*), sum(x), sum(y) FROM t2;
--#
SELECT 1 FROM t2 WHERE x=0
    UNION ALL
    SELECT 2 FROM t2 WHERE x=1
    UNION ALL
    SELECT 3 FROM t2 WHERE x=2
    UNION ALL
    SELECT 4 FROM t2 WHERE x=3
    UNION ALL
    SELECT 5 FROM t2 WHERE x=4
    UNION ALL
    SELECT 6 FROM t2 WHERE y=0
    UNION ALL
    SELECT 7 FROM t2 WHERE y=1
    UNION ALL
    SELECT 8 FROM t2 WHERE y=2
    UNION ALL
    SELECT 9 FROM t2 WHERE y=3
    UNION ALL
    SELECT 10 FROM t2 WHERE y=4
--#
SELECT (
      SELECT 1 FROM t2 WHERE x=0
      UNION ALL
      SELECT 2 FROM t2 WHERE x=1
      UNION ALL
      SELECT 3 FROM t2 WHERE x=2
      UNION ALL
      SELECT 4 FROM t2 WHERE x=3
      UNION ALL
      SELECT 5 FROM t2 WHERE x=4
      UNION ALL
      SELECT 6 FROM t2 WHERE y=0
      UNION ALL
      SELECT 7 FROM t2 WHERE y=1
      UNION ALL
      SELECT 8 FROM t2 WHERE y=2
      UNION ALL
      SELECT 9 FROM t2 WHERE y=3
      UNION ALL
      SELECT 10 FROM t2 WHERE y=4
    )
--#
SELECT (
      SELECT 1 FROM t2 WHERE x=0
      UNION ALL
      SELECT 2 FROM t2 WHERE x=-1
      UNION ALL
      SELECT 3 FROM t2 WHERE x=2
      UNION ALL
      SELECT 4 FROM t2 WHERE x=3
      UNION ALL
      SELECT 5 FROM t2 WHERE x=4
      UNION ALL
      SELECT 6 FROM t2 WHERE y=0
      UNION ALL
      SELECT 7 FROM t2 WHERE y=1
      UNION ALL
      SELECT 8 FROM t2 WHERE y=2
      UNION ALL
      SELECT 9 FROM t2 WHERE y=3
      UNION ALL
      SELECT 10 FROM t2 WHERE y=4
    )
--#
SELECT (
      SELECT 1 FROM t2 WHERE x=0
      UNION ALL
      SELECT 2 FROM t2 WHERE x=-1
      UNION ALL
      SELECT 3 FROM t2 WHERE x=2
      UNION ALL
      SELECT 4 FROM t2 WHERE x=-1
      UNION ALL
      SELECT 5 FROM t2 WHERE x=4
      UNION ALL
      SELECT 6 FROM t2 WHERE y=0
      UNION ALL
      SELECT 7 FROM t2 WHERE y=1
      UNION ALL
      SELECT 8 FROM t2 WHERE y=2
      UNION ALL
      SELECT 9 FROM t2 WHERE y=3
      UNION ALL
      SELECT 10 FROM t2 WHERE y=-4
    )
--#
SELECT (
      SELECT 1 FROM t2 WHERE x=0
      UNION ALL
      SELECT 2 FROM t2 WHERE x=-1
      UNION ALL
      SELECT 3 FROM t2 WHERE x=2
      UNION ALL
      SELECT 4 FROM t2 WHERE x=-2
      UNION ALL
      SELECT 5 FROM t2 WHERE x=4
      UNION ALL
      SELECT 6 FROM t2 WHERE y=0
      UNION ALL
      SELECT 7 FROM t2 WHERE y=1
      UNION ALL
      SELECT 8 FROM t2 WHERE y=-3
      UNION ALL
      SELECT 9 FROM t2 WHERE y=3
      UNION ALL
      SELECT 10 FROM t2 WHERE y=4
    )
--#
SELECT (
      SELECT 1 FROM t2 WHERE x=0
      UNION ALL
      SELECT 2 FROM t2 WHERE x=-1
      UNION ALL
      SELECT 3 FROM t2 WHERE x=2
      UNION ALL
      SELECT 4 FROM t2 WHERE x=-2
      UNION ALL
      SELECT 5 FROM t2 WHERE x=4
      UNION ALL
      SELECT 6 FROM t2 WHERE y=0
      UNION ALL
      SELECT 7 FROM t2 WHERE y=1
      UNION ALL
      SELECT 8 FROM t2 WHERE y=-3
      UNION ALL
      SELECT 9 FROM t2 WHERE y=3
      UNION ALL
      SELECT 10 FROM t2 WHERE y=-4
    )
--#
SELECT EXISTS (
      SELECT 1 FROM t2 WHERE x=0
      UNION ALL
      SELECT 2 FROM t2 WHERE x=1
      UNION ALL
      SELECT 3 FROM t2 WHERE x=2
      UNION ALL
      SELECT 4 FROM t2 WHERE x=3
      UNION ALL
      SELECT 5 FROM t2 WHERE x=4
      UNION ALL
      SELECT 6 FROM t2 WHERE y=0
      UNION ALL
      SELECT 7 FROM t2 WHERE y=1
      UNION ALL
      SELECT 8 FROM t2 WHERE y=2
      UNION ALL
      SELECT 9 FROM t2 WHERE y=3
      UNION ALL
      SELECT 10 FROM t2 WHERE y=4
    )
--#
SELECT EXISTS (
      SELECT 1 FROM t2 WHERE x=0
      UNION ALL
      SELECT 2 FROM t2 WHERE x=-1
      UNION ALL
      SELECT 3 FROM t2 WHERE x=2
      UNION ALL
      SELECT 4 FROM t2 WHERE x=3
      UNION ALL
      SELECT 5 FROM t2 WHERE x=4
      UNION ALL
      SELECT 6 FROM t2 WHERE y=0
      UNION ALL
      SELECT 7 FROM t2 WHERE y=1
      UNION ALL
      SELECT 8 FROM t2 WHERE y=2
      UNION ALL
      SELECT 9 FROM t2 WHERE y=3
      UNION ALL
      SELECT 10 FROM t2 WHERE y=4
    )
--#
SELECT EXISTS (
      SELECT 1 FROM t2 WHERE x=0
      UNION ALL
      SELECT 2 FROM t2 WHERE x=-1
      UNION ALL
      SELECT 3 FROM t2 WHERE x=2
      UNION ALL
      SELECT 4 FROM t2 WHERE x=-1
      UNION ALL
      SELECT 5 FROM t2 WHERE x=4
      UNION ALL
      SELECT 6 FROM t2 WHERE y=0
      UNION ALL
      SELECT 7 FROM t2 WHERE y=1
      UNION ALL
      SELECT 8 FROM t2 WHERE y=2
      UNION ALL
      SELECT 9 FROM t2 WHERE y=3
      UNION ALL
      SELECT 10 FROM t2 WHERE y=-4
    )
--#
SELECT EXISTS (
      SELECT 1 FROM t2 WHERE x=0
      UNION ALL
      SELECT 2 FROM t2 WHERE x=-1
      UNION ALL
      SELECT 3 FROM t2 WHERE x=2
      UNION ALL
      SELECT 4 FROM t2 WHERE x=-2
      UNION ALL
      SELECT 5 FROM t2 WHERE x=4
      UNION ALL
      SELECT 6 FROM t2 WHERE y=0
      UNION ALL
      SELECT 7 FROM t2 WHERE y=1
      UNION ALL
      SELECT 8 FROM t2 WHERE y=-3
      UNION ALL
      SELECT 9 FROM t2 WHERE y=3
      UNION ALL
      SELECT 10 FROM t2 WHERE y=4
    )
--#
SELECT EXISTS (
      SELECT 1 FROM t2 WHERE x=0
      UNION ALL
      SELECT 2 FROM t2 WHERE x=-1
      UNION ALL
      SELECT 3 FROM t2 WHERE x=2
      UNION ALL
      SELECT 4 FROM t2 WHERE x=-2
      UNION ALL
      SELECT 5 FROM t2 WHERE x=4
      UNION ALL
      SELECT 6 FROM t2 WHERE y=0
      UNION ALL
      SELECT 7 FROM t2 WHERE y=1
      UNION ALL
      SELECT 8 FROM t2 WHERE y=-3
      UNION ALL
      SELECT 9 FROM t2 WHERE y=3
      UNION ALL
      SELECT 10 FROM t2 WHERE y=-4
    )
--#
SELECT EXISTS (
      SELECT 1 FROM t2 WHERE x=0
      UNION
      SELECT 2 FROM t2 WHERE x=1
      UNION
      SELECT 3 FROM t2 WHERE x=2
      UNION
      SELECT 4 FROM t2 WHERE x=3
      UNION
      SELECT 5 FROM t2 WHERE x=4
      UNION
      SELECT 6 FROM t2 WHERE y=0
      UNION
      SELECT 7 FROM t2 WHERE y=1
      UNION
      SELECT 8 FROM t2 WHERE y=2
      UNION
      SELECT 9 FROM t2 WHERE y=3
      UNION
      SELECT 10 FROM t2 WHERE y=4
    )
--#
SELECT EXISTS (
      SELECT 1 FROM t2 WHERE x=0
      UNION
      SELECT 2 FROM t2 WHERE x=-1
      UNION
      SELECT 3 FROM t2 WHERE x=2
      UNION
      SELECT 4 FROM t2 WHERE x=3
      UNION
      SELECT 5 FROM t2 WHERE x=4
      UNION
      SELECT 6 FROM t2 WHERE y=0
      UNION
      SELECT 7 FROM t2 WHERE y=1
      UNION
      SELECT 8 FROM t2 WHERE y=2
      UNION
      SELECT 9 FROM t2 WHERE y=3
      UNION
      SELECT 10 FROM t2 WHERE y=4
    )
--#
SELECT EXISTS (
      SELECT 1 FROM t2 WHERE x=0
      UNION
      SELECT 2 FROM t2 WHERE x=-1
      UNION
      SELECT 3 FROM t2 WHERE x=2
      UNION
      SELECT 4 FROM t2 WHERE x=-1
      UNION
      SELECT 5 FROM t2 WHERE x=4
      UNION
      SELECT 6 FROM t2 WHERE y=0
      UNION
      SELECT 7 FROM t2 WHERE y=1
      UNION
      SELECT 8 FROM t2 WHERE y=2
      UNION
      SELECT 9 FROM t2 WHERE y=3
      UNION
      SELECT 10 FROM t2 WHERE y=-4
    )
--#
SELECT EXISTS (
      SELECT 1 FROM t2 WHERE x=0
      UNION
      SELECT 2 FROM t2 WHERE x=-1
      UNION
      SELECT 3 FROM t2 WHERE x=2
      UNION
      SELECT 4 FROM t2 WHERE x=-2
      UNION
      SELECT 5 FROM t2 WHERE x=4
      UNION
      SELECT 6 FROM t2 WHERE y=0
      UNION
      SELECT 7 FROM t2 WHERE y=1
      UNION
      SELECT 8 FROM t2 WHERE y=-3
      UNION
      SELECT 9 FROM t2 WHERE y=3
      UNION
      SELECT 10 FROM t2 WHERE y=4
    )
--#
SELECT EXISTS (
      SELECT 1 FROM t2 WHERE x=0
      UNION
      SELECT 2 FROM t2 WHERE x=-1
      UNION
      SELECT 3 FROM t2 WHERE x=2
      UNION
      SELECT 4 FROM t2 WHERE x=-2
      UNION
      SELECT 5 FROM t2 WHERE x=4
      UNION
      SELECT 6 FROM t2 WHERE y=0
      UNION
      SELECT 7 FROM t2 WHERE y=1
      UNION
      SELECT 8 FROM t2 WHERE y=-3
      UNION
      SELECT 9 FROM t2 WHERE y=3
      UNION
      SELECT 10 FROM t2 WHERE y=-4
    )
--#
SELECT EXISTS (
      SELECT 1 FROM t2 WHERE x=0
      UNION
      SELECT 2 FROM t2 WHERE x=-1
      UNION
      SELECT 3 FROM t2 WHERE x=2
      UNION
      SELECT 4 FROM t2 WHERE x=-2
      UNION
      SELECT 5 FROM t2 WHERE x=4
      UNION ALL
      SELECT 6 FROM t2 WHERE y=0
      UNION
      SELECT 7 FROM t2 WHERE y=1
      UNION
      SELECT 8 FROM t2 WHERE y=-3
      UNION
      SELECT 9 FROM t2 WHERE y=3
      UNION
      SELECT 10 FROM t2 WHERE y=4
    )
--#
SELECT EXISTS (
      SELECT 1 FROM t2 WHERE x=0
      UNION
      SELECT 2 FROM t2 WHERE x=-1
      UNION
      SELECT 3 FROM t2 WHERE x=2
      UNION
      SELECT 4 FROM t2 WHERE x=-2
      UNION
      SELECT 5 FROM t2 WHERE x=4
      UNION ALL
      SELECT 6 FROM t2 WHERE y=0
      UNION
      SELECT 7 FROM t2 WHERE y=1
      UNION
      SELECT 8 FROM t2 WHERE y=-3
      UNION
      SELECT 9 FROM t2 WHERE y=3
      UNION
      SELECT 10 FROM t2 WHERE y=-4
    )
--#
SELECT 1 FROM t2 WHERE x=1 EXCEPT SELECT 2 FROM t2 WHERE y=2
--#
SELECT (
      SELECT 1 FROM t2 WHERE x=1 EXCEPT SELECT 2 FROM t2 WHERE y=2
    )
--#
SELECT EXISTS (
      SELECT 1 FROM t2 WHERE x=1 EXCEPT SELECT 2 FROM t2 WHERE y=2
    )
--#
SELECT (
      SELECT 1 FROM t2 WHERE x=0 EXCEPT SELECT 2 FROM t2 WHERE y=2
    )
--#
SELECT EXISTS (
      SELECT 1 FROM t2 WHERE x=0 EXCEPT SELECT 2 FROM t2 WHERE y=2
    )
--#
SELECT 1 FROM t2 WHERE x=1 INTERSECT SELECT 2 FROM t2 WHERE y=2
--#
SELECT 1 FROM t2 WHERE x=1 INTERSECT SELECT 1 FROM t2 WHERE y=2
--#
SELECT (
      SELECT 1 FROM t2 WHERE x=1 INTERSECT SELECT 2 FROM t2 WHERE y=2
    )
--#
SELECT (
      SELECT 1 FROM t2 WHERE x=1 INTERSECT SELECT 1 FROM t2 WHERE y=2
    )
--#
SELECT EXISTS (
      SELECT 1 FROM t2 WHERE x=1 INTERSECT SELECT 2 FROM t2 WHERE y=2
    )
--#
SELECT EXISTS (
      SELECT 1 FROM t2 WHERE x=1 INTERSECT SELECT 1 FROM t2 WHERE y=2
    )
--#
SELECT (
      SELECT 1 FROM t2 WHERE x=0 INTERSECT SELECT 1 FROM t2 WHERE y=2
    )
--#
SELECT EXISTS (
      SELECT 1 FROM t2 WHERE x=1 INTERSECT SELECT 1 FROM t2 WHERE y=0
    )
--#
SELECT a, b, 'abc' FROM t1
      UNION
      SELECT b, a, 'xyz' FROM t1
      ORDER BY 2, 3;
--#
SELECT a FROM t1 WHERE max(b)<10 GROUP BY a;
--#
CREATE TABLE t1(
      a INTEGER PRIMARY KEY,
      b TEXT
    );
--#
INSERT INTO t1 VALUES(1,'01');
--#
SELECT typeof(a), typeof(b) FROM t1;
--#
INSERT INTO t1(b) SELECT b FROM t1;
--#
SELECT b FROM t1 WHERE rowid=2;
--#
CREATE TABLE t1(id, a1, a2);
--#
INSERT INTO t1 VALUES(1, NULL, NULL);
--#
INSERT INTO t1 VALUES(2, 1, 3);
--#
CREATE TABLE t2(id, b);
--#
INSERT INTO t2 VALUES(4, NULL);
--#
SELECT * FROM t1 LEFT JOIN t2 ON a1=b OR a2=+b;
--#
SELECT * FROM t1 LEFT JOIN t2 ON a1=b OR a2=b;
--#
SELECT * FROM t2 LEFT JOIN t1 ON a1=b OR a2=b;
--#
SELECT * FROM t1 LEFT JOIN t2 ON b IN (a1,a2);
--#
SELECT * FROM t2 LEFT JOIN t1 ON b IN (a2,a1);
--#
CREATE INDEX t1a1 ON t1(a1);
--#
CREATE INDEX t1a2 ON t1(a2);
--#
DROP INDEX t1a1;
--#
DROP INDEX t1a2;
--#
DROP INDEX t2b;
--#
SELECT * FROM t1 LEFT JOIN t2 ON b BETWEEN a1 AND a2;
--#
SELECT * FROM t2 LEFT JOIN t1 ON b BETWEEN a1 AND a2;
--#
SELECT * FROM t1 LEFT JOIN t2 ON b GLOB 'abc*' WHERE t1.id=1;
--#
SELECT * FROM t2 LEFT JOIN t1 ON a1 GLOB 'abc*' WHERE t2.id=3;
--#
CREATE TABLE t1(a TEXT PRIMARY KEY);
--#
UPDATE t1 SET a = a||'x' WHERE rowid%2==0;
--#
CREATE TABLE t2(a TEXT PRIMARY KEY, rowid INT) WITHOUT rowid;
--#
UPDATE t2 SET a = a||'x' WHERE rowid%2==0;
--#
UPDATE t1 SET a = CASE WHEN rowid<90 THEN substr(a,1,10) ELSE '9999' END;
--#
UPDATE t2 SET a = CASE WHEN rowid<90 THEN substr(a,1,10) ELSE '9999' END;
--#
INSERT INTO t2 VALUES(99);
--#
CREATE TEMP VIEW v1 AS SELECT * FROM t1;
--#
CREATE TEMP VIEW v1 AS SELECT * FROM t2;
--#
CREATE TEMP TABLE temp_t1(a, b);
--#
DROP TABLE temp_t1;
--#
CREATE TABLE real_t1(a, b);
--#
CREATE TEMP VIEW temp_v1 AS SELECT * FROM real_t1;
--#
DROP VIEW temp_v1;
--#
CREATE TEMP VIEW temp_v1 AS SELECT * FROM real_t1 LIMIT 10 OFFSET 10;
--#
select * from t2;
--#
SELECT * FROM t2 LIMIT 1
--#
CREATE TABLE tab1 (t1_id integer PRIMARY KEY, t1_desc);
--#
INSERT INTO tab1 VALUES(1,'rec 1 tab 1');
--#
CREATE TABLE tab2 (t2_id integer PRIMARY KEY, t2_id_t1, t2_desc);
--#
INSERT INTO tab2 VALUES(1,1,'rec 1 tab 2');
--#
CREATE TABLE tab3 (t3_id integer PRIMARY KEY, t3_id_t2, t3_desc);
--#
INSERT INTO tab3 VALUES(1,1,'aa');
--#
SELECT *
      FROM tab1 t1 LEFT JOIN tab2 t2 ON t1.t1_id = t2.t2_id_t1
      WHERE t2.t2_id IN
           (SELECT t2_id FROM tab2, tab3 ON t2_id = t3_id_t2
             WHERE t3_id IN (1,2) GROUP BY t2_id);
--#
SELECT *
      FROM tab1 t1 LEFT JOIN tab2 t2 ON t1.t1_id = t2.t2_id_t1
      WHERE t2.t2_id IN
           (SELECT t2_id FROM tab2, tab3 ON t2_id = t3_id_t2
             WHERE t3_id IN (1,2));
--#
SELECT *
      FROM tab1 t1 LEFT JOIN tab2 t2
      WHERE t2.t2_id IN
           (SELECT t2_id FROM tab2, tab3 ON t2_id = t3_id_t2
             WHERE t3_id IN (1,2));
--#
select * from summary;
--#
CREATE VIEW v1 AS
      SELECT * FROM t1 WHERE b%7=0 UNION SELECT * FROM t1 WHERE b%5=0;
--#
INSERT INTO t1 VALUES(1,7);
--#
INSERT INTO t1 VALUES(2,10);
--#
INSERT INTO t1 VALUES(3,14);
--#
INSERT INTO t1 VALUES(4,15);
--#
INSERT INTO t1 VALUES(1,16);
--#
INSERT INTO t1 VALUES(2,17);
--#
INSERT INTO t1 VALUES(3,20);
--#
INSERT INTO t1 VALUES(4,21);
--#
INSERT INTO t1 VALUES(1,22);
--#
INSERT INTO t1 VALUES(2,24);
--#
INSERT INTO t1 VALUES(3,25);
--#
INSERT INTO t1 VALUES(4,26);
--#
INSERT INTO t1 VALUES(1,27);
--#
SELECT b FROM v1 ORDER BY b;
--#
SELECT * FROM v1 ORDER BY a, b;
--#
SELECT x.a || '/' || x.b || '/' || y.b
      FROM v1 AS x JOIN v1 AS y ON x.a=y.a AND x.b<y.b
     ORDER BY x.a, x.b, y.b
--#
CREATE VIEW v2 AS
    SELECT x.a || '/' || x.b || '/' || y.b AS z
      FROM v1 AS x JOIN v1 AS y ON x.a=y.a AND x.b<y.b
     ORDER BY x.a, x.b, y.b;
--#
SELECT tkt2213func(tkt2213func('abcd'));
--#
ALTER TABLE t1 ADD COLUMN b REAL DEFAULT 4.0;
--#
SELECT avg(b), typeof(avg(b)) FROM t1;
--#
SELECT sum(b), typeof(sum(b)) FROM t1;
--#
SELECT a, sum(b), typeof(sum(b)) FROM t1 GROUP BY a ORDER BY a;
--#
SELECT b, typeof(b) FROM t1 WHERE a=3;
--#
CREATE INDEX t1i1 ON t1(a,b);
--#
SELECT y, typeof(y) FROM t2 WHERE x=3;
--#
SELECT b, typeof(b) FROM t3 WHERE a=3;
--#
SELECT * FROM sqlite_temp_master;
--#
CREATE TABLE blobs (k INTEGER PRIMARY KEY, v BLOB);
--#
create table t1(num int);
--#
insert into t1 values (2);
--#
insert into t1 values (3);
--#
insert into t1 values (4);
--#
create table t2(num int);
--#
insert into t2 values (11);
--#
insert into t2 values (12);
--#
insert into t2 values (13);
--#
insert into t2 values (14);
--#
SELECT * FROM (SELECT * FROM t1 ORDER BY num DESC LIMIT 2)
    UNION
    SELECT * FROM (SELECT * FROM t2 ORDER BY num DESC LIMIT 2)
--#
SELECT * FROM (SELECT * FROM t1 ORDER BY num DESC LIMIT 2)
    UNION ALL
    SELECT * FROM (SELECT * FROM t2 ORDER BY num DESC LIMIT 2)
--#
SELECT * FROM (SELECT * FROM t1 ORDER BY num DESC)
    UNION ALL
    SELECT * FROM (SELECT * FROM t2 ORDER BY num DESC LIMIT 2)
--#
SELECT * FROM (SELECT * FROM t1 ORDER BY num DESC LIMIT 2)
    UNION ALL
    SELECT * FROM (SELECT * FROM t2 ORDER BY num DESC)
--#
SELECT * FROM (SELECT * FROM t1 ORDER BY num DESC LIMIT 2)
    UNION
    SELECT * FROM (SELECT * FROM t2 ORDER BY num DESC)
--#
SELECT * FROM (SELECT * FROM t1 ORDER BY num DESC LIMIT 2)
    EXCEPT
    SELECT * FROM (SELECT * FROM t2 ORDER BY num DESC)
--#
SELECT * FROM (SELECT * FROM t1 LIMIT 2)
    UNION
    SELECT * FROM (SELECT * FROM t2 ORDER BY num DESC LIMIT 2)
--#
SELECT * FROM (SELECT * FROM t1 LIMIT 2)
    UNION
    SELECT * FROM (SELECT * FROM t2 LIMIT 2)
--#
SELECT * FROM (SELECT * FROM t1 ORDER BY num DESC LIMIT 2)
    UNION
    SELECT * FROM (SELECT * FROM t2 LIMIT 2)
--#
CREATE TABLE folders(folderid, parentid, foldername COLLATE binary);
--#
INSERT INTO folders VALUES(1, 3, 'FolderA');
--#
INSERT INTO folders VALUES(1, 3, 'folderB');
--#
INSERT INTO folders VALUES(4, 0, 'FolderC');
--#
SELECT count(*) FROM folders WHERE foldername < 'FolderC';
--#
SELECT count(*) FROM folders WHERE foldername < 'FolderC' COLLATE nocase;
--#
CREATE INDEX f_i ON folders(foldername);
--#
CREATE TABLE t1(x TEXT UNIQUE NOT NULL, y BLOB);
--#
PRAGMA cache_size=20;
--#
CREATE TABLE t1 (x TEXT UNIQUE NOT NULL);
--#
CREATE TABLE "t a" ("""cb""");
--#
INSERT INTO "t a" ("""cb""") VALUES (1);
--#
SELECT """cb""" FROM "t a";
--#
SELECT * FROM "t a";
--#
SELECT "t a".* FROM "t a";
--#
SELECT * FROM "t a", t1;
--#
CREATE TABLE persons(person_id, name);
--#
INSERT INTO persons VALUES(1,'fred');
--#
INSERT INTO persons VALUES(2,'barney');
--#
INSERT INTO persons VALUES(3,'wilma');
--#
INSERT INTO persons VALUES(4,'pebbles');
--#
INSERT INTO persons VALUES(5,'bambam');
--#
CREATE TABLE directors(person_id);
--#
INSERT INTO directors VALUES(5);
--#
INSERT INTO directors VALUES(3);
--#
CREATE TABLE writers(person_id);
--#
INSERT INTO writers VALUES(2);
--#
INSERT INTO writers VALUES(3);
--#
INSERT INTO writers VALUES(4);
--#
SELECT DISTINCT p.name
      FROM persons p, directors d
     WHERE d.person_id=p.person_id
       AND NOT EXISTS (
             SELECT person_id FROM directors d1 WHERE d1.person_id=p.person_id
             EXCEPT
             SELECT person_id FROM writers w
           );
--#
SELECT DISTINCT p.name
      FROM persons p CROSS JOIN directors d
     WHERE d.person_id=p.person_id
       AND NOT EXISTS (
             SELECT person_id FROM directors d1 WHERE d1.person_id=p.person_id
             EXCEPT
             SELECT person_id FROM writers w
           );
--#
SELECT DISTINCT p.name
      FROM directors d CROSS JOIN persons p
     WHERE d.person_id=p.person_id
       AND NOT EXISTS (
             SELECT person_id FROM directors d1 WHERE d1.person_id=p.person_id
             EXCEPT
             SELECT person_id FROM writers w
           );
--#
SELECT DISTINCT p.name
      FROM persons p, directors d
     WHERE d.person_id=p.person_id
       AND NOT EXISTS (
             SELECT person_id FROM directors d1 WHERE d1.person_id=d.person_id
             EXCEPT
             SELECT person_id FROM writers w
           );
--#
SELECT DISTINCT p.name
      FROM persons p CROSS JOIN directors d
     WHERE d.person_id=p.person_id
       AND NOT EXISTS (
             SELECT person_id FROM directors d1 WHERE d1.person_id=d.person_id
             EXCEPT
             SELECT person_id FROM writers w
           );
--#
SELECT DISTINCT p.name
      FROM directors d CROSS JOIN persons p
     WHERE d.person_id=p.person_id
       AND NOT EXISTS (
             SELECT person_id FROM directors d1 WHERE d1.person_id=d.person_id
             EXCEPT
             SELECT person_id FROM writers w
           );
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b UNIQUE, c);
--#
SELECT count(*) FROM t1 WHERE c IS NOT NULL
--#
DELETE FROM filler 
       WHERE rowid <= (SELECT MAX(rowid) FROM filler LIMIT 20)
--#
PRAGMA max_page_count=50;
--#
CREATE TABLE filler (fill);
--#
INSERT INTO filler (fill) VALUES (randstr(1000, 10000))
--#
DELETE FROM t1 WHERE x>0;
--#
SELECT count(*), sum(x) FROM t1;
--#
CREATE TEMP TABLE tbl(a, b, c);
--#
-- INSERT INTO tbl VALUES(1, 'abc', 'def');
    -- INSERT INTO tbl VALUES(2, 'ghi', 'jkl');
--#
CREATE TABLE main.tbl(a, b, c);
--#
CREATE INDEX main.tbli ON tbl(a, b, c);
--#
INSERT INTO main.tbl SELECT a, b, c FROM temp.tbl;
--#
CREATE TEMP TABLE tmp(a, b, c);
--#
INSERT INTO tmp VALUES(1, 'abc', 'def');
--#
INSERT INTO tmp VALUES(2, 'ghi', 'jkl');
--#
INSERT INTO main.tbl SELECT a, b, c FROM temp.tmp;
--#
PRAGMA vdbe_trace=ON
--#
SELECT name FROM sqlite_master ORDER BY 1
--#
INSERT INTO t1 SELECT a+1 FROM t1 ORDER BY a DESC
--#
INSERT INTO t1 VALUES(1, 3, 9);
--#
INSERT INTO t1 VALUES(3, 9, 27);
--#
INSERT INTO t1 VALUES(5, 15, 45);
--#
INSERT INTO t2 VALUES(2, 6, 18);
--#
INSERT INTO t2 VALUES(4, 12, 36);
--#
INSERT INTO t2 VALUES(6, 18, 54);
--#
SELECT a, b, c FROM t1 UNION ALL SELECT a, b, c FROM t2 ORDER BY 1;
--#
SELECT a, CAST (b AS TEXT), c FROM t1 
      UNION ALL 
    SELECT a, b, c FROM t2 
      ORDER BY 2;
--#
SELECT a, b, c FROM t1 UNION ALL SELECT a, b, c FROM t2 ORDER BY a;
--#
SELECT a, CAST (b AS TEXT) AS x, c FROM t1 
      UNION ALL 
    SELECT a, b, c FROM t2 
      ORDER BY x;
--#
SELECT t1.a, b, c FROM t1 UNION ALL SELECT t2.a, b, c FROM t2 ORDER BY a;
--#
SELECT a, CAST (b AS TEXT) AS x, c FROM t1 
      UNION ALL 
    SELECT a, b, c FROM t2 
      ORDER BY CAST (b AS TEXT);
--#
SELECT t1.a, b, c FROM t1 UNION ALL SELECT t2.a, b, c FROM t2 ORDER BY t1.a;
--#
SELECT a, b, c FROM t1 UNION ALL SELECT a AS x, b, c FROM t2 ORDER BY x;
--#
SELECT a AS b, CAST (b AS TEXT) AS a, c FROM t1 
      UNION ALL 
    SELECT a, b, c FROM t2 
      ORDER BY a;
--#
SELECT a, b, c FROM t2 
      UNION ALL 
    SELECT a AS b, CAST (b AS TEXT) AS a, c FROM t1 
      ORDER BY a;
--#
INSERT INTO t3 VALUES(1,8);
--#
INSERT INTO t3 VALUES(9,2);
--#
SELECT a AS b FROM t3 ORDER BY b;
--#
SELECT a AS b FROM t3 ORDER BY B;
--#
SELECT a AS 'b' FROM t3 ORDER BY "B";
--#
SELECT a AS "b" FROM t3 ORDER BY [B];
--#
SELECT a AS b FROM t3 ORDER BY +b;
--#
CREATE TABLE t6a(p,q);
--#
INSERT INTO t6a VALUES(1,8);
--#
INSERT INTO t6a VALUES(9,2);
--#
CREATE TABLE t6b(x,y);
--#
INSERT INTO t6b VALUES(1,7);
--#
INSERT INTO t6b VALUES(7,2);
--#
SELECT p, q FROM t6a UNION ALL SELECT x, y FROM t6b ORDER BY 1, 2
--#
SELECT p PX, q QX FROM t6a UNION ALL SELECT x XX, y YX FROM t6b
    ORDER BY PX, YX
--#
SELECT p PX, q QX FROM t6a UNION ALL SELECT x XX, y YX FROM t6b
    ORDER BY XX, QX
--#
SELECT p PX, q QX FROM t6a UNION ALL SELECT x XX, y YX FROM t6b
    ORDER BY QX, XX
--#
SELECT p PX, q QX FROM t6a UNION ALL SELECT x XX, y YX FROM t6b
    ORDER BY t6b.x, QX
--#
SELECT p PX, q QX FROM t6a UNION ALL SELECT x XX, y YX FROM t6b
    ORDER BY t6a.q, XX
--#
CREATE TABLE t7(a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,a12,a13,a14,
                    a15,a16,a17,a18,a19,a20,a21,a22,a23,a24,a25);
--#
SELECT a, b, c FROM t1 UNION ALL SELECT a, b, c FROM t2 ORDER BY x
--#
SELECT a, CAST (b AS TEXT) AS x, c FROM t1 
      UNION ALL 
    SELECT a, b, c FROM t2 
      ORDER BY CAST (b AS INTEGER);
--#
SELECT * FROM t7 ORDER BY 0;
--#
SELECT * FROM t7 ORDER BY 1, 0;
--#
SELECT * FROM t7 ORDER BY 1, 26;
--#
SELECT * FROM t7 ORDER BY 1, 65536;
--#
SELECT * FROM t7 ORDER BY 1, 2, 0;
--#
SELECT * FROM t7 ORDER BY 1, 2, 3, 0;
--#
SELECT * FROM t7 ORDER BY 1, 2, 3, 4, 5, 6, 7, 8, 0;
--#
SELECT * FROM t7 ORDER BY 1, 2, 3, 4, 5, 6, 7, 8, 9, 0;
--#
SELECT * FROM t7 ORDER BY 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 0;
--#
SELECT * FROM t7 ORDER BY 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 0;
--#
SELECT * FROM t7 ORDER BY 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 13, 0;
--#
SELECT * FROM t7 ORDER BY 1, 2, 3, 4, 5, 6, 7, 8, 9, 10,
                             11,12,13,14,15,16,17,18,19, 0
--#
SELECT * FROM t7 ORDER BY 1, 2, 3, 4, 5, 6, 7, 8, 9, 10,
                             11,12,13,14,15,16,17,18,19, 20, 0
--#
SELECT * FROM t7 ORDER BY 1, 2, 3, 4, 5, 6, 7, 8, 9, 10,
                             11,12,13,14,15,16,17,18,19, 20, 21, 0
--#
UPDATE OR REPLACE t1 SET a = 1;
--#
CREATE TRIGGER t2_t AFTER UPDATE ON t2 BEGIN
      DELETE FROM t2 WHERE a = new.a + 1;
    END;
--#
UPDATE t2 SET b = 5
--#
CREATE TRIGGER t3_t AFTER DELETE ON t3 BEGIN
      DELETE FROM t3 WHERE a = old.a + 1;
    END;
--#
DELETE FROM t3 WHERE 1
--#
INSERT INTO abc VALUES(1, 2, 3)
--#
INSERT INTO filler VALUES(randomblob(1024))
--#
INSERT INTO filler VALUES(randomblob(2048))
--#
PRAGMA max_page_count=40;
--#
PRAGMA max_page_count=41
--#
PRAGMA max_page_count=42
--#
INSERT INTO t1 VALUES(4,44);
--#
INSERT INTO t1 VALUES(5,55);
--#
SELECT a, b FROM t1
    UNION ALL
    SELECT a, b FROM t1
--#
SELECT a, b FROM t1
    UNION ALL
    SELECT a, abs(b) FROM t1
--#
SELECT a, b FROM t1
    UNION ALL
    SELECT abs(a), b FROM t1
--#
SELECT a, b FROM t1
    UNION ALL
    SELECT abs(a), abs(b) FROM t1
--#
SELECT a, abs(b) FROM t1
    UNION ALL
    SELECT a, b FROM t1
--#
SELECT a, abs(b) FROM t1
    UNION ALL
    SELECT a, abs(b) FROM t1
--#
SELECT a, abs(b) FROM t1
    UNION ALL
    SELECT abs(a), b FROM t1
--#
SELECT a, abs(b) FROM t1
    UNION ALL
    SELECT abs(a), abs(b) FROM t1
--#
SELECT abs(a), b FROM t1
    UNION ALL
    SELECT a, b FROM t1
--#
SELECT abs(a), b FROM t1
    UNION ALL
    SELECT a, abs(b) FROM t1
--#
SELECT abs(a), b FROM t1
    UNION ALL
    SELECT abs(a), b FROM t1
--#
SELECT abs(a), b FROM t1
    UNION ALL
    SELECT abs(a), abs(b) FROM t1
--#
SELECT abs(a), abs(b) FROM t1
    UNION ALL
    SELECT a, b FROM t1
--#
SELECT abs(a), abs(b) FROM t1
    UNION ALL
    SELECT a, abs(b) FROM t1
--#
SELECT abs(a), abs(b) FROM t1
    UNION ALL
    SELECT abs(a), b FROM t1
--#
SELECT abs(a), abs(b) FROM t1
    UNION ALL
    SELECT abs(a), abs(b) FROM t1
--#
SELECT a, b FROM t1
    UNION 
    SELECT a, b FROM t1
    ORDER BY 1
--#
SELECT a, b FROM t1
    UNION 
    SELECT a, abs(b) FROM t1
    ORDER BY 1
--#
SELECT a, b FROM t1
    UNION 
    SELECT abs(a), b FROM t1
    ORDER BY 1
--#
SELECT a, b FROM t1
    UNION 
    SELECT abs(a), abs(b) FROM t1
    ORDER BY 1
--#
SELECT a, abs(b) FROM t1
    UNION 
    SELECT a, b FROM t1
    ORDER BY 1
--#
SELECT a, abs(b) FROM t1
    UNION 
    SELECT a, abs(b) FROM t1
    ORDER BY 1
--#
SELECT a, abs(b) FROM t1
    UNION 
    SELECT abs(a), b FROM t1
    ORDER BY 1
--#
SELECT a, abs(b) FROM t1
    UNION 
    SELECT abs(a), abs(b) FROM t1
    ORDER BY 1
--#
SELECT abs(a), b FROM t1
    UNION 
    SELECT a, b FROM t1
    ORDER BY 1
--#
SELECT abs(a), b FROM t1
    UNION 
    SELECT a, abs(b) FROM t1
    ORDER BY 1
--#
SELECT abs(a), b FROM t1
    UNION 
    SELECT abs(a), b FROM t1
    ORDER BY 1
--#
SELECT abs(a), b FROM t1
    UNION 
    SELECT abs(a), abs(b) FROM t1
    ORDER BY 1
--#
SELECT abs(a), abs(b) FROM t1
    UNION 
    SELECT a, b FROM t1
    ORDER BY 1
--#
SELECT abs(a), abs(b) FROM t1
    UNION 
    SELECT a, abs(b) FROM t1
    ORDER BY 1
--#
SELECT abs(a), abs(b) FROM t1
    UNION 
    SELECT abs(a), b FROM t1
    ORDER BY 1
--#
SELECT abs(a), abs(b) FROM t1
    UNION 
    SELECT abs(a), abs(b) FROM t1
    ORDER BY 1
--#
SELECT a+b, a-b, a, b FROM t1
    UNION ALL
    SELECT a+b, a-b, a, b FROM t1
--#
SELECT a+b, a-b, a, b FROM t1
    UNION ALL
    SELECT a+b, a-b, a, abs(b) FROM t1
--#
SELECT a+b, a-b, a, b FROM t1
    UNION ALL
    SELECT a+b, a-b, abs(a), b FROM t1
--#
SELECT a+b, a-b, a, b FROM t1
    UNION ALL
    SELECT a+b, a-b, abs(a), abs(b) FROM t1
--#
SELECT a+b, a-b, a, abs(b) FROM t1
    UNION ALL
    SELECT a+b, a-b, a, b FROM t1
--#
SELECT a+b, a-b, a, abs(b) FROM t1
    UNION ALL
    SELECT a+b, a-b, a, abs(b) FROM t1
--#
SELECT a+b, a-b, a, abs(b) FROM t1
    UNION ALL
    SELECT a+b, a-b, abs(a), b FROM t1
--#
SELECT a+b, a-b, a, abs(b) FROM t1
    UNION ALL
    SELECT a+b, a-b, abs(a), abs(b) FROM t1
--#
SELECT a+b, a-b, abs(a), b FROM t1
    UNION ALL
    SELECT a+b, a-b, a, b FROM t1
--#
SELECT a+b, a-b, abs(a), b FROM t1
    UNION ALL
    SELECT a+b, a-b, a, abs(b) FROM t1
--#
SELECT a+b, a-b, abs(a), b FROM t1
    UNION ALL
    SELECT a+b, a-b, abs(a), b FROM t1
--#
SELECT a+b, a-b, abs(a), b FROM t1
    UNION ALL
    SELECT a+b, a-b, abs(a), abs(b) FROM t1
--#
SELECT a+b, a-b, abs(a), abs(b) FROM t1
    UNION ALL
    SELECT a+b, a-b, a, b FROM t1
--#
SELECT a+b, a-b, abs(a), abs(b) FROM t1
    UNION ALL
    SELECT a+b, a-b, a, abs(b) FROM t1
--#
SELECT a+b, a-b, abs(a), abs(b) FROM t1
    UNION ALL
    SELECT a+b, a-b, abs(a), b FROM t1
--#
SELECT a+b, a-b, abs(a), abs(b) FROM t1
    UNION ALL
    SELECT a+b, a-b, abs(a), abs(b) FROM t1
--#
SELECT a, b FROM t1
    EXCEPT
    SELECT a, b FROM t1
--#
SELECT a, b FROM t1
    EXCEPT
    SELECT a, abs(b) FROM t1
--#
SELECT a, b FROM t1
    EXCEPT
    SELECT abs(a), b FROM t1
--#
SELECT a, b FROM t1
    EXCEPT
    SELECT abs(a), abs(b) FROM t1
--#
SELECT a, abs(b) FROM t1
    EXCEPT
    SELECT a, b FROM t1
--#
SELECT a, abs(b) FROM t1
    EXCEPT
    SELECT a, abs(b) FROM t1
--#
SELECT a, abs(b) FROM t1
    EXCEPT
    SELECT abs(a), b FROM t1
--#
SELECT a, abs(b) FROM t1
    EXCEPT
    SELECT abs(a), abs(b) FROM t1
--#
SELECT abs(a), b FROM t1
    EXCEPT
    SELECT a, b FROM t1
--#
SELECT abs(a), b FROM t1
    EXCEPT
    SELECT a, abs(b) FROM t1
--#
SELECT abs(a), b FROM t1
    EXCEPT
    SELECT abs(a), b FROM t1
--#
SELECT abs(a), b FROM t1
    EXCEPT
    SELECT abs(a), abs(b) FROM t1
--#
SELECT abs(a), abs(b) FROM t1
    EXCEPT
    SELECT a, b FROM t1
--#
SELECT abs(a), abs(b) FROM t1
    EXCEPT
    SELECT a, abs(b) FROM t1
--#
SELECT abs(a), abs(b) FROM t1
    EXCEPT
    SELECT abs(a), b FROM t1
--#
SELECT abs(a), abs(b) FROM t1
    EXCEPT
    SELECT abs(a), abs(b) FROM t1
--#
SELECT a, b FROM t1
    INTERSECT
    SELECT a, b FROM t1
    ORDER BY 1
--#
SELECT a, b FROM t1
    INTERSECT
    SELECT a, abs(b) FROM t1
    ORDER BY 1
--#
SELECT a, b FROM t1
    INTERSECT
    SELECT abs(a), b FROM t1
    ORDER BY 1
--#
SELECT a, b FROM t1
    INTERSECT
    SELECT abs(a), abs(b) FROM t1
    ORDER BY 1
--#
SELECT a, abs(b) FROM t1
    INTERSECT
    SELECT a, b FROM t1
    ORDER BY 1
--#
SELECT a, abs(b) FROM t1
    INTERSECT
    SELECT a, abs(b) FROM t1
    ORDER BY 1
--#
SELECT a, abs(b) FROM t1
    INTERSECT
    SELECT abs(a), b FROM t1
    ORDER BY 1
--#
SELECT a, abs(b) FROM t1
    INTERSECT
    SELECT abs(a), abs(b) FROM t1
    ORDER BY 1
--#
SELECT abs(a), b FROM t1
    INTERSECT
    SELECT a, b FROM t1
    ORDER BY 1
--#
SELECT abs(a), b FROM t1
    INTERSECT
    SELECT a, abs(b) FROM t1
    ORDER BY 1
--#
SELECT abs(a), b FROM t1
    INTERSECT
    SELECT abs(a), b FROM t1
    ORDER BY 1
--#
SELECT abs(a), b FROM t1
    INTERSECT
    SELECT abs(a), abs(b) FROM t1
    ORDER BY 1
--#
SELECT abs(a), abs(b) FROM t1
    INTERSECT
    SELECT a, b FROM t1
    ORDER BY 1
--#
SELECT abs(a), abs(b) FROM t1
    INTERSECT
    SELECT a, abs(b) FROM t1
    ORDER BY 1
--#
SELECT abs(a), abs(b) FROM t1
    INTERSECT
    SELECT abs(a), b FROM t1
    ORDER BY 1
--#
SELECT abs(a), abs(b) FROM t1
    INTERSECT
    SELECT abs(a), abs(b) FROM t1
    ORDER BY 1
--#
CREATE TABLE host (
     hostname text not null primary key,
     consoleHost text,
     consolePort text
    );
--#
INSERT INTO "host" VALUES('aald04','aalp03','4');
--#
INSERT INTO "host" VALUES('aald17','aalp01','1');
--#
CREATE VIEW consolemap1a as
      select hostname, consolehost, '/dev/cuaD0.' || (consoleport-1) consoleport
        from host where consolehost='aalp01';
--#
CREATE VIEW consolemap1b as
      select hostname hostname, consolehost consolehost, '/dev/cuaD' ||
             substr('01',1+((consoleport-1)/16),1) ||
             substr('0123456789abcdef',1+((consoleport-1)%16),1) consoleport
        from host where consolehost='aalp03';
--#
CREATE VIEW consolemap1 as
      select * from consolemap1a
      union
      select * from consolemap1b;
--#
SELECT * from consolemap1b;
--#
SELECT * FROM consolemap1
--#
SELECT group_concat(num) FROM (SELECT num FROM t1 ORDER BY num DESC);
--#
SELECT group_concat(num) FROM (SELECT num FROM t1 ORDER BY num);
--#
SELECT group_concat(num) FROM (SELECT num FROM t1);
--#
SELECT group_concat(num) FROM (SELECT num FROM t1 ORDER BY rowid DESC);
--#
INSERT INTO t1 VALUES('CREATE TABLE t3(z); DROP TABLE t3;');
--#
SELECT execsql(x) FROM t1 WHERE rowid=2;
--#
SELECT execsql('CREATE TABLE t1(x)');
--#
INSERT INTO t1 VALUES('CREATE TABLE t2(y);');
--#
SELECT execsql(x) FROM t1;
--#
SELECT execsql(x) FROM t1
--#
CREATE TABLE r1(field);
--#
CREATE TABLE r2(col PRIMARY KEY, descr);
--#
INSERT INTO r1 VALUES('abcd');
--#
INSERT INTO r2 VALUES('abcd', 'A nice description');
--#
INSERT INTO r2 VALUES('efgh', 'Another description');
--#
CREATE VIRTUAL TABLE t1 USING echo(r1);
--#
CREATE VIRTUAL TABLE t2 USING echo(r2);
--#
select
      t1.field as Field,
      t2.descr as Descr
    from t1 inner join t2 on t1.field = t2.col order by t1.field
--#
SELECT l.a, r.a FROM t1 AS l, t1 AS r WHERE l.a < r.a;
--#
SELECT l.a, r.a FROM t1 AS l, t2 AS r WHERE l.a < r.a;
--#
SELECT t1.a, t1.b, t2.a, t2.b FROM t1, t2;
--#
CREATE TABLE t3(c INTEGER PRIMARY KEY, d TEXT);
--#
SELECT a, b, c, d FROM t1, t3
--#
SELECT a, b, c, d FROM t1, t3 WHERE a < c
--#
CREATE TABLE t4_log(x);
--#
CREATE TRIGGER r4_1 AFTER INSERT ON t4 WHEN new.x=1 BEGIN
       INSERT INTO t4_log(x) VALUES(new.x);
     END;
--#
CREATE TRIGGER r4_2 AFTER INSERT ON t4 WHEN new.x=2 BEGIN
       INSERT INTO t4_log(x) VALUES(new.x);
     END;
--#
CREATE TRIGGER r4_3 AFTER INSERT ON t4 WHEN new.x=3 BEGIN
       INSERT INTO t4_log(x) VALUES(new.x);
     END;
--#
CREATE TRIGGER r4_4 AFTER INSERT ON t4 WHEN new.x=4 BEGIN
       INSERT INTO t4_log(x) VALUES(new.x);
     END;
--#
SELECT * FROM t4_log;
--#
INSERT INTO t1 VALUES(0, 1);
--#
SELECT * FROM t1 WHERE b>=1;
--#
CREATE TABLE t2(a INTEGER PRIMARY KEY, b, c, d);
--#
INSERT INTO t2 VALUES(0, 1, 'hello', x'012345');
--#
INSERT INTO t2 VALUES(1, 1, 'hello', x'012345');
--#
INSERT INTO t2 VALUES(2, 1, 'hello', x'012345');
--#
CREATE INDEX i2 ON t2(b,c,d);
--#
SELECT a FROM t2 WHERE b=1 AND c='hello' AND d>=x'012345';
--#
INSERT INTO t2 VALUES(3, 1, 'hello', x'012344');
--#
INSERT INTO t2 VALUES(4, 1, 'hello', x'012346');
--#
CREATE VIEW v1 AS SELECT a AS x, b+1 AS y FROM t1;
--#
CREATE TRIGGER r1 INSTEAD OF UPDATE ON v1
      BEGIN
        UPDATE t1 SET b=new.y-1 WHERE a=new.x;
      END;
--#
CREATE TRIGGER r2 INSTEAD OF DELETE ON v1
      BEGIN
        DELETE FROM t1 WHERE a=old.x;
      END;
--#
SELECT * FROM v1 ORDER BY x;
--#
UPDATE v1 SET y=3 WHERE x=0;
--#
SELECT * FROM v1 ORDER by x;
--#
UPDATE v1 SET y=4 WHERE v1.x=2;
--#
DELETE FROM v1 WHERE x=1;
--#
DELETE FROM v1 WHERE v1.x=2;
--#
INSERT INTO t3 VALUES(1,'one');
--#
SELECT *, (SELECT z FROM (SELECT y AS z FROM t3 WHERE x=t1.a+1) ) FROM t1;
--#
INSERT INTO t1 VALUES(1,934);
--#
INSERT INTO t1 VALUES(2,221);
--#
INSERT INTO t1 VALUES(1,372);
--#
INSERT INTO t1 VALUES(3,552);
--#
INSERT INTO t1 VALUES(1,719);
--#
INSERT INTO t1 VALUES(4,102);
--#
SELECT a FROM (SELECT a FROM t1 ORDER BY b LIMIT 2) WHERE a=1;
--#
SELECT count(*) FROM (SELECT a FROM t1 ORDER BY b LIMIT 2) WHERE a=1;
--#
SELECT a FROM (SELECT a FROM t1 ORDER BY b LIMIT 3) WHERE a=1;
--#
SELECT count(*) FROM (SELECT a FROM t1 ORDER BY b LIMIT 3) WHERE a=1;
--#
SELECT a FROM (SELECT a FROM t1 ORDER BY b LIMIT 99) WHERE a=1;
--#
SELECT count(*) FROM (SELECT a FROM t1 ORDER BY b LIMIT 99) WHERE a=1;
--#
SELECT a FROM (SELECT a FROM t1 ORDER BY b) WHERE a=1;
--#
SELECT count(*) FROM (SELECT a FROM t1 ORDER BY b) WHERE a=1;
--#
SELECT a FROM (SELECT a FROM t1) WHERE a=1;
--#
SELECT count(*) FROM (SELECT a FROM t1) WHERE a=1;
--#
SELECT * FROM (SELECT * FROM t1 WHERE 1=x.a) AS x;
--#
INSERT INTO t1 VALUES(2,'bob');
--#
INSERT INTO t1 VALUES(1,'alice');
--#
INSERT INTO t1 VALUES(3,'claire');
--#
SELECT *, ( SELECT y FROM (SELECT x.b='alice' AS y) )
     FROM ( SELECT * FROM t1 ) AS x;
--#
SELECT b FROM (SELECT * FROM t1) AS x
     WHERE (SELECT y FROM (SELECT x.b='alice' AS y))=0
--#
SELECT b FROM (SELECT * FROM t1 ORDER BY a) AS x
     WHERE (SELECT y FROM (SELECT a||b y FROM t1 WHERE t1.b=x.b))=(x.a||x.b)
--#
SELECT b FROM (SELECT * FROM t1 ORDER BY a) AS x
     WHERE (SELECT y FROM (SELECT a||b y FROM t1 WHERE t1.b=x.b))=('2'||x.b)
--#
create table a(id integer primary key, b_id integer, myvalue varchar);
--#
create table b(id integer primary key, bvalue varchar);
--#
insert into a(b_id, myvalue) values(1,'Test');
--#
insert into a(b_id, myvalue) values(1,'Test2');
--#
insert into a(b_id, myvalue) values(1,'Test3');
--#
insert into b(bvalue) values('btest');
--#
SELECT cc.id, cc.b_id, cc.myvalue, dd.bvalue 
    FROM (
      SELECT DISTINCT a.id, a.b_id, a.myvalue FROM a
      INNER JOIN b ON a.b_id = b.id WHERE b.bvalue = 'btest'
    ) cc
    LEFT OUTER JOIN b dd ON cc.b_id = dd.id
--#
SELECT cc.id, cc.b_id, cc.myvalue
    FROM (
      SELECT a.id, a.b_id, a.myvalue 
      FROM a, b WHERE a.b_id = b.id
    ) cc
    LEFT OUTER JOIN b dd ON cc.b_id = dd.id
--#
SELECT cc.id, cc.b_id, cc.myvalue
    FROM (
      SELECT DISTINCT a.id, a.b_id, a.myvalue 
      FROM a, b WHERE a.b_id = b.id
    ) cc
    LEFT OUTER JOIN b dd ON cc.b_id = dd.id
--#
create table a(id integer primary key);
--#
create table b(id integer primary key, a_id integer);
--#
create table c(id integer primary key, b_id integer);
--#
insert into a values (2);
--#
insert into b values (3, 1);
--#
insert into b values (4, 1);
--#
insert into b values (5, 1);
--#
insert into b values (6, 1);
--#
insert into b values (9, 2);
--#
insert into c values (4, 3);
--#
insert into c values (5, 5);
--#
insert into c values (6, 4);
--#
insert into c values (7, 6);
--#
insert into c values (8, 9);
--#
select * FROM a, b, c WHERE a.id=2 AND b.a_id = a.id AND b.id=c.b_id;
--#
select * FROM a, c, b WHERE a.id=2 AND b.a_id = a.id AND b.id=c.b_id;
--#
select * FROM b, a, c WHERE a.id=2 AND b.a_id = a.id AND b.id=c.b_id;
--#
select * FROM b, c, a WHERE a.id=2 AND b.a_id = a.id AND b.id=c.b_id;
--#
select * FROM c, a, b WHERE a.id=2 AND b.a_id = a.id AND b.id=c.b_id;
--#
select * FROM c, b, a WHERE a.id=2 AND b.a_id = a.id AND b.id=c.b_id;
--#
CREATE TABLE names(id INTEGER, data TEXT, code TEXT);
--#
INSERT INTO names VALUES(1,'E1','AAA');
--#
INSERT INTO names VALUES(2,NULL,'BBB');
--#
CREATE TABLE orig(code TEXT, data TEXT);
--#
INSERT INTO orig VALUES('AAA','E1');
--#
INSERT INTO orig VALUES('AAA','E2');
--#
INSERT INTO orig VALUES('AAA','E3');
--#
INSERT INTO orig VALUES('AAA','E4');
--#
INSERT INTO orig VALUES('AAA','E5');
--#
SELECT * FROM 
    names LEFT OUTER JOIN orig
    ON names.data = orig.data AND names.code = orig.code;
--#
CREATE INDEX udx_orig_code_data ON orig(code, data)
--#
CREATE TABLE listhash(
       key INTEGER PRIMARY KEY,
       id TEXT,
       node INTEGER
     );
--#
CREATE UNIQUE INDEX ididx ON listhash(id);
--#
SELECT node FROM listhash WHERE id=[5000] LIMIT 1;
--#
SELECT a, b+1 AS b_plus_one FROM t1 WHERE a=1
--#
PRAGMA vdbe_trace = 1; PRAGMA vdbe_listing=1
--#
SELECT a, b+1 AS b_plus_one FROM t1 WHERE a=1 OR b_plus_one
--#
SELECT a, b+1 AS b_plus_one 
    FROM t1 
    WHERE CASE WHEN a=1 THEN 1 ELSE b_plus_one END
--#
SELECT a, b+1 AS b_plus_one, c, d 
    FROM t1 LEFT JOIN t2 
    ON (a=c AND d=b_plus_one)
--#
CREATE TABLE A (id INTEGER PRIMARY KEY AUTOINCREMENT, val TEXT);
--#
INSERT INTO A VALUES(1,'123');
--#
INSERT INTO A VALUES(2,'456');
--#
CREATE TABLE B (id INTEGER PRIMARY KEY AUTOINCREMENT, val TEXT);
--#
INSERT INTO B VALUES(1,1);
--#
INSERT INTO B VALUES(2,2);
--#
CREATE TABLE A_B (B_id INTEGER NOT NULL, A_id INTEGER);
--#
INSERT INTO A_B VALUES(1,1);
--#
INSERT INTO A_B VALUES(2,2);
--#
SELECT 
      CASE 
         WHEN B.val = 1 THEN 'XYZ' 
         ELSE A.val 
      END AS Col1
    FROM B  
    LEFT OUTER JOIN A_B ON B.id = A_B.B_id  
    LEFT OUTER JOIN A ON A.id = A_B.A_id
    ORDER BY Col1 ASC;
--#
SELECT DISTINCT
      CASE 
         WHEN B.val = 1 THEN 'XYZ' 
         ELSE A.val 
      END AS Col1
    FROM B  
    LEFT OUTER JOIN A_B ON B.id = A_B.B_id  
    LEFT OUTER JOIN A ON A.id = A_B.A_id
    ORDER BY Col1 ASC;
--#
SELECT b.val, CASE WHEN b.val = 1 THEN 'xyz' ELSE b.val END AS col1 FROM b;
--#
SELECT DISTINCT 
      b.val, 
      CASE WHEN b.val = 1 THEN 'xyz' ELSE b.val END AS col1 
    FROM b;
--#
SELECT DISTINCT 
      b.val, 
      CASE WHEN b.val = '1' THEN 'xyz' ELSE b.val END AS col1 
    FROM b;
--#
CREATE TABLE t1(a TEXT, b INT);
--#
INSERT INTO t1 VALUES(123, 456);
--#
SELECT a=123 FROM t1 GROUP BY a
--#
SELECT a=123 FROM t1
--#
SELECT a='123' FROM t1
--#
SELECT count(*), a=123 FROM t1
--#
SELECT count(*), +a=123 FROM t1
--#
SELECT b='456' FROM t1 GROUP BY a
--#
SELECT b='456' FROM t1 GROUP BY b
--#
SELECT b='456' FROM t1
--#
SELECT typeof(a), a FROM t1 GROUP BY a HAVING a=123
--#
SELECT typeof(a), a FROM t1 GROUP BY b HAVING a=123
--#
SELECT typeof(b), b FROM t1 GROUP BY a HAVING b='456'
--#
SELECT typeof(b), b FROM t1 GROUP BY b HAVING b='456'
--#
CREATE TABLE t2(a COLLATE NOCASE, b COLLATE BINARY);
--#
INSERT INTO t2 VALUES('aBc', 'DeF');
--#
SELECT a='abc' FROM t2 GROUP BY a
--#
SELECT a='abc' FROM t2
--#
SELECT a>b FROM t2 GROUP BY a, b
--#
SELECT a>b COLLATE BINARY FROM t2 GROUP BY a, b
--#
SELECT b>a FROM t2 GROUP BY a, b
--#
SELECT b>a COLLATE NOCASE FROM t2 GROUP BY a, b
--#
CREATE TABLE modificationsTmp (
      SUBSTRATE_HPRD_ID VARCHAR(80),
      SUBSTRATE_GENE_SYMBOL VARCHAR(80),
      SUBSTRATE_ISOFORM_ID VARCHAR(80),
      SUBSTRATE_REFSEQ_ID VARCHAR(80),
      SITE INTEGER,
      RESIDUE VARCHAR(80),
      ENZYME_NAME VARCHAR(80),
      ENZYME_HPRD_ID VARCHAR(80),
      MODIFICATION_TYPE VARCHAR(80),
      EXPERIMENT_TYPE VARCHAR(80),
      REFERENCE_ID VARCHAR(80)
    );
--#
select SUBSTRATE_HPRD_ID, count(substrate_refseq_id) as c
      from modificationsTmp where c > 1 group by SUBSTRATE_HPRD_ID;
--#
CREATE TABLE tab4(
       col0 INTEGER,
       col1 INTEGER,
       col2 INTEGER,
       col3 INTEGER,
       col4 INTEGER
    );
--#
SELECT cor1.*
      FROM tab4 AS cor0
      JOIN tab4 AS cor1 USING ( col4, col3, col2, col1, col0 );
--#
CREATE TABLE tab1(col0 INTEGER);
--#
CREATE TABLE tab2(col0 INTEGER);
--#
SELECT cor0.* FROM tab1 NATURAL JOIN tab2 AS cor0;
--#
CREATE TABLE Element (
     Code INTEGER PRIMARY KEY,
     Name VARCHAR(60)
    );
--#
CREATE TABLE ElemOr (
     CodeOr INTEGER NOT NULL,
     Code INTEGER NOT NULL,
     PRIMARY KEY(CodeOr,Code)
    );
--#
CREATE TABLE ElemAnd (
     CodeAnd INTEGER,
     Code INTEGER,
     Attr1 INTEGER,
     Attr2 INTEGER,
     Attr3 INTEGER,
     PRIMARY KEY(CodeAnd,Code)
    );
--#
INSERT INTO Element VALUES(1,'Elem1');
--#
INSERT INTO Element VALUES(2,'Elem2');
--#
INSERT INTO Element VALUES(3,'Elem3');
--#
INSERT INTO Element VALUES(4,'Elem4');
--#
INSERT INTO Element VALUES(5,'Elem5');
--#
INSERT INTO ElemOr Values(3,4);
--#
INSERT INTO ElemOr Values(3,5);
--#
INSERT INTO ElemAnd VALUES(1,3,'a','b','c');
--#
INSERT INTO ElemAnd VALUES(1,2,'x','y','z');
--#
CREATE VIEW ElemView1 AS
    SELECT
      CAST(Element.Code AS VARCHAR(50)) AS ElemId,
     Element.Code AS ElemCode,
     Element.Name AS ElemName,
     ElemAnd.Code AS InnerCode,
     ElemAnd.Attr1 AS Attr1,
     ElemAnd.Attr2 AS Attr2,
     ElemAnd.Attr3 AS Attr3,
     0 AS Level,
     0 AS IsOrElem
    FROM Element JOIN ElemAnd ON ElemAnd.CodeAnd=Element.Code
    WHERE ElemAnd.CodeAnd NOT IN (SELECT CodeOr FROM ElemOr)
    UNION ALL
    SELECT
      CAST(ElemOr.CodeOr AS VARCHAR(50)) AS ElemId,
      Element.Code AS ElemCode,
      Element.Name AS ElemName,
      ElemOr.Code AS InnerCode,
      NULL AS Attr1,
      NULL AS Attr2,
      NULL AS Attr3,
      0 AS Level,
      1 AS IsOrElem
    FROM ElemOr JOIN Element ON Element.Code=ElemOr.CodeOr
    ORDER BY ElemId, InnerCode;
--#
CREATE VIEW ElemView2 AS
    SELECT
      ElemId,
      ElemCode,
      ElemName,
      InnerCode,
      Attr1,
      Attr2,
      Attr3,
      Level,
      IsOrElem
    FROM ElemView1
    UNION ALL
    SELECT
      Element.ElemId || '.' || InnerElem.ElemId AS ElemId,
      InnerElem.ElemCode,
      InnerElem.ElemName,
      InnerElem.InnerCode,
      InnerElem.Attr1,
      InnerElem.Attr2,
      InnerElem.Attr3,
      InnerElem.Level+1,
      InnerElem.IsOrElem
    FROM ElemView1 AS Element
    JOIN ElemView1 AS InnerElem
         ON Element.Level=0 AND Element.InnerCode=InnerElem.ElemCode
    ORDER BY ElemId, InnerCode;
--#
SELECT * FROM ElemView1;
--#
SELECT * FROM ElemView2;
--#
SELECT CASE ~max(x) WHEN min(x) THEN 1 ELSE max(x) END FROM t1;
--#
SELECT CASE NOT max(x) WHEN min(x) THEN 1 ELSE max(x) END FROM t1;
--#
CREATE TABLE test ( obj, t1, t2, PRIMARY KEY(obj, t1, t2) );
--#
CREATE TRIGGER test_insert BEFORE INSERT ON test BEGIN
      UPDATE test SET t1 = new.t1 
        WHERE obj = new.obj AND new.t1 < t1 AND new.t2 >= t1;
  
      UPDATE test SET t2 = new.t2 
        WHERE obj = new.obj AND new.t2 > t2 AND new.t1 <= t2;
  
      SELECT RAISE(IGNORE) WHERE EXISTS (
        SELECT obj FROM test 
        WHERE obj = new.obj AND new.t1 >= t1 AND new.t2 <= t2
      );
    END;
--#
INSERT INTO test VALUES('a', 10000, 11000);
--#
INSERT INTO test VALUES('a', 9000, 10500);
--#
SELECT * FROM test
--#
INSERT INTO test VALUES('a', 10000, 12000);
--#
INSERT INTO t1 VALUES(0,544,846);
--#
INSERT INTO t1 VALUES(1,345,51);
--#
CREATE INDEX i2 on t2(c);
--#
SELECT a FROM t1
     WHERE (b > 45 AND c < 356)
        OR b <= 733
        OR b >= 557
        OR (b >= 614 AND c < 251)
     ORDER BY b;
--#
SELECT a FROM t2
     WHERE (b > 45 AND c < 356)
        OR b <= 733
        OR b >= 557
        OR (b >= 614 AND c < 251)
     ORDER BY b;
--#
INSERT INTO t1 VALUES(0, 0, zeroblob(676));
--#
INSERT INTO t1 VALUES(1, 1, zeroblob(676));
--#
SELECT count(*) FROM t3
--#
INSERT INTO t3(a, b) SELECT c, d FROM t4;
--#
CREATE TEMP TABLE temp1(a,b,c);
--#
SELECT * FROM temp.sqlite_master WHERE sql GLOB '*TEMP*';
--#
CREATE TABLE main1(a,b,c);
--#
CREATE TEMP TABLE temp2 AS SELECT * FROM main1;
--#
SELECT * FROM sqlite_temp_master WHERE sql GLOB '*TEMP*';
--#
ALTER TABLE temp2 ADD COLUMN d;
--#
ALTER TABLE temp2 RENAME TO temp2rn;
--#
SELECT name FROM temp.sqlite_master WHERE name LIKE 'temp2%';
--#
INSERT INTO t2 SELECT a+5, f1(b) FROM t1;
--#
DELETE FROM t2 WHERE a > 5;
--#
pragma count_changes=0
--#
SELECT sql(1, 'DELETE FROM t2 WHERE a = '||a ) FROM t2 WHERE a>5
--#
SELECT a from t2
--#
INSERT INTO t2 SELECT a+5, sql(a==3,
        'INSERT INTO t2 SELECT a+10, f2(b) FROM t1'
    ) FROM t1;
--#
INSERT INTO t2 SELECT a+5, sql(a==3,
        'INSERT INTO t2 SELECT a+10, b FROM t1'
    ) FROM t1;
--#
SELECT a FROM t2 ORDER BY a+0
--#
INSERT INTO t2 SELECT a+5, b FROM t1;
--#
INSERT INTO t2 SELECT a+15, b FROM t1;
--#
INSERT INTO t2 SELECT a+25, b FROM t1;
--#
SELECT a FROM t2 WHERE (a%5)==0 ORDER BY a+0
--#
SELECT 
        (SELECT sum(a) FROM t2)==(SELECT sum(a*5-10) FROM t2 WHERE (a%5)==0)
--#
INSERT INTO t2 SELECT a+5, b||'+5' FROM t1
--#
SELECT f2('three')
--#
CREATE TRIGGER tr1 AFTER INSERT ON t1 BEGIN
      INSERT INTO t1 VALUES(new.a || '+', new.b || '+');
    END;
--#
CREATE TABLE t1(x INTEGER, y INTEGER, z TEXT);
--#
CREATE INDEX t1i1 ON t1(y,z);
--#
INSERT INTO t1 VALUES(1,2,'three');
--#
SELECT * FROM sqlite_stat1 ORDER BY 1, 2;
--#
INSERT INTO sqlite_stat1 VALUES('t1','t1i1','250000 50000 30');
--#
DELETE FROM t1 WHERE rowid>202;
--#
DELETE FROM t1 WHERE rowid IN (10,11,12) ;
--#
UPDATE t1 SET x=zeroblob(900) WHERE rowid BETWEEN 100 AND 110;
--#
INSERT INTO t1 VALUES(zeroblob(39000));
--#
INSERT INTO t1 VALUES(2,1);
--#
INSERT INTO t1 VALUES(33,3);
--#
INSERT INTO t2 VALUES(123,2);
--#
INSERT INTO t2 VALUES(4,4);
--#
SELECT a FROM (
      SELECT a, b FROM t1
      UNION ALL
      SELECT x, y FROM t2
      ORDER BY 2
    );
--#
CREATE TABLE t1(x, y DEFAULT(datetime('now')));
--#
SELECT x, length(y) FROM t1;
--#
INSERT INTO t1 VALUES(randstr(50,50), randstr(50,50));
--#
INSERT INTO t1 SELECT randstr(50,50), randstr(50,50) FROM t1;
--#
UPDATE t1 SET b = randstr(50,50);
--#
CREATE TEMP TRIGGER r1 AFTER INSERT ON t1 BEGIN
       INSERT INTO t2 VALUES(new.rowid);
     END;
--#
SELECT name FROM temp.sqlite_master ORDER BY name
--#
CREATE TEMP TRIGGER r1 DELETE ON t1 BEGIN SELECT *; END;
--#
CREATE VIEW t1 AS SELECT *;
--#
CREATE VIRTUAL TABLE t2 USING nosuchmodule;
--#
INSERT INTO t1 VALUES(9,NULL);
--#
INSERT INTO t1 VALUES(5,NULL);
--#
INSERT INTO t1 VALUES(123,NULL);
--#
INSERT INTO t1 VALUES(-10,NULL);
--#
INSERT INTO t2 VALUES(1,1,NULL);
--#
INSERT INTO t2 VALUES(9,2,NULL);
--#
INSERT INTO t2 VALUES(5,2,NULL);
--#
INSERT INTO t2 VALUES(123,3,NULL);
--#
INSERT INTO t2 VALUES(-10,3,NULL);
--#
CREATE UNIQUE INDEX t2bc ON t2(b,c);
--#
INSERT INTO t3 SELECT a, b FROM t1;
--#
INSERT INTO t3 VALUES(234,567);
--#
CREATE UNIQUE INDEX t3y ON t3(y);
--#
DELETE FROM t3 WHERE y IS NULL;
--#
INSERT INTO t4 SELECT a, b FROM t1;
--#
INSERT INTO t4 VALUES(234,567);
--#
CREATE UNIQUE INDEX t4y ON t4(y);
--#
UPDATE t4 SET rowid=rowid+100 WHERE y IS NULL;
--#
SELECT rowid, x FROM t4 ORDER BY rowid;
--#
CREATE TABLE t1(a INT, b INTEGER PRIMARY KEY);
--#
CREATE TRIGGER t1r1 BEFORE INSERT ON t1 BEGIN
      INSERT INTO log VALUES(new.b);
    END;
--#
INSERT INTO t1 SELECT b, a FROM t1 ORDER BY b;
--#
SELECT rowid, * FROM log;
--#
ALTER TABLE t1 ADD COLUMN b INTEGER DEFAULT '999';
--#
ALTER TABLE t1 ADD COLUMN c REAL DEFAULT '9e99';
--#
ALTER TABLE t1 ADD COLUMN d TEXT DEFAULT 'xyzzy';
--#
CREATE TABLE log(y);
--#
CREATE TRIGGER r1 AFTER INSERT ON T1 BEGIN
        INSERT INTO log VALUES(new.x);
      END;
--#
ALTER TABLE T1 RENAME TO XYZ2;
--#
INSERT INTO xyz2(x) VALUES(456);
--#
ALTER TABLE xyz2 RENAME TO pqr3;
--#
INSERT INTO pqr3(x) VALUES(789);
--#
CREATE TABLE table2 (key TEXT, x TEXT);
--#
CREATE TABLE list (key TEXT, value TEXT);
--#
INSERT INTO table2 VALUES ("a", "alist");
--#
INSERT INTO table2 VALUES ("b", "blist");
--#
INSERT INTO list VALUES ("a", 1);
--#
INSERT INTO list VALUES ("a", 2);
--#
INSERT INTO list VALUES ("a", 3);
--#
INSERT INTO list VALUES ("b", 4);
--#
INSERT INTO list VALUES ("b", 5);
--#
INSERT INTO list VALUES ("b", 6);
--#
SELECT
      table2.x,
      (SELECT group_concat(list.value)
        FROM list
        WHERE list.key = table2.key)
    FROM table2;
--#
CREATE VIRTUAL TABLE e USING echo(t1);
--#
SELECT count(*) FROM e;
--#
SELECT * FROM e WHERE a = 1 OR a = 2
--#
SELECT * FROM e WHERE a = 1 OR a = 2 OR b = 9
--#
CREATE TABLE t1 (a PRIMARY KEY, b);
--#
INSERT INTO t1 VALUES ('w',  1);
--#
INSERT INTO t1 VALUES ('z', -1);
--#
CREATE TABLE t2 (m INTEGER PRIMARY KEY, n, a, p);
--#
INSERT INTO t2 VALUES (25, 13, 'w', 1);
--#
INSERT INTO t2 VALUES (26, 25, 'z', 153);
--#
INSERT INTO t2 VALUES (27, 25, 'z', 68);
--#
CREATE TABLE t3 (m);
--#
INSERT INTO t3 VALUES (25);
--#
SELECT 111, t1.b*123
    FROM t3, t2 AS j0, t2 AS j1, t1
    WHERE j0.m=t3.m AND t1.a=j0.a AND j1.n=j0.m;
--#
SELECT 222, t1.b*123
    FROM t3, t2 AS j0, t2 AS j1, t1
    WHERE j0.m=t3.m AND t1.a=j0.a AND j1.n=j0.m
    ORDER BY t1.b;
--#
INSERT INTO t1 VALUES(11,12);
--#
INSERT INTO t2 VALUES(22,23);
--#
SELECT * FROM t1 JOIN t2 USING(b);
--#
SELECT * FROM t1 JOIN (t2) AS x USING (b);
--#
SELECT * FROM t1 JOIN (SELECT * FROM t2) AS x USING (b);
--#
CREATE TABLE t3(m,a);
--#
INSERT INTO t3 VALUES('one',1);
--#
INSERT INTO t3 VALUES('two',2);
--#
SELECT * FROM t3 JOIN (SELECT * FROM t1 NATURAL JOIN t2) AS x USING(a);
--#
SELECT * FROM t3 JOIN (SELECT * FROM t1 JOIN t2 USING (b)) AS x USING(a);
--#
CREATE TABLE t1(i, x);
--#
INSERT INTO t1 VALUES(2, zeroblob(248*1020 + 100));
--#
INSERT INTO t1 VALUES(3, zeroblob(2*1020 + 100));
--#
DELETE FROM t1 WHERE i = 2;
--#
DELETE FROM t1 WHERE i = 1;
--#
DELETE FROM t1 WHERE i = 3;
--#
PRAGMA incremental_vacuum = 1
--#
CREATE TABLE t1(a NUMBER);
--#
INSERT INTO t1 VALUES('-9223372036854775808');
--#
SELECT a, typeof(a) FROM t1;
--#
INSERT INTO t1 VALUES('-1');
--#
INSERT INTO t1 VALUES('-9223372036854775809');
--#
INSERT INTO t1 VALUES('-9223372036854776832');
--#
INSERT INTO t1 VALUES('-9223372036854776833');
--#
INSERT INTO t1 VALUES('9223372036854775807');
--#
INSERT INTO t1 VALUES('9223372036854775808');
--#
CREATE TRIGGER t1_t1 AFTER INSERT ON t1 BEGIN
      UPDATE t1 SET b = 'value: ' || a WHERE t1.rowid = new.rowid;
    END;
--#
SELECT j1.b FROM ( SELECT * FROM t1 INNER JOIN t2 ON a=c ) AS j1
--#
SELECT j1.b FROM (t1 INNER JOIN t2 ON a=c) AS j1
--#
SELECT a FROM (t1) AS t ON b USING(a)
--#
SELECT a FROM (t1) AS t ON b
--#
SELECT a FROM (SELECT * FROM t1) AS t ON b USING(a)
--#
SELECT a FROM (SELECT * FROM t1) AS t ON b
--#
SELECT a FROM t1 AS t ON b
--#
SELECT a FROM t1 AS t ON b USING(a)
--#
SELECT a FROM t1 AS t USING(a)
--#
CREATE TABLE parameters1(
       mountcnt    INT NOT NULL CHECK (typeof(mountcnt) == 'integer'),
       version     REAL NOT NULL
    );
--#
INSERT INTO parameters1(mountcnt, version) VALUES(1, 1.0);
--#
CREATE TABLE parameters2(
       mountcnt    INT NOT NULL CHECK (typeof(mountcnt) == 'integer'),
       version     REAL CHECK (typeof(version) == 'real')
    );
--#
INSERT INTO parameters2(mountcnt, version) VALUES(1, 1.0);
--#
UPDATE parameters1 SET mountcnt = mountcnt + 1;
--#
SELECT * FROM parameters1;
--#
UPDATE parameters2 SET mountcnt = mountcnt + 1;
--#
SELECT * FROM parameters2;
--#
ALTER TABLE t1 ADD COLUMN c DEFAULT 3;
--#
UPDATE t1 SET a = 'one';
--#
CREATE TABLE t2(a REAL, b REAL, c REAL);
--#
CREATE TRIGGER tr2 BEFORE UPDATE ON t2 BEGIN
        SELECT tcl('set res', typeof(new.c));
      END;
--#
UPDATE t2 SET a = 'I';
--#
create table mytext(name BLOB);
--#
INSERT INTO mytext VALUES('abc');
--#
INSERT INTO mytext VALUES('acd');
--#
INSERT INTO mytext VALUES('afe');
--#
SELECT name 
    FROM mytext 
    ORDER BY name COLLATE reverse
--#
SELECT name 
    FROM (SELECT name FROM mytext)  
    ORDER BY name COLLATE reverse
--#
CREATE TABLE mytext2(name COLLATE reverse);
--#
INSERT INTO mytext2 SELECT name FROM mytext;
--#
SELECT name 
    FROM (SELECT name FROM mytext2)  
    ORDER BY name
--#
SELECT name 
    FROM (SELECT name FROM mytext2)
    ORDER BY name COLLATE usual
--#
SELECT 1.0e+
--#
SELECT 1.0E+
--#
SELECT 1.0e-
--#
SELECT 1.0E-
--#
SELECT 1.0e+/
--#
SELECT 1.0E+:
--#
SELECT 1.0e-:
--#
SELECT 1.0E-/
--#
SELECT 1.0F+5
--#
SELECT 1.0d-10
--#
SELECT 1.0e,5
--#
SELECT 1.0E.10
--#
SELECT 1, 2 /*
--#
CREATE TABLE NATION  ( N_NATIONKEY  INTEGER NOT NULL,
                              N_NAME       CHAR(25) NOT NULL,
                              N_REGIONKEY  INTEGER NOT NULL,
                              N_COMMENT    VARCHAR(152));
--#
CREATE TABLE REGION  ( R_REGIONKEY  INTEGER NOT NULL,
                              R_NAME       CHAR(25) NOT NULL,
                              R_COMMENT    VARCHAR(152));
--#
CREATE TABLE PART  ( P_PARTKEY     INTEGER NOT NULL,
                            P_NAME        VARCHAR(55) NOT NULL,
                            P_MFGR        CHAR(25) NOT NULL,
                            P_BRAND       CHAR(10) NOT NULL,
                            P_TYPE        VARCHAR(25) NOT NULL,
                            P_SIZE        INTEGER NOT NULL,
                            P_CONTAINER   CHAR(10) NOT NULL,
                            P_RETAILPRICE DECIMAL(15,2) NOT NULL,
                            P_COMMENT     VARCHAR(23) NOT NULL );
--#
CREATE TABLE SUPPLIER ( S_SUPPKEY     INTEGER NOT NULL,
                               S_NAME        CHAR(25) NOT NULL,
                               S_ADDRESS     VARCHAR(40) NOT NULL,
                               S_NATIONKEY   INTEGER NOT NULL,
                               S_PHONE       CHAR(15) NOT NULL,
                               S_ACCTBAL     DECIMAL(15,2) NOT NULL,
                               S_COMMENT     VARCHAR(101) NOT NULL);
--#
CREATE TABLE PARTSUPP ( PS_PARTKEY     INTEGER NOT NULL,
                               PS_SUPPKEY     INTEGER NOT NULL,
                               PS_AVAILQTY    INTEGER NOT NULL,
                               PS_SUPPLYCOST  DECIMAL(15,2)  NOT NULL,
                               PS_COMMENT     VARCHAR(199) NOT NULL );
--#
CREATE TABLE CUSTOMER ( C_CUSTKEY     INTEGER NOT NULL,
                               C_NAME        VARCHAR(25) NOT NULL,
                               C_ADDRESS     VARCHAR(40) NOT NULL,
                               C_NATIONKEY   INTEGER NOT NULL,
                               C_PHONE       CHAR(15) NOT NULL,
                               C_ACCTBAL     DECIMAL(15,2)   NOT NULL,
                               C_MKTSEGMENT  CHAR(10) NOT NULL,
                               C_COMMENT     VARCHAR(117) NOT NULL);
--#
CREATE TABLE ORDERS  ( O_ORDERKEY       INTEGER NOT NULL,
                             O_CUSTKEY        INTEGER NOT NULL,
                             O_ORDERSTATUS    CHAR(1) NOT NULL,
                             O_TOTALPRICE     DECIMAL(15,2) NOT NULL,
                             O_ORDERDATE      DATE NOT NULL,
                             O_ORDERPRIORITY  CHAR(15) NOT NULL,  
                             O_CLERK          CHAR(15) NOT NULL, 
                             O_SHIPPRIORITY   INTEGER NOT NULL,
                             O_COMMENT        VARCHAR(79) NOT NULL);
--#
CREATE TABLE LINEITEM ( L_ORDERKEY    INTEGER NOT NULL,
                               L_PARTKEY     INTEGER NOT NULL,
                               L_SUPPKEY     INTEGER NOT NULL,
                               L_LINENUMBER  INTEGER NOT NULL,
                               L_QUANTITY    DECIMAL(15,2) NOT NULL,
                               L_EXTENDEDPRICE  DECIMAL(15,2) NOT NULL,
                               L_DISCOUNT    DECIMAL(15,2) NOT NULL,
                               L_TAX         DECIMAL(15,2) NOT NULL,
                               L_RETURNFLAG  CHAR(1) NOT NULL,
                               L_LINESTATUS  CHAR(1) NOT NULL,
                               L_SHIPDATE    DATE NOT NULL,
                               L_COMMITDATE  DATE NOT NULL,
                               L_RECEIPTDATE DATE NOT NULL,
                               L_SHIPINSTRUCT CHAR(25) NOT NULL,
                               L_SHIPMODE     CHAR(10) NOT NULL,
                               L_COMMENT      VARCHAR(44) NOT NULL);
--#
CREATE INDEX npki on nation(N_NATIONKEY);
--#
CREATE INDEX rpki on region(R_REGIONKEY);
--#
CREATE INDEX ppki on part(P_PARTKEY);
--#
CREATE INDEX spki on supplier(S_SUPPKEY);
--#
CREATE INDEX pspki on partsupp(PS_PARTKEY, PS_SUPPKEY);
--#
CREATE INDEX cpki on customer(C_CUSTKEY);
--#
CREATE INDEX opki on orders(O_ORDERKEY);
--#
CREATE INDEX lpki on lineitem(L_ORDERKEY, L_LINENUMBER);
--#
CREATE INDEX nrki on nation(n_regionkey);
--#
CREATE INDEX snki on supplier(s_nationkey);
--#
CREATE INDEX cnki on customer(c_nationkey);
--#
CREATE INDEX ocki on orders(O_CUSTKEY);
--#
CREATE INDEX odi on orders(O_ORDERDATE);
--#
CREATE INDEX lpki2 on lineitem(L_PARTKEY);
--#
CREATE INDEX lski on lineitem(L_SUPPKEY);
--#
CREATE INDEX lsdi on lineitem(L_SHIPDATE);
--#
CREATE INDEX lcdi on lineitem(L_COMMITDATE);
--#
CREATE INDEX lrdi on lineitem(L_RECEIPTDATE);
--#
CREATE INDEX bootleg_nni on nation(N_NAME);
--#
CREATE INDEX bootleg_psi on part(p_size);
--#
CREATE INDEX bootleg_pti on part(p_type);
--#
INSERT INTO sqlite_stat1 VALUES('LINEITEM','lrdi','600572 236');
--#
INSERT INTO sqlite_stat1 VALUES('LINEITEM','lcdi','600572 244');
--#
INSERT INTO sqlite_stat1 VALUES('LINEITEM','lsdi','600572 238');
--#
INSERT INTO sqlite_stat1 VALUES('LINEITEM','lski','600572 601');
--#
INSERT INTO sqlite_stat1 VALUES('LINEITEM','lpki2','600572 31');
--#
INSERT INTO sqlite_stat1 VALUES('LINEITEM','lpki','600572 5 1');
--#
INSERT INTO sqlite_stat1 VALUES('ORDERS','odi','150000 63');
--#
INSERT INTO sqlite_stat1 VALUES('ORDERS','ocki','150000 15');
--#
INSERT INTO sqlite_stat1 VALUES('ORDERS','opki','150000 1');
--#
INSERT INTO sqlite_stat1 VALUES('CUSTOMER','cnki','15000 600');
--#
INSERT INTO sqlite_stat1 VALUES('CUSTOMER','cpki','15000 1');
--#
INSERT INTO sqlite_stat1 VALUES('PARTSUPP','pspki','80000 4 1');
--#
INSERT INTO sqlite_stat1 VALUES('SUPPLIER','snki','1000 40');
--#
INSERT INTO sqlite_stat1 VALUES('SUPPLIER','spki','1000 1');
--#
INSERT INTO sqlite_stat1 VALUES('PART','bootleg_pti','20000 134');
--#
INSERT INTO sqlite_stat1 VALUES('PART','bootleg_psi','20000 400');
--#
INSERT INTO sqlite_stat1 VALUES('PART','ppki','20000 1');
--#
INSERT INTO sqlite_stat1 VALUES('REGION','rpki','5 1');
--#
INSERT INTO sqlite_stat1 VALUES('NATION','bootleg_nni','25 1');
--#
INSERT INTO sqlite_stat1 VALUES('NATION','nrki','25 5');
--#
INSERT INTO sqlite_stat1 VALUES('NATION','npki','25 1');
--#
EXPLAIN QUERY PLAN
       select
               o_year,
               sum(case
                       when nation = 'EGYPT' then volume
                       else 0
               end) / sum(volume) as mkt_share
       from
               (
                       select
                               strftime('%Y', o_orderdate) as o_year,
                               l_extendedprice * (1 - l_discount) as volume,
                               n2.n_name as nation
                       from
                               part,
                               supplier,
                               lineitem,
                               orders,
                               customer,
                               nation n1,
                               nation n2,
                               region
                       where
                               p_partkey = l_partkey
                               and s_suppkey = l_suppkey
                               and l_orderkey = o_orderkey
                               and o_custkey = c_custkey
                               and c_nationkey = n1.n_nationkey
                               and n1.n_regionkey = r_regionkey
                               and r_name = 'MIDDLE EAST'
                               and s_nationkey = n2.n_nationkey
                               and o_orderdate between  '1995-01-01' and '1996-12-31'
                               and p_type = 'LARGE PLATED STEEL'
               ) as all_nations
       group by
               o_year
       order by
               o_year;
--#
CREATE TABLE t6([$::t6int],"?1"); INSERT INTO t6 VALUES(1,2)
--#
CREATE TABLE t1b(x TEXT PRIMARY KEY, y);
--#
INSERT INTO t1b VALUES('abc','def'),('ghi','jkl'),('mno','pqr');
--#
CREATE TRIGGER r1t1 AFTER UPDATE ON t1 BEGIN
        UPDATE t2 SET a=new.a WHERE rowid=new.rowid;
      END;
--#
CREATE TRIGGER r1t2 AFTER UPDATE ON t2 BEGIN
        SELECT 'hello';
      END;
--#
SELECT x'3031323334' AS x
--#
CREATE TABLE t6([$::t6str],"?1");
--#
INSERT INTO x1 VALUES('Cloudy, with a high near 16');
--#
INSERT INTO x1 VALUES('Wind chill values as low as -13');
--#
INSERT INTO t1 VALUES(2,-1);
--#
INSERT INTO t1 VALUES(3,0);
--#
INSERT INTO t1 VALUES(4,1);
--#
INSERT INTO t1 VALUES(5,-2147483648);
--#
INSERT INTO t1 VALUES(6,2147483647);
--#
INSERT INTO t1 VALUES(7,-9223372036854775808);
--#
INSERT INTO t1 VALUES(8,9223372036854775807);
--#
INSERT INTO t1 VALUES(9,-1.0);
--#
INSERT INTO t1 VALUES(10,0.0);
--#
INSERT INTO t1 VALUES(11,1.0);
--#
INSERT INTO t1 VALUES(12,'');
--#
INSERT INTO t1 VALUES(13,'1');
--#
INSERT INTO t1 VALUES(14,'one');
--#
INSERT INTO t1 VALUES(15,x'abcd0123');
--#
INSERT INTO t1 VALUES(16,x'4567cdef');
--#
SELECT a, b FROM t1 ORDER BY a;
--#
CREATE TABLE nameFtsFuzzySearchTable(
      word, distance, langid, score, top, scope
    );
--#
PRAGMA journal_mode=persist;
--#
PRAGMA cache_size=100;
--#
CREATE TABLE t1(
      id INTEGER PRIMARY KEY,
      u1 TEXT UNIQUE,
      z BLOB NOT NULL,
      u2 TEXT UNIQUE
    );
--#
SELECT md5sum(u1), md5sum(u2) FROM t1 ORDER BY id
--#
BEGIN; CREATE TABLE xyzzy(abc);
--#
CREATE TABLE t1(a TEXT, b TEXT, c TEXT COLLATE NOCASE);
--#
INSERT INTO t1 VALUES('abc','abc','Abc');
--#
INSERT INTO t1 VALUES('def','def','def');
--#
INSERT INTO t1 VALUES('ghi','ghi','GHI');
--#
CREATE INDEX t1a1 ON t1(a);
--#
CREATE INDEX t1a2 ON t1(a COLLATE nocase);
--#
SELECT * FROM t1 WHERE a=b AND c=b AND c='DEF';
--#
SELECT * FROM t1 WHERE a=b AND c=b AND c>='DEF' ORDER BY +a;
--#
SELECT * FROM t1 WHERE a=b AND c=b AND c<='DEF' ORDER BY +a;
--#
INSERT INTO t2 VALUES(100,100,100);
--#
INSERT INTO t2 VALUES(20,20,20);
--#
INSERT INTO t2 VALUES(3,3,3);
--#
SELECT * FROM t2 WHERE a=b AND c=b AND c=20;
--#
SELECT * FROM t2 WHERE a=b AND c=b AND c>=20 ORDER BY +a;
--#
SELECT * FROM t2 WHERE a=b AND c=b AND c<=20 ORDER BY +a;
--#
CREATE TABLE t301(w INTEGER PRIMARY KEY, x);
--#
CREATE TABLE t302(y INTEGER UNIQUE, z);
--#
INSERT INTO t301 VALUES(1,2),(3,4),(5,6);
--#
INSERT INTO t302 VALUES(1,3),(3,6),(5,7);
--#
SELECT *
    FROM t301 CROSS JOIN t302
   WHERE w=y AND y IS NOT NULL
   ORDER BY +w;
--#
SELECT *
    FROM t301 CROSS JOIN t302
   WHERE w=y AND y IS NOT NULL
   ORDER BY w;
--#
SELECT *
    FROM t301 CROSS JOIN t302
   WHERE w IS y AND y IS NOT NULL
   ORDER BY w;
--#
SELECT *
    FROM t301 CROSS JOIN t302 ON w=y
   WHERE y>1
   ORDER BY +w
--#
SELECT *
    FROM t301 CROSS JOIN t302 ON w=y
   WHERE y>1
   ORDER BY w
--#
SELECT *
    FROM t301 CROSS JOIN t302 ON w=y
   WHERE y>1
   ORDER BY w DESC
--#
SELECT *
    FROM t301 CROSS JOIN t302 ON w=y
   WHERE y BETWEEN 2 AND 4;
--#
SELECT *
    FROM t301 CROSS JOIN t302 ON w=y
   WHERE y BETWEEN 1 AND 4
   ORDER BY w;
--#
SELECT *
    FROM t301 CROSS JOIN t302 ON w=y
   WHERE y BETWEEN 1 AND 4
   ORDER BY w DESC;
--#
CREATE TABLE t401(a);
--#
CREATE TABLE t402(b);
--#
CREATE TABLE t403(c INTEGER PRIMARY KEY);
--#
INSERT INTO t401 VALUES(1);
--#
INSERT INTO t403 VALUES(1);
--#
SELECT '1-row' FROM t401 LEFT JOIN t402 ON b=a JOIN t403 ON c=a;
--#
SELECT '1-row' FROM t401 LEFT JOIN t402 ON b IS a JOIN t403 ON c=a;
--#
SELECT '1-row' FROM t401 LEFT JOIN t402 ON b=a JOIN t403 ON c IS a;
--#
SELECT '1-row' FROM t401 LEFT JOIN t402 ON b IS a JOIN t403 ON c IS a;
--#
CREATE TABLE bookmark ( idBookmark integer primary key, idFile integer, timeInSeconds double, totalTimeInSeconds double, thumbNailImage text, player text, playerState text, type integer);
--#
CREATE TABLE path ( idPath integer primary key, strPath text, strContent text, strScraper text, strHash text, scanRecursive integer, useFolderNames bool, strSettings text, noUpdate bool, exclude bool, dateAdded text);
--#
INSERT INTO "path" VALUES(1,'/tmp/tvshows/','tvshows','metadata.tvdb.com','989B1CE5680A14F5F86123F751169B49',0,0,'<settings><setting id="absolutenumber" value="false" /><setting id="dvdorder" value="false" /><setting id="fanart" value="true" /><setting id="language" value="en" /></settings>',0,0,NULL);
--#
INSERT INTO "path" VALUES(2,'/tmp/tvshows/The.Big.Bang.Theory/','','','85E1DAAB2F5FF6EAE8AEDF1B5C882D1E',NULL,NULL,NULL,NULL,NULL,'2013-10-23 18:58:43');
--#
CREATE TABLE files ( idFile integer primary key, idPath integer, strFilename text, playCount integer, lastPlayed text, dateAdded text);
--#
INSERT INTO "files" VALUES(1,2,'The.Big.Bang.Theory.S01E01.WEB-DL.AAC2.0.H264.mkv',NULL,NULL,'2013-10-23 18:57:36');
--#
CREATE TABLE tvshow ( idShow integer primary key,c00 text,c01 text,c02 text,c03 text,c04 text,c05 text,c06 text,c07 text,c08 text,c09 text,c10 text,c11 text,c12 text,c13 text,c14 text,c15 text,c16 text,c17 text,c18 text,c19 text,c20 text,c21 text,c22 text,c23 text);
--#
INSERT INTO "tvshow" VALUES(1,'The Big Bang Theory','Leonard Hofstadter and Sheldon Cooper are brilliant physicists, the kind of "beautiful minds" that understand how the universe works. But none of that genius helps them interact with people, especially women. All this begins to change when a free-spirited beauty named Penny moves in next door. Sheldon, Leonard''s roommate, is quite content spending his nights playing Klingon Boggle with their socially dysfunctional friends, fellow CalTech scientists Howard Wolowitz and Raj Koothrappali. However, Leonard sees in Penny a whole new universe of possibilities... including love.','','','9.200000','2007-09-24','<thumb aspect="banner">http://thetvdb.com/banners/graphical/80379-g13.jpg</thumb><thumb aspect="banner">http://thetvdb.com/banners/graphical/80379-g23.jpg</thumb><thumb aspect="banner">http://thetvdb.com/banners/graphical/80379-g18.jpg</thumb><thumb aspect="banner">http://thetvdb.com/banners/graphical/80379-g17.jpg</thumb><thumb aspect="banner">http://
  thetvdb.com/banners/graphical/80379-g6.jpg</thumb><thumb aspect="banner">http://thetvdb.com/banners/graphical/80379-g5.jpg</thumb><thumb aspect="banner">http://thetvdb.com/banners/graphical/80379-g2.jpg</thumb><thumb aspect="banner">http://thetvdb.com/banners/graphical/80379-g11.jpg</thumb><thumb aspect="banner">http://thetvdb.com/banners/graphical/80379-g12.jpg</thumb><thumb aspect="banner">http://thetvdb.com/banners/graphical/80379-g19.jpg</thumb><thumb aspect="banner">http://thetvdb.com/banners/graphical/80379-g3.jpg</thumb><thumb aspect="banner">http://thetvdb.com/banners/graphical/80379-g4.jpg</thumb><thumb aspect="banner">http://thetvdb.com/banners/graphical/80379-g15.jpg</thumb><thumb aspect="banner">http://thetvdb.com/banners/graphical/80379-g.jpg</thumb><thumb aspect="banner">http://thetvdb.com/banners/graphical/80379-g22.jpg</thumb><thumb aspect="banner">http://thetvdb.com/banners/graphical/80379-g7.jpg</thumb><thumb aspect="banner">http://thetvdb.com/banners/graphical/80379-g10.jpg</thumb><thumb
  aspect="banner">http://thetvdb.com/banners/graphical/80379-g24.jpg</thumb><thumb aspect="banner">http://thetvdb.com/banners/graphical/80379-g8.jpg</thumb><thumb aspect="banner">http://thetvdb.com/banners/graphical/80379-g9.jpg</thumb><thumb aspect="banner">http://thetvdb.com/banners/graphical/80379-g14.jpg</thumb><thumb aspect="banner">http://thetvdb.com/banners/graphical/80379-g16.jpg</thumb><thumb aspect="banner">http://thetvdb.com/banners/graphical/80379-g21.jpg</thumb><thumb aspect="banner">http://thetvdb.com/banners/text/80379-4.jpg</thumb><thumb aspect="banner">http://thetvdb.com/banners/text/80379-2.jpg</thumb><thumb aspect="banner">http://thetvdb.com/banners/text/80379-3.jpg</thumb><thumb aspect="banner">http://thetvdb.com/banners/text/80379-5.jpg</thumb><thumb aspect="poster" type="season" season="6">http://thetvdb.com/banners/seasons/80379-6-8.jpg</thumb><thumb aspect="poster" type="season" season="0">http://thetvdb.com/banners/seasons/80379-0-4.jpg</thumb><thumb aspect="poster" type="season"
  season="1">http://thetvdb.com/banners/seasons/80379-1-12.jpg</thumb><thumb aspect="poster" type="season" season="3">http://thetvdb.com/banners/seasons/80379-3-9.jpg</thumb><thumb aspect="poster" type="season" season="2">http://thetvdb.com/banners/seasons/80379-2-11.jpg</thumb><thumb aspect="poster" type="season" season="5">http://thetvdb.com/banners/seasons/80379-5-9.jpg</thumb><thumb aspect="poster" type="season" season="4">http://thetvdb.com/banners/seasons/80379-4-8.jpg</thumb><thumb aspect="poster" type="season" season="7">http://thetvdb.com/banners/seasons/80379-7-3.jpg</thumb><thumb aspect="poster" type="season" season="3">http://thetvdb.com/banners/seasons/80379-3-4.jpg</thumb><thumb aspect="poster" type="season" season="4">http://thetvdb.com/banners/seasons/80379-4-5.jpg</thumb><thumb aspect="poster" type="season" season="2">http://thetvdb.com/banners/seasons/80379-2-9.jpg</thumb><thumb aspect="poster" type="season" season="0">http://thetvdb.com/banners/seasons/80379-0-2.jpg</thumb><thumb aspect="
  poster" type="season" season="6">http://thetvdb.com/banners/seasons/80379-6-6.jpg</thumb><thumb aspect="poster" type="season" season="4">http://thetvdb.com/banners/seasons/80379-4-4.jpg</thumb><thumb aspect="poster" type="season" season="6">http://thetvdb.com/banners/seasons/80379-6-2.jpg</thumb><thumb aspect="poster" type="season" season="1">http://thetvdb.com/banners/seasons/80379-1-9.jpg</thumb><thumb aspect="poster" type="season" season="6">http://thetvdb.com/banners/seasons/80379-6-4.jpg</thumb><thumb aspect="poster" type="season" season="1">http://thetvdb.com/banners/seasons/80379-1.jpg</thumb><thumb aspect="poster" type="season" season="3">http://thetvdb.com/banners/seasons/80379-3.jpg</thumb><thumb aspect="poster" type="season" season="4">http://thetvdb.com/banners/seasons/80379-4-2.jpg</thumb><thumb aspect="poster" type="season" season="5">http://thetvdb.com/banners/seasons/80379-5-7.jpg</thumb><thumb aspect="poster" type="season" season="2">http://thetvdb.com/banners/seasons/80379-2-10.jpg</
  thumb><thumb aspect="poster" type="season" season="6">http://thetvdb.com/banners/seasons/80379-6-5.jpg</thumb><thumb aspect="poster" type="season" season="1">http://thetvdb.com/banners/seasons/80379-1-5.jpg</thumb><thumb aspect="poster" type="season" season="5">http://thetvdb.com/banners/seasons/80379-5-4.jpg</thumb><thumb aspect="poster" type="season" season="4">http://thetvdb.com/banners/seasons/80379-4.jpg</thumb><thumb aspect="poster" type="season" season="6">http://thetvdb.com/banners/seasons/80379-6-3.jpg</thumb><thumb aspect="poster" type="season" season="5">http://thetvdb.com/banners/seasons/80379-5.jpg</thumb><thumb aspect="poster" type="season" season="3">http://thetvdb.com/banners/seasons/80379-3-6.jpg</thumb><thumb aspect="poster" type="season" season="2">http://thetvdb.com/banners/seasons/80379-2.jpg</thumb><thumb aspect="poster" type="season" season="7">http://thetvdb.com/banners/seasons/80379-7.jpg</thumb><thumb aspect="poster" type="season" season="1">http://thetvdb.com/banners/seasons/80379-
  1-7.jpg</thumb><thumb aspect="poster" type="season" season="5">http://thetvdb.com/banners/seasons/80379-5-2.jpg</thumb><thumb aspect="poster" type="season" season="5">http://thetvdb.com/banners/seasons/80379-5-3.jpg</thumb><thumb aspect="poster" type="season" season="7">http://thetvdb.com/banners/seasons/80379-7-2.jpg</thumb><thumb aspect="poster" type="season" season="1">http://thetvdb.com/banners/seasons/80379-1-2.jpg</thumb><thumb aspect="poster" type="season" season="2">http://thetvdb.com/banners/seasons/80379-2-5.jpg</thumb><thumb aspect="poster" type="season" season="4">http://thetvdb.com/banners/seasons/80379-4-3.jpg</thumb><thumb aspect="poster" type="season" season="5">http://thetvdb.com/banners/seasons/80379-5-5.jpg</thumb><thumb aspect="poster" type="season" season="0">http://thetvdb.com/banners/seasons/80379-0.jpg</thumb><thumb aspect="poster" type="season" season="3">http://thetvdb.com/banners/seasons/80379-3-5.jpg</thumb><thumb aspect="poster" type="season" season="1">http://thetvdb.com/banners/
  seasons/80379-1-6.jpg</thumb><thumb aspect="poster" type="season" season="2">http://thetvdb.com/banners/seasons/80379-2-3.jpg</thumb><thumb aspect="poster" type="season" season="2">http://thetvdb.com/banners/seasons/80379-2-8.jpg</thumb><thumb aspect="poster" type="season" season="6">http://thetvdb.com/banners/seasons/80379-6-7.jpg</thumb><thumb aspect="poster" type="season" season="5">http://thetvdb.com/banners/seasons/80379-5-8.jpg</thumb><thumb aspect="poster" type="season" season="4">http://thetvdb.com/banners/seasons/80379-4-7.jpg</thumb><thumb aspect="poster" type="season" season="2">http://thetvdb.com/banners/seasons/80379-2-6.jpg</thumb><thumb aspect="poster" type="season" season="3">http://thetvdb.com/banners/seasons/80379-3-8.jpg</thumb><thumb aspect="poster" type="season" season="1">http://thetvdb.com/banners/seasons/80379-1-11.jpg</thumb><thumb aspect="poster" type="season" season="1">http://thetvdb.com/banners/seasons/80379-1-10.jpg</thumb><thumb aspect="poster" type="season" season="1">http://
  thetvdb.com/banners/seasons/80379-1-8.jpg</thumb><thumb aspect="poster" type="season" season="3">http://thetvdb.com/banners/seasons/80379-3-7.jpg</thumb><thumb aspect="poster" type="season" season="2">http://thetvdb.com/banners/seasons/80379-2-4.jpg</thumb><thumb aspect="poster" type="season" season="1">http://thetvdb.com/banners/seasons/80379-1-3.jpg</thumb><thumb aspect="poster" type="season" season="1">http://thetvdb.com/banners/seasons/80379-1-4.jpg</thumb><thumb aspect="poster" type="season" season="3">http://thetvdb.com/banners/seasons/80379-3-3.jpg</thumb><thumb aspect="poster" type="season" season="2">http://thetvdb.com/banners/seasons/80379-2-7.jpg</thumb><thumb aspect="poster" type="season" season="6">http://thetvdb.com/banners/seasons/80379-6.jpg</thumb><thumb aspect="poster" type="season" season="2">http://thetvdb.com/banners/seasons/80379-2-2.jpg</thumb><thumb aspect="poster" type="season" season="5">http://thetvdb.com/banners/seasons/80379-5-6.jpg</thumb><thumb aspect="poster" type="season"
  season="3">http://thetvdb.com/banners/seasons/80379-3-2.jpg</thumb><thumb aspect="poster" type="season" season="4">http://thetvdb.com/banners/seasons/80379-4-6.jpg</thumb><thumb aspect="banner" type="season" season="5">http://thetvdb.com/banners/seasonswide/80379-5.jpg</thumb><thumb aspect="banner" type="season" season="3">http://thetvdb.com/banners/seasonswide/80379-3-2.jpg</thumb><thumb aspect="banner" type="season" season="1">http://thetvdb.com/banners/seasonswide/80379-1-2.jpg</thumb><thumb aspect="banner" type="season" season="2">http://thetvdb.com/banners/seasonswide/80379-2-2.jpg</thumb><thumb aspect="banner" type="season" season="4">http://thetvdb.com/banners/seasonswide/80379-4-2.jpg</thumb><thumb aspect="banner" type="season" season="0">http://thetvdb.com/banners/seasonswide/80379-0.jpg</thumb><thumb aspect="banner" type="season" season="0">http://thetvdb.com/banners/seasonswide/80379-0-2.jpg</thumb><thumb aspect="banner" type="season" season="1">http://thetvdb.com/banners/seasonswide/80379-1.jpg</
  thumb><thumb aspect="banner" type="season" season="2">http://thetvdb.com/banners/seasonswide/80379-2.jpg</thumb><thumb aspect="banner" type="season" season="4">http://thetvdb.com/banners/seasonswide/80379-4.jpg</thumb><thumb aspect="banner" type="season" season="3">http://thetvdb.com/banners/seasonswide/80379-3.jpg</thumb><thumb aspect="poster">http://thetvdb.com/banners/posters/80379-22.jpg</thumb><thumb aspect="poster">http://thetvdb.com/banners/posters/80379-18.jpg</thumb><thumb aspect="poster">http://thetvdb.com/banners/posters/80379-13.jpg</thumb><thumb aspect="poster">http://thetvdb.com/banners/posters/80379-10.jpg</thumb><thumb aspect="poster">http://thetvdb.com/banners/posters/80379-16.jpg</thumb><thumb aspect="poster">http://thetvdb.com/banners/posters/80379-1.jpg</thumb><thumb aspect="poster">http://thetvdb.com/banners/posters/80379-9.jpg</thumb><thumb aspect="poster">http://thetvdb.com/banners/posters/80379-2.jpg</thumb><thumb aspect="poster">http://thetvdb.com/banners/posters/80379-19.jpg</
  thumb><thumb aspect="poster">http://thetvdb.com/banners/posters/80379-8.jpg</thumb><thumb aspect="poster">http://thetvdb.com/banners/posters/80379-4.jpg</thumb><thumb aspect="poster">http://thetvdb.com/banners/posters/80379-20.jpg</thumb><thumb aspect="poster">http://thetvdb.com/banners/posters/80379-23.jpg</thumb><thumb aspect="poster">http://thetvdb.com/banners/posters/80379-7.jpg</thumb><thumb aspect="poster">http://thetvdb.com/banners/posters/80379-3.jpg</thumb><thumb aspect="poster">http://thetvdb.com/banners/posters/80379-12.jpg</thumb><thumb aspect="poster">http://thetvdb.com/banners/posters/80379-11.jpg</thumb><thumb aspect="poster">http://thetvdb.com/banners/posters/80379-15.jpg</thumb><thumb aspect="poster">http://thetvdb.com/banners/posters/80379-21.jpg</thumb><thumb aspect="poster">http://thetvdb.com/banners/posters/80379-14.jpg</thumb><thumb aspect="poster">http://thetvdb.com/banners/posters/80379-17.jpg</thumb><thumb aspect="poster">http://thetvdb.com/banners/posters/80379-6.jpg</thumb><thumb
  aspect="poster">http://thetvdb.com/banners/posters/80379-5.jpg</thumb><thumb aspect="poster" type="season" season="-1">http://thetvdb.com/banners/posters/80379-22.jpg</thumb><thumb aspect="poster" type="season" season="-1">http://thetvdb.com/banners/posters/80379-18.jpg</thumb><thumb aspect="poster" type="season" season="-1">http://thetvdb.com/banners/posters/80379-13.jpg</thumb><thumb aspect="poster" type="season" season="-1">http://thetvdb.com/banners/posters/80379-10.jpg</thumb><thumb aspect="poster" type="season" season="-1">http://thetvdb.com/banners/posters/80379-16.jpg</thumb><thumb aspect="poster" type="season" season="-1">http://thetvdb.com/banners/posters/80379-1.jpg</thumb><thumb aspect="poster" type="season" season="-1">http://thetvdb.com/banners/posters/80379-9.jpg</thumb><thumb aspect="poster" type="season" season="-1">http://thetvdb.com/banners/posters/80379-2.jpg</thumb><thumb aspect="poster" type="season" season="-1">http://thetvdb.com/banners/posters/80379-19.jpg</thumb><thumb aspect="
  poster" type="season" season="-1">http://thetvdb.com/banners/posters/80379-8.jpg</thumb><thumb aspect="poster" type="season" season="-1">http://thetvdb.com/banners/posters/80379-4.jpg</thumb><thumb aspect="poster" type="season" season="-1">http://thetvdb.com/banners/posters/80379-20.jpg</thumb><thumb aspect="poster" type="season" season="-1">http://thetvdb.com/banners/posters/80379-23.jpg</thumb><thumb aspect="poster" type="season" season="-1">http://thetvdb.com/banners/posters/80379-7.jpg</thumb><thumb aspect="poster" type="season" season="-1">http://thetvdb.com/banners/posters/80379-3.jpg</thumb><thumb aspect="poster" type="season" season="-1">http://thetvdb.com/banners/posters/80379-12.jpg</thumb><thumb aspect="poster" type="season" season="-1">http://thetvdb.com/banners/posters/80379-11.jpg</thumb><thumb aspect="poster" type="season" season="-1">http://thetvdb.com/banners/posters/80379-15.jpg</thumb><thumb aspect="poster" type="season" season="-1">http://thetvdb.com/banners/posters/80379-21.jpg</
  thumb><thumb aspect="poster" type="season" season="-1">http://thetvdb.com/banners/posters/80379-14.jpg</thumb><thumb aspect="poster" type="season" season="-1">http://thetvdb.com/banners/posters/80379-17.jpg</thumb><thumb aspect="poster" type="season" season="-1">http://thetvdb.com/banners/posters/80379-6.jpg</thumb><thumb aspect="poster" type="season" season="-1">http://thetvdb.com/banners/posters/80379-5.jpg</thumb>','','Comedy','','<episodeguide><url cache="80379-en.xml">http://thetvdb.com/api/1D62F2F90030C444/series/80379/all/en.zip</url></episodeguide>','<fanart url="http://thetvdb.com/banners/"><thumb dim="1920x1080" colors="|192,185,169|19,20,25|57,70,89|" preview="_cache/fanart/original/80379-2.jpg">fanart/original/80379-2.jpg</thumb><thumb dim="1920x1080" colors="|94,28,16|194,18,38|0,0,8|" preview="_cache/fanart/original/80379-34.jpg">fanart/original/80379-34.jpg</thumb><thumb dim="1280x720" colors="|254,157,210|11,12,7|191,152,111|" preview="_cache/fanart/original/80379-4.jpg">fanart/original/80379-
  4.jpg</thumb><thumb dim="1920x1080" colors="" preview="_cache/fanart/original/80379-42.jpg">fanart/original/80379-42.jpg</thumb><thumb dim="1920x1080" colors="|236,187,155|136,136,128|254,254,252|" preview="_cache/fanart/original/80379-37.jpg">fanart/original/80379-37.jpg</thumb><thumb dim="1920x1080" colors="|112,102,152|116,109,116|235,152,146|" preview="_cache/fanart/original/80379-14.jpg">fanart/original/80379-14.jpg</thumb><thumb dim="1920x1080" colors="|150,158,161|174,75,121|150,98,58|" preview="_cache/fanart/original/80379-16.jpg">fanart/original/80379-16.jpg</thumb><thumb dim="1280x720" colors="|224,200,176|11,1,28|164,96,0|" preview="_cache/fanart/original/80379-1.jpg">fanart/original/80379-1.jpg</thumb><thumb dim="1920x1080" colors="" preview="_cache/fanart/original/80379-35.jpg">fanart/original/80379-35.jpg</thumb><thumb dim="1920x1080" colors="" preview="_cache/fanart/original/80379-40.jpg">fanart/original/80379-40.jpg</thumb><thumb dim="1920x1080" colors="|255,255,255|30,19,13|155,112,70|"
  preview="_cache/fanart/original/80379-31.jpg">fanart/original/80379-31.jpg</thumb><thumb dim="1920x1080" colors="|241,195,172|84,54,106|254,221,206|" preview="_cache/fanart/original/80379-29.jpg">fanart/original/80379-29.jpg</thumb><thumb dim="1280x720" colors="|197,167,175|219,29,39|244,208,192|" preview="_cache/fanart/original/80379-11.jpg">fanart/original/80379-11.jpg</thumb><thumb dim="1280x720" colors="|195,129,97|244,192,168|219,148,118|" preview="_cache/fanart/original/80379-24.jpg">fanart/original/80379-24.jpg</thumb><thumb dim="1920x1080" colors="|14,10,11|255,255,255|175,167,164|" preview="_cache/fanart/original/80379-30.jpg">fanart/original/80379-30.jpg</thumb><thumb dim="1920x1080" colors="" preview="_cache/fanart/original/80379-19.jpg">fanart/original/80379-19.jpg</thumb><thumb dim="1920x1080" colors="|246,199,69|98,55,38|161,127,82|" preview="_cache/fanart/original/80379-9.jpg">fanart/original/80379-9.jpg</thumb><thumb dim="1280x720" colors="|129,22,14|48,50,39|223,182,64|" preview="_cache/
  fanart/original/80379-13.jpg">fanart/original/80379-13.jpg</thumb><thumb dim="1920x1080" colors="" preview="_cache/fanart/original/80379-45.jpg">fanart/original/80379-45.jpg</thumb><thumb dim="1920x1080" colors="" preview="_cache/fanart/original/80379-33.jpg">fanart/original/80379-33.jpg</thumb><thumb dim="1280x720" colors="|103,77,60|224,180,153|129,100,84|" preview="_cache/fanart/original/80379-10.jpg">fanart/original/80379-10.jpg</thumb><thumb dim="1920x1080" colors="" preview="_cache/fanart/original/80379-23.jpg">fanart/original/80379-23.jpg</thumb><thumb dim="1280x720" colors="|219,29,39|0,4,10|88,117,135|" preview="_cache/fanart/original/80379-12.jpg">fanart/original/80379-12.jpg</thumb><thumb dim="1920x1080" colors="|226,209,165|51,18,9|89,54,24|" preview="_cache/fanart/original/80379-5.jpg">fanart/original/80379-5.jpg</thumb><thumb dim="1280x720" colors="" preview="_cache/fanart/original/80379-26.jpg">fanart/original/80379-26.jpg</thumb><thumb dim="1280x720" colors="|249,251,229|126,47,53|251,226,
  107|" preview="_cache/fanart/original/80379-27.jpg">fanart/original/80379-27.jpg</thumb><thumb dim="1920x1080" colors="|233,218,65|30,27,46|173,53,18|" preview="_cache/fanart/original/80379-32.jpg">fanart/original/80379-32.jpg</thumb><thumb dim="1280x720" colors="|248,248,248|64,54,78|188,193,196|" preview="_cache/fanart/original/80379-3.jpg">fanart/original/80379-3.jpg</thumb><thumb dim="1280x720" colors="" preview="_cache/fanart/original/80379-25.jpg">fanart/original/80379-25.jpg</thumb><thumb dim="1280x720" colors="|159,150,133|59,39,32|168,147,104|" preview="_cache/fanart/original/80379-7.jpg">fanart/original/80379-7.jpg</thumb><thumb dim="1920x1080" colors="|221,191,157|11,7,6|237,146,102|" preview="_cache/fanart/original/80379-21.jpg">fanart/original/80379-21.jpg</thumb><thumb dim="1280x720" colors="" preview="_cache/fanart/original/80379-28.jpg">fanart/original/80379-28.jpg</thumb><thumb dim="1920x1080" colors="" preview="_cache/fanart/original/80379-36.jpg">fanart/original/80379-36.jpg</thumb><thumb
  dim="1920x1080" colors="|253,237,186|33,25,22|245,144,38|" preview="_cache/fanart/original/80379-38.jpg">fanart/original/80379-38.jpg</thumb><thumb dim="1920x1080" colors="|174,111,68|243,115,50|252,226,45|" preview="_cache/fanart/original/80379-20.jpg">fanart/original/80379-20.jpg</thumb><thumb dim="1920x1080" colors="|63,56,123|87,59,47|63,56,123|" preview="_cache/fanart/original/80379-17.jpg">fanart/original/80379-17.jpg</thumb><thumb dim="1920x1080" colors="" preview="_cache/fanart/original/80379-43.jpg">fanart/original/80379-43.jpg</thumb><thumb dim="1280x720" colors="|69,68,161|142,118,142|222,191,137|" preview="_cache/fanart/original/80379-22.jpg">fanart/original/80379-22.jpg</thumb><thumb dim="1280x720" colors="|1,108,206|242,209,192|250,197,163|" preview="_cache/fanart/original/80379-15.jpg">fanart/original/80379-15.jpg</thumb><thumb dim="1280x720" colors="|239,229,237|0,0,0|167,136,115|" preview="_cache/fanart/original/80379-18.jpg">fanart/original/80379-18.jpg</thumb><thumb dim="1280x720" colors=""
  preview="_cache/fanart/original/80379-6.jpg">fanart/original/80379-6.jpg</thumb><thumb dim="1280x720" colors="" preview="_cache/fanart/original/80379-8.jpg">fanart/original/80379-8.jpg</thumb><thumb dim="1280x720" colors="" preview="_cache/fanart/original/80379-41.jpg">fanart/original/80379-41.jpg</thumb><thumb dim="1920x1080" colors="" preview="_cache/fanart/original/80379-44.jpg">fanart/original/80379-44.jpg</thumb><thumb dim="1280x720" colors="" preview="_cache/fanart/original/80379-39.jpg">fanart/original/80379-39.jpg</thumb></fanart>','80379','TV-PG','CBS','','/tmp/tvshows/The.Big.Bang.Theory/','1',NULL,NULL,NULL,NULL,NULL,NULL);
--#
CREATE TABLE episode ( idEpisode integer primary key, idFile integer,c00 text,c01 text,c02 text,c03 text,c04 text,c05 text,c06 text,c07 text,c08 text,c09 text,c10 text,c11 text,c12 varchar(24),c13 varchar(24),c14 text,c15 text,c16 text,c17 varchar(24),c18 text,c19 text,c20 text,c21 text,c22 text,c23 text, idShow integer);
--#
INSERT INTO "episode" VALUES(1,1,'Pilot','Brilliant physicist roommates Leonard and Sheldon meet their new neighbor Penny, who begins showing them that as much as they know about science, they know little about actual living.','','7.700000','Chuck Lorre / Bill Prady','2007-09-24','<thumb>http://thetvdb.com/banners/episodes/80379/332484.jpg</thumb>','',NULL,'1800','James Burrows','','1','1','','-1','-1','-1','/tmp/tvshows/The.Big.Bang.Theory/The.Big.Bang.Theory.S01E01.WEB-DL.AAC2.0.H264.mkv','2','332484',NULL,NULL,NULL,1);
--#
CREATE TABLE tvshowlinkpath (idShow integer, idPath integer);
--#
INSERT INTO "tvshowlinkpath" VALUES(1,2);
--#
CREATE TABLE seasons ( idSeason integer primary key, idShow integer, season integer);
--#
INSERT INTO "seasons" VALUES(1,1,-1);
--#
INSERT INTO "seasons" VALUES(2,1,0);
--#
INSERT INTO "seasons" VALUES(3,1,1);
--#
INSERT INTO "seasons" VALUES(4,1,2);
--#
INSERT INTO "seasons" VALUES(5,1,3);
--#
INSERT INTO "seasons" VALUES(6,1,4);
--#
INSERT INTO "seasons" VALUES(7,1,5);
--#
INSERT INTO "seasons" VALUES(8,1,6);
--#
INSERT INTO "seasons" VALUES(9,1,7);
--#
CREATE TABLE art(art_id INTEGER PRIMARY KEY, media_id INTEGER, media_type TEXT, type TEXT, url TEXT);
--#
INSERT INTO "art" VALUES(1,1,'actor','thumb','http://thetvdb.com/banners/actors/73597.jpg');
--#
INSERT INTO "art" VALUES(2,2,'actor','thumb','http://thetvdb.com/banners/actors/73596.jpg');
--#
INSERT INTO "art" VALUES(3,3,'actor','thumb','http://thetvdb.com/banners/actors/73595.jpg');
--#
INSERT INTO "art" VALUES(4,4,'actor','thumb','http://thetvdb.com/banners/actors/73599.jpg');
--#
INSERT INTO "art" VALUES(5,5,'actor','thumb','http://thetvdb.com/banners/actors/73598.jpg');
--#
INSERT INTO "art" VALUES(6,6,'actor','thumb','http://thetvdb.com/banners/actors/283158.jpg');
--#
INSERT INTO "art" VALUES(7,7,'actor','thumb','http://thetvdb.com/banners/actors/283157.jpg');
--#
INSERT INTO "art" VALUES(8,8,'actor','thumb','http://thetvdb.com/banners/actors/91271.jpg');
--#
INSERT INTO "art" VALUES(9,9,'actor','thumb','http://thetvdb.com/banners/actors/294178.jpg');
--#
INSERT INTO "art" VALUES(10,10,'actor','thumb','http://thetvdb.com/banners/actors/283159.jpg');
--#
INSERT INTO "art" VALUES(11,1,'tvshow','banner','http://thetvdb.com/banners/graphical/80379-g13.jpg');
--#
INSERT INTO "art" VALUES(12,1,'tvshow','fanart','http://thetvdb.com/banners/fanart/original/80379-2.jpg');
--#
INSERT INTO "art" VALUES(13,1,'tvshow','poster','http://thetvdb.com/banners/posters/80379-22.jpg');
--#
INSERT INTO "art" VALUES(14,1,'season','poster','http://thetvdb.com/banners/posters/80379-22.jpg');
--#
INSERT INTO "art" VALUES(15,2,'season','banner','http://thetvdb.com/banners/seasonswide/80379-0.jpg');
--#
INSERT INTO "art" VALUES(16,2,'season','poster','http://thetvdb.com/banners/seasons/80379-0-4.jpg');
--#
INSERT INTO "art" VALUES(17,3,'season','banner','http://thetvdb.com/banners/seasonswide/80379-1-2.jpg');
--#
INSERT INTO "art" VALUES(18,3,'season','poster','http://thetvdb.com/banners/seasons/80379-1-12.jpg');
--#
INSERT INTO "art" VALUES(19,4,'season','banner','http://thetvdb.com/banners/seasonswide/80379-2-2.jpg');
--#
INSERT INTO "art" VALUES(20,4,'season','poster','http://thetvdb.com/banners/seasons/80379-2-11.jpg');
--#
INSERT INTO "art" VALUES(21,5,'season','banner','http://thetvdb.com/banners/seasonswide/80379-3-2.jpg');
--#
INSERT INTO "art" VALUES(22,5,'season','poster','http://thetvdb.com/banners/seasons/80379-3-9.jpg');
--#
INSERT INTO "art" VALUES(23,6,'season','banner','http://thetvdb.com/banners/seasonswide/80379-4-2.jpg');
--#
INSERT INTO "art" VALUES(24,6,'season','poster','http://thetvdb.com/banners/seasons/80379-4-8.jpg');
--#
INSERT INTO "art" VALUES(25,7,'season','banner','http://thetvdb.com/banners/seasonswide/80379-5.jpg');
--#
INSERT INTO "art" VALUES(26,7,'season','poster','http://thetvdb.com/banners/seasons/80379-5-9.jpg');
--#
INSERT INTO "art" VALUES(27,8,'season','poster','http://thetvdb.com/banners/seasons/80379-6-8.jpg');
--#
INSERT INTO "art" VALUES(28,9,'season','poster','http://thetvdb.com/banners/seasons/80379-7-3.jpg');
--#
INSERT INTO "art" VALUES(29,1,'episode','thumb','http://thetvdb.com/banners/episodes/80379/332484.jpg');
--#
CREATE INDEX ix_bookmark ON bookmark (idFile, type);
--#
CREATE INDEX ix_path ON path ( strPath );
--#
CREATE INDEX ix_files ON files ( idPath, strFilename );
--#
CREATE UNIQUE INDEX ix_episode_file_1 on episode (idEpisode, idFile);
--#
CREATE UNIQUE INDEX id_episode_file_2 on episode (idFile, idEpisode);
--#
CREATE INDEX ix_episode_season_episode on episode (c12, c13);
--#
CREATE INDEX ix_episode_bookmark on episode (c17);
--#
CREATE INDEX ix_episode_show1 on episode(idEpisode,idShow);
--#
CREATE INDEX ix_episode_show2 on episode(idShow,idEpisode);
--#
CREATE UNIQUE INDEX ix_tvshowlinkpath_1 ON tvshowlinkpath ( idShow, idPath );
--#
CREATE UNIQUE INDEX ix_tvshowlinkpath_2 ON tvshowlinkpath ( idPath, idShow );
--#
CREATE INDEX ixEpisodeBasePath ON episode ( c19 );
--#
CREATE INDEX ixTVShowBasePath on tvshow ( c17 );
--#
CREATE INDEX ix_seasons ON seasons (idShow, season);
--#
CREATE INDEX ix_art ON art(media_id, media_type, type);
--#
CREATE VIEW episodeview
  AS
    SELECT episode.*,
           files.strfilename           AS strFileName,
           path.strpath                AS strPath,
           files.playcount             AS playCount,
           files.lastplayed            AS lastPlayed,
           files.dateadded             AS dateAdded,
           tvshow.c00                  AS strTitle,
           tvshow.c14                  AS strStudio,
           tvshow.c05                  AS premiered,
           tvshow.c13                  AS mpaa,
           tvshow.c16                  AS strShowPath,
           bookmark.timeinseconds      AS resumeTimeInSeconds,
           bookmark.totaltimeinseconds AS totalTimeInSeconds,
           seasons.idseason            AS idSeason
    FROM   episode
           JOIN files
             ON files.idfile = episode.idfile
           JOIN tvshow
             ON tvshow.idshow = episode.idshow
           LEFT JOIN seasons
                  ON seasons.idshow = episode.idshow
                     AND seasons.season = episode.c12
           JOIN path
             ON files.idpath = path.idpath
           LEFT JOIN bookmark
                  ON bookmark.idfile = episode.idfile
                     AND bookmark.type = 1;
--#
CREATE VIEW tvshowview
  AS
    SELECT tvshow.*,
           path.strpath                              AS strPath,
           path.dateadded                            AS dateAdded,
           Max(files.lastplayed)                     AS lastPlayed,
           NULLIF(Count(episode.c12), 0)             AS totalCount,
           Count(files.playcount)                    AS watchedcount,
           NULLIF(Count(DISTINCT( episode.c12 )), 0) AS totalSeasons
    FROM   tvshow
           LEFT JOIN tvshowlinkpath
                  ON tvshowlinkpath.idshow = tvshow.idshow
           LEFT JOIN path
                  ON path.idpath = tvshowlinkpath.idpath
           LEFT JOIN episode
                  ON episode.idshow = tvshow.idshow
           LEFT JOIN files
                  ON files.idfile = episode.idfile
    GROUP  BY tvshow.idshow;
--#
SELECT
    episodeview.c12,
    path.strPath,
    tvshowview.c00,
    tvshowview.c01,
    tvshowview.c05,
    tvshowview.c08,
    tvshowview.c14,
    tvshowview.c13,
    seasons.idSeason,
    count(1),
    count(files.playCount)
  FROM episodeview
      JOIN tvshowview ON tvshowview.idShow = episodeview.idShow
      JOIN seasons ON (seasons.idShow = tvshowview.idShow
                       AND seasons.season = episodeview.c12)
      JOIN files ON files.idFile = episodeview.idFile
      JOIN tvshowlinkpath ON tvshowlinkpath.idShow = tvshowview.idShow
      JOIN path ON path.idPath = tvshowlinkpath.idPath
  WHERE tvshowview.idShow = 1
  GROUP BY episodeview.c12;
--#
CREATE TABLE x(i INTEGER PRIMARY KEY, y TEXT);
--#
INSERT INTO x VALUES(10, '10');
--#
SELECT * FROM x WHERE x.y>='1' AND x.y<'2' AND x.i=x.y;
--#
CREATE TABLE t2(y TEXT);
--#
SELECT * FROM t1 CROSS JOIN t2 WHERE (x=y COLLATE nocase) AND y='ABC';
--#
CREATE TABLE t3(i INTEGER PRIMARY KEY, t TEXT);
--#
INSERT INTO t3 VALUES(10, '10');
--#
SELECT * FROM t3 WHERE i=t AND t = '10 ';
--#
CREATE TABLE u1(x TEXT, y INTEGER, z TEXT);
--#
CREATE INDEX i1 ON u1(x);
--#
INSERT INTO u1 VALUES('00013', 13, '013');
--#
SELECT * FROM u1 WHERE x=y AND y=z AND z='013';
--#
CREATE TABLE b1(x, y);
--#
INSERT INTO b1 VALUES('abc', 'ABC');
--#
CREATE INDEX b1x ON b1(x);
--#
SELECT * FROM b1 WHERE (x=y COLLATE nocase) AND y='ABC';
--#
CREATE TABLE c1(x, y COLLATE nocase, z);
--#
INSERT INTO c1 VALUES('ABC', 'ABC', 'abc');
--#
SELECT * FROM c1 WHERE x=y AND y=z AND z='abc';
--#
CREATE INDEX c1x ON c1(x);
--#
EXPLAIN QUERY PLAN
  SELECT * FROM c1 WHERE x=y AND y=z AND z='abc';
--#
SELECT * FROM c1 WHERE x=y AND z=y AND z='abc';
--#
EXPLAIN QUERY PLAN
  SELECT * FROM c1 WHERE x=y AND z=y AND z='abc';
--#
CREATE TABLE t0(a0 INT, b1 INT);
--#
CREATE INDEX t0b1 ON t0(b1);
--#
CREATE TABLE t1(w,x,y,z3 INT);
--#
INSERT INTO t0(a0, b1) VALUES (0,1);
--#
INSERT INTO t1(w,x,y,z3) VALUES (7,8,9,1);
--#
SELECT ALL * FROM t0,t1 WHERE b1=z3 AND a0=z3;
--#
SELECT ALL * FROM t0,t1 WHERE likely(b1=z3) AND a0=z3;
--#
CREATE TABLE t0(c0 INT, c1 INT UNIQUE);
--#
INSERT INTO t0(c0, c1) VALUES (0, 1);
--#
INSERT INTO t1(c0) VALUES (1);
--#
SELECT ALL * FROM t1 NATURAL JOIN t0 WHERE (t1.c0=t0.c1);
--#
SELECT ALL * FROM t1 NATURAL JOIN t0 WHERE (likely(t1.c0=t0.c1));
--#
SELECT ALL * FROM t1,t0 WHERE (likely(t1.c0=t0.c1) AND t1.c0=t0.c0);
--#
CREATE TABLE t1(a INT PRIMARY KEY);
--#
CREATE TABLE t2(x INTEGER PRIMARY KEY,y INT);
--#
INSERT INTO t2(y) VALUES(2),(3);
--#
SELECT * FROM t1 CROSS JOIN t2 WHERE t2.y=t1.a AND t1.a=t2.x
--#
SELECT * FROM t1 CROSS JOIN t2 WHERE likely(t2.y=t1.a) AND unlikely(t1.a=t2.x)
--#
INSERT INTO t1 VALUES(0),(3);
--#
CREATE TABLE t2(b INT UNIQUE, c INT);
--#
INSERT INTO t2 VALUES(1,4)	,(0,5);
--#
SELECT * FROM t1 WHERE EXISTS (SELECT 1 FROM t2 WHERE c=a AND b IS a);
--#
SELECT * FROM t1 WHERE EXISTS (SELECT 1 FROM t2 WHERE a=c AND a IS b);
--#
SELECT * FROM t1 WHERE EXISTS (SELECT 1 FROM t2 WHERE a=c AND b IS a);
--#
SELECT * FROM t1 WHERE EXISTS (SELECT 1 FROM t2 WHERE c=a AND a IS b);
--#
INSERT INTO t3(a,b) VALUES(1,2),(5,5),(7,11);
--#
SELECT * FROM t3 WHERE a=b AND a='5';
--#
SELECT * FROM t3 WHERE a=b AND a='4';
--#
SELECT * FROM t3 WHERE a=b AND a='7';
--#
SELECT * FROM t3 WHERE a=b AND a='5x';
--#
CREATE TABLE t17a(ii INT);
--#
CREATE TABLE t17b(tt TEXT PRIMARY KEY, ss);
--#
CREATE TRIGGER t17a_ai AFTER INSERT ON t17a BEGIN
    INSERT INTO t17b(tt) VALUES(new.ii);
  END;
--#
CREATE TRIGGER t17b_ai AFTER INSERT ON t17b BEGIN
    UPDATE t17b SET ss = 4;
  END;
--#
INSERT INTO t17a(ii) VALUES('1');
--#
CREATE TABLE t18(a PRIMARY KEY,b,c);
--#
INSERT INTO t18(a,b,c) VALUES(1,2,3);
--#
CREATE TRIGGER t18r1 BEFORE UPDATE ON t18 BEGIN
    UPDATE t18 SET b=1000 WHERE a=old.a;
  END;
--#
UPDATE t18 SET c=b WHERE a=1;
--#
SELECT * FROM t18;
--#
DELETE FROM t18;
--#
UPDATE t18 SET c=b, b=b+1 WHERE a=1;
--#
CREATE TABLE t19(a INT PRIMARY KEY, b, c)WITHOUT ROWID;
--#
INSERT INTO t19(a,b,c) VALUES(1,2,3);
--#
CREATE TRIGGER t19r3 BEFORE UPDATE ON t19 BEGIN SELECT new.b; END;
--#
UPDATE t19 SET c=b WHERE a=1;
--#
DELETE FROM t19;
--#
UPDATE t19 SET c=CASE WHEN b=2 THEN b ELSE b+99 END WHERE a=1;
--#
CREATE TABLE t20_1(x);
--#
CREATE TABLE aux.t20_2(y);
--#
CREATE TABLE aux.t20_3(z);
--#
CREATE TEMP TRIGGER r20_3 AFTER INSERT ON t20_2 BEGIN UPDATE t20_3 SET z=z+1; END;
--#
DROP TRIGGER r20_3;
--#
CREATE TABLE t0(a, b, c UNIQUE);
--#
CREATE UNIQUE INDEX i0 ON t0(b) WHERE a;
--#
INSERT INTO t0(a,b,c) VALUES(0,0,9),(1,1,1);
--#
REPLACE INTO t0(a,b,c) VALUES(2,0,9);
--#
CREATE TABLE t1(
    a INTEGER PRIMARY KEY,
    b DOUBLE
  );
--#
CREATE TRIGGER x AFTER UPDATE ON t1 BEGIN
   SELECT sum(b)OVER(ORDER BY (SELECT b FROM t1 AS x 
                               WHERE b IN (t1.a,127,t1.b)
                               GROUP BY b))
     FROM t1
     GROUP BY a;
  END;
--#
CREATE TEMP TRIGGER x BEFORE INSERT ON t1 BEGIN
    UPDATE t1
       SET b=randomblob(10)
     WHERE b >= 'E'
       AND a < (SELECT a FROM t1 WHERE a<22 GROUP BY b);
  END;
--#
INSERT INTO t1(b) VALUES('Y'),('X'),('Z');
--#
SELECT a, CASE WHEN typeof(b)='text' THEN quote(b) ELSE '<blob>' END, '|' FROM t1;
--#
CREATE TRIGGER r1 AFTER INSERT ON t1 BEGIN
    INSERT INTO t1 SELECT e_master LIMIT 1,#1;
  END;
--#
CREATE TRIGGER r1 AFTER INSERT ON t1 BEGIN
    SELECT raise(abort,format('attempt to insert %d where is not a power of 2',new.a))
     WHERE (new.a & (new.a-1))!=0;
  END;
--#
INSERT INTO t1 VALUES(0),(1),(2),(4),(8),(65536);
--#
INSERT INTO t1 VALUES(9876);
--#
CREATE TRIGGER tr1 INSERT ON t1 BEGIN
          INSERT INTO t1 values(1);
         END;
--#
DROP TRIGGER tr2;
--#
CREATE TEMP TABLE temp_table(a);
--#
CREATE TRIGGER temp_trig UPDATE ON temp_table BEGIN
              SELECT * from sqlite_master;
          END;
--#
SELECT count(*) FROM sqlite_master WHERE name = 'temp_trig';
--#
create table t1(a,b);
--#
insert into t1 values(1,'a');
--#
insert into t1 values(2,'b');
--#
insert into t1 values(3,'c');
--#
insert into t1 values(4,'d');
--#
create trigger r1 after delete on t1 for each row begin
      delete from t1 WHERE a=old.a+2;
    end;
--#
delete from t1 where a=1 OR a=3;
--#
drop table t1;
--#
create trigger r1 after update on t1 for each row begin
      delete from t1 WHERE a=old.a+2;
    end;
--#
update t1 set b='x-' || b where a=1 OR a=3;
--#
CREATE TEMP TRIGGER r1 BEFORE INSERT ON t1 BEGIN
        INSERT INTO t2 VALUES(NEW.a,NEW.b);
      END;
--#
INSERT INTO t1 VALUES(9,10);
--#
SELECT type, name FROM sqlite_master
--#
CREATE TRIGGER t2 BEFORE DELETE ON t2 BEGIN
      SELECT RAISE(ABORT,'deletes are not permitted');
    END;
--#
SELECT type, name FROM sqlite_master;
--#
DROP TRIGGER t2;
--#
CREATE TRIGGER 'trigger' AFTER INSERT ON t2 BEGIN SELECT 1; END;
--#
SELECT name FROM sqlite_master WHERE type='trigger';
--#
DROP TRIGGER 'trigger';
--#
CREATE TRIGGER "trigger" AFTER INSERT ON t2 BEGIN SELECT 1; END;
--#
DROP TRIGGER "trigger";
--#
CREATE TRIGGER [trigger] AFTER INSERT ON t2 BEGIN SELECT 1; END;
--#
DROP TRIGGER [trigger];
--#
CREATE TABLE t4(x UNIQUE, b);
--#
CREATE TRIGGER r34 AFTER INSERT ON t3 BEGIN
          REPLACE INTO t4 VALUES(new.a,new.b);
        END;
--#
SELECT * FROM t3 UNION ALL SELECT 99, 99 UNION ALL SELECT * FROM t4;
--#
SELECT * FROM t3; SELECT 99, 99; SELECT * FROM t4;
--#
CREATE TABLE temp.t4(a, b, c);
--#
CREATE TABLE insert_log(db, a, b, c);
--#
CREATE TEMP TRIGGER trig1 AFTER INSERT ON main.t4 BEGIN 
        INSERT INTO insert_log VALUES('main', new.a, new.b, new.c);
      END;
--#
CREATE TEMP TRIGGER trig2 AFTER INSERT ON temp.t4 BEGIN 
        INSERT INTO insert_log VALUES('temp', new.a, new.b, new.c);
      END;
--#
CREATE TEMP TRIGGER trig3 AFTER INSERT ON aux.t4 BEGIN 
        INSERT INTO insert_log VALUES('aux', new.a, new.b, new.c);
      END;
--#
INSERT INTO main.t4 VALUES(1, 2, 3);
--#
INSERT INTO temp.t4 VALUES(4, 5, 6);
--#
INSERT INTO aux.t4  VALUES(7, 8, 9);
--#
SELECT * FROM insert_log;
--#
DELETE FROM insert_log;
--#
INSERT INTO main.t4 VALUES(11, 12, 13);
--#
INSERT INTO temp.t4 VALUES(14, 15, 16);
--#
INSERT INTO aux.t4  VALUES(17, 18, 19);
--#
DROP TABLE insert_log;
--#
CREATE TABLE aux.insert_log(db, d, e, f);
--#
INSERT INTO main.t4 VALUES(21, 22, 23);
--#
INSERT INTO temp.t4 VALUES(24, 25, 26);
--#
INSERT INTO aux.t4  VALUES(27, 28, 29);
--#
CREATE TABLE tA(a INTEGER PRIMARY KEY, b, c);
--#
CREATE TRIGGER tA_trigger BEFORE UPDATE ON "tA" BEGIN SELECT 1; END;
--#
INSERT INTO tA VALUES(1, 2, 3);
--#
CREATE TRIGGER trig UPDATE ON no_such_table BEGIN
       SELECT * from sqlite_master;
     END;
--#
CREATE TEMP TRIGGER trig UPDATE ON no_such_table BEGIN
         SELECT * from sqlite_master;
       END;
--#
CREATE TRIGGER trig UPDATE ON t1 FOR EACH STATEMENT BEGIN
        SELECT * FROM sqlite_master;
     END;
--#
CREATE TRIGGER IF NOT EXISTS tr1 DELETE ON t1 BEGIN
            SELECT * FROM sqlite_master;
         END
--#
CREATE TRIGGER tr1 DELETE ON t1 BEGIN
            SELECT * FROM sqlite_master;
         END
--#
CREATE TRIGGER "tr1" DELETE ON t1 BEGIN
            SELECT * FROM sqlite_master;
         END
--#
CREATE TRIGGER [tr1] DELETE ON t1 BEGIN
            SELECT * FROM sqlite_master;
         END
--#
CREATE TRIGGER tr2 INSERT ON t1 BEGIN
            SELECT * from sqlite_master; END;
--#
DROP TRIGGER IF EXISTS tr1;
--#
DROP TRIGGER IF EXISTS biggles;
--#
DROP TRIGGER biggles;
--#
CREATE TRIGGER tr1 AFTER UPDATE ON sqlite_master BEGIN
       SELECT * FROM sqlite_master;
    END;
--#
create trigger t1t instead of update on t1 for each row begin
      delete from t1 WHERE a=old.a+2;
    end;
--#
create view v1 as select * from t1;
--#
create trigger v1t before update on v1 for each row begin
      delete from t1 WHERE a=old.a+2;
    end;
--#
drop view v1;
--#
create trigger v1t AFTER update on v1 for each row begin
      delete from t1 WHERE a=old.a+2;
    end;
--#
CREATE TRIGGER r1 AFTER INSERT ON t1 BEGIN
      SELECT * FROM;  -- Syntax error
    END;
--#
CREATE TRIGGER r1 AFTER INSERT ON t1 BEGIN
      SELECT * FROM t1;
      SELECT * FROM;  -- Syntax error
    END;
--#
CREATE TRIGGER r1 AFTER INSERT ON t1 BEGIN
        INSERT INTO t2 VALUES(NEW.a,NEW.b);
      END;
--#
CREATE TEMP TRIGGER r1 AFTER INSERT ON t1 BEGIN
        INSERT INTO t2 VALUES(NEW.a,NEW.b), (NEW.b*100, NEW.a*100);
      END;
--#
CREATE TEMP TRIGGER r1 AFTER INSERT ON t1 BEGIN
        INSERT INTO t2 VALUES(NEW.a,NEW.b);
      END;
--#
SELECT raise(abort,'message');
--#
UPDATE tA SET a = 'abc'
--#
INSERT INTO tA VALUES('abc', 2, 3)
--#
CREATE TRIGGER main.t16err1 AFTER INSERT ON tA BEGIN
      INSERT INTO main.t16 VALUES(1,2,3);
    END;
--#
CREATE TRIGGER main.t16err2 AFTER INSERT ON tA BEGIN
      UPDATE main.t16 SET rowid=rowid+1;
    END;
--#
CREATE TRIGGER main.t16err3 AFTER INSERT ON tA BEGIN
      DELETE FROM main.t16;
    END;
--#
CREATE TRIGGER main.t16err4 AFTER INSERT ON tA BEGIN
      UPDATE t16 NOT INDEXED SET rowid=rowid+1;
    END;
--#
CREATE TRIGGER main.t16err5 AFTER INSERT ON tA BEGIN
      UPDATE t16 INDEXED BY t16a SET rowid=rowid+1 WHERE a=1;
    END;
--#
CREATE TRIGGER main.t16err6 AFTER INSERT ON tA BEGIN
      DELETE FROM t16 NOT INDEXED WHERE a=123;
    END;
--#
CREATE TRIGGER main.t16err7 AFTER INSERT ON tA BEGIN
      DELETE FROM t16 INDEXED BY t16a WHERE a=123;
    END;
--#
CREATE TABLE t16(a,b,c);
--#
CREATE INDEX t16a ON t16(a);
--#
CREATE INDEX t16b ON t16(b);
--#
CREATE VIEW v2(a,b,c,d) AS SELECT * FROM t1;
--#
CREATE TRIGGER v2ins INSTEAD OF INSERT ON v2 BEGIN
    INSERT INTO t1(a,b,c,d) VALUES(new.a, new.b, new.c, new.d);
  END;
--#
INSERT INTO v2(a,d) VALUES(11,14);
--#
CREATE TABLE t1(a INT PRIMARY KEY, b, c REAL, d, e);
--#
CREATE TABLE t2(a INT, b, c REAL, d, e, PRIMARY KEY(a,b)) WITHOUT ROWID;
--#
CREATE UNIQUE INDEX t2c ON t2(c);
--#
CREATE UNIQUE INDEX t2e ON t2(e);
--#
CREATE TRIGGER r1 BEFORE INSERT ON t1 BEGIN
    INSERT INTO t2(a,b,c,d,e) VALUES(91,NULL,93,94,?1)
      ON CONFLICT(b,a) DO NOTHING
      ON CONFLICT DO UPDATE SET b=?1;
  END;
--#
INSERT INTO tbl VALUES(3, 4);
--#
CREATE TABLE rlog (idx, old_a, old_b, db_sum_a, db_sum_b, new_a, new_b);
--#
CREATE TABLE clog (idx, old_a, old_b, db_sum_a, db_sum_b, new_a, new_b);
--#
CREATE TRIGGER before_update_row BEFORE UPDATE ON tbl FOR EACH ROW 
        BEGIN
        INSERT INTO rlog VALUES ( (SELECT coalesce(max(idx),0) + 1 FROM rlog), 
  	  old.a, old.b, 
  	  (SELECT coalesce(sum(a),0) FROM tbl),
          (SELECT coalesce(sum(b),0) FROM tbl), 
  	  new.a, new.b);
      END;
--#
CREATE TRIGGER after_update_row AFTER UPDATE ON tbl FOR EACH ROW 
        BEGIN
        INSERT INTO rlog VALUES ( (SELECT coalesce(max(idx),0) + 1 FROM rlog), 
  	  old.a, old.b, 
  	  (SELECT coalesce(sum(a),0) FROM tbl),
          (SELECT coalesce(sum(b),0) FROM tbl), 
  	  new.a, new.b);
      END;
--#
CREATE TRIGGER conditional_update_row AFTER UPDATE ON tbl FOR EACH ROW
        WHEN old.a = 1
        BEGIN
        INSERT INTO clog VALUES ( (SELECT coalesce(max(idx),0) + 1 FROM clog), 
  	  old.a, old.b, 
  	  (SELECT coalesce(sum(a),0) FROM tbl),
          (SELECT coalesce(sum(b),0) FROM tbl), 
  	  new.a, new.b);
      END;
--#
UPDATE tbl SET a = a * 10, b = b * 10;
--#
SELECT * FROM rlog ORDER BY idx;
--#
SELECT * FROM clog ORDER BY idx;
--#
DELETE FROM rlog;
--#
INSERT INTO tbl VALUES (100, 100);
--#
INSERT INTO tbl VALUES (300, 200);
--#
CREATE TRIGGER delete_before_row BEFORE DELETE ON tbl FOR EACH ROW
        BEGIN
        INSERT INTO rlog VALUES ( (SELECT coalesce(max(idx),0) + 1 FROM rlog), 
  	  old.a, old.b, 
  	  (SELECT coalesce(sum(a),0) FROM tbl),
          (SELECT coalesce(sum(b),0) FROM tbl), 
  	  0, 0);
      END;
--#
CREATE TRIGGER delete_after_row AFTER DELETE ON tbl FOR EACH ROW
        BEGIN
        INSERT INTO rlog VALUES ( (SELECT coalesce(max(idx),0) + 1 FROM rlog), 
  	  old.a, old.b, 
  	  (SELECT coalesce(sum(a),0) FROM tbl),
          (SELECT coalesce(sum(b),0) FROM tbl), 
  	  0, 0);
      END;
--#
SELECT * FROM rlog;
--#
CREATE TRIGGER insert_before_row BEFORE INSERT ON tbl FOR EACH ROW
        BEGIN
        INSERT INTO rlog VALUES ( (SELECT coalesce(max(idx),0) + 1 FROM rlog), 
  	  0, 0,
  	  (SELECT coalesce(sum(a),0) FROM tbl),
          (SELECT coalesce(sum(b),0) FROM tbl), 
  	  new.a, new.b);
      END;
--#
CREATE TRIGGER insert_after_row AFTER INSERT ON tbl FOR EACH ROW
        BEGIN
        INSERT INTO rlog VALUES ( (SELECT coalesce(max(idx),0) + 1 FROM rlog), 
  	  0, 0,
  	  (SELECT coalesce(sum(a),0) FROM tbl),
          (SELECT coalesce(sum(b),0) FROM tbl), 
  	  new.a, new.b);
      END;
--#
CREATE TABLE other_tbl(a, b);
--#
INSERT INTO other_tbl VALUES(1, 2);
--#
INSERT INTO other_tbl VALUES(3, 4);
--#
-- INSERT INTO tbl SELECT * FROM other_tbl;
        INSERT INTO tbl VALUES(5, 6);
--#
DROP TABLE other_tbl;
--#
CREATE TABLE tbl (a, b, c, d);
--#
CREATE TABLE log (a);
--#
INSERT INTO log VALUES (0);
--#
INSERT INTO tbl VALUES (0, 0, 0, 0);
--#
INSERT INTO tbl VALUES (1, 0, 0, 0);
--#
CREATE TRIGGER tbl_after_update_cd BEFORE UPDATE OF c, d ON tbl
    BEGIN
      UPDATE log SET a = a + 1;
    END;
--#
UPDATE tbl SET b = 1, c = 10; -- 2
--#
UPDATE tbl SET b = 10; -- 0
--#
UPDATE tbl SET d = 4 WHERE a = 0; --1
--#
UPDATE tbl SET a = 4, b = 10; --0
--#
INSERT INTO tbl VALUES(0, 0, 0, 0);     -- 1 (ifcapable subquery)
--#
UPDATE log SET a = 0;
--#
INSERT INTO tbl VALUES(0, 0, 0, 0);     -- 0
--#
INSERT INTO tbl VALUES(200, 0, 0, 0);     -- 1
--#
CREATE TABLE tblA(a, b);
--#
CREATE TABLE tblB(a, b);
--#
CREATE TABLE tblC(a, b);
--#
CREATE TRIGGER tr1 BEFORE INSERT ON tblA BEGIN
    INSERT INTO tblB values(new.a, new.b);
  END;
--#
CREATE TRIGGER tr2 BEFORE INSERT ON tblB BEGIN
    INSERT INTO tblC values(new.a, new.b);
  END;
--#
INSERT INTO tblA values(1, 2);
--#
SELECT * FROM tblA;
--#
SELECT * FROM tblB;
--#
SELECT * FROM tblC;
--#
DROP TABLE tblA;
--#
DROP TABLE tblB;
--#
DROP TABLE tblC;
--#
CREATE TRIGGER tbl_trig BEFORE INSERT ON tbl 
    BEGIN
      INSERT INTO tbl VALUES (new.a, new.b, new.c);
    END;
--#
INSERT INTO tbl VALUES (1, 2, 3);
--#
select * from tbl;
--#
CREATE TRIGGER tbl_trig BEFORE INSERT ON tbl 
    BEGIN
      INSERT INTO tbl VALUES (1, 2, 3);
      INSERT INTO tbl VALUES (2, 2, 3);
      UPDATE tbl set b = 10 WHERE a = 1;
      DELETE FROM tbl WHERE a = 1;
      DELETE FROM tbl;
    END;
--#
INSERT INTO tbl VALUES(100, 200, 300);
--#
CREATE TABLE tbl (a primary key, b, c);
--#
CREATE TRIGGER ai_tbl AFTER INSERT ON tbl BEGIN
      INSERT OR IGNORE INTO tbl values (new.a, 0, 0);
    END;
--#
INSERT INTO tbl values (1, 2, 3);
--#
SELECT * from tbl;
--#
INSERT OR REPLACE INTO tbl values (2, 2, 3);
--#
DELETE FROM tbl
--#
INSERT INTO tbl values (4, 2, 3);
--#
INSERT INTO tbl values (6, 3, 4);
--#
CREATE TRIGGER au_tbl AFTER UPDATE ON tbl BEGIN
      UPDATE OR IGNORE tbl SET a = new.a, c = 10;
    END;
--#
UPDATE tbl SET a = 1 WHERE a = 4;
--#
UPDATE OR REPLACE tbl SET a = 1 WHERE a = 4;
--#
INSERT INTO tbl VALUES (2, 3, 4);
--#
SELECT * FROM tbl;
--#
CREATE TABLE cd(c, d);
--#
INSERT INTO ab VALUES (1, 2);
--#
INSERT INTO ab VALUES (0, 0);
--#
INSERT INTO cd VALUES (3, 4);
--#
CREATE TABLE tlog(ii INTEGER PRIMARY KEY, 
      olda, oldb, oldc, oldd, newa, newb, newc, newd);
--#
CREATE VIEW abcd AS SELECT a, b, c, d FROM ab, cd;
--#
CREATE TRIGGER before_update INSTEAD OF UPDATE ON abcd BEGIN
    INSERT INTO tlog VALUES(NULL, 
	old.a, old.b, old.c, old.d, new.a, new.b, new.c, new.d);
  END;
--#
CREATE TRIGGER after_update INSTEAD OF UPDATE ON abcd BEGIN
    INSERT INTO tlog VALUES(NULL, 
	old.a, old.b, old.c, old.d, new.a, new.b, new.c, new.d);
  END;
--#
CREATE TRIGGER before_delete INSTEAD OF DELETE ON abcd BEGIN
    INSERT INTO tlog VALUES(NULL, 
	old.a, old.b, old.c, old.d, 0, 0, 0, 0);
  END;
--#
CREATE TRIGGER after_delete INSTEAD OF DELETE ON abcd BEGIN
    INSERT INTO tlog VALUES(NULL, 
	old.a, old.b, old.c, old.d, 0, 0, 0, 0);
  END;
--#
CREATE TRIGGER before_insert INSTEAD OF INSERT ON abcd BEGIN
    INSERT INTO tlog VALUES(NULL, 
	0, 0, 0, 0, new.a, new.b, new.c, new.d);
  END;
--#
CREATE TRIGGER after_insert INSTEAD OF INSERT ON abcd BEGIN
    INSERT INTO tlog VALUES(NULL, 
	0, 0, 0, 0, new.a, new.b, new.c, new.d);
   END;
--#
UPDATE abcd SET a = 100, b = 5*5 WHERE a = 1;
--#
DELETE FROM abcd WHERE a = 1;
--#
INSERT INTO abcd VALUES(10, 20, 30, 40);
--#
SELECT * FROM tlog;
--#
DELETE FROM tlog;
--#
CREATE VIEW v1 AS
      SELECT a+b AS x, b+c AS y, a+c AS z FROM t1;
--#
CREATE TABLE v1log(a,b,c,d,e,f);
--#
CREATE TRIGGER r1 INSTEAD OF DELETE ON v1 BEGIN
      INSERT INTO v1log VALUES(OLD.x,NULL,OLD.y,NULL,OLD.z,NULL);
    END;
--#
SELECT * FROM v1log;
--#
DELETE FROM v1 WHERE x=3;
--#
DELETE FROM v1log;
--#
DELETE FROM v1 WHERE y=11;
--#
CREATE TRIGGER r2 INSTEAD OF INSERT ON v1 BEGIN
      INSERT INTO v1log VALUES(NULL,NEW.x,NULL,NEW.y,NULL,NEW.z);
    END;
--#
INSERT INTO v1 VALUES(1,2,3);
--#
CREATE TRIGGER r3 INSTEAD OF UPDATE ON v1 BEGIN
      INSERT INTO v1log VALUES(OLD.x,NEW.x,OLD.y,NEW.y,OLD.z,NEW.z);
    END;
--#
UPDATE v1 SET x=x+100, y=y+200, z=z+300;
--#
CREATE TABLE t3(a TEXT, b TEXT);
--#
CREATE VIEW v3 AS SELECT t3.a FROM t3;
--#
CREATE TRIGGER trig1 INSTEAD OF DELETE ON v3 BEGIN
      SELECT 1;
    END;
--#
DELETE FROM v3 WHERE a = 1;
--#
DROP INDEX tbl_idx;
--#
DROP TABLE rlog;
--#
DROP TABLE clog;
--#
INSERT OR ABORT INTO tbl values (2, 2, 3);
--#
INSERT OR FAIL INTO tbl values (2, 2, 3);
--#
INSERT OR ROLLBACK INTO tbl values (3, 2, 3);
--#
UPDATE OR ABORT tbl SET a = 4 WHERE a = 1;
--#
UPDATE OR FAIL tbl SET a = 4 WHERE a = 1;
--#
UPDATE OR ROLLBACK tbl SET a = 4 WHERE a = 1;
--#
CREATE TRIGGER before_tbl_insert BEFORE INSERT ON tbl BEGIN SELECT CASE 
        WHEN (new.a = 4) THEN RAISE(IGNORE) END;
    END;
--#
CREATE TRIGGER after_tbl_insert AFTER INSERT ON tbl BEGIN SELECT CASE 
        WHEN (new.a = 1) THEN RAISE(ABORT,    'Trigger abort') 
        WHEN (new.a = 2) THEN RAISE(FAIL,     'Trigger fail') 
        WHEN (new.a = 3) THEN RAISE(ROLLBACK, 'Trigger rollback') END;
    END;
--#
CREATE TABLE tbl (a, b, c);
--#
INSERT INTO tbl VALUES(1, 2, 3);
--#
INSERT INTO tbl VALUES(4, 5, 6);
--#
CREATE TRIGGER before_tbl_update BEFORE UPDATE ON tbl BEGIN
        SELECT CASE WHEN (old.a = 1) THEN RAISE(IGNORE) END;
    END;
--#
CREATE TRIGGER before_tbl_delete BEFORE DELETE ON tbl BEGIN
        SELECT CASE WHEN (old.a = 1) THEN RAISE(IGNORE) END;
    END;
--#
UPDATE tbl SET c = 10;
--#
CREATE TABLE tbl2(a, b, c)
--#
CREATE TRIGGER after_tbl2_insert AFTER INSERT ON tbl2 BEGIN
        UPDATE tbl SET c = 10;
        INSERT INTO tbl2 VALUES (new.a, new.b, new.c);
    END;
--#
INSERT INTO tbl2 VALUES (1, 2, 3);
--#
CREATE VIEW tbl_view AS SELECT * FROM tbl
--#
CREATE TRIGGER tbl_view_insert INSTEAD OF INSERT ON tbl_view BEGIN
        SELECT CASE WHEN (new.a = 1) THEN RAISE(ROLLBACK, 'View rollback')
                    WHEN (new.a = 2) THEN RAISE(IGNORE) 
                    WHEN (new.a = 3) THEN RAISE(ABORT, 'View abort') END;
    END;
--#
CREATE TABLE tbl(a, b ,c)
--#
INSERT INTO tbl VALUES (5, 5, 6);
--#
INSERT INTO tbl VALUES (1, 5, 6);
--#
INSERT INTO tbl VALUES (2, 5, 6);
--#
INSERT INTO tbl VALUES (3, 5, 6);
--#
INSERT INTO tbl VALUES (3, 9, 10);
--#
INSERT INTO tbl VALUES (4, 5, 6);
--#
INSERT INTO tbl_view VALUES(1, 2, 3);
--#
INSERT INTO tbl_view VALUES(2, 2, 3);
--#
INSERT INTO tbl_view VALUES(3, 2, 3);
--#
DROP VIEW tbl_view;
--#
create table test1(id integer primary key,a);
--#
create table test2(id integer,b);
--#
create view test as
      select test1.id as id,a as a,b as b
      from test1 join test2 on test2.id =  test1.id;
--#
create trigger I_test instead of insert on test
      begin
        insert into test1 (id,a) values (NEW.id,NEW.a);
        insert into test2 (id,b) values (NEW.id,NEW.b);
      end;
--#
insert into test values(1,2,3);
--#
select * from test1;
--#
select * from test2;
--#
insert into test values(4,5,6);
--#
create trigger U_test instead of update on test
      begin
        update test1 set a=NEW.a where id=NEW.id;
        update test2 set b=NEW.b where id=NEW.id;
      end;
--#
update test set a=22 where id=1;
--#
update test set b=66 where id=4;
--#
create table test2(id,b);
--#
insert into test values(7,8,9);
--#
update test set b=99 where id=7;
--#
create table tbl(a integer primary key, b integer);
--#
create view vw as select * from tbl;
--#
create trigger t_del_tbl instead of delete on vw for each row begin
	  delete from tbl where a = old.a;
	end;
--#
create trigger t_upd_tbl instead of update on vw for each row begin
	  update tbl set a=new.a, b=new.b where a = old.a;
	end;
--#
create trigger t_ins_tbl instead of insert on vw for each row begin
	  insert into tbl values (new.a,new.b);
	end;
--#
insert into tbl values(101,1001);
--#
insert into tbl values(102,1002);
--#
insert into tbl select a+2, b+2 from tbl;
--#
insert into tbl select a+4, b+4 from tbl;
--#
insert into tbl select a+8, b+8 from tbl;
--#
insert into tbl select a+16, b+16 from tbl;
--#
insert into tbl select a+32, b+32 from tbl;
--#
insert into tbl select a+64, b+64 from tbl;
--#
select count(*) from vw;
--#
select a, b from vw where a<103 or a>226 order by a
--#
select * from vw
--#
select count(*) from vw
--#
select a, b from vw where a<=102 or a>=227 order by a
--#
drop table test2;
--#
update test set a=222 where id=1;
--#
drop table tbl; drop view vw
--#
delete from vw where a>101 and a<2000
--#
insert into vw values(102,1002);
--#
insert into vw select a+2, b+2 from vw;
--#
insert into vw select a+4, b+4 from vw;
--#
insert into vw select a+8, b+8 from vw;
--#
insert into vw select a+16, b+16 from vw;
--#
insert into vw select a+32, b+32 from vw;
--#
insert into vw select a+64, b+64 from vw;
--#
update vw set b=b+1000 where a>101 and a<2000
--#
CREATE TABLE Item(
       a integer PRIMARY KEY NOT NULL ,
       b double NULL ,
       c int NOT NULL DEFAULT 0
    );
--#
CREATE TABLE Undo(UndoAction TEXT);
--#
INSERT INTO Item VALUES (1,38205.60865,340);
--#
CREATE TRIGGER trigItem_UNDO_AD AFTER DELETE ON Item FOR EACH ROW
    BEGIN
      INSERT INTO Undo SELECT 'INSERT INTO Item (a,b,c) VALUES ('
       || coalesce(old.a,'NULL') || ',' || quote(old.b) || ',' || old.c || ');';
    END;
--#
DELETE FROM Item WHERE a = 1;
--#
SELECT * FROM Undo;
--#
CREATE TRIGGER r1 BEFORE INSERT ON t1 BEGIN
      INSERT INTO log VALUES(1, new.x, new.y);
    END;
--#
CREATE TRIGGER r2 BEFORE UPDATE ON t1 BEGIN
      INSERT INTO log VALUES(2, new.x, new.y);
    END;
--#
INSERT INTO t1 VALUES(1,counter());
--#
INSERT INTO t1 VALUES(2,counter(2,3)+4);
--#
UPDATE t1 SET y=counter(5);
--#
CREATE TRIGGER r1 AFTER UPDATE OF x ON t1 BEGIN
        SELECT '___update_t1.x___';
      END;
--#
CREATE TRIGGER r2 AFTER UPDATE OF y ON t1 BEGIN
        SELECT '___update_t1.y___';
      END;
--#
CREATE TRIGGER t2r1 AFTER INSERT ON t2 BEGIN SELECT 1; END;
--#
CREATE TRIGGER t2r2 BEFORE INSERT ON t2 BEGIN SELECT 1; END;
--#
CREATE TRIGGER t2r3 AFTER UPDATE ON t2 BEGIN SELECT 1; END;
--#
CREATE TRIGGER t2r4 BEFORE UPDATE ON t2 BEGIN SELECT 1; END;
--#
CREATE TRIGGER t2r5 AFTER DELETE ON t2 BEGIN SELECT 1; END;
--#
CREATE TRIGGER t2r6 BEFORE DELETE ON t2 BEGIN SELECT 1; END;
--#
CREATE TRIGGER t2r7 AFTER INSERT ON t2 BEGIN SELECT 1; END;
--#
CREATE TRIGGER t2r8 BEFORE INSERT ON t2 BEGIN SELECT 1; END;
--#
CREATE TRIGGER t2r9 AFTER UPDATE ON t2 BEGIN SELECT 1; END;
--#
CREATE TRIGGER t2r10 BEFORE UPDATE ON t2 BEGIN SELECT 1; END;
--#
CREATE TRIGGER t2r11 AFTER DELETE ON t2 BEGIN SELECT 1; END;
--#
CREATE TRIGGER t2r12 BEFORE DELETE ON t2 BEGIN SELECT 1; END;
--#
DROP TRIGGER t2r6;
--#
UPDATE sqlite_master SET sql='nonsense';
--#
CREATE TEMP TRIGGER main.r1 AFTER INSERT ON t1 BEGIN
      SELECT 'no nothing';
    END
--#
CREATE TRIGGER not_a_db.r1 AFTER INSERT ON t1 BEGIN
      SELECT 'no nothing';
    END
--#
DROP TRIGGER t2r5
--#
EXPLAIN UPDATE t1 SET x=5
--#
EXPLAIN UPDATE t1 SET y=5
--#
EXPLAIN UPDATE t1 SET rowid=5
--#
CREATE VIEW v1 AS SELECT a, b FROM t1;
--#
CREATE TRIGGER tr1 INSTEAD OF DELETE ON v1 BEGIN
    INSERT INTO log VALUES('delete');
  END;
--#
CREATE TRIGGER tr2 INSTEAD OF UPDATE ON v1 BEGIN
    INSERT INTO log VALUES('update');
  END;
--#
CREATE TRIGGER tr3 INSTEAD OF INSERT ON v1 BEGIN
    INSERT INTO log VALUES('insert');
  END;
--#
DELETE FROM v1 WHERE rowid=1;
--#
UPDATE v1 SET a=b WHERE rowid=2;
--#
INSERT INTO t1 VALUES('1', randstr(10000,10000), '2');
--#
INSERT INTO t1 VALUES('2', randstr(10000,10000), '4');
--#
INSERT INTO t1 VALUES('3', randstr(10000,10000), '6');
--#
CREATE TRIGGER trig1 BEFORE DELETE ON t1 BEGIN
        INSERT INTO t2 VALUES(old.rowid);
      END;
--#
CREATE TRIGGER trig1 BEFORE DELETE ON t1 BEGIN
        INSERT INTO t2 VALUES(old.x);
      END;
--#
CREATE TRIGGER trig1 BEFORE DELETE ON t1 WHEN old.x='1' BEGIN
        INSERT INTO t2 VALUES(old.rowid);
      END;
--#
CREATE TRIGGER trig1 BEFORE UPDATE ON t1 BEGIN
        INSERT INTO t2 VALUES(old.rowid);
      END;
--#
UPDATE t1 SET y = '';
--#
CREATE TRIGGER trig1 BEFORE UPDATE ON t1 BEGIN
        INSERT INTO t2 VALUES(old.x);
      END;
--#
CREATE TRIGGER trig1 BEFORE UPDATE ON t1 WHEN old.x>='2' BEGIN
        INSERT INTO t2 VALUES(old.x);
      END;
--#
CREATE VIEW v1 AS SELECT * FROM t3;
--#
CREATE TRIGGER trig1 INSTEAD OF UPDATE ON v1 BEGIN
        INSERT INTO t2 VALUES(old.a);
      END;
--#
UPDATE v1 SET b = 'hello';
--#
CREATE VIEW v1 AS SELECT a, b AS c FROM t3 WHERE c > 'one';
--#
UPDATE v1 SET c = 'hello';
--#
INSERT INTO t3 VALUES(3, 'four');
--#
CREATE VIEW v1 AS SELECT DISTINCT a, b FROM t3;
--#
INSERT INTO t3 VALUES(1, 'uno');
--#
CREATE VIEW v1 AS SELECT a, b FROM t3 EXCEPT SELECT 1, 'one';
--#
INSERT INTO t3 VALUES(1, 'zero');
--#
CREATE VIEW v1 AS 
          SELECT sum(a) AS a, max(b) AS b FROM t3 GROUP BY t3.a HAVING b>'two';
--#
CREATE TABLE t1(x INTEGER PRIMARY KEY, y TEXT UNIQUE);
--#
CREATE TABLE t2(a INTEGER PRIMARY KEY, b INTEGER UNIQUE, c TEXT);
--#
SELECT count(*) FROM t1 UNION ALL SELECT count(*) FROM t2;
--#
CREATE VIEW v1 AS SELECT y, x FROM t1;
--#
SELECT * FROM v1 ORDER BY 1;
--#
CREATE VIEW v2 AS SELECT x, y FROM t1 WHERE y GLOB '*e*';
--#
SELECT * FROM v2 ORDER BY 1;
--#
CREATE VIEW v3 AS
       SELECT CAST(x AS TEXT) AS c1 FROM t1 UNION SELECT y FROM t1;
--#
SELECT * FROM v3 ORDER BY c1;
--#
CREATE VIEW v4 AS
        SELECT CAST(x AS TEXT) AS c1 FROM t1
        UNION SELECT y FROM t1 WHERE x BETWEEN 3 and 5;
--#
SELECT * FROM v4 ORDER BY 1;
--#
CREATE VIEW v5 AS SELECT x, b FROM t1, t2 WHERE y=c;
--#
SELECT * FROM v5 ORDER BY x DESC;
--#
CREATE TABLE result2(a,b);
--#
CREATE TRIGGER r1d INSTEAD OF DELETE ON v1 BEGIN
       INSERT INTO result2(a,b) VALUES(old.y, old.x);
     END;
--#
DELETE FROM v1 WHERE x=5;
--#
SELECT * FROM result2;
--#
CREATE TABLE result4(a,b,c,d);
--#
CREATE TRIGGER r1u INSTEAD OF UPDATE ON v1 BEGIN
       INSERT INTO result4(a,b,c,d) VALUES(old.y, old.x, new.y, new.x);
     END;
--#
UPDATE v1 SET y=y||'-extra' WHERE x BETWEEN 3 AND 5;
--#
SELECT * FROM result4 ORDER BY a;
--#
DELETE FROM result2;
--#
CREATE TRIGGER r2d INSTEAD OF DELETE ON v2 BEGIN
       INSERT INTO result2(a,b) VALUES(old.y, old.x);
     END;
--#
DELETE FROM v2 WHERE x=5;
--#
DELETE FROM result4;
--#
CREATE TRIGGER r2u INSTEAD OF UPDATE ON v2 BEGIN
       INSERT INTO result4(a,b,c,d) VALUES(old.y, old.x, new.y, new.x);
     END;
--#
UPDATE v2 SET y=y||'-extra' WHERE x BETWEEN 3 AND 5;
--#
CREATE TABLE result1(a);
--#
CREATE TRIGGER r3d INSTEAD OF DELETE ON v3 BEGIN
       INSERT INTO result1(a) VALUES(old.c1);
     END;
--#
DELETE FROM v3 WHERE c1 BETWEEN '8' AND 'eight';
--#
SELECT * FROM result1 ORDER BY a;
--#
CREATE TRIGGER r3u INSTEAD OF UPDATE ON v3 BEGIN
       INSERT INTO result2(a,b) VALUES(old.c1, new.c1);
     END;
--#
UPDATE v3 SET c1 = c1 || '-extra' WHERE c1 BETWEEN '8' and 'eight';
--#
SELECT * FROM result2 ORDER BY a;
--#
DELETE FROM result1;
--#
CREATE TRIGGER r4d INSTEAD OF DELETE ON v4 BEGIN
       INSERT INTO result1(a) VALUES(old.c1);
     END;
--#
DELETE FROM v4 WHERE c1 BETWEEN '8' AND 'eight';
--#
CREATE TRIGGER r4u INSTEAD OF UPDATE ON v4 BEGIN
       INSERT INTO result2(a,b) VALUES(old.c1, new.c1);
     END;
--#
UPDATE v4 SET c1 = c1 || '-extra' WHERE c1 BETWEEN '8' and 'eight';
--#
CREATE TRIGGER r5d INSTEAD OF DELETE ON v5 BEGIN
       INSERT INTO result2(a,b) VALUES(old.x, old.b);
     END;
--#
DELETE FROM v5 WHERE x=5;
--#
CREATE TRIGGER r5u INSTEAD OF UPDATE ON v5 BEGIN
       INSERT INTO result4(a,b,c,d) VALUES(old.x, old.b, new.x, new.b);
     END;
--#
UPDATE v5 SET b = b+9900000 WHERE x BETWEEN 3 AND 5;
--#
UPDATE v5 SET b = main.v5.b+9900000 WHERE main.v5.x BETWEEN 3 AND 5;
--#
SELECT * FROM v5; -- warm up the cache
--#
CREATE TABLE x(x INTEGER PRIMARY KEY, y INT NOT NULL);
--#
INSERT INTO x(y) VALUES(1);
--#
CREATE TEMP VIEW vx AS SELECT x, y, 0 AS yy FROM x;
--#
CREATE TEMP TRIGGER tx INSTEAD OF UPDATE OF y ON vx
    BEGIN
      UPDATE x SET y = new.y WHERE x = new.x;
    END;
--#
SELECT * FROM vx;
--#
UPDATE vx SET y = yy;
--#
CREATE TABLE changes(x,y);
--#
CREATE TRIGGER r1t2 AFTER UPDATE ON t2 BEGIN
      INSERT INTO changes VALUES(new.a, new.b);
    END;
--#
UPDATE t2 SET a=a+10;
--#
SELECT * FROM changes;
--#
CREATE TRIGGER r2t2 AFTER DELETE ON t2 BEGIN
      INSERT INTO changes VALUES(old.a, old.c);
    END;
--#
CREATE TABLE t3(
       c0,  c1,  c2,  c3,  c4,  c5,  c6,  c7,  c8,  c9,
       c10, c11, c12, c13, c14, c15, c16, c17, c18, c19,
       c20, c21, c22, c23, c24, c25, c26, c27, c28, c29,
       c30, c31, c32, c33, c34, c35, c36, c37, c38, c39,
       c40, c41, c42, c43, c44, c45, c46, c47, c48, c49,
       c50, c51, c52, c53, c54, c55, c56, c57, c58, c59,
       c60, c61, c62, c63, c64, c65
    );
--#
CREATE TABLE t3_changes(colnum, oldval, newval);
--#
INSERT INTO t3 VALUES(
       'a0', 'a1', 'a2', 'a3', 'a4', 'a5', 'a6', 'a7', 'a8', 'a9',
       'a10','a11','a12','a13','a14','a15','a16','a17','a18','a19',
       'a20','a21','a22','a23','a24','a25','a26','a27','a28','a29',
       'a30','a31','a32','a33','a34','a35','a36','a37','a38','a39',
       'a40','a41','a42','a43','a44','a45','a46','a47','a48','a49',
       'a50','a51','a52','a53','a54','a55','a56','a57','a58','a59',
       'a60','a61','a62','a63','a64','a65'
    );
--#
SELECT * FROM t3_changes
--#
SELECT count(*) FROM t3_changes
--#
CREATE TRIGGER ty AFTER INSERT ON x BEGIN
       SELECT wen.x; -- Unrecognized name
    END;
--#
INSERT INTO x VALUES(1,2);
--#
CREATE TRIGGER tz AFTER UPDATE ON x BEGIN
       SELECT dlo.x; -- Unrecognized name
    END;
--#
UPDATE x SET y=y+1;
--#
PRAGMA recursive_triggers = ON;
--#
CREATE TABLE t12(a, b);
--#
INSERT INTO t12 VALUES(1, 2);
--#
CREATE TRIGGER tr12 AFTER UPDATE ON t12 BEGIN
    UPDATE t12 SET a=new.a+1, b=new.b+1;
  END;
--#
CREATE TABLE node(
      id int not null primary key, 
      pid int not null default 0 references node,
      key varchar not null, 
      path varchar default '',
      unique(pid, key)
      );
--#
CREATE TRIGGER node_delete_referencing AFTER DELETE ON "node"
    BEGIN
    DELETE FROM "node" WHERE pid = old."id";
  END;
--#
INSERT INTO node(id, pid, key) VALUES(9, 0, 'test');
--#
INSERT INTO node(id, pid, key) VALUES(90, 9, 'test1');
--#
INSERT INTO node(id, pid, key) VALUES(900, 90, 'test2');
--#
DELETE FROM node WHERE id=9;
--#
SELECT * FROM node;
--#
CREATE TABLE   x1  (x);
--#
CREATE TABLE   x2  (a, b);
--#
CREATE TABLE '"x2"'(a, b);
--#
INSERT INTO x2 VALUES(1, 2);
--#
INSERT INTO x2 VALUES(3, 4);
--#
INSERT INTO '"x2"' SELECT * FROM x2;
--#
CREATE TRIGGER x1ai AFTER INSERT ON x1 BEGIN
    INSERT INTO """x2""" VALUES('x', 'y');
    DELETE FROM """x2""" WHERE a=1;
    UPDATE """x2""" SET b = 11 WHERE a = 3;
  END;
--#
INSERT INTO x1 VALUES('go!');
--#
SELECT * FROM """x2""";
--#
CREATE TABLE xyz(x INTEGER PRIMARY KEY, y, z);
--#
CREATE TRIGGER xyz_tr BEFORE INSERT ON xyz BEGIN
    SELECT new.x;
  END;
--#
UPDATE t12 SET a=a+1, b=b+1;
--#
SELECT raise(ABORT, 'msg') FROM sqlite_master 
  UNION SELECT 1 
  ORDER BY raise(IGNORE);
--#
SELECT count(*) FROM sqlite_master 
  GROUP BY raise(IGNORE) 
  HAVING raise(ABORT, 'msg');
--#
INSERT INTO xyz VALUES('hello', 2, 3);
--#
CREATE TABLE log(t, a1, b1, c1, a2, b2, c2);
--#
CREATE TRIGGER trig1 BEFORE INSERT ON t1 BEGIN
      INSERT INTO log VALUES('before', NULL, NULL, NULL, new.a, new.b, new.c);
    END;
--#
CREATE TRIGGER trig2 AFTER INSERT ON t1 BEGIN
      INSERT INTO log VALUES('after', NULL, NULL, NULL, new.a, new.b, new.c);
    END;
--#
CREATE TRIGGER trig3 BEFORE UPDATE ON t1 BEGIN
      INSERT INTO log VALUES('before', old.a,old.b,old.c, new.a,new.b,new.c);
    END;
--#
CREATE TRIGGER trig4 AFTER UPDATE ON t1 BEGIN
      INSERT INTO log VALUES('after', old.a,old.b,old.c, new.a,new.b,new.c);
    END;
--#
CREATE TRIGGER trig5 BEFORE DELETE ON t1 BEGIN
      INSERT INTO log VALUES('before', old.a,old.b,old.c, NULL,NULL,NULL);
    END;
--#
CREATE TRIGGER trig6 AFTER DELETE ON t1 BEGIN
      INSERT INTO log VALUES('after', old.a,old.b,old.c, NULL,NULL,NULL);
    END;
--#
UPDATE t1 SET a = 'a';
--#
CREATE TRIGGER t4t AFTER DELETE ON t4 BEGIN
      SELECT RAISE(ABORT, 'delete is not supported');
    END;
--#
INSERT INTO t4 VALUES(1, 2)
--#
CREATE TABLE t5 (a primary key, b, c);
--#
INSERT INTO t5 values (1, 2, 3);
--#
CREATE TRIGGER au_tbl AFTER UPDATE ON t5 BEGIN
      UPDATE OR IGNORE t5 SET a = new.a, c = 10;
    END;
--#
CREATE TABLE t6(a INTEGER PRIMARY KEY, b);
--#
create trigger r1 after update on t6 for each row begin
      SELECT 1;
    end;
--#
UPDATE t6 SET a=a;
--#
CREATE TABLE cnt(n);
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b UNIQUE, c, d, e);
--#
CREATE TRIGGER t1r1 AFTER UPDATE ON t1 BEGIN UPDATE cnt SET n=n+1; END;
--#
INSERT INTO t1 VALUES(6,7,8,9,10);
--#
INSERT INTO t1 VALUES(11,12,13,14,15);
--#
CREATE TABLE t2(a PRIMARY KEY);
--#
CREATE TRIGGER t3i AFTER INSERT ON t3 BEGIN
      DELETE FROM t3 WHERE rowid = new.rowid;
    END;
--#
CREATE TRIGGER t3d AFTER DELETE ON t3 BEGIN
      INSERT INTO t3 VALUES(old.a, old.b);
    END;
--#
CREATE TABLE t4(a TEXT,b INTEGER,c REAL);
--#
CREATE TRIGGER t4bi BEFORE INSERT ON t4 BEGIN
      INSERT INTO log VALUES(new.rowid || ' ' || typeof(new.rowid) || ' ' ||
                             new.a     || ' ' || typeof(new.a)     || ' ' ||
                             new.b     || ' ' || typeof(new.b)     || ' ' ||
                             new.c     || ' ' || typeof(new.c)
      );
    END;
--#
CREATE TRIGGER t4ai AFTER INSERT ON t4 BEGIN
      INSERT INTO log VALUES(new.rowid || ' ' || typeof(new.rowid) || ' ' ||
                             new.a     || ' ' || typeof(new.a)     || ' ' ||
                             new.b     || ' ' || typeof(new.b)     || ' ' ||
                             new.c     || ' ' || typeof(new.c)
      );
    END;
--#
CREATE TRIGGER t4bd BEFORE DELETE ON t4 BEGIN
      INSERT INTO log VALUES(old.rowid || ' ' || typeof(old.rowid) || ' ' ||
                             old.a     || ' ' || typeof(old.a)     || ' ' ||
                             old.b     || ' ' || typeof(old.b)     || ' ' ||
                             old.c     || ' ' || typeof(old.c)
      );
    END;
--#
CREATE TRIGGER t4ad AFTER DELETE ON t4 BEGIN
      INSERT INTO log VALUES(old.rowid || ' ' || typeof(old.rowid) || ' ' ||
                             old.a     || ' ' || typeof(old.a)     || ' ' ||
                             old.b     || ' ' || typeof(old.b)     || ' ' ||
                             old.c     || ' ' || typeof(old.c)
      );
    END;
--#
CREATE TRIGGER t4bu BEFORE UPDATE ON t4 BEGIN
      INSERT INTO log VALUES(old.rowid || ' ' || typeof(old.rowid) || ' ' ||
                             old.a     || ' ' || typeof(old.a)     || ' ' ||
                             old.b     || ' ' || typeof(old.b)     || ' ' ||
                             old.c     || ' ' || typeof(old.c)
      );
      INSERT INTO log VALUES(new.rowid || ' ' || typeof(new.rowid) || ' ' ||
                             new.a     || ' ' || typeof(new.a)     || ' ' ||
                             new.b     || ' ' || typeof(new.b)     || ' ' ||
                             new.c     || ' ' || typeof(new.c)
      );
    END;
--#
CREATE TRIGGER t4au AFTER UPDATE ON t4 BEGIN
      INSERT INTO log VALUES(old.rowid || ' ' || typeof(old.rowid) || ' ' ||
                             old.a     || ' ' || typeof(old.a)     || ' ' ||
                             old.b     || ' ' || typeof(old.b)     || ' ' ||
                             old.c     || ' ' || typeof(old.c)
      );
      INSERT INTO log VALUES(new.rowid || ' ' || typeof(new.rowid) || ' ' ||
                             new.a     || ' ' || typeof(new.a)     || ' ' ||
                             new.b     || ' ' || typeof(new.b)     || ' ' ||
                             new.c     || ' ' || typeof(new.c)
      );
    END;
--#
CREATE TABLE t5(a INTEGER PRIMARY KEY, b);
--#
CREATE UNIQUE INDEX t5i ON t5(b);
--#
INSERT INTO t5 VALUES(1, 'a');
--#
INSERT INTO t5 VALUES(2, 'b');
--#
INSERT INTO t5 VALUES(3, 'c');
--#
CREATE TABLE t5g(a, b, c);
--#
CREATE TRIGGER t5t BEFORE DELETE ON t5 BEGIN
      INSERT INTO t5g VALUES(old.a, old.b, (SELECT count(*) FROM t5));
    END;
--#
DROP TRIGGER t5t;
--#
CREATE TRIGGER t5t AFTER DELETE ON t5 BEGIN
      INSERT INTO t5g VALUES(old.a, old.b, (SELECT count(*) FROM t5));
    END;
--#
PRAGMA recursive_triggers
--#
PRAGMA recursive_triggers = off;
--#
PRAGMA recursive_triggers;
--#
INSERT INTO t7 VALUES(1, 2);
--#
INSERT INTO t7 VALUES(3, 4);
--#
CREATE TRIGGER t7t BEFORE UPDATE ON t7 BEGIN
      DELETE FROM t7 WHERE a = 1;
    END;
--#
CREATE TRIGGER t7ta AFTER UPDATE ON t7 BEGIN
      INSERT INTO t8 VALUES('after fired ' || old.rowid || '->' || new.rowid);
    END;
--#
UPDATE t7 SET b=7 WHERE a = 5;
--#
UPDATE t7 SET b=7 WHERE a = 1;
--#
DROP TRIGGER t7t;
--#
CREATE TRIGGER t7t BEFORE UPDATE ON t7 WHEN (old.rowid!=1 OR new.rowid!=8)
    BEGIN
      UPDATE t7 set rowid = 8 WHERE rowid=1;
    END;
--#
SELECT rowid, * FROM t7;
--#
DROP TRIGGER t7ta;
--#
CREATE TRIGGER t7t BEFORE DELETE ON t7 BEGIN
      UPDATE t7 set rowid = 8 WHERE rowid=1;
    END;
--#
CREATE TRIGGER t7ta AFTER DELETE ON t7 BEGIN
      INSERT INTO t8 VALUES('after fired ' || old.rowid);
    END;
--#
DELETE FROM t7 WHERE a = 3;
--#
DELETE FROM t7 WHERE a = 1;
--#
CREATE TABLE t9(a,b);
--#
CREATE INDEX t9b ON t9(b);
--#
INSERT INTO t9 VALUES(1,0);
--#
INSERT INTO t9 VALUES(2,1);
--#
INSERT INTO t9 VALUES(3,2);
--#
INSERT INTO t9 SELECT a+3, a+2 FROM t9;
--#
INSERT INTO t9 SELECT a+6, a+5 FROM t9;
--#
SELECT a FROM t9 ORDER BY a;
--#
CREATE TRIGGER t9r1 AFTER DELETE ON t9 BEGIN
      DELETE FROM t9 WHERE b=old.a;
    END;
--#
DELETE FROM t9 WHERE b=4;
--#
CREATE TABLE t10(a, updatecnt DEFAULT 0);
--#
CREATE TRIGGER t10_bu BEFORE UPDATE OF a ON t10 BEGIN
      UPDATE t10 SET updatecnt = updatecnt+1 WHERE rowid = old.rowid;
    END;
--#
INSERT INTO t10(a) VALUES('hello');
--#
UPDATE t10 SET a = 'world';
--#
UPDATE t10 SET a = 'tcl', updatecnt = 5;
--#
CREATE TABLE t11(
      c1,   c2,  c3,  c4,  c5,  c6,  c7,  c8,  c9, c10,
      c11, c12, c13, c14, c15, c16, c17, c18, c19, c20,
      c21, c22, c23, c24, c25, c26, c27, c28, c29, c30,
      c31, c32, c33, c34, c35, c36, c37, c38, c39, c40
    );
--#
CREATE TRIGGER t11_bu BEFORE UPDATE OF c1 ON t11 BEGIN
      UPDATE t11 SET c31 = c31+1, c32=c32+1 WHERE rowid = old.rowid;
    END;
--#
INSERT INTO t11 VALUES(
      1,   2,  3,  4,  5,  6,  7,  8,  9, 10,
      11, 12, 13, 14, 15, 16, 17, 18, 19, 20,
      21, 22, 23, 24, 25, 26, 27, 28, 29, 30,
      31, 32, 33, 34, 35, 36, 37, 38, 39, 40
    );
--#
UPDATE t11 SET c4=35, c33=22, c1=5;
--#
CREATE TABLE log(a, b)
--#
DELETE FROM log
--#
CREATE TRIGGER tt1 BEFORE INSERT ON t1 BEGIN 
        INSERT INTO log VALUES(new.a, new.b);
      END;
--#
CREATE TRIGGER tt2 AFTER INSERT ON t1 BEGIN 
        INSERT INTO log VALUES(new.a, new.b);
      END;
--#
DROP TRIGGER tt1
--#
CREATE VIEW v2 AS SELECT * FROM t2;
--#
CREATE TRIGGER tv2 INSTEAD OF INSERT ON v2 BEGIN
      INSERT INTO log VALUES(new.a, new.b);
    END;
--#
INSERT INTO v2 DEFAULT VALUES;
--#
SELECT a, b, a IS NULL, b IS NULL FROM log;
--#
CREATE TRIGGER tr1 AFTER INSERT ON t1 BEGIN SELECT 1 ; END ;
--#
UPDATE OR REPLACE t5 SET a = 4 WHERE a = 1
--#
UPDATE OR ROLLBACK t1 SET a=100
--#
DROP TRIGGER t2_trig
--#
INSERT INTO t2 VALUES(10);
--#
SELECT * FROM t2 ORDER BY rowid;
--#
INSERT INTO t3 VALUES(0,0)
--#
INSERT INTO t3b VALUES(1);
--#
DROP TABLE log
--#
SELECT * FROM t3b
--#
SELECT count(*), max(x), min(x) FROM t3b
--#
CREATE TABLE t1(rowid, oid, _rowid_, x);
--#
CREATE TABLE log(a,b,c,d,e);
--#
CREATE TRIGGER r1 BEFORE INSERT ON t1 BEGIN
      INSERT INTO log VALUES('r1', new.rowid, new.oid, new._rowid_, new.x);
    END;
--#
CREATE TRIGGER r2 AFTER INSERT ON t1 BEGIN
      INSERT INTO log VALUES('r2', new.rowid, new.oid, new._rowid_, new.x);
    END;
--#
CREATE TRIGGER r3 BEFORE UPDATE ON t1 BEGIN
      INSERT INTO log VALUES('r3.old', old.rowid, old.oid, old._rowid_, old.x);
      INSERT INTO log VALUES('r3.new', new.rowid, new.oid, new._rowid_, new.x);
    END;
--#
CREATE TRIGGER r4 AFTER UPDATE ON t1 BEGIN
      INSERT INTO log VALUES('r4.old', old.rowid, old.oid, old._rowid_, old.x);
      INSERT INTO log VALUES('r4.new', new.rowid, new.oid, new._rowid_, new.x);
    END;
--#
CREATE TRIGGER r5 BEFORE DELETE ON t1 BEGIN
      INSERT INTO log VALUES('r5', old.rowid, old.oid, old._rowid_, old.x);
    END;
--#
CREATE TRIGGER r6 AFTER DELETE ON t1 BEGIN
      INSERT INTO log VALUES('r6', old.rowid, old.oid, old._rowid_, old.x);
    END;
--#
INSERT INTO t1 VALUES(100,200,300,400);
--#
UPDATE t1 SET rowid=rowid+1;
--#
CREATE TABLE t300(x);
--#
CREATE TEMP TABLE t300(x);
--#
CREATE TABLE t301(y);
--#
CREATE TRIGGER main.r300 AFTER INSERT ON t300 BEGIN
      INSERT INTO t301 VALUES(10000 + new.x);
    END;
--#
INSERT INTO main.t300 VALUES(3);
--#
INSERT INTO temp.t300 VALUES(4);
--#
SELECT * FROM t301;
--#
DELETE FROM t301;
--#
CREATE TRIGGER temp.r301 AFTER INSERT ON t300 BEGIN
      INSERT INTO t301 VALUES(20000 + new.x);
    END;
--#
CREATE TABLE db2.log(z);
--#
CREATE TRIGGER db2.trig AFTER INSERT ON db2.t2 BEGIN
      INSERT INTO log(z) VALUES(new.y);
    END;
--#
INSERT INTO t2 VALUES(234);
--#
INSERT INTO t1 VALUES(5,5);
--#
INSERT INTO sqlite_master VALUES('trigger', 'tr1', 't1', 0,
    'CREATE TRIGGER tr1 AFTER INSERT ON t1 BEGIN 
        INSERT INTO t2 VALUES(?1, ?2); 
     END'
  );
--#
INSERT INTO sqlite_master VALUES('trigger', 'tr2', 't3', 0,
    'CREATE TRIGGER tr2 AFTER INSERT ON t3 WHEN ?1 IS NULL BEGIN
        UPDATE t2 SET c=d WHERE c IS ?2;
     END'
  );
--#
INSERT INTO t2 VALUES(NULL, 'z');
--#
drop trigger tr1
