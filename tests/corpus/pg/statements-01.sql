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
-- source: partition_join.sql:563
select * from prtx1
where not exists (select 1 from prtx2
                  where prtx2.a=prtx1.a and (prtx2.b=prtx1.b+1 or prtx2.c=99))
  and a<20 and c=91;
--#
-- source: partition_join.sql:577
CREATE INDEX prt1_adv_a_idx ON prt1_adv (a);
--#
-- source: partition_join.sql:578
INSERT INTO prt1_adv SELECT i, i % 25, to_char(i, 'FM0000') FROM generate_series(100, 399) i;
--#
-- source: partition_join.sql:579
ANALYZE prt1_adv;
--#
-- source: partition_join.sql:585
CREATE INDEX prt2_adv_b_idx ON prt2_adv (b);
--#
-- source: partition_join.sql:586
INSERT INTO prt2_adv_p1 SELECT i % 25, i, to_char(i, 'FM0000') FROM generate_series(100, 149) i;
--#
-- source: partition_join.sql:587
INSERT INTO prt2_adv_p2 SELECT i % 25, i, to_char(i, 'FM0000') FROM generate_series(200, 299) i;
--#
-- source: partition_join.sql:588
INSERT INTO prt2_adv_p3 SELECT i % 25, i, to_char(i, 'FM0000') FROM generate_series(350, 499) i;
--#
-- source: partition_join.sql:589
ANALYZE prt2_adv;
--#
-- source: partition_join.sql:592
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_adv t1 INNER JOIN prt2_adv t2 ON (t1.a = t2.b) WHERE t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:594
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_adv t1 INNER JOIN prt2_adv t2 ON (t1.a = t2.b) WHERE t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:597
EXPLAIN (COSTS OFF)
SELECT t1.* FROM prt1_adv t1 WHERE EXISTS (SELECT 1 FROM prt2_adv t2 WHERE t1.a = t2.b) AND t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:599
SELECT t1.* FROM prt1_adv t1 WHERE EXISTS (SELECT 1 FROM prt2_adv t2 WHERE t1.a = t2.b) AND t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:602
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_adv t1 LEFT JOIN prt2_adv t2 ON (t1.a = t2.b) WHERE t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:604
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_adv t1 LEFT JOIN prt2_adv t2 ON (t1.a = t2.b) WHERE t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:607
EXPLAIN (COSTS OFF)
SELECT t1.* FROM prt1_adv t1 WHERE NOT EXISTS (SELECT 1 FROM prt2_adv t2 WHERE t1.a = t2.b) AND t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:609
SELECT t1.* FROM prt1_adv t1 WHERE NOT EXISTS (SELECT 1 FROM prt2_adv t2 WHERE t1.a = t2.b) AND t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:612
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT 175 phv, * FROM prt1_adv WHERE prt1_adv.b = 0) t1 FULL JOIN (SELECT 425 phv, * FROM prt2_adv WHERE prt2_adv.a = 0) t2 ON (t1.a = t2.b) WHERE t1.phv = t1.a OR t2.phv = t2.b ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:614
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT 175 phv, * FROM prt1_adv WHERE prt1_adv.b = 0) t1 FULL JOIN (SELECT 425 phv, * FROM prt2_adv WHERE prt2_adv.a = 0) t2 ON (t1.a = t2.b) WHERE t1.phv = t1.a OR t2.phv = t2.b ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:618
INSERT INTO prt2_adv SELECT i % 25, i, to_char(i, 'FM0000') FROM generate_series(500, 599) i;
--#
-- source: partition_join.sql:638
EXPLAIN (COSTS OFF)
SELECT t1.b, t1.c, t2.a, t2.c FROM prt2_adv t1 LEFT JOIN prt1_adv t2 ON (t1.b = t2.a) WHERE t1.a = 0 ORDER BY t1.b, t2.a;
--#
-- source: partition_join.sql:648
EXPLAIN (COSTS OFF)
SELECT t1.* FROM prt2_adv t1 WHERE NOT EXISTS (SELECT 1 FROM prt1_adv t2 WHERE t1.b = t2.a) AND t1.a = 0 ORDER BY t1.b;
--#
-- source: partition_join.sql:657
EXPLAIN (COSTS OFF)
SELECT t1.b, t1.c, t2.a, t2.c, t3.a, t3.c FROM prt2_adv t1 LEFT JOIN prt1_adv t2 ON (t1.b = t2.a) INNER JOIN prt1_adv t3 ON (t1.b = t3.a) WHERE t1.a = 0 ORDER BY t1.b, t2.a, t3.a;
--#
-- source: partition_join.sql:659
SELECT t1.b, t1.c, t2.a, t2.c, t3.a, t3.c FROM prt2_adv t1 LEFT JOIN prt1_adv t2 ON (t1.b = t2.a) INNER JOIN prt1_adv t3 ON (t1.b = t3.a) WHERE t1.a = 0 ORDER BY t1.b, t2.a, t3.a;
--#
-- source: partition_join.sql:661
DROP TABLE prt2_adv_extra;
--#
-- source: partition_join.sql:669
INSERT INTO prt2_adv SELECT i % 25, i, to_char(i, 'FM0000') FROM generate_series(350, 499) i;
--#
-- source: partition_join.sql:692
DROP TABLE prt2_adv_p3_1;
--#
-- source: partition_join.sql:693
DROP TABLE prt2_adv_p3_2;
--#
-- source: partition_join.sql:732
DROP TABLE prt1_adv_p3;
--#
-- source: partition_join.sql:735
DROP TABLE prt2_adv_p3;
--#
-- source: partition_join.sql:741
CREATE INDEX prt3_adv_a_idx ON prt3_adv (a);
--#
-- source: partition_join.sql:742
INSERT INTO prt3_adv SELECT i, i % 25, to_char(i, 'FM0000') FROM generate_series(200, 399) i;
--#
-- source: partition_join.sql:743
ANALYZE prt3_adv;
--#
-- source: partition_join.sql:746
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c, t3.a, t3.c FROM prt1_adv t1 LEFT JOIN prt2_adv t2 ON (t1.a = t2.b) LEFT JOIN prt3_adv t3 ON (t1.a = t3.a) WHERE t1.b = 0 ORDER BY t1.a, t2.b, t3.a;
--#
-- source: partition_join.sql:748
SELECT t1.a, t1.c, t2.b, t2.c, t3.a, t3.c FROM prt1_adv t1 LEFT JOIN prt2_adv t2 ON (t1.a = t2.b) LEFT JOIN prt3_adv t3 ON (t1.a = t3.a) WHERE t1.b = 0 ORDER BY t1.a, t2.b, t3.a;
--#
-- source: partition_join.sql:750
DROP TABLE prt1_adv;
--#
-- source: partition_join.sql:751
DROP TABLE prt2_adv;
--#
-- source: partition_join.sql:752
DROP TABLE prt3_adv;
--#
-- source: partition_join.sql:767
INSERT INTO prt2_adv SELECT i % 25, i, to_char(i, 'FM0000') FROM generate_series(100, 399) i;
--#
-- source: partition_join.sql:770
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_adv t1 INNER JOIN prt2_adv t2 ON (t1.a = t2.b) WHERE t1.a < 300 AND t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:772
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_adv t1 INNER JOIN prt2_adv t2 ON (t1.a = t2.b) WHERE t1.a < 300 AND t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:781
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_adv t1 INNER JOIN prt2_adv t2 ON (t1.a = t2.b) WHERE t1.a >= 100 AND t1.a < 300 AND t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:783
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_adv t1 INNER JOIN prt2_adv t2 ON (t1.a = t2.b) WHERE t1.a >= 100 AND t1.a < 300 AND t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:794
INSERT INTO plt1_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (1, 3, 4, 6, 8, 9);
--#
-- source: partition_join.sql:795
ANALYZE plt1_adv;
--#
-- source: partition_join.sql:801
INSERT INTO plt2_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (2, 3, 4, 6, 7, 9);
--#
-- source: partition_join.sql:802
ANALYZE plt2_adv;
--#
-- source: partition_join.sql:805
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 INNER JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:807
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 INNER JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:810
EXPLAIN (COSTS OFF)
SELECT t1.* FROM plt1_adv t1 WHERE EXISTS (SELECT 1 FROM plt2_adv t2 WHERE t1.a = t2.a AND t1.c = t2.c) AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:812
SELECT t1.* FROM plt1_adv t1 WHERE EXISTS (SELECT 1 FROM plt2_adv t2 WHERE t1.a = t2.a AND t1.c = t2.c) AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:815
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:817
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:820
EXPLAIN (COSTS OFF)
SELECT t1.* FROM plt1_adv t1 WHERE NOT EXISTS (SELECT 1 FROM plt2_adv t2 WHERE t1.a = t2.a AND t1.c = t2.c) AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:822
SELECT t1.* FROM plt1_adv t1 WHERE NOT EXISTS (SELECT 1 FROM plt2_adv t2 WHERE t1.a = t2.a AND t1.c = t2.c) AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:825
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 FULL JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE coalesce(t1.b, 0) < 10 AND coalesce(t2.b, 0) < 10 ORDER BY t1.a, t2.a;
--#
-- source: partition_join.sql:827
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 FULL JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE coalesce(t1.b, 0) < 10 AND coalesce(t2.b, 0) < 10 ORDER BY t1.a, t2.a;
--#
-- source: partition_join.sql:831
INSERT INTO plt2_adv_extra VALUES (0, 0, '0000');
--#
-- source: partition_join.sql:851
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c FROM plt2_adv t1 LEFT JOIN plt1_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:861
EXPLAIN (COSTS OFF)
SELECT t1.* FROM plt2_adv t1 WHERE NOT EXISTS (SELECT 1 FROM plt1_adv t2 WHERE t1.a = t2.a AND t1.c = t2.c) AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:869
DROP TABLE plt2_adv_extra;
--#
-- source: partition_join.sql:877
INSERT INTO plt2_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (4, 6);
--#
-- source: partition_join.sql:900
DROP TABLE plt2_adv_p2_1;
--#
-- source: partition_join.sql:901
DROP TABLE plt2_adv_p2_2;
--#
-- source: partition_join.sql:909
INSERT INTO plt1_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (1, 3);
--#
-- source: partition_join.sql:910
INSERT INTO plt1_adv VALUES (-1, -1, NULL);
--#
-- source: partition_join.sql:916
INSERT INTO plt2_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (7, 9);
--#
-- source: partition_join.sql:917
INSERT INTO plt2_adv VALUES (-1, -1, NULL);
--#
-- source: partition_join.sql:945
DROP TABLE plt1_adv_p1_null;
--#
-- source: partition_join.sql:954
DROP TABLE plt2_adv_p3_null;
--#
-- source: partition_join.sql:996
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c, t3.a, t3.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) LEFT JOIN plt1_adv t3 ON (t1.a = t3.a AND t1.c = t3.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:998
SELECT t1.a, t1.c, t2.a, t2.c, t3.a, t3.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) LEFT JOIN plt1_adv t3 ON (t1.a = t3.a AND t1.c = t3.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1000
DROP TABLE plt1_adv_extra;
--#
-- source: partition_join.sql:1007
DROP TABLE plt1_adv_p3;
--#
-- source: partition_join.sql:1010
DROP TABLE plt2_adv_p3;
--#
-- source: partition_join.sql:1023
INSERT INTO plt2_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (4, 5, 6);
--#
-- source: partition_join.sql:1041
DROP TABLE plt2_adv_p2_ext;
--#
-- source: partition_join.sql:1049
INSERT INTO plt3_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (4, 6, 7, 9);
--#
-- source: partition_join.sql:1050
ANALYZE plt3_adv;
--#
-- source: partition_join.sql:1053
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c, t3.a, t3.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) LEFT JOIN plt3_adv t3 ON (t1.a = t3.a AND t1.c = t3.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1055
SELECT t1.a, t1.c, t2.a, t2.c, t3.a, t3.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) LEFT JOIN plt3_adv t3 ON (t1.a = t3.a AND t1.c = t3.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1059
DROP TABLE plt2_adv_p1;
--#
-- source: partition_join.sql:1062
INSERT INTO plt2_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (1, 3);
--#
-- source: partition_join.sql:1070
DROP TABLE plt2_adv_p1_null;
--#
-- source: partition_join.sql:1080
DROP TABLE plt1_adv;
--#
-- source: partition_join.sql:1081
DROP TABLE plt2_adv;
--#
-- source: partition_join.sql:1082
DROP TABLE plt3_adv;
--#
-- source: partition_join.sql:1090
INSERT INTO plt1_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (1, 2, 3, 4, 5);
--#
-- source: partition_join.sql:1099
INSERT INTO plt2_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (1, 2, 3, 4, 5);
--#
-- source: partition_join.sql:1103
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 INNER JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.c IN ('0003', '0004', '0005') AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1105
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 INNER JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.c IN ('0003', '0004', '0005') AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1107
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.c IS NULL AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1109
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.c IS NULL AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1132
INSERT INTO plt1_adv SELECT i, i, to_char(i % 5, 'FM0000') FROM generate_series(0, 24) i;
--#
-- source: partition_join.sql:1138
INSERT INTO plt2_adv SELECT i, i, to_char(i % 5, 'FM0000') FROM generate_series(0, 24) i WHERE i % 5 IN (2, 3, 4);
--#
-- source: partition_join.sql:1144
INSERT INTO plt3_adv SELECT i, i, to_char(i % 5, 'FM0000') FROM generate_series(0, 24) i WHERE i % 5 IN (1, 3, 4);
--#
-- source: partition_join.sql:1151
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c, t3.a, t3.c FROM (plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.c = t2.c)) FULL JOIN plt3_adv t3 ON (t1.c = t3.c) WHERE coalesce(t1.a, 0) % 5 != 3 AND coalesce(t1.a, 0) % 5 != 4 ORDER BY t1.c, t1.a, t2.a, t3.a;
--#
-- source: partition_join.sql:1153
SELECT t1.a, t1.c, t2.a, t2.c, t3.a, t3.c FROM (plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.c = t2.c)) FULL JOIN plt3_adv t3 ON (t1.c = t3.c) WHERE coalesce(t1.a, 0) % 5 != 3 AND coalesce(t1.a, 0) % 5 != 4 ORDER BY t1.c, t1.a, t2.a, t3.a;
--#
-- source: partition_join.sql:1170
INSERT INTO alpha_neg SELECT -1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(100, 399) i WHERE i % 10 IN (1, 3, 4, 6, 8, 9);
--#
-- source: partition_join.sql:1171
INSERT INTO alpha_pos SELECT  1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(100, 399) i WHERE i % 10 IN (1, 3, 4, 6, 8, 9);
--#
-- source: partition_join.sql:1172
ANALYZE alpha;
--#
-- source: partition_join.sql:1183
INSERT INTO beta_neg SELECT -1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(100, 149) i WHERE i % 10 IN (2, 3, 4, 6, 7, 9);
--#
-- source: partition_join.sql:1184
INSERT INTO beta_neg SELECT -1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(200, 299) i WHERE i % 10 IN (2, 3, 4, 6, 7, 9);
--#
-- source: partition_join.sql:1185
INSERT INTO beta_neg SELECT -1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(350, 499) i WHERE i % 10 IN (2, 3, 4, 6, 7, 9);
--#
-- source: partition_join.sql:1186
INSERT INTO beta_pos SELECT  1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(100, 149) i WHERE i % 10 IN (2, 3, 4, 6, 7, 9);
--#
-- source: partition_join.sql:1187
INSERT INTO beta_pos SELECT  1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(200, 299) i WHERE i % 10 IN (2, 3, 4, 6, 7, 9);
--#
-- source: partition_join.sql:1188
INSERT INTO beta_pos SELECT  1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(350, 499) i WHERE i % 10 IN (2, 3, 4, 6, 7, 9);
--#
-- source: partition_join.sql:1189
ANALYZE beta;
--#
-- source: partition_join.sql:1191
EXPLAIN (COSTS OFF)
SELECT t1.*, t2.* FROM alpha t1 INNER JOIN beta t2 ON (t1.a = t2.a AND t1.b = t2.b) WHERE t1.b >= 125 AND t1.b < 225 ORDER BY t1.a, t1.b;
--#
-- source: partition_join.sql:1193
SELECT t1.*, t2.* FROM alpha t1 INNER JOIN beta t2 ON (t1.a = t2.a AND t1.b = t2.b) WHERE t1.b >= 125 AND t1.b < 225 ORDER BY t1.a, t1.b;
--#
-- source: partition_join.sql:1195
EXPLAIN (COSTS OFF)
SELECT t1.*, t2.* FROM alpha t1 INNER JOIN beta t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE ((t1.b >= 100 AND t1.b < 110) OR (t1.b >= 200 AND t1.b < 210)) AND ((t2.b >= 100 AND t2.b < 110) OR (t2.b >= 200 AND t2.b < 210)) AND t1.c IN ('0004', '0009') ORDER BY t1.a, t1.b, t2.b;
--#
-- source: partition_join.sql:1197
SELECT t1.*, t2.* FROM alpha t1 INNER JOIN beta t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE ((t1.b >= 100 AND t1.b < 110) OR (t1.b >= 200 AND t1.b < 210)) AND ((t2.b >= 100 AND t2.b < 110) OR (t2.b >= 200 AND t2.b < 210)) AND t1.c IN ('0004', '0009') ORDER BY t1.a, t1.b, t2.b;
--#
-- source: partition_join.sql:1199
EXPLAIN (COSTS OFF)
SELECT t1.*, t2.* FROM alpha t1 INNER JOIN beta t2 ON (t1.a = t2.a AND t1.b = t2.b AND t1.c = t2.c) WHERE ((t1.b >= 100 AND t1.b < 110) OR (t1.b >= 200 AND t1.b < 210)) AND ((t2.b >= 100 AND t2.b < 110) OR (t2.b >= 200 AND t2.b < 210)) AND t1.c IN ('0004', '0009') ORDER BY t1.a, t1.b;
--#
-- source: partition_join.sql:1201
SELECT t1.*, t2.* FROM alpha t1 INNER JOIN beta t2 ON (t1.a = t2.a AND t1.b = t2.b AND t1.c = t2.c) WHERE ((t1.b >= 100 AND t1.b < 110) OR (t1.b >= 200 AND t1.b < 210)) AND ((t2.b >= 100 AND t2.b < 110) OR (t2.b >= 200 AND t2.b < 210)) AND t1.c IN ('0004', '0009') ORDER BY t1.a, t1.b;
--#
-- source: partition_join.sql:1209
INSERT INTO fract_t (id) (SELECT generate_series(0, 1999));
--#
-- source: partition_join.sql:1210
ANALYZE fract_t;
--#
-- source: partition_join.sql:1216
EXPLAIN (COSTS OFF)
SELECT x.id, y.id FROM fract_t x LEFT JOIN fract_t y USING (id) ORDER BY x.id ASC LIMIT 10;
--#
-- source: partition_join.sql:1219
EXPLAIN (COSTS OFF)
SELECT x.id, y.id FROM fract_t x LEFT JOIN fract_t y USING (id) ORDER BY x.id DESC LIMIT 10;
--#
-- source: partition_join.sql:1223
DROP TABLE fract_t;
--#
-- source: merge.sql:7
DROP TABLE IF EXISTS target;
--#
-- source: merge.sql:8
DROP TABLE IF EXISTS source;
--#
-- source: merge.sql:13
INSERT INTO target VALUES (1, 10);
--#
-- source: merge.sql:14
INSERT INTO target VALUES (2, 20);
--#
-- source: merge.sql:15
INSERT INTO target VALUES (3, 30);
--#
-- source: merge.sql:16
SELECT t.ctid is not null as matched, t.*, s.* FROM source s FULL OUTER JOIN target t ON s.sid = t.tid ORDER BY t.tid, s.sid;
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
-- source: merge.sql:760
SELECT merge_func(3, 4);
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
-- source: merge.sql:878
INSERT INTO ex_mtarget SELECT i, i*10 FROM generate_series(1,100,2) i;
--#
-- source: merge.sql:879
INSERT INTO ex_msource SELECT i, i*10 FROM generate_series(1,100,1) i;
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
-- source: merge.sql:948
SELECT * FROM sq_target WHERE tid = 1;
--#
-- source: merge.sql:969
DROP TABLE sq_target, sq_source CASCADE;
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
-- source: merge.sql:1032
SELECT merge_func();
--#
-- source: merge.sql:1036
DROP TABLE pa_target CASCADE;
--#
-- source: merge.sql:1051
ALTER TABLE part4 DROP COLUMN extraid;
--#
-- source: merge.sql:1118
CREATE TRIGGER del_trig BEFORE DELETE ON pa_target
  FOR EACH ROW EXECUTE PROCEDURE trig_fn();
--#
-- source: merge.sql:1142
CREATE TRIGGER ins_trig BEFORE INSERT ON pa_target
  FOR EACH ROW EXECUTE PROCEDURE trig_fn();
--#
-- source: merge.sql:1174
DROP TABLE pa_source;
--#
-- source: merge.sql:1201
INSERT INTO pa_target SELECT '2017-01-31', id, id * 100, 'initial' FROM generate_series(1,9,3) AS id;
--#
-- source: merge.sql:1202
INSERT INTO pa_target SELECT '2017-02-28', id, id * 100, 'initial' FROM generate_series(2,9,3) AS id;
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
-- source: merge.sql:1347
SELECT count(*) FROM fs_target;
--#
-- source: merge.sql:1348
DROP TABLE fs_target;
--#
-- source: merge.sql:1374
ALTER TABLE measurement_y2007m01 DROP COLUMN filler;
--#
-- source: merge.sql:1376
INSERT INTO measurement VALUES (0, '2005-07-21', 5, 15);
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
-- source: merge.sql:1469
DROP TABLE target, target2;
--#
-- source: merge.sql:1470
DROP TABLE source, source2;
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
