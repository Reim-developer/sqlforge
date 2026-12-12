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
-- source: partition_join.sql:890
CREATE TABLE plt2_adv_p2 PARTITION OF plt2_adv FOR VALUES IN ('0004', '0006');
--#
-- source: partition_join.sql:891
CREATE TABLE plt2_adv_p3 PARTITION OF plt2_adv FOR VALUES IN ('0007', '0009');
--#
-- source: partition_join.sql:892
INSERT INTO plt2_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (2, 3, 4, 6, 7, 9);
--#
-- source: partition_join.sql:893
ANALYZE plt2_adv;
--#
-- source: partition_join.sql:896
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 INNER JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:898
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 INNER JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:901
EXPLAIN (COSTS OFF)
SELECT t1.* FROM plt1_adv t1 WHERE EXISTS (SELECT 1 FROM plt2_adv t2 WHERE t1.a = t2.a AND t1.c = t2.c) AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:903
SELECT t1.* FROM plt1_adv t1 WHERE EXISTS (SELECT 1 FROM plt2_adv t2 WHERE t1.a = t2.a AND t1.c = t2.c) AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:906
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:908
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:911
EXPLAIN (COSTS OFF)
SELECT t1.* FROM plt1_adv t1 WHERE NOT EXISTS (SELECT 1 FROM plt2_adv t2 WHERE t1.a = t2.a AND t1.c = t2.c) AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:913
SELECT t1.* FROM plt1_adv t1 WHERE NOT EXISTS (SELECT 1 FROM plt2_adv t2 WHERE t1.a = t2.a AND t1.c = t2.c) AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:916
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 FULL JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE coalesce(t1.b, 0) < 10 AND coalesce(t2.b, 0) < 10 ORDER BY t1.a, t2.a;
--#
-- source: partition_join.sql:918
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 FULL JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE coalesce(t1.b, 0) < 10 AND coalesce(t2.b, 0) < 10 ORDER BY t1.a, t2.a;
--#
-- source: partition_join.sql:921
CREATE TABLE plt2_adv_extra PARTITION OF plt2_adv FOR VALUES IN ('0000');
--#
-- source: partition_join.sql:922
INSERT INTO plt2_adv_extra VALUES (0, 0, '0000');
--#
-- source: partition_join.sql:942
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c FROM plt2_adv t1 LEFT JOIN plt1_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:952
EXPLAIN (COSTS OFF)
SELECT t1.* FROM plt2_adv t1 WHERE NOT EXISTS (SELECT 1 FROM plt1_adv t2 WHERE t1.a = t2.a AND t1.c = t2.c) AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:960
DROP TABLE plt2_adv_extra;
--#
-- source: partition_join.sql:964
ALTER TABLE plt2_adv DETACH PARTITION plt2_adv_p2;
--#
-- source: partition_join.sql:966
CREATE TABLE plt2_adv_p2_1 PARTITION OF plt2_adv FOR VALUES IN ('0004');
--#
-- source: partition_join.sql:967
CREATE TABLE plt2_adv_p2_2 PARTITION OF plt2_adv FOR VALUES IN ('0006');
--#
-- source: partition_join.sql:968
INSERT INTO plt2_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (4, 6);
--#
-- source: partition_join.sql:991
DROP TABLE plt2_adv_p2_1;
--#
-- source: partition_join.sql:992
DROP TABLE plt2_adv_p2_2;
--#
-- source: partition_join.sql:994
ALTER TABLE plt2_adv ATTACH PARTITION plt2_adv_p2 FOR VALUES IN ('0004', '0006');
--#
-- source: partition_join.sql:997
ALTER TABLE plt1_adv DETACH PARTITION plt1_adv_p1;
--#
-- source: partition_join.sql:999
CREATE TABLE plt1_adv_p1_null PARTITION OF plt1_adv FOR VALUES IN (NULL, '0001', '0003');
--#
-- source: partition_join.sql:1000
INSERT INTO plt1_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (1, 3);
--#
-- source: partition_join.sql:1001
INSERT INTO plt1_adv VALUES (-1, -1, NULL);
--#
-- source: partition_join.sql:1004
ALTER TABLE plt2_adv DETACH PARTITION plt2_adv_p3;
--#
-- source: partition_join.sql:1006
CREATE TABLE plt2_adv_p3_null PARTITION OF plt2_adv FOR VALUES IN (NULL, '0007', '0009');
--#
-- source: partition_join.sql:1007
INSERT INTO plt2_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (7, 9);
--#
-- source: partition_join.sql:1008
INSERT INTO plt2_adv VALUES (-1, -1, NULL);
--#
-- source: partition_join.sql:1036
DROP TABLE plt1_adv_p1_null;
--#
-- source: partition_join.sql:1038
ALTER TABLE plt1_adv ATTACH PARTITION plt1_adv_p1 FOR VALUES IN ('0001', '0003');
--#
-- source: partition_join.sql:1041
CREATE TABLE plt1_adv_extra PARTITION OF plt1_adv FOR VALUES IN (NULL);
--#
-- source: partition_join.sql:1045
DROP TABLE plt2_adv_p3_null;
--#
-- source: partition_join.sql:1047
ALTER TABLE plt2_adv ATTACH PARTITION plt2_adv_p3 FOR VALUES IN ('0007', '0009');
--#
-- source: partition_join.sql:1067
CREATE TABLE plt2_adv_extra PARTITION OF plt2_adv FOR VALUES IN (NULL);
--#
-- source: partition_join.sql:1087
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c, t3.a, t3.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) LEFT JOIN plt1_adv t3 ON (t1.a = t3.a AND t1.c = t3.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1089
SELECT t1.a, t1.c, t2.a, t2.c, t3.a, t3.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) LEFT JOIN plt1_adv t3 ON (t1.a = t3.a AND t1.c = t3.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1091
DROP TABLE plt1_adv_extra;
--#
-- source: partition_join.sql:1097
ALTER TABLE plt1_adv ATTACH PARTITION plt1_adv_p1 DEFAULT;
--#
-- source: partition_join.sql:1098
DROP TABLE plt1_adv_p3;
--#
-- source: partition_join.sql:1101
DROP TABLE plt2_adv_p3;
--#
-- source: partition_join.sql:1113
CREATE TABLE plt2_adv_p2_ext PARTITION OF plt2_adv FOR VALUES IN ('0004', '0005', '0006');
--#
-- source: partition_join.sql:1114
INSERT INTO plt2_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (4, 5, 6);
--#
-- source: partition_join.sql:1122
ALTER TABLE plt2_adv DETACH PARTITION plt2_adv_p2_ext;
--#
-- source: partition_join.sql:1124
ALTER TABLE plt2_adv ATTACH PARTITION plt2_adv_p2_ext DEFAULT;
--#
-- source: partition_join.sql:1132
DROP TABLE plt2_adv_p2_ext;
--#
-- source: partition_join.sql:1137
CREATE TABLE plt3_adv (a int, b int, c text) PARTITION BY LIST (c);
--#
-- source: partition_join.sql:1138
CREATE TABLE plt3_adv_p1 PARTITION OF plt3_adv FOR VALUES IN ('0004', '0006');
--#
-- source: partition_join.sql:1139
CREATE TABLE plt3_adv_p2 PARTITION OF plt3_adv FOR VALUES IN ('0007', '0009');
--#
-- source: partition_join.sql:1140
INSERT INTO plt3_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (4, 6, 7, 9);
--#
-- source: partition_join.sql:1141
ANALYZE plt3_adv;
--#
-- source: partition_join.sql:1144
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c, t3.a, t3.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) LEFT JOIN plt3_adv t3 ON (t1.a = t3.a AND t1.c = t3.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1146
SELECT t1.a, t1.c, t2.a, t2.c, t3.a, t3.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) LEFT JOIN plt3_adv t3 ON (t1.a = t3.a AND t1.c = t3.c) WHERE t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1150
DROP TABLE plt2_adv_p1;
--#
-- source: partition_join.sql:1152
CREATE TABLE plt2_adv_p1_null PARTITION OF plt2_adv FOR VALUES IN (NULL, '0001', '0003');
--#
-- source: partition_join.sql:1153
INSERT INTO plt2_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (1, 3);
--#
-- source: partition_join.sql:1161
DROP TABLE plt2_adv_p1_null;
--#
-- source: partition_join.sql:1163
CREATE TABLE plt2_adv_p1_null PARTITION OF plt2_adv FOR VALUES IN (NULL);
--#
-- source: partition_join.sql:1171
DROP TABLE plt1_adv;
--#
-- source: partition_join.sql:1172
DROP TABLE plt2_adv;
--#
-- source: partition_join.sql:1173
DROP TABLE plt3_adv;
--#
-- source: partition_join.sql:1177
CREATE TABLE plt1_adv_p1 PARTITION OF plt1_adv FOR VALUES IN ('0001');
--#
-- source: partition_join.sql:1178
CREATE TABLE plt1_adv_p2 PARTITION OF plt1_adv FOR VALUES IN ('0002');
--#
-- source: partition_join.sql:1179
CREATE TABLE plt1_adv_p3 PARTITION OF plt1_adv FOR VALUES IN ('0003');
--#
-- source: partition_join.sql:1180
CREATE TABLE plt1_adv_p4 PARTITION OF plt1_adv FOR VALUES IN (NULL, '0004', '0005');
--#
-- source: partition_join.sql:1181
INSERT INTO plt1_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (1, 2, 3, 4, 5);
--#
-- source: partition_join.sql:1186
CREATE TABLE plt2_adv_p1 PARTITION OF plt2_adv FOR VALUES IN ('0001', '0002');
--#
-- source: partition_join.sql:1187
CREATE TABLE plt2_adv_p2 PARTITION OF plt2_adv FOR VALUES IN (NULL);
--#
-- source: partition_join.sql:1188
CREATE TABLE plt2_adv_p3 PARTITION OF plt2_adv FOR VALUES IN ('0003');
--#
-- source: partition_join.sql:1189
CREATE TABLE plt2_adv_p4 PARTITION OF plt2_adv FOR VALUES IN ('0004', '0005');
--#
-- source: partition_join.sql:1190
INSERT INTO plt2_adv SELECT i, i, to_char(i % 10, 'FM0000') FROM generate_series(1, 299) i WHERE i % 10 IN (1, 2, 3, 4, 5);
--#
-- source: partition_join.sql:1194
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 INNER JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.c IN ('0003', '0004', '0005') AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1196
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 INNER JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.c IN ('0003', '0004', '0005') AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1198
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.c IS NULL AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1200
SELECT t1.a, t1.c, t2.a, t2.c FROM plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE t1.c IS NULL AND t1.b < 10 ORDER BY t1.a;
--#
-- source: partition_join.sql:1202
CREATE TABLE plt1_adv_default PARTITION OF plt1_adv DEFAULT;
--#
-- source: partition_join.sql:1205
CREATE TABLE plt2_adv_default PARTITION OF plt2_adv DEFAULT;
--#
-- source: partition_join.sql:1221
CREATE TABLE plt1_adv_p1 PARTITION OF plt1_adv FOR VALUES IN ('0000', '0001', '0002');
--#
-- source: partition_join.sql:1222
CREATE TABLE plt1_adv_p2 PARTITION OF plt1_adv FOR VALUES IN ('0003', '0004');
--#
-- source: partition_join.sql:1223
INSERT INTO plt1_adv SELECT i, i, to_char(i % 5, 'FM0000') FROM generate_series(0, 24) i;
--#
-- source: partition_join.sql:1227
CREATE TABLE plt2_adv_p1 PARTITION OF plt2_adv FOR VALUES IN ('0002');
--#
-- source: partition_join.sql:1228
CREATE TABLE plt2_adv_p2 PARTITION OF plt2_adv FOR VALUES IN ('0003', '0004');
--#
-- source: partition_join.sql:1229
INSERT INTO plt2_adv SELECT i, i, to_char(i % 5, 'FM0000') FROM generate_series(0, 24) i WHERE i % 5 IN (2, 3, 4);
--#
-- source: partition_join.sql:1233
CREATE TABLE plt3_adv_p1 PARTITION OF plt3_adv FOR VALUES IN ('0001');
--#
-- source: partition_join.sql:1234
CREATE TABLE plt3_adv_p2 PARTITION OF plt3_adv FOR VALUES IN ('0003', '0004');
--#
-- source: partition_join.sql:1235
INSERT INTO plt3_adv SELECT i, i, to_char(i % 5, 'FM0000') FROM generate_series(0, 24) i WHERE i % 5 IN (1, 3, 4);
--#
-- source: partition_join.sql:1242
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c, t3.a, t3.c FROM (plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c)) FULL JOIN plt3_adv t3 ON (t1.a = t3.a AND t1.c = t3.c) WHERE coalesce(t1.a, 0) % 5 != 3 AND coalesce(t1.a, 0) % 5 != 4 ORDER BY t1.c, t1.a, t2.a, t3.a;
--#
-- source: partition_join.sql:1244
SELECT t1.a, t1.c, t2.a, t2.c, t3.a, t3.c FROM (plt1_adv t1 LEFT JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c)) FULL JOIN plt3_adv t3 ON (t1.a = t3.a AND t1.c = t3.c) WHERE coalesce(t1.a, 0) % 5 != 3 AND coalesce(t1.a, 0) % 5 != 4 ORDER BY t1.c, t1.a, t2.a, t3.a;
--#
-- source: partition_join.sql:1252
CREATE TABLE alpha (a double precision, b int, c text) PARTITION BY RANGE (a);
--#
-- source: partition_join.sql:1253
CREATE TABLE alpha_neg PARTITION OF alpha FOR VALUES FROM ('-Infinity') TO (0) PARTITION BY RANGE (b);
--#
-- source: partition_join.sql:1254
CREATE TABLE alpha_pos PARTITION OF alpha FOR VALUES FROM (0) TO (10.0) PARTITION BY LIST (c);
--#
-- source: partition_join.sql:1255
CREATE TABLE alpha_neg_p1 PARTITION OF alpha_neg FOR VALUES FROM (100) TO (200);
--#
-- source: partition_join.sql:1256
CREATE TABLE alpha_neg_p2 PARTITION OF alpha_neg FOR VALUES FROM (200) TO (300);
--#
-- source: partition_join.sql:1257
CREATE TABLE alpha_neg_p3 PARTITION OF alpha_neg FOR VALUES FROM (300) TO (400);
--#
-- source: partition_join.sql:1258
CREATE TABLE alpha_pos_p1 PARTITION OF alpha_pos FOR VALUES IN ('0001', '0003');
--#
-- source: partition_join.sql:1259
CREATE TABLE alpha_pos_p2 PARTITION OF alpha_pos FOR VALUES IN ('0004', '0006');
--#
-- source: partition_join.sql:1260
CREATE TABLE alpha_pos_p3 PARTITION OF alpha_pos FOR VALUES IN ('0008', '0009');
--#
-- source: partition_join.sql:1261
INSERT INTO alpha_neg SELECT -1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(100, 399) i WHERE i % 10 IN (1, 3, 4, 6, 8, 9);
--#
-- source: partition_join.sql:1262
INSERT INTO alpha_pos SELECT  1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(100, 399) i WHERE i % 10 IN (1, 3, 4, 6, 8, 9);
--#
-- source: partition_join.sql:1263
ANALYZE alpha;
--#
-- source: partition_join.sql:1265
CREATE TABLE beta (a double precision, b int, c text) PARTITION BY RANGE (a);
--#
-- source: partition_join.sql:1266
CREATE TABLE beta_neg PARTITION OF beta FOR VALUES FROM (-10.0) TO (0) PARTITION BY RANGE (b);
--#
-- source: partition_join.sql:1267
CREATE TABLE beta_pos PARTITION OF beta FOR VALUES FROM (0) TO ('Infinity') PARTITION BY LIST (c);
--#
-- source: partition_join.sql:1268
CREATE TABLE beta_neg_p1 PARTITION OF beta_neg FOR VALUES FROM (100) TO (150);
--#
-- source: partition_join.sql:1269
CREATE TABLE beta_neg_p2 PARTITION OF beta_neg FOR VALUES FROM (200) TO (300);
--#
-- source: partition_join.sql:1270
CREATE TABLE beta_neg_p3 PARTITION OF beta_neg FOR VALUES FROM (350) TO (500);
--#
-- source: partition_join.sql:1271
CREATE TABLE beta_pos_p1 PARTITION OF beta_pos FOR VALUES IN ('0002', '0003');
--#
-- source: partition_join.sql:1272
CREATE TABLE beta_pos_p2 PARTITION OF beta_pos FOR VALUES IN ('0004', '0006');
--#
-- source: partition_join.sql:1273
CREATE TABLE beta_pos_p3 PARTITION OF beta_pos FOR VALUES IN ('0007', '0009');
--#
-- source: partition_join.sql:1274
INSERT INTO beta_neg SELECT -1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(100, 149) i WHERE i % 10 IN (2, 3, 4, 6, 7, 9);
--#
-- source: partition_join.sql:1275
INSERT INTO beta_neg SELECT -1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(200, 299) i WHERE i % 10 IN (2, 3, 4, 6, 7, 9);
--#
-- source: partition_join.sql:1276
INSERT INTO beta_neg SELECT -1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(350, 499) i WHERE i % 10 IN (2, 3, 4, 6, 7, 9);
--#
-- source: partition_join.sql:1277
INSERT INTO beta_pos SELECT  1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(100, 149) i WHERE i % 10 IN (2, 3, 4, 6, 7, 9);
--#
-- source: partition_join.sql:1278
INSERT INTO beta_pos SELECT  1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(200, 299) i WHERE i % 10 IN (2, 3, 4, 6, 7, 9);
--#
-- source: partition_join.sql:1279
INSERT INTO beta_pos SELECT  1.0, i, to_char(i % 10, 'FM0000') FROM generate_series(350, 499) i WHERE i % 10 IN (2, 3, 4, 6, 7, 9);
--#
-- source: partition_join.sql:1280
ANALYZE beta;
--#
-- source: partition_join.sql:1282
EXPLAIN (COSTS OFF)
SELECT t1.*, t2.* FROM alpha t1 INNER JOIN beta t2 ON (t1.a = t2.a AND t1.b = t2.b) WHERE t1.b >= 125 AND t1.b < 225 ORDER BY t1.a, t1.b;
--#
-- source: partition_join.sql:1284
SELECT t1.*, t2.* FROM alpha t1 INNER JOIN beta t2 ON (t1.a = t2.a AND t1.b = t2.b) WHERE t1.b >= 125 AND t1.b < 225 ORDER BY t1.a, t1.b;
--#
-- source: partition_join.sql:1286
EXPLAIN (COSTS OFF)
SELECT t1.*, t2.* FROM alpha t1 INNER JOIN beta t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE ((t1.b >= 100 AND t1.b < 110) OR (t1.b >= 200 AND t1.b < 210)) AND ((t2.b >= 100 AND t2.b < 110) OR (t2.b >= 200 AND t2.b < 210)) AND t1.c IN ('0004', '0009') ORDER BY t1.a, t1.b, t2.b;
--#
-- source: partition_join.sql:1288
SELECT t1.*, t2.* FROM alpha t1 INNER JOIN beta t2 ON (t1.a = t2.a AND t1.c = t2.c) WHERE ((t1.b >= 100 AND t1.b < 110) OR (t1.b >= 200 AND t1.b < 210)) AND ((t2.b >= 100 AND t2.b < 110) OR (t2.b >= 200 AND t2.b < 210)) AND t1.c IN ('0004', '0009') ORDER BY t1.a, t1.b, t2.b;
--#
-- source: partition_join.sql:1290
EXPLAIN (COSTS OFF)
SELECT t1.*, t2.* FROM alpha t1 INNER JOIN beta t2 ON (t1.a = t2.a AND t1.b = t2.b AND t1.c = t2.c) WHERE ((t1.b >= 100 AND t1.b < 110) OR (t1.b >= 200 AND t1.b < 210)) AND ((t2.b >= 100 AND t2.b < 110) OR (t2.b >= 200 AND t2.b < 210)) AND t1.c IN ('0004', '0009') ORDER BY t1.a, t1.b;
--#
-- source: partition_join.sql:1292
SELECT t1.*, t2.* FROM alpha t1 INNER JOIN beta t2 ON (t1.a = t2.a AND t1.b = t2.b AND t1.c = t2.c) WHERE ((t1.b >= 100 AND t1.b < 110) OR (t1.b >= 200 AND t1.b < 210)) AND ((t2.b >= 100 AND t2.b < 110) OR (t2.b >= 200 AND t2.b < 210)) AND t1.c IN ('0004', '0009') ORDER BY t1.a, t1.b;
--#
-- source: partition_join.sql:1295
CREATE TABLE fract_t (id BIGINT, PRIMARY KEY (id)) PARTITION BY RANGE (id);
--#
-- source: partition_join.sql:1296
CREATE TABLE fract_t0 PARTITION OF fract_t FOR VALUES FROM ('0') TO ('1000');
--#
-- source: partition_join.sql:1297
CREATE TABLE fract_t1 PARTITION OF fract_t FOR VALUES FROM ('1000') TO ('2000');
--#
-- source: partition_join.sql:1300
INSERT INTO fract_t (id) (SELECT generate_series(0, 1999));
--#
-- source: partition_join.sql:1301
ANALYZE fract_t;
--#
-- source: partition_join.sql:1306
SET max_parallel_workers_per_gather = 0;
--#
-- source: partition_join.sql:1307
SET enable_mergejoin = off;
--#
-- source: partition_join.sql:1309
EXPLAIN (COSTS OFF)
SELECT x.id, y.id FROM fract_t x LEFT JOIN fract_t y USING (id) ORDER BY x.id ASC LIMIT 10;
--#
-- source: partition_join.sql:1312
EXPLAIN (COSTS OFF)
SELECT x.id, y.id FROM fract_t x LEFT JOIN fract_t y USING (id) ORDER BY x.id DESC LIMIT 10;
--#
-- source: partition_join.sql:1314
EXPLAIN (COSTS OFF) 
SELECT x.id, y.id FROM fract_t x LEFT JOIN fract_t y USING (id)
ORDER BY x.id DESC LIMIT 2;
--#
-- source: partition_join.sql:1322
CREATE INDEX pht1_c_idx ON pht1(c);
--#
-- source: partition_join.sql:1324
EXPLAIN (COSTS OFF) SELECT * FROM pht1 p1 JOIN pht1 p2 USING (c) LIMIT 1;
--#
-- source: partition_join.sql:1326
EXPLAIN (COSTS OFF) SELECT * FROM pht1 p1 JOIN pht1 p2 USING (c) LIMIT 100;
--#
-- source: partition_join.sql:1328
EXPLAIN (COSTS OFF) SELECT * FROM pht1 p1 JOIN pht1 p2 USING (c) LIMIT 1000;
--#
-- source: partition_join.sql:1331
SET max_parallel_workers_per_gather = 1;
--#
-- source: partition_join.sql:1332
SET debug_parallel_query = on;
--#
-- source: partition_join.sql:1335
RESET debug_parallel_query;
--#
-- source: partition_join.sql:1338
DROP INDEX pht1_c_idx CASCADE;
--#
-- source: partition_join.sql:1341
DROP TABLE fract_t;
--#
-- source: partition_join.sql:1343
RESET max_parallel_workers_per_gather;
--#
-- source: partition_join.sql:1344
RESET enable_partitionwise_join;
--#
-- source: identity.sql:2
SELECT attrelid, attname, attidentity FROM pg_attribute WHERE attidentity NOT IN ('', 'a', 'd');
--#
-- source: identity.sql:5
CREATE TABLE itest1 (a int generated by default as identity, b text);
--#
-- source: identity.sql:6
CREATE TABLE itest2 (a bigint generated always as identity, b text);
--#
-- source: identity.sql:7
CREATE TABLE itest3 (a smallint generated by default as identity (start with 7 increment by 5), b text);
--#
-- source: identity.sql:8
ALTER TABLE itest3 ALTER COLUMN a ADD GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:10
SELECT table_name, column_name, column_default, is_nullable, is_identity, identity_generation, identity_start, identity_increment, identity_maximum, identity_minimum, identity_cycle FROM information_schema.columns WHERE table_name LIKE 'itest_' ORDER BY 1, 2;
--#
-- source: identity.sql:13
SELECT sequence_name FROM information_schema.sequences WHERE sequence_name LIKE 'itest%';
--#
-- source: identity.sql:15
SELECT pg_get_serial_sequence('itest1', 'a');
--#
-- source: identity.sql:19
CREATE TABLE itest4 (a int, b text);
--#
-- source: identity.sql:20
ALTER TABLE itest4 ALTER COLUMN a ADD GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:21
ALTER TABLE itest4 ALTER COLUMN a SET NOT NULL;
--#
-- source: identity.sql:22
ALTER TABLE itest4 ALTER COLUMN c ADD GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:24
ALTER TABLE itest4 ALTER COLUMN a DROP NOT NULL;
--#
-- source: identity.sql:26
ALTER TABLE itest4 ALTER COLUMN b ADD GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:29
ALTER TABLE itest4 ALTER COLUMN b SET DEFAULT '';
--#
-- source: identity.sql:32
CREATE TABLE itest_err_1 (a text generated by default as identity);
--#
-- source: identity.sql:35
CREATE TABLE itest_err_2 (a int generated always as identity generated by default as identity);
--#
-- source: identity.sql:38
CREATE TABLE itest_err_3 (a int default 5 generated by default as identity);
--#
-- source: identity.sql:41
CREATE TABLE itest_err_4 (a serial generated by default as identity);
--#
-- source: identity.sql:43
INSERT INTO itest1 DEFAULT VALUES;
--#
-- source: identity.sql:45
INSERT INTO itest2 DEFAULT VALUES;
--#
-- source: identity.sql:47
INSERT INTO itest3 DEFAULT VALUES;
--#
-- source: identity.sql:49
INSERT INTO itest4 DEFAULT VALUES;
--#
-- source: identity.sql:52
SELECT * FROM itest1;
--#
-- source: identity.sql:53
SELECT * FROM itest2;
--#
-- source: identity.sql:54
SELECT * FROM itest3;
--#
-- source: identity.sql:55
SELECT * FROM itest4;
--#
-- source: identity.sql:60
CREATE TABLE itest5 (a int generated always as identity, b text);
--#
-- source: identity.sql:61
INSERT INTO itest5 VALUES (1, 'a');
--#
-- source: identity.sql:62
INSERT INTO itest5 VALUES (DEFAULT, 'a');
--#
-- source: identity.sql:63
INSERT INTO itest5 VALUES (2, 'b'), (3, 'c');
--#
-- source: identity.sql:64
INSERT INTO itest5 VALUES (DEFAULT, 'b'), (3, 'c');
--#
-- source: identity.sql:65
INSERT INTO itest5 VALUES (2, 'b'), (DEFAULT, 'c');
--#
-- source: identity.sql:66
INSERT INTO itest5 VALUES (DEFAULT, 'b'), (DEFAULT, 'c');
--#
-- source: identity.sql:68
INSERT INTO itest5 OVERRIDING SYSTEM VALUE VALUES (-1, 'aa');
--#
-- source: identity.sql:69
INSERT INTO itest5 OVERRIDING SYSTEM VALUE VALUES (-2, 'bb'), (-3, 'cc');
--#
-- source: identity.sql:70
INSERT INTO itest5 OVERRIDING SYSTEM VALUE VALUES (DEFAULT, 'dd'), (-4, 'ee');
--#
-- source: identity.sql:71
INSERT INTO itest5 OVERRIDING SYSTEM VALUE VALUES (-5, 'ff'), (DEFAULT, 'gg');
--#
-- source: identity.sql:72
INSERT INTO itest5 OVERRIDING SYSTEM VALUE VALUES (DEFAULT, 'hh'), (DEFAULT, 'ii');
--#
-- source: identity.sql:74
INSERT INTO itest5 OVERRIDING USER VALUE VALUES (-1, 'aaa');
--#
-- source: identity.sql:75
INSERT INTO itest5 OVERRIDING USER VALUE VALUES (-2, 'bbb'), (-3, 'ccc');
--#
-- source: identity.sql:76
INSERT INTO itest5 OVERRIDING USER VALUE VALUES (DEFAULT, 'ddd'), (-4, 'eee');
--#
-- source: identity.sql:77
INSERT INTO itest5 OVERRIDING USER VALUE VALUES (-5, 'fff'), (DEFAULT, 'ggg');
--#
-- source: identity.sql:78
INSERT INTO itest5 OVERRIDING USER VALUE VALUES (DEFAULT, 'hhh'), (DEFAULT, 'iii');
--#
-- source: identity.sql:80
SELECT * FROM itest5;
--#
-- source: identity.sql:81
DROP TABLE itest5;
--#
-- source: identity.sql:83
INSERT INTO itest3 VALUES (DEFAULT, 'a');
--#
-- source: identity.sql:84
INSERT INTO itest3 VALUES (DEFAULT, 'b'), (DEFAULT, 'c');
--#
-- source: identity.sql:94
INSERT INTO itest1 VALUES (10, 'xyz');
--#
-- source: identity.sql:99
INSERT INTO itest1 OVERRIDING SYSTEM VALUE VALUES (20, 'xyz');
--#
-- source: identity.sql:101
INSERT INTO itest1 OVERRIDING USER VALUE VALUES (30, 'xyz');
--#
-- source: identity.sql:108
INSERT INTO itest2 VALUES (10, 'xyz');
--#
-- source: identity.sql:110
INSERT INTO itest2 OVERRIDING SYSTEM VALUE VALUES (20, 'xyz');
--#
-- source: identity.sql:112
INSERT INTO itest2 OVERRIDING USER VALUE VALUES (30, 'xyz');
--#
-- source: identity.sql:120
UPDATE itest1 SET a = 101 WHERE a = 1;
--#
-- source: identity.sql:121
UPDATE itest1 SET a = DEFAULT WHERE a = 2;
--#
-- source: identity.sql:125
UPDATE itest2 SET a = 101 WHERE a = 1;
--#
-- source: identity.sql:126
UPDATE itest2 SET a = DEFAULT WHERE a = 2;
--#
-- source: identity.sql:132
CREATE TABLE itest9 (a int GENERATED ALWAYS AS IDENTITY, b text, c bigint);
--#
-- source: identity.sql:144
SELECT * FROM itest9 ORDER BY c;
--#
-- source: identity.sql:149
ALTER TABLE itest4 ALTER COLUMN a DROP IDENTITY;
--#
-- source: identity.sql:151
ALTER TABLE itest4 ALTER COLUMN a DROP IDENTITY IF EXISTS;
--#
-- source: identity.sql:159
SELECT sequence_name FROM itest4_a_seq;
--#
-- source: identity.sql:164
CREATE TABLE itest10 (a int generated by default as identity, b text);
--#
-- source: identity.sql:165
CREATE TABLE itest11 (a int generated always as identity, b text);
--#
-- source: identity.sql:167
CREATE VIEW itestv10 AS SELECT * FROM itest10;
--#
-- source: identity.sql:168
CREATE VIEW itestv11 AS SELECT * FROM itest11;
--#
-- source: identity.sql:170
INSERT INTO itestv10 DEFAULT VALUES;
--#
-- source: identity.sql:173
INSERT INTO itestv11 DEFAULT VALUES;
--#
-- source: identity.sql:176
SELECT * FROM itestv10;
--#
-- source: identity.sql:177
SELECT * FROM itestv11;
--#
-- source: identity.sql:179
INSERT INTO itestv10 VALUES (10, 'xyz');
--#
-- source: identity.sql:180
INSERT INTO itestv10 OVERRIDING USER VALUE VALUES (11, 'xyz');
--#
-- source: identity.sql:184
INSERT INTO itestv11 VALUES (10, 'xyz');
--#
-- source: identity.sql:185
INSERT INTO itestv11 OVERRIDING SYSTEM VALUE VALUES (11, 'xyz');
--#
-- source: identity.sql:189
DROP VIEW itestv10, itestv11;
--#
-- source: identity.sql:194
CREATE TABLE itest13 (a int);
--#
-- source: identity.sql:196
ALTER TABLE itest13 ADD COLUMN b int GENERATED BY DEFAULT AS IDENTITY;
--#
-- source: identity.sql:197
INSERT INTO itest13 VALUES (1), (2), (3);
--#
-- source: identity.sql:199
ALTER TABLE itest13 ADD COLUMN c int GENERATED BY DEFAULT AS IDENTITY;
--#
-- source: identity.sql:200
SELECT * FROM itest13;
--#
-- source: identity.sql:206
ALTER TABLE itest1 ALTER COLUMN a SET DEFAULT 1;
--#
-- source: identity.sql:209
CREATE TABLE itest5 (a serial, b text);
--#
-- source: identity.sql:210
ALTER TABLE itest5 ALTER COLUMN a ADD GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:212
ALTER TABLE itest3 ALTER COLUMN a TYPE int;
--#
-- source: identity.sql:213
SELECT seqtypid::regtype FROM pg_sequence WHERE seqrelid = 'itest3_a_seq'::regclass;
--#
-- source: identity.sql:216
ALTER TABLE itest3 ALTER COLUMN a TYPE text;
--#
-- source: identity.sql:219
CREATE UNLOGGED TABLE itest17 (a int NOT NULL, b text);
--#
-- source: identity.sql:220
ALTER TABLE itest17 ALTER COLUMN a ADD GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:221
ALTER TABLE itest17 ADD COLUMN c int GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:225
CREATE TABLE itest18 (a int NOT NULL, b text);
--#
-- source: identity.sql:226
ALTER TABLE itest18 SET UNLOGGED, ALTER COLUMN a ADD GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:229
ALTER TABLE itest18 SET LOGGED;
--#
-- source: identity.sql:232
ALTER TABLE itest18 SET UNLOGGED;
--#
-- source: identity.sql:237
ALTER TABLE itest3
  ADD COLUMN c int GENERATED BY DEFAULT AS IDENTITY,
  ALTER COLUMN c SET GENERATED ALWAYS;
--#
-- source: identity.sql:245
CREATE TABLE itest6 (a int GENERATED ALWAYS AS IDENTITY, b text);
--#
-- source: identity.sql:246
INSERT INTO itest6 DEFAULT VALUES;
--#
-- source: identity.sql:248
ALTER TABLE itest6 ALTER COLUMN a SET GENERATED BY DEFAULT SET INCREMENT BY 2 SET START WITH 100 RESTART;
--#
-- source: identity.sql:251
SELECT * FROM itest6;
--#
-- source: identity.sql:253
SELECT table_name, column_name, is_identity, identity_generation FROM information_schema.columns WHERE table_name = 'itest6' ORDER BY 1, 2;
--#
-- source: identity.sql:255
ALTER TABLE itest6 ALTER COLUMN b SET INCREMENT BY 2;
--#
-- source: identity.sql:260
ALTER SEQUENCE itest6_a_seq OWNED BY NONE;
--#
-- source: identity.sql:265
CREATE TABLE itest7 (a int GENERATED ALWAYS AS IDENTITY);
--#
-- source: identity.sql:266
INSERT INTO itest7 DEFAULT VALUES;
--#
-- source: identity.sql:267
SELECT * FROM itest7;
--#
-- source: identity.sql:270
CREATE TABLE itest7a (b text) INHERITS (itest7);
--#
-- source: identity.sql:273
CREATE TABLE itest7b (a int);
--#
-- source: identity.sql:274
CREATE TABLE itest7c (a int GENERATED ALWAYS AS IDENTITY) INHERITS (itest7b);
--#
-- source: identity.sql:275
INSERT INTO itest7c DEFAULT VALUES;
--#
-- source: identity.sql:276
SELECT * FROM itest7c;
--#
-- source: identity.sql:278
CREATE TABLE itest7d (a int not null);
--#
-- source: identity.sql:279
CREATE TABLE itest7e () INHERITS (itest7d);
--#
-- source: identity.sql:280
ALTER TABLE itest7d ALTER COLUMN a ADD GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:281
ALTER TABLE itest7d ADD COLUMN b int GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:283
SELECT table_name, column_name, is_nullable, is_identity, identity_generation FROM information_schema.columns WHERE table_name LIKE 'itest7%' ORDER BY 1, 2;
--#
-- source: identity.sql:286
ALTER TABLE itest7 ALTER COLUMN a SET GENERATED BY DEFAULT;
--#
-- source: identity.sql:287
ALTER TABLE itest7 ALTER COLUMN a RESTART;
--#
-- source: identity.sql:288
ALTER TABLE itest7 ALTER COLUMN a DROP IDENTITY;
--#
-- source: identity.sql:291
CREATE USER regress_identity_user1;
--#
-- source: identity.sql:292
CREATE TABLE itest8 (a int GENERATED ALWAYS AS IDENTITY, b text);
--#
-- source: identity.sql:293
GRANT SELECT, INSERT ON itest8 TO regress_identity_user1;
--#
-- source: identity.sql:294
SET ROLE regress_identity_user1;
--#
-- source: identity.sql:295
INSERT INTO itest8 DEFAULT VALUES;
--#
-- source: identity.sql:296
SELECT * FROM itest8;
--#
-- source: identity.sql:297
RESET ROLE;
--#
-- source: identity.sql:298
DROP TABLE itest8;
--#
-- source: identity.sql:299
DROP USER regress_identity_user1;
--#
-- source: identity.sql:302
CREATE TABLE itest8 (f1 int);
--#
-- source: identity.sql:304
ALTER TABLE itest8
  ADD COLUMN f2 int NOT NULL,
  ALTER COLUMN f2 ADD GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:308
ALTER TABLE itest8
  ADD COLUMN f3 int NOT NULL,
  ALTER COLUMN f3 ADD GENERATED ALWAYS AS IDENTITY,
  ALTER COLUMN f3 SET GENERATED BY DEFAULT SET INCREMENT 10;
--#
-- source: identity.sql:313
ALTER TABLE itest8
  ADD COLUMN f4 int;
--#
-- source: identity.sql:316
ALTER TABLE itest8
  ALTER COLUMN f4 SET NOT NULL,
  ALTER COLUMN f4 ADD GENERATED ALWAYS AS IDENTITY,
  ALTER COLUMN f4 SET DATA TYPE bigint;
--#
-- source: identity.sql:321
ALTER TABLE itest8
  ADD COLUMN f5 int GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:324
ALTER TABLE itest8
  ALTER COLUMN f5 DROP IDENTITY,
  ALTER COLUMN f5 DROP NOT NULL,
  ALTER COLUMN f5 SET DATA TYPE bigint;
--#
-- source: identity.sql:329
INSERT INTO itest8 VALUES(0), (1);
--#
-- source: identity.sql:333
ALTER TABLE itest8
  ADD COLUMN f22 int NOT NULL,
  ALTER COLUMN f22 ADD GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:337
TABLE itest8;
--#
-- source: identity.sql:348
CREATE TYPE itest_type AS (f1 integer, f2 text, f3 bigint);
--#
-- source: identity.sql:349
CREATE TABLE itest12 OF itest_type (f1 WITH OPTIONS GENERATED ALWAYS AS IDENTITY);
--#
-- source: identity.sql:350
DROP TYPE itest_type CASCADE;
--#
-- source: identity.sql:356
CREATE TABLE pitest1 (f1 date NOT NULL, f2 text, f3 bigint generated always as identity) PARTITION BY RANGE (f1);
--#
-- source: identity.sql:358
CREATE TABLE pitest1_p1 PARTITION OF pitest1 FOR VALUES FROM ('2016-07-01') TO ('2016-08-01');
--#
-- source: identity.sql:359
INSERT into pitest1(f1, f2) VALUES ('2016-07-2', 'from pitest1');
--#
-- source: identity.sql:360
INSERT into pitest1_p1 (f1, f2) VALUES ('2016-07-3', 'from pitest1_p1');
--#
-- source: identity.sql:362
CREATE TABLE pitest1_p2 (f3 bigint, f2 text, f1 date NOT NULL);
--#
-- source: identity.sql:363
INSERT INTO pitest1_p2 (f1, f2, f3) VALUES ('2016-08-2', 'before attaching', 100);
--#
-- source: identity.sql:364
ALTER TABLE pitest1 ATTACH PARTITION pitest1_p2 FOR VALUES FROM ('2016-08-01') TO ('2016-09-01');
--#
-- source: identity.sql:365
ALTER TABLE pitest1_p2 ALTER COLUMN f3 SET NOT NULL;
--#
-- source: identity.sql:367
INSERT INTO pitest1_p2 (f1, f2) VALUES ('2016-08-3', 'from pitest1_p2');
--#
-- source: identity.sql:368
INSERT INTO pitest1 (f1, f2) VALUES ('2016-08-4', 'from pitest1');
--#
-- source: identity.sql:370
CREATE TABLE pitest1_p1_like (LIKE pitest1_p1 INCLUDING IDENTITY);
--#
-- source: identity.sql:371
INSERT into pitest1_p1_like(f1, f2) VALUES ('2016-07-2', 'from pitest1_p1_like');
--#
-- source: identity.sql:372
SELECT tableoid::regclass, f1, f2, f3 FROM pitest1;
--#
-- source: identity.sql:373
SELECT tableoid::regclass, f1, f2, f3 FROM pitest1_p1_like;
--#
-- source: identity.sql:374
ALTER TABLE pitest1 ALTER COLUMN f3 SET DATA TYPE bigint;
--#
-- source: identity.sql:375
SELECT tableoid::regclass, f1, f2, f3, pg_typeof(f3) FROM pitest1;
--#
-- source: identity.sql:376
SELECT tableoid::regclass, f1, f2, f3, pg_typeof(f3) FROM pitest1_p2;
--#
-- source: identity.sql:379
CREATE TABLE pitest2 (f1 date NOT NULL, f2 text) PARTITION BY RANGE (f1);
--#
-- source: identity.sql:380
CREATE TABLE pitest2_p1 PARTITION OF pitest2 FOR VALUES FROM ('2016-07-01') TO ('2016-08-01');
--#
-- source: identity.sql:381
CREATE TABLE pitest2_p2 PARTITION OF pitest2 FOR VALUES FROM ('2016-08-01') TO ('2016-09-01');
--#
-- source: identity.sql:382
INSERT into pitest2(f1, f2) VALUES ('2016-07-2', 'from pitest2');
--#
-- source: identity.sql:383
INSERT INTO pitest2 (f1, f2) VALUES ('2016-08-2', 'from pitest2');
--#
-- source: identity.sql:384
ALTER TABLE pitest2 ADD COLUMN f3 int GENERATED ALWAYS AS IDENTITY;
--#
-- source: identity.sql:385
INSERT into pitest2_p1 (f1, f2) VALUES ('2016-07-3', 'from pitest2_p1');
--#
-- source: identity.sql:386
INSERT INTO pitest2_p2 (f1, f2) VALUES ('2016-08-3', 'from pitest2_p2');
--#
-- source: identity.sql:387
INSERT into pitest2(f1, f2) VALUES ('2016-07-4', 'from pitest2');
--#
-- source: identity.sql:388
INSERT INTO pitest2 (f1, f2) VALUES ('2016-08-4', 'from pitest2');
--#
-- source: identity.sql:389
SELECT tableoid::regclass, f1, f2, f3 FROM pitest2;
--#
-- source: identity.sql:392
ALTER TABLE pitest2_p1 ALTER COLUMN f3 SET GENERATED BY DEFAULT;
--#
-- source: identity.sql:393
ALTER TABLE pitest2_p1 ALTER COLUMN f3 SET INCREMENT BY 2;
--#
-- source: identity.sql:394
ALTER TABLE ONLY pitest2 ALTER COLUMN f3 SET GENERATED BY DEFAULT SET INCREMENT BY 2 SET START WITH 1000 RESTART;
--#
-- source: identity.sql:395
ALTER TABLE pitest2 ALTER COLUMN f3 SET GENERATED BY DEFAULT SET INCREMENT BY 2 SET START WITH 1000 RESTART;
--#
-- source: identity.sql:396
INSERT into pitest2(f1, f2, f3) VALUES ('2016-07-5', 'from pitest2', 200);
--#
-- source: identity.sql:397
INSERT INTO pitest2(f1, f2) VALUES ('2016-08-5', 'from pitest2');
--#
-- source: identity.sql:398
INSERT into pitest2_p1 (f1, f2) VALUES ('2016-07-6', 'from pitest2_p1');
--#
-- source: identity.sql:399
INSERT INTO pitest2_p2 (f1, f2, f3) VALUES ('2016-08-6', 'from pitest2_p2', 300);
--#
-- source: identity.sql:403
ALTER TABLE pitest2 DETACH PARTITION pitest2_p1;
--#
-- source: identity.sql:404
INSERT into pitest2(f1, f2) VALUES ('2016-08-7', 'from pitest2');
--#
-- source: identity.sql:405
INSERT into pitest2_p1 (f1, f2) VALUES ('2016-07-7', 'from pitest2_p1');
--#
-- source: identity.sql:406
INSERT into pitest2_p1 (f1, f2, f3) VALUES ('2016-07-7', 'from pitest2_p1', 2000);
--#
-- source: identity.sql:408
SELECT tableoid::regclass, f1, f2, f3 FROM pitest2_p1;
--#
-- source: identity.sql:410
DROP TABLE pitest2_p1;
--#
-- source: identity.sql:413
CREATE TABLE pitest3 (f1 date NOT NULL, f2 text, f3 int) PARTITION BY RANGE (f1);
--#
-- source: identity.sql:414
CREATE TABLE pitest3_p1 PARTITION OF pitest3 FOR VALUES FROM ('2016-07-01') TO ('2016-08-01');
--#
-- source: identity.sql:415
INSERT into pitest3 VALUES ('2016-07-2', 'from pitest3', 1);
--#
-- source: identity.sql:416
INSERT into pitest3_p1 VALUES ('2016-07-3', 'from pitest3_p1', 2);
--#
-- source: identity.sql:418
ALTER TABLE pitest3_p1
            ALTER COLUMN f3 SET NOT NULL,
            ALTER COLUMN f3 ADD GENERATED ALWAYS AS IDENTITY (START WITH 3);
--#
-- source: identity.sql:423
ALTER TABLE pitest3_p1 ALTER COLUMN f3 SET NOT NULL;
--#
-- source: identity.sql:424
ALTER TABLE ONLY pitest3
            ALTER COLUMN f3 ADD GENERATED ALWAYS AS IDENTITY (START WITH 3);
--#
-- source: identity.sql:426
ROLLBACK;
--#
-- source: identity.sql:427
ALTER TABLE pitest3
            ALTER COLUMN f3 SET NOT NULL,
            ALTER COLUMN f3 ADD GENERATED ALWAYS AS IDENTITY (START WITH 3);
--#
-- source: identity.sql:430
INSERT into pitest3(f1, f2) VALUES ('2016-07-4', 'from pitest3');
--#
-- source: identity.sql:431
INSERT into pitest3_p1 (f1, f2) VALUES ('2016-07-5', 'from pitest3_p1');
--#
-- source: identity.sql:432
SELECT tableoid::regclass, f1, f2, f3 FROM pitest3;
--#
-- source: identity.sql:435
ALTER TABLE pitest3_p1 ALTER COLUMN f3 DROP IDENTITY;
--#
-- source: identity.sql:436
ALTER TABLE ONLY pitest3 ALTER COLUMN f3 DROP IDENTITY;
--#
-- source: identity.sql:437
ALTER TABLE pitest3 ALTER COLUMN f3 DROP IDENTITY;
--#
-- source: identity.sql:440
INSERT into pitest3(f1, f2, f3) VALUES ('2016-07-6', 'from pitest3', 5);
--#
-- source: identity.sql:441
INSERT into pitest3_p1 (f1, f2, f3) VALUES ('2016-07-7', 'from pitest3_p1', 6);
--#
-- source: identity.sql:445
ALTER TABLE pitest1_p1 ALTER COLUMN f3 DROP NOT NULL;
--#
-- source: identity.sql:446
ALTER TABLE pitest1 ALTER COLUMN f3 DROP NOT NULL;
--#
-- source: identity.sql:448
ALTER TABLE pitest1_p2 ALTER COLUMN f3 SET DEFAULT 10000;
--#
-- source: identity.sql:449
ALTER TABLE pitest1 ALTER COLUMN f3 SET DEFAULT 10000;
--#
-- source: identity.sql:451
ALTER TABLE pitest1_p2 ALTER COLUMN f3 ADD GENERATED BY DEFAULT AS IDENTITY;
--#
-- source: identity.sql:452
ALTER TABLE pitest1 ALTER COLUMN f3 ADD GENERATED BY DEFAULT AS IDENTITY;
--#
-- source: identity.sql:456
CREATE TABLE pitest1_pfail PARTITION OF pitest1 (
    f3 WITH OPTIONS GENERATED ALWAYS AS IDENTITY
) FOR VALUES FROM ('2016-11-01') TO ('2016-12-01');
--#
-- source: identity.sql:460
CREATE TABLE pitest_pfail PARTITION OF pitest3 (
    f3 WITH OPTIONS GENERATED ALWAYS AS IDENTITY
) FOR VALUES FROM ('2016-07-01') TO ('2016-08-01');
--#
-- source: identity.sql:464
CREATE TABLE pitest1_pfail (f1 date NOT NULL, f2 text, f3 bigint GENERATED ALWAYS AS IDENTITY);
--#
-- source: identity.sql:465
ALTER TABLE pitest1 ATTACH PARTITION pitest1_pfail FOR VALUES FROM ('2016-11-01') TO ('2016-12-01');
--#
-- source: identity.sql:466
ALTER TABLE pitest3 ATTACH PARTITION pitest1_pfail FOR VALUES FROM ('2016-11-01') TO ('2016-12-01');
--#
-- source: identity.sql:468
DROP TABLE pitest1_pfail;
--#
-- source: identity.sql:469
DROP TABLE pitest3;
--#
-- source: identity.sql:473
CREATE TABLE itest14 (id serial);
--#
-- source: identity.sql:474
ALTER TABLE itest14 ALTER id DROP DEFAULT;
--#
-- source: identity.sql:475
ALTER TABLE itest14 ALTER id ADD GENERATED BY DEFAULT AS IDENTITY;
--#
-- source: identity.sql:476
INSERT INTO itest14 (id) VALUES (DEFAULT);
--#
-- source: identity.sql:480
CREATE TABLE itest15 (id integer GENERATED ALWAYS AS IDENTITY NULL);
--#
-- source: identity.sql:481
CREATE TABLE itest15 (id integer NULL GENERATED ALWAYS AS IDENTITY);
--#
-- source: identity.sql:482
CREATE TABLE itest15 (id integer GENERATED ALWAYS AS IDENTITY NOT NULL);
--#
-- source: identity.sql:483
DROP TABLE itest15;
--#
-- source: identity.sql:484
CREATE TABLE itest15 (id integer NOT NULL GENERATED ALWAYS AS IDENTITY);
--#
-- source: identity.sql:488
CREATE TABLE itest15 (a int GENERATED ALWAYS AS IDENTITY, b text);
--#
-- source: identity.sql:489
CREATE TABLE itest16 (a int GENERATED BY DEFAULT AS IDENTITY, b text);
--#
-- source: identity.sql:491
MERGE INTO itest15 t
USING (SELECT 10 AS s_a, 'inserted by merge' AS s_b) s
ON t.a = s.s_a
WHEN NOT MATCHED THEN
	INSERT (a, b) VALUES (s.s_a, s.s_b);
--#
-- source: identity.sql:498
MERGE INTO itest15 t
USING (SELECT 20 AS s_a, 'inserted by merge' AS s_b) s
ON t.a = s.s_a
WHEN NOT MATCHED THEN
	INSERT (a, b) OVERRIDING USER VALUE VALUES (s.s_a, s.s_b);
--#
-- source: identity.sql:504
MERGE INTO itest15 t
USING (SELECT 30 AS s_a, 'inserted by merge' AS s_b) s
ON t.a = s.s_a
WHEN NOT MATCHED THEN
	INSERT (a, b) OVERRIDING SYSTEM VALUE VALUES (s.s_a, s.s_b);
--#
-- source: identity.sql:510
MERGE INTO itest16 t
USING (SELECT 10 AS s_a, 'inserted by merge' AS s_b) s
ON t.a = s.s_a
WHEN NOT MATCHED THEN
	INSERT (a, b) VALUES (s.s_a, s.s_b);
--#
-- source: identity.sql:516
MERGE INTO itest16 t
USING (SELECT 20 AS s_a, 'inserted by merge' AS s_b) s
ON t.a = s.s_a
WHEN NOT MATCHED THEN
	INSERT (a, b) OVERRIDING USER VALUE VALUES (s.s_a, s.s_b);
--#
-- source: identity.sql:522
MERGE INTO itest16 t
USING (SELECT 30 AS s_a, 'inserted by merge' AS s_b) s
ON t.a = s.s_a
WHEN NOT MATCHED THEN
	INSERT (a, b) OVERRIDING SYSTEM VALUE VALUES (s.s_a, s.s_b);
--#
-- source: identity.sql:528
SELECT * FROM itest15;
--#
-- source: identity.sql:529
SELECT * FROM itest16;
--#
-- source: identity.sql:531
DROP TABLE itest16;
--#
-- source: identity.sql:535
CREATE TABLE identity_dump_logged (a INT GENERATED ALWAYS AS IDENTITY);
--#
-- source: identity.sql:536
ALTER SEQUENCE identity_dump_logged_a_seq SET UNLOGGED;
--#
-- source: identity.sql:537
CREATE UNLOGGED TABLE identity_dump_unlogged (a INT GENERATED ALWAYS AS IDENTITY);
--#
-- source: identity.sql:538
ALTER SEQUENCE identity_dump_unlogged_a_seq SET LOGGED;
--#
-- source: identity.sql:539
SELECT relname, relpersistence FROM pg_class
  WHERE relname ~ '^identity_dump_' ORDER BY 1;
--#
-- source: merge.sql:5
CREATE USER regress_merge_privs;
--#
-- source: merge.sql:6
CREATE USER regress_merge_no_privs;
--#
-- source: merge.sql:7
CREATE USER regress_merge_none;
--#
-- source: merge.sql:9
DROP TABLE IF EXISTS target;
--#
-- source: merge.sql:10
DROP TABLE IF EXISTS source;
--#
-- source: merge.sql:11
CREATE TABLE target (tid integer, balance integer)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:13
CREATE TABLE source (sid integer, delta integer) 
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:15
INSERT INTO target VALUES (1, 10);
--#
-- source: merge.sql:16
INSERT INTO target VALUES (2, 20);
--#
-- source: merge.sql:17
INSERT INTO target VALUES (3, 30);
--#
-- source: merge.sql:18
SELECT t.ctid is not null as matched, t.*, s.* FROM source s FULL OUTER JOIN target t ON s.sid = t.tid ORDER BY t.tid, s.sid;
--#
-- source: merge.sql:20
ALTER TABLE target OWNER TO regress_merge_privs;
--#
-- source: merge.sql:21
ALTER TABLE source OWNER TO regress_merge_privs;
--#
-- source: merge.sql:23
CREATE TABLE target2 (tid integer, balance integer)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:25
CREATE TABLE source2 (sid integer, delta integer)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:28
ALTER TABLE target2 OWNER TO regress_merge_no_privs;
--#
-- source: merge.sql:29
ALTER TABLE source2 OWNER TO regress_merge_no_privs;
--#
-- source: merge.sql:31
GRANT INSERT ON target TO regress_merge_no_privs;
--#
-- source: merge.sql:33
SET SESSION AUTHORIZATION regress_merge_privs;
--#
-- source: merge.sql:35
EXPLAIN (COSTS OFF)
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	DELETE;
--#
-- source: merge.sql:45
MERGE INTO target t RANDOMWORD
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	UPDATE SET balance = 0;
--#
-- source: merge.sql:51
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	INSERT DEFAULT VALUES;
--#
-- source: merge.sql:57
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED BY SOURCE THEN
	INSERT DEFAULT VALUES;
--#
-- source: merge.sql:63
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT INTO target DEFAULT VALUES;
--#
-- source: merge.sql:69
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT VALUES (1,1), (2,2);
--#
-- source: merge.sql:75
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT SELECT (1, 1);
--#
-- source: merge.sql:81
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	UPDATE SET balance = 0;
--#
-- source: merge.sql:87
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED BY TARGET THEN
	UPDATE SET balance = 0;
--#
-- source: merge.sql:93
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	UPDATE target SET balance = 0;
--#
-- source: merge.sql:99
MERGE INTO target
USING target
ON tid = tid
WHEN MATCHED THEN DO NOTHING;
--#
-- source: merge.sql:104
WITH foo AS (
  MERGE INTO target USING source ON (true)
  WHEN MATCHED THEN DELETE
) SELECT * FROM foo;
--#
-- source: merge.sql:116
CREATE MATERIALIZED VIEW mv AS SELECT * FROM target;
--#
-- source: merge.sql:117
MERGE INTO mv t
USING source s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT DEFAULT VALUES;
--#
-- source: merge.sql:122
DROP MATERIALIZED VIEW mv;
--#
-- source: merge.sql:126
SET SESSION AUTHORIZATION regress_merge_none;
--#
-- source: merge.sql:127
MERGE INTO target
USING (SELECT 1)
ON true
WHEN MATCHED THEN
	DO NOTHING;
--#
-- source: merge.sql:134
MERGE INTO target
USING source2
ON target.tid = source2.sid
WHEN MATCHED THEN
	UPDATE SET balance = 0;
--#
-- source: merge.sql:141
SET SESSION AUTHORIZATION regress_merge_no_privs;
--#
-- source: merge.sql:149
GRANT UPDATE ON target2 TO regress_merge_privs;
--#
-- source: merge.sql:152
MERGE INTO target2
USING source
ON target2.tid = source.sid
WHEN MATCHED THEN
	DELETE;
--#
-- source: merge.sql:158
MERGE INTO target2
USING source
ON target2.tid = source.sid
WHEN NOT MATCHED THEN
	INSERT DEFAULT VALUES;
--#
-- source: merge.sql:166
MERGE INTO target t
USING (SELECT * FROM source WHERE t.tid > sid) s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT DEFAULT VALUES;
--#
-- source: merge.sql:176
MERGE INTO target
USING source
ON target.tid = source.sid
WHEN MATCHED THEN
	UPDATE SET balance = 0;
--#
-- source: merge.sql:182
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	UPDATE SET balance = 0;
--#
-- source: merge.sql:187
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	DELETE;
--#
-- source: merge.sql:193
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT DEFAULT VALUES;
--#
-- source: merge.sql:201
INSERT INTO source VALUES (4, 40);
--#
-- source: merge.sql:202
SELECT * FROM source ORDER BY sid;
--#
-- source: merge.sql:203
SELECT * FROM target ORDER BY tid;
--#
-- source: merge.sql:205
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	DO NOTHING;
--#
-- source: merge.sql:231
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED BY SOURCE THEN
	DELETE
WHEN NOT MATCHED BY TARGET THEN
	INSERT VALUES (s.sid, s.delta)
RETURNING merge_action(), old, new, t.*;
--#
-- source: merge.sql:243
INSERT INTO target SELECT generate_series(1000,2500), 0;
--#
-- source: merge.sql:244
ALTER TABLE target ADD PRIMARY KEY (tid);
--#
-- source: merge.sql:245
ANALYZE target;
--#
-- source: merge.sql:247
EXPLAIN (COSTS OFF)
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	UPDATE SET balance = 0;
--#
-- source: merge.sql:259
EXPLAIN (COSTS OFF)
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT VALUES (4, NULL);
--#
-- source: merge.sql:265
DELETE FROM target WHERE tid > 100;
--#
-- source: merge.sql:269
INSERT INTO source VALUES (2, 5);
--#
-- source: merge.sql:270
INSERT INTO source VALUES (3, 20);
--#
-- source: merge.sql:295
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	DO NOTHING;
--#
-- source: merge.sql:304
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT VALUES (4, NULL);
--#
-- source: merge.sql:333
DELETE FROM source WHERE sid = 2;
--#
-- source: merge.sql:350
DELETE FROM source WHERE sid = 4;
--#
-- source: merge.sql:356
alter table target drop CONSTRAINT target_pkey;
--#
-- source: merge.sql:357
alter table target alter column tid drop not null;
--#
-- source: merge.sql:361
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT VALUES (4, 4)
WHEN MATCHED THEN
	UPDATE SET balance = 0;
--#
-- source: merge.sql:373
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	UPDATE SET balance = 0
WHEN NOT MATCHED THEN
	INSERT VALUES (4, 4);
--#
-- source: merge.sql:386
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	UPDATE SET balance = t.balance + s.delta;
--#
-- source: merge.sql:396
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT VALUES (s.sid, s.delta);
--#
-- source: merge.sql:405
INSERT INTO source VALUES (5, 50);
--#
-- source: merge.sql:419
DELETE FROM source WHERE sid = 5;
--#
-- source: merge.sql:423
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT (tid, balance) VALUES (s.sid, s.delta);
--#
-- source: merge.sql:432
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT (tid, balance) VALUES (t.tid, s.delta);
--#
-- source: merge.sql:440
MERGE INTO target t
USING source AS s
ON (SELECT true)
WHEN NOT MATCHED THEN
	INSERT (tid, balance) VALUES (t.tid, s.delta);
--#
-- source: merge.sql:450
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN
	UPDATE SET balance = t.balance + s.delta
WHEN NOT MATCHED THEN
	INSERT VALUES (s.sid, s.delta);
--#
-- source: merge.sql:462
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED THEN  
	DELETE
WHEN MATCHED THEN
	UPDATE SET balance = t.balance - s.delta;
--#
-- source: merge.sql:472
CREATE TABLE wq_target (tid integer not null, balance integer DEFAULT -1)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:474
CREATE TABLE wq_source (balance integer, sid integer)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:477
INSERT INTO wq_source (sid, balance) VALUES (1, 100);
--#
-- source: merge.sql:481
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT (tid) VALUES (s.sid);
--#
-- source: merge.sql:485
SELECT * FROM wq_target;
--#
-- source: merge.sql:489
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN NOT MATCHED AND FALSE THEN
	INSERT (tid) VALUES (s.sid);
--#
-- source: merge.sql:496
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN NOT MATCHED AND s.balance <> 100 THEN
	INSERT (tid) VALUES (s.sid);
--#
-- source: merge.sql:504
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN NOT MATCHED AND s.balance = 100 THEN
	INSERT (tid) VALUES (s.sid);
--#
-- source: merge.sql:513
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN NOT MATCHED AND t.balance = 100 THEN
	INSERT (tid) VALUES (s.sid);
--#
-- source: merge.sql:527
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN NOT MATCHED BY SOURCE AND s.balance = 100 THEN
	DELETE;
--#
-- source: merge.sql:532
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN NOT MATCHED BY SOURCE AND t.balance = 100 THEN
    DELETE;
--#
-- source: merge.sql:538
SELECT * FROM wq_source;
--#
-- source: merge.sql:539
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN MATCHED AND s.balance = 100 THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:545
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN MATCHED AND t.balance = 100 THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:552
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN MATCHED AND t.balance = 99 AND s.balance > 100 THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:558
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN MATCHED AND t.balance = 99 AND s.balance = 100 THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:565
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN MATCHED AND t.balance = 99 OR s.balance > 100 THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:571
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN MATCHED AND t.balance = 199 OR s.balance > 100 THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:579
MERGE INTO wq_target t
USING wq_source s ON (t.tid = s.sid)
WHEN matched and t = s or t.tid = s.sid THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:587
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN MATCHED AND t.balance > (SELECT max(balance) FROM target) THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:593
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN MATCHED AND t.xmin = t.xmax THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:598
MERGE INTO wq_target t
USING wq_source s ON t.tid = s.sid
WHEN MATCHED AND t.tableoid >= 0 THEN
	UPDATE SET balance = t.balance + s.balance;
--#
-- source: merge.sql:604
DROP TABLE wq_target, wq_source;
--#
-- source: merge.sql:607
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
-- source: merge.sql:635
CREATE TRIGGER merge_bsi BEFORE INSERT ON target FOR EACH STATEMENT EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:636
CREATE TRIGGER merge_bsu BEFORE UPDATE ON target FOR EACH STATEMENT EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:637
CREATE TRIGGER merge_bsd BEFORE DELETE ON target FOR EACH STATEMENT EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:638
CREATE TRIGGER merge_asi AFTER INSERT ON target FOR EACH STATEMENT EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:639
CREATE TRIGGER merge_asu AFTER UPDATE ON target FOR EACH STATEMENT EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:640
CREATE TRIGGER merge_asd AFTER DELETE ON target FOR EACH STATEMENT EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:641
CREATE TRIGGER merge_bri BEFORE INSERT ON target FOR EACH ROW EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:642
CREATE TRIGGER merge_bru BEFORE UPDATE ON target FOR EACH ROW EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:643
CREATE TRIGGER merge_brd BEFORE DELETE ON target FOR EACH ROW EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:644
CREATE TRIGGER merge_ari AFTER INSERT ON target FOR EACH ROW EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:645
CREATE TRIGGER merge_aru AFTER UPDATE ON target FOR EACH ROW EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:646
CREATE TRIGGER merge_ard AFTER DELETE ON target FOR EACH ROW EXECUTE PROCEDURE merge_trigfunc ();
--#
-- source: merge.sql:650
UPDATE target SET balance = 0 WHERE tid = 3;
--#
-- source: merge.sql:652
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED AND t.balance > s.delta THEN
	UPDATE SET balance = t.balance - s.delta
WHEN MATCHED THEN
	DELETE
WHEN NOT MATCHED THEN
	INSERT VALUES (s.sid, s.delta);
--#
-- source: merge.sql:666
DELETE FROM SOURCE WHERE sid = 2;
--#
-- source: merge.sql:667
MERGE INTO target t
USING source AS s
ON t.tid = s.sid
WHEN MATCHED AND t.balance > s.delta THEN
    UPDATE SET balance = t.balance - s.delta
WHEN MATCHED THEN
	UPDATE SET balance = 0
WHEN NOT MATCHED THEN
    INSERT VALUES (s.sid, s.delta)
WHEN NOT MATCHED BY SOURCE AND tid = 1 THEN
	UPDATE SET balance = 0
WHEN NOT MATCHED BY SOURCE THEN
	DELETE
RETURNING merge_action(), old, new, t.*;
--#
-- source: merge.sql:685
create or replace function skip_merge_op() returns trigger
language plpgsql as
$$
BEGIN
	RETURN NULL;
END;
$$;
--#
-- source: merge.sql:693
SELECT * FROM target full outer join source on (sid = tid);
--#
-- source: merge.sql:694
create trigger merge_skip BEFORE INSERT OR UPDATE or DELETE
  ON target FOR EACH ROW EXECUTE FUNCTION skip_merge_op();
--#
-- source: merge.sql:715
SELECT * FROM target FULL OUTER JOIN source ON (sid = tid);
--#
-- source: merge.sql:716
DROP TRIGGER merge_skip ON target;
--#
-- source: merge.sql:717
DROP FUNCTION skip_merge_op();
--#
-- source: merge.sql:735
MERGE INTO target t
USING (SELECT 9 AS sid, 57 AS delta) AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT (tid, balance) VALUES (s.sid, s.delta);
--#
-- source: merge.sql:745
MERGE INTO target t
USING (SELECT sid, delta FROM source WHERE delta > 0) AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT (tid, balance) VALUES (s.sid, s.delta);
--#
-- source: merge.sql:754
MERGE INTO target t
USING (SELECT sid, delta as newname FROM source WHERE delta > 0) AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT (tid, balance) VALUES (s.sid, s.newname);
--#
-- source: merge.sql:764
MERGE INTO target t1
USING target t2
ON t1.tid = t2.tid
WHEN MATCHED THEN
	UPDATE SET balance = t1.balance + t2.balance
WHEN NOT MATCHED THEN
	INSERT VALUES (t2.tid, t2.balance);
--#
-- source: merge.sql:775
MERGE INTO target t
USING (SELECT tid as sid, balance as delta FROM target WHERE balance > 0) AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT (tid, balance) VALUES (s.sid, s.delta);
--#
-- source: merge.sql:784
MERGE INTO target t
USING
(SELECT sid, max(delta) AS delta
 FROM source
 GROUP BY sid
 HAVING count(*) = 1
 ORDER BY sid ASC) AS s
ON t.tid = s.sid
WHEN NOT MATCHED THEN
	INSERT (tid, balance) VALUES (s.sid, s.delta);
--#
-- source: merge.sql:799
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
-- source: merge.sql:817
SELECT merge_func(3, 4);
--#
-- source: merge.sql:823
prepare foom as merge into target t using (select 1 as sid) s on (t.tid = s.sid) when matched then update set balance = 1;
--#
-- source: merge.sql:824
execute foom;
--#
-- source: merge.sql:829
PREPARE foom2 (integer, integer) AS
MERGE INTO target t
USING (SELECT 1) s
ON t.tid = $1
WHEN MATCHED THEN
UPDATE SET balance = $2;
--#
-- source: merge.sql:836
execute foom2 (1, 1);
--#
-- source: merge.sql:842
CREATE TABLE sq_target (tid integer NOT NULL, balance integer)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:844
CREATE TABLE sq_source (delta integer, sid integer, balance integer DEFAULT 0)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:847
INSERT INTO sq_target(tid, balance) VALUES (1,100), (2,200), (3,300);
--#
-- source: merge.sql:848
INSERT INTO sq_source(sid, delta) VALUES (1,10), (2,20), (4,40);
--#
-- source: merge.sql:851
MERGE INTO sq_target t
USING (SELECT * FROM sq_source) s
ON tid = sid
WHEN MATCHED AND t.balance > delta THEN
	UPDATE SET balance = t.balance + delta;
--#
-- source: merge.sql:856
SELECT * FROM sq_target;
--#
-- source: merge.sql:860
CREATE VIEW v AS SELECT * FROM sq_source WHERE sid < 2;
--#
-- source: merge.sql:863
MERGE INTO sq_target
USING v
ON tid = sid
WHEN MATCHED THEN
    UPDATE SET balance = v.balance + delta;
--#
-- source: merge.sql:873
MERGE INTO sq_target
USING v
ON tid = sid
WHEN MATCHED AND tid >= 2 THEN
    UPDATE SET balance = balance + delta
WHEN NOT MATCHED THEN
	INSERT (balance, tid) VALUES (balance + delta, sid)
WHEN MATCHED AND tid < 2 THEN
	DELETE;
--#
-- source: merge.sql:885
INSERT INTO sq_source (sid, balance, delta) VALUES (-1, -1, -10);
--#
-- source: merge.sql:886
MERGE INTO sq_target t
USING v
ON tid = sid
WHEN MATCHED AND tid >= 2 THEN
    UPDATE SET balance = t.balance + delta
WHEN NOT MATCHED THEN
	INSERT (balance, tid) VALUES (balance + delta, sid)
WHEN MATCHED AND tid < 2 THEN
	DELETE;
--#
-- source: merge.sql:901
WITH targq AS (
	SELECT * FROM v
)
MERGE INTO sq_target t
USING v
ON tid = sid
WHEN MATCHED AND tid >= 2 THEN
    UPDATE SET balance = t.balance + delta
WHEN NOT MATCHED THEN
	INSERT (balance, tid) VALUES (balance + delta, sid)
WHEN MATCHED AND tid < 2 THEN
	DELETE;
--#
-- source: merge.sql:916
SELECT * FROM sq_source ORDER BY sid;
--#
-- source: merge.sql:917
SELECT * FROM sq_target ORDER BY tid;
--#
-- source: merge.sql:920
CREATE TABLE merge_actions(action text, abbrev text);
--#
-- source: merge.sql:921
INSERT INTO merge_actions VALUES ('INSERT', 'ins'), ('UPDATE', 'upd'), ('DELETE', 'del');
--#
-- source: merge.sql:922
MERGE INTO sq_target t
USING sq_source s
ON tid = sid
WHEN MATCHED AND tid >= 2 THEN
    UPDATE SET balance = t.balance + delta
WHEN NOT MATCHED THEN
    INSERT (balance, tid) VALUES (balance + delta, sid)
WHEN MATCHED AND tid < 2 THEN
    DELETE
RETURNING (SELECT abbrev FROM merge_actions
            WHERE action = merge_action()) AS action,
          old.tid AS old_tid, old.balance AS old_balance,
          new.tid AS new_tid, new.balance AS new_balance,
          (SELECT new.balance - old.balance AS delta_balance), t.*,
          CASE merge_action()
              WHEN 'INSERT' THEN 'Inserted '||t
              WHEN 'UPDATE' THEN 'Added '||delta||' to balance'
              WHEN 'DELETE' THEN 'Removed '||t
          END AS description;
--#
-- source: merge.sql:944
SELECT merge_action() FROM sq_target;
--#
-- source: merge.sql:945
UPDATE sq_target SET balance = balance + 1 RETURNING merge_action();
--#
-- source: merge.sql:948
CREATE TABLE sq_target_merge_log (tid integer NOT NULL, last_change text);
--#
-- source: merge.sql:949
INSERT INTO sq_target_merge_log VALUES (1, 'Original value');
--#
-- source: merge.sql:951
WITH m AS (
    MERGE INTO sq_target t
    USING sq_source s
    ON tid = sid
    WHEN MATCHED AND tid >= 2 THEN
        UPDATE SET balance = t.balance + delta
    WHEN NOT MATCHED THEN
        INSERT (balance, tid) VALUES (balance + delta, sid)
    WHEN MATCHED AND tid < 2 THEN
        DELETE
    RETURNING merge_action() AS action, old AS old_data, new AS new_data, t.*,
              CASE merge_action()
                  WHEN 'INSERT' THEN 'Inserted '||t
                  WHEN 'UPDATE' THEN 'Added '||delta||' to balance'
                  WHEN 'DELETE' THEN 'Removed '||t
              END AS description
), m2 AS (
    MERGE INTO sq_target_merge_log l
    USING m
    ON l.tid = m.tid
    WHEN MATCHED THEN
        UPDATE SET last_change = description
    WHEN NOT MATCHED THEN
        INSERT VALUES (m.tid, description)
    RETURNING m.*, merge_action() AS log_action, old AS old_log, new AS new_log, l.*
)
SELECT * FROM m2;
--#
-- source: merge.sql:978
SELECT * FROM sq_target_merge_log ORDER BY tid;
--#
-- source: merge.sql:999
CREATE FUNCTION merge_into_sq_target(sid int, balance int, delta int,
                                     OUT action text, OUT tid int, OUT new_balance int)
LANGUAGE sql AS
$$
    MERGE INTO sq_target t
    USING (VALUES ($1, $2, $3)) AS v(sid, balance, delta)
    ON tid = v.sid
    WHEN MATCHED AND tid >= 2 THEN
        UPDATE SET balance = t.balance + v.delta
    WHEN NOT MATCHED THEN
        INSERT (balance, tid) VALUES (v.balance + v.delta, v.sid)
    WHEN MATCHED AND tid < 2 THEN
        DELETE
    RETURNING merge_action(), t.*;
$$;
--#
-- source: merge.sql:1014
SELECT m.*
FROM (VALUES (1, 0, 0), (3, 0, 20), (4, 100, 10)) AS v(sid, balance, delta),
LATERAL (SELECT action, tid, new_balance FROM merge_into_sq_target(sid, balance, delta)) m;
--#
-- source: merge.sql:1021
CREATE FUNCTION merge_sq_source_into_sq_target()
RETURNS TABLE (action text, tid int, balance int)
LANGUAGE sql AS
$$
    MERGE INTO sq_target t
    USING sq_source s
    ON tid = sid
    WHEN MATCHED AND tid >= 2 THEN
        UPDATE SET balance = t.balance + delta
    WHEN NOT MATCHED THEN
        INSERT (balance, tid) VALUES (balance + delta, sid)
    WHEN MATCHED AND tid < 2 THEN
        DELETE
    RETURNING merge_action(), t.*;
$$;
--#
-- source: merge.sql:1036
SELECT * FROM merge_sq_source_into_sq_target();
--#
-- source: merge.sql:1041
CREATE FUNCTION merge_into_sq_target(sid int, balance int, delta int,
                                     OUT r_action text, OUT r_tid int, OUT r_balance int)
LANGUAGE plpgsql AS
$$
BEGIN
    MERGE INTO sq_target t
    USING (VALUES ($1, $2, $3)) AS v(sid, balance, delta)
    ON tid = v.sid
    WHEN MATCHED AND tid >= 2 THEN
        UPDATE SET balance = t.balance + v.delta
    WHEN NOT MATCHED THEN
        INSERT (balance, tid) VALUES (v.balance + v.delta, v.sid)
    WHEN MATCHED AND tid < 2 THEN
        DELETE
    RETURNING merge_action(), t.* INTO r_action, r_tid, r_balance;
END;
$$;
--#
-- source: merge.sql:1058
SELECT m.*
FROM (VALUES (1, 0, 0), (3, 0, 20), (4, 100, 10)) AS v(sid, balance, delta),
LATERAL (SELECT r_action, r_tid, r_balance FROM merge_into_sq_target(sid, balance, delta)) m;
--#
-- source: merge.sql:1064
CREATE TABLE ex_mtarget (a int, b int)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1066
CREATE TABLE ex_msource (a int, b int)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1068
INSERT INTO ex_mtarget SELECT i, i*10 FROM generate_series(1,100,2) i;
--#
-- source: merge.sql:1069
INSERT INTO ex_msource SELECT i, i*10 FROM generate_series(1,100,1) i;
--#
-- source: merge.sql:1071
CREATE FUNCTION explain_merge(query text) RETURNS SETOF text
LANGUAGE plpgsql AS
$$
DECLARE ln text;
BEGIN
    FOR ln IN
        EXECUTE 'explain (analyze, timing off, summary off, costs off, buffers off) ' ||
		  query
    LOOP
        ln := regexp_replace(ln, '(Memory( Usage)?|Buckets|Batches): \S*',  '\1: xxx', 'g');
        RETURN NEXT ln;
    END LOOP;
END;
$$;
--#
-- source: merge.sql:1087
SELECT explain_merge('
MERGE INTO ex_mtarget t USING ex_msource s ON t.a = s.a
WHEN MATCHED THEN
	UPDATE SET b = t.b + 1');
--#
-- source: merge.sql:1093
SELECT explain_merge('
MERGE INTO ex_mtarget t USING ex_msource s ON t.a = s.a
WHEN MATCHED AND t.a < 10 THEN
	UPDATE SET b = t.b + 1');
--#
-- source: merge.sql:1099
SELECT explain_merge('
MERGE INTO ex_mtarget t USING ex_msource s ON t.a = s.a
WHEN MATCHED AND t.a < 10 THEN
	UPDATE SET b = t.b + 1
WHEN MATCHED AND t.a >= 10 AND t.a <= 20 THEN
	DELETE');
--#
-- source: merge.sql:1107
SELECT explain_merge('
MERGE INTO ex_mtarget t USING ex_msource s ON t.a = s.a
WHEN NOT MATCHED AND s.a < 10 THEN
	INSERT VALUES (a, b)');
--#
-- source: merge.sql:1113
SELECT explain_merge('
MERGE INTO ex_mtarget t USING ex_msource s ON t.a = s.a
WHEN MATCHED AND t.a < 10 THEN
	UPDATE SET b = t.b + 1
WHEN MATCHED AND t.a >= 30 AND t.a <= 40 THEN
	DELETE
WHEN NOT MATCHED AND s.a < 20 THEN
	INSERT VALUES (a, b)');
--#
-- source: merge.sql:1123
SELECT explain_merge('
MERGE INTO ex_mtarget t USING ex_msource s ON t.a = s.a
WHEN NOT MATCHED BY SOURCE and t.a < 10 THEN
	DELETE');
--#
-- source: merge.sql:1129
SELECT explain_merge('
MERGE INTO ex_mtarget t USING ex_msource s ON t.a = s.a
WHEN NOT MATCHED BY SOURCE AND t.a < 10 THEN
	DELETE
WHEN NOT MATCHED BY TARGET AND s.a < 20 THEN
	INSERT VALUES (a, b)');
--#
-- source: merge.sql:1137
SELECT explain_merge('
MERGE INTO ex_mtarget t USING ex_msource s ON t.a = s.a AND t.a < -1000
WHEN MATCHED AND t.a < 10 THEN
	DO NOTHING');
--#
-- source: merge.sql:1142
DROP TABLE ex_msource, ex_mtarget;
--#
-- source: merge.sql:1143
DROP FUNCTION explain_merge(text);
--#
-- source: merge.sql:1146
CREATE TABLE src (a int, b int, c int, d int);
--#
-- source: merge.sql:1147
CREATE TABLE tgt (a int, b int, c int, d int);
--#
-- source: merge.sql:1148
CREATE TABLE ref (ab int, cd int);
--#
-- source: merge.sql:1150
EXPLAIN (verbose, costs off)
MERGE INTO tgt t
USING (SELECT *, (SELECT count(*) FROM ref r
                   WHERE r.ab = s.a + s.b
                     AND r.cd = s.c - s.d) cnt
         FROM src s) s
ON t.a = s.a AND t.b < s.cnt
WHEN MATCHED AND t.c > s.cnt THEN
  UPDATE SET (b, c) = (SELECT s.b, s.cnt);
--#
-- source: merge.sql:1160
DROP TABLE src, tgt, ref;
--#
-- source: merge.sql:1164
MERGE INTO sq_target t
USING v
ON tid = sid
WHEN MATCHED THEN
    UPDATE SET balance = (SELECT count(*) FROM sq_target);
--#
-- source: merge.sql:1169
SELECT * FROM sq_target WHERE tid = 1;
--#
-- source: merge.sql:1173
MERGE INTO sq_target t
USING v
ON tid = sid
WHEN MATCHED AND (SELECT count(*) > 0 FROM sq_target) THEN
    UPDATE SET balance = 42;
--#
-- source: merge.sql:1182
MERGE INTO sq_target t
USING v
ON tid = sid AND (SELECT count(*) > 0 FROM sq_target)
WHEN MATCHED THEN
    UPDATE SET balance = 42;
--#
-- source: merge.sql:1190
DROP TABLE sq_target, sq_target_merge_log, sq_source CASCADE;
--#
-- source: merge.sql:1192
CREATE TABLE pa_target (tid integer, balance float, val text)
	PARTITION BY LIST (tid);
--#
-- source: merge.sql:1195
CREATE TABLE part1 PARTITION OF pa_target FOR VALUES IN (1,4)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1197
CREATE TABLE part2 PARTITION OF pa_target FOR VALUES IN (2,5,6)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1199
CREATE TABLE part3 PARTITION OF pa_target FOR VALUES IN (3,8,9)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1201
CREATE TABLE part4 PARTITION OF pa_target DEFAULT
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1204
CREATE TABLE pa_source (sid integer, delta float);
--#
-- source: merge.sql:1206
INSERT INTO pa_source SELECT id, id * 10  FROM generate_series(1,14) AS id;
--#
-- source: merge.sql:1208
INSERT INTO pa_target SELECT id, id * 100, 'initial' FROM generate_series(1,15,2) AS id;
--#
-- source: merge.sql:1212
MERGE INTO pa_target t
  USING pa_source s
  ON t.tid = s.sid
  WHEN MATCHED THEN
    UPDATE SET balance = balance + delta, val = val || ' updated by merge'
  WHEN NOT MATCHED THEN
    INSERT VALUES (sid, delta, 'inserted by merge')
  WHEN NOT MATCHED BY SOURCE THEN
    UPDATE SET val = val || ' not matched by source';
--#
-- source: merge.sql:1221
SELECT * FROM pa_target ORDER BY tid, val;
--#
-- source: merge.sql:1226
MERGE INTO pa_target t
  USING pa_source s
  ON t.tid = s.sid AND tid = 1
  WHEN MATCHED THEN
    UPDATE SET balance = balance + delta, val = val || ' updated by merge'
  WHEN NOT MATCHED THEN
    INSERT VALUES (sid, delta, 'inserted by merge')
  WHEN NOT MATCHED BY SOURCE THEN
    UPDATE SET val = val || ' not matched by source';
--#
-- source: merge.sql:1240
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
    INSERT VALUES (sid, delta, 'inserted by merge')
  WHEN NOT MATCHED BY SOURCE THEN
    UPDATE SET tid = 1, val = val || ' not matched by source';
IF FOUND THEN
  GET DIAGNOSTICS result := ROW_COUNT;
END IF;
RETURN result;
END;
$$;
--#
-- source: merge.sql:1259
SELECT merge_func();
--#
-- source: merge.sql:1265
MERGE INTO pa_target t
  USING pa_source s
  ON t.tid = s.sid AND t.tid = 1
  WHEN MATCHED THEN
    UPDATE SET tid = tid + 1, balance = balance + delta, val = val || ' updated by merge'
  RETURNING merge_action(), old, new, t.*;
--#
-- source: merge.sql:1271
SELECT * FROM pa_target ORDER BY tid;
--#
-- source: merge.sql:1276
TRUNCATE pa_target;
--#
-- source: merge.sql:1277
MERGE INTO pa_target t
  USING (VALUES (10, 100)) AS s(sid, delta)
  ON t.tid = s.sid
  WHEN NOT MATCHED THEN
    INSERT VALUES (1, 10, 'inserted by merge')
  WHEN MATCHED THEN
    DO NOTHING;
--#
-- source: merge.sql:1287
DROP TABLE pa_target CASCADE;
--#
-- source: merge.sql:1294
CREATE TABLE part1 (tid integer, balance float, val text)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1296
CREATE TABLE part2 (balance float, tid integer, val text)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1298
CREATE TABLE part3 (tid integer, balance float, val text)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1300
CREATE TABLE part4 (extraid text, tid integer, balance float, val text)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1302
ALTER TABLE part4 DROP COLUMN extraid;
--#
-- source: merge.sql:1304
ALTER TABLE pa_target ATTACH PARTITION part1 FOR VALUES IN (1,4);
--#
-- source: merge.sql:1305
ALTER TABLE pa_target ATTACH PARTITION part2 FOR VALUES IN (2,5,6);
--#
-- source: merge.sql:1306
ALTER TABLE pa_target ATTACH PARTITION part3 FOR VALUES IN (3,8,9);
--#
-- source: merge.sql:1307
ALTER TABLE pa_target ATTACH PARTITION part4 DEFAULT;
--#
-- source: merge.sql:1336
MERGE INTO pa_target t
  USING pa_source s
  ON t.tid = s.sid AND tid IN (1, 5)
  WHEN MATCHED AND tid % 5 = 0 THEN DELETE
  WHEN MATCHED THEN
    UPDATE SET balance = balance + delta, val = val || ' updated by merge'
  WHEN NOT MATCHED THEN
    INSERT VALUES (sid, delta, 'inserted by merge')
  WHEN NOT MATCHED BY SOURCE THEN
    UPDATE SET val = val || ' not matched by source';
--#
-- source: merge.sql:1373
CREATE FUNCTION trig_fn() RETURNS trigger LANGUAGE plpgsql AS
  $$ BEGIN RETURN NULL; END; $$;
--#
-- source: merge.sql:1375
CREATE TRIGGER del_trig BEFORE DELETE ON pa_target
  FOR EACH ROW EXECUTE PROCEDURE trig_fn();
--#
-- source: merge.sql:1401
CREATE TRIGGER ins_trig BEFORE INSERT ON pa_target
  FOR EACH ROW EXECUTE PROCEDURE trig_fn();
--#
-- source: merge.sql:1425
ALTER TABLE pa_target ENABLE ROW LEVEL SECURITY;
--#
-- source: merge.sql:1426
ALTER TABLE pa_target FORCE ROW LEVEL SECURITY;
--#
-- source: merge.sql:1427
CREATE POLICY pa_target_pol ON pa_target USING (tid != 0);
--#
-- source: merge.sql:1428
MERGE INTO pa_target t
  USING pa_source s
  ON t.tid = s.sid AND t.tid IN (1,2,3,4)
  WHEN MATCHED THEN
    UPDATE SET tid = tid - 1;
--#
-- source: merge.sql:1437
MERGE INTO pa_target t
  USING (SELECT true AS c OFFSET 0) s ON t.tid IS NULL
  WHEN MATCHED THEN
    UPDATE SET val = (SELECT NULL WHERE s.c)
  WHEN NOT MATCHED THEN
    INSERT VALUES (1, 0, 'subplan test');
--#
-- source: merge.sql:1443
SELECT * FROM pa_target WHERE val = 'subplan test';
--#
-- source: merge.sql:1446
DROP TABLE pa_source;
--#
-- source: merge.sql:1450
CREATE TABLE pa_target (logts timestamp, tid integer, balance float, val text)
	PARTITION BY RANGE (logts);
--#
-- source: merge.sql:1453
CREATE TABLE part_m01 PARTITION OF pa_target
	FOR VALUES FROM ('2017-01-01') TO ('2017-02-01')
	PARTITION BY LIST (tid);
--#
-- source: merge.sql:1456
CREATE TABLE part_m01_odd PARTITION OF part_m01
	FOR VALUES IN (1,3,5,7,9) WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1458
CREATE TABLE part_m01_even PARTITION OF part_m01
	FOR VALUES IN (2,4,6,8) WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1460
CREATE TABLE part_m02 PARTITION OF pa_target
	FOR VALUES FROM ('2017-02-01') TO ('2017-03-01')
	PARTITION BY LIST (tid);
--#
-- source: merge.sql:1463
CREATE TABLE part_m02_odd PARTITION OF part_m02
	FOR VALUES IN (1,3,5,7,9) WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1465
CREATE TABLE part_m02_even PARTITION OF part_m02
	FOR VALUES IN (2,4,6,8) WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1468
CREATE TABLE pa_source (sid integer, delta float)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1473
INSERT INTO pa_target SELECT '2017-01-31', id, id * 100, 'initial' FROM generate_series(1,9,3) AS id;
--#
-- source: merge.sql:1474
INSERT INTO pa_target SELECT '2017-02-28', id, id * 100, 'initial' FROM generate_series(2,9,3) AS id;
--#
-- source: merge.sql:1478
MERGE INTO pa_target t
  USING (SELECT '2017-01-15' AS slogts, * FROM pa_source WHERE sid < 10) s
  ON t.tid = s.sid
  WHEN MATCHED THEN
    UPDATE SET balance = balance + delta, val = val || ' updated by merge'
  WHEN NOT MATCHED THEN
    INSERT VALUES (slogts::timestamp, sid, delta, 'inserted by merge')
  RETURNING merge_action(), old, new, t.*;
--#
-- source: merge.sql:1494
CREATE TABLE pa_target (tid integer PRIMARY KEY) PARTITION BY LIST (tid);
--#
-- source: merge.sql:1495
CREATE TABLE pa_targetp PARTITION OF pa_target DEFAULT;
--#
-- source: merge.sql:1496
CREATE TABLE pa_source (sid integer);
--#
-- source: merge.sql:1498
INSERT INTO pa_source VALUES (1), (2);
--#
-- source: merge.sql:1500
EXPLAIN (VERBOSE, COSTS OFF)
MERGE INTO pa_target t USING pa_source s ON t.tid = s.sid
  WHEN NOT MATCHED THEN INSERT VALUES (s.sid);
--#
-- source: merge.sql:1504
MERGE INTO pa_target t USING pa_source s ON t.tid = s.sid
  WHEN NOT MATCHED THEN INSERT VALUES (s.sid);
--#
-- source: merge.sql:1507
TABLE pa_target;
--#
-- source: merge.sql:1512
DROP TABLE pa_targetp;
--#
-- source: merge.sql:1526
CREATE TABLE cj_target (tid integer, balance float, val text)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1528
CREATE TABLE cj_source1 (sid1 integer, scat integer, delta integer)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1530
CREATE TABLE cj_source2 (sid2 integer, sval text)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1532
INSERT INTO cj_source1 VALUES (1, 10, 100);
--#
-- source: merge.sql:1533
INSERT INTO cj_source1 VALUES (1, 20, 200);
--#
-- source: merge.sql:1534
INSERT INTO cj_source1 VALUES (2, 20, 300);
--#
-- source: merge.sql:1535
INSERT INTO cj_source1 VALUES (3, 10, 400);
--#
-- source: merge.sql:1536
INSERT INTO cj_source2 VALUES (1, 'initial source2');
--#
-- source: merge.sql:1537
INSERT INTO cj_source2 VALUES (2, 'initial source2');
--#
-- source: merge.sql:1538
INSERT INTO cj_source2 VALUES (3, 'initial source2');
--#
-- source: merge.sql:1541
MERGE INTO cj_target t
USING cj_source1 s1
	INNER JOIN cj_source2 s2 ON sid1 = sid2
ON t.tid = sid1
WHEN NOT MATCHED THEN
	INSERT VALUES (sid1, delta, sval);
--#
-- source: merge.sql:1549
MERGE INTO cj_target t
USING cj_source2 s2
	INNER JOIN cj_source1 s1 ON sid1 = sid2 AND scat = 20
ON t.tid = sid1
WHEN NOT MATCHED THEN
	INSERT VALUES (sid2, delta, sval)
WHEN MATCHED THEN
	DELETE;
--#
-- source: merge.sql:1559
MERGE INTO cj_target t
USING cj_source2 s2
	INNER JOIN cj_source1 s1 ON sid1 = sid2
ON t.tid = sid1
WHEN NOT MATCHED THEN
	INSERT VALUES (sid2, delta + scat, sval)
WHEN MATCHED THEN
	UPDATE SET val = val || ' updated by merge';
--#
-- source: merge.sql:1568
MERGE INTO cj_target t
USING cj_source2 s2
	INNER JOIN cj_source1 s1 ON sid1 = sid2 AND scat = 20
ON t.tid = sid1
WHEN MATCHED THEN
	UPDATE SET val = val || ' ' || delta::text;
--#
-- source: merge.sql:1575
SELECT * FROM cj_target;
--#
-- source: merge.sql:1578
MERGE INTO cj_target t
USING (SELECT *, 'join input'::text AS phv FROM cj_source1) fj
	FULL JOIN cj_source2 fj2 ON fj.scat = fj2.sid2 * 10
ON t.tid = fj.scat
WHEN NOT MATCHED THEN
	INSERT (tid, balance, val) VALUES (fj.scat, fj.delta, fj.phv);
--#
-- source: merge.sql:1587
ALTER TABLE cj_source1 RENAME COLUMN sid1 TO sid;
--#
-- source: merge.sql:1588
ALTER TABLE cj_source2 RENAME COLUMN sid2 TO sid;
--#
-- source: merge.sql:1590
TRUNCATE cj_target;
--#
-- source: merge.sql:1592
MERGE INTO cj_target t
USING cj_source1 s1
	INNER JOIN cj_source2 s2 ON s1.sid = s2.sid
ON t.tid = s1.sid
WHEN NOT MATCHED THEN
	INSERT VALUES (s2.sid, delta, sval);
--#
-- source: merge.sql:1599
DROP TABLE cj_source2, cj_source1, cj_target;
--#
-- source: merge.sql:1602
CREATE TABLE fs_target (a int, b int, c text)
  WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1604
MERGE INTO fs_target t
USING generate_series(1,100,1) AS id
ON t.a = id
WHEN MATCHED THEN
	UPDATE SET b = b + id
WHEN NOT MATCHED THEN
	INSERT VALUES (id, -1);
--#
-- source: merge.sql:1612
MERGE INTO fs_target t
USING generate_series(1,100,2) AS id
ON t.a = id
WHEN MATCHED THEN
	UPDATE SET b = b + id, c = 'updated '|| id.*::text
WHEN NOT MATCHED THEN
	INSERT VALUES (id, -1, 'inserted ' || id.*::text);
--#
-- source: merge.sql:1620
SELECT count(*) FROM fs_target;
--#
-- source: merge.sql:1621
DROP TABLE fs_target;
--#
-- source: merge.sql:1627
CREATE TABLE measurement (
    city_id         int not null,
    logdate         date not null,
    peaktemp        int,
    unitsales       int
) WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1633
CREATE TABLE measurement_y2006m02 (
    CHECK ( logdate >= DATE '2006-02-01' AND logdate < DATE '2006-03-01' )
) INHERITS (measurement) WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1636
CREATE TABLE measurement_y2006m03 (
    CHECK ( logdate >= DATE '2006-03-01' AND logdate < DATE '2006-04-01' )
) INHERITS (measurement) WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1639
CREATE TABLE measurement_y2007m01 (
    filler          text,
    peaktemp        int,
    logdate         date not null,
    city_id         int not null,
    unitsales       int
    CHECK ( logdate >= DATE '2007-01-01' AND logdate < DATE '2007-02-01')
) WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1647
ALTER TABLE measurement_y2007m01 DROP COLUMN filler;
--#
-- source: merge.sql:1648
ALTER TABLE measurement_y2007m01 INHERIT measurement;
--#
-- source: merge.sql:1649
INSERT INTO measurement VALUES (0, '2005-07-21', 5, 15);
--#
-- source: merge.sql:1651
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
-- source: merge.sql:1670
CREATE TRIGGER insert_measurement_trigger
    BEFORE INSERT ON measurement
    FOR EACH ROW EXECUTE PROCEDURE measurement_insert_trigger();
--#
-- source: merge.sql:1673
INSERT INTO measurement VALUES (1, '2006-02-10', 35, 10);
--#
-- source: merge.sql:1674
INSERT INTO measurement VALUES (1, '2006-02-16', 45, 20);
--#
-- source: merge.sql:1675
INSERT INTO measurement VALUES (1, '2006-03-17', 25, 10);
--#
-- source: merge.sql:1676
INSERT INTO measurement VALUES (1, '2006-03-27', 15, 40);
--#
-- source: merge.sql:1677
INSERT INTO measurement VALUES (1, '2007-01-15', 10, 10);
--#
-- source: merge.sql:1678
INSERT INTO measurement VALUES (1, '2007-01-17', 10, 10);
--#
-- source: merge.sql:1680
SELECT tableoid::regclass, * FROM measurement ORDER BY city_id, logdate;
--#
-- source: merge.sql:1682
CREATE TABLE new_measurement (LIKE measurement) WITH (autovacuum_enabled=off);
--#
-- source: merge.sql:1683
INSERT INTO new_measurement VALUES (0, '2005-07-21', 25, 20);
--#
-- source: merge.sql:1684
INSERT INTO new_measurement VALUES (1, '2006-03-01', 20, 10);
--#
-- source: merge.sql:1685
INSERT INTO new_measurement VALUES (1, '2006-02-16', 50, 10);
--#
-- source: merge.sql:1686
INSERT INTO new_measurement VALUES (2, '2006-02-10', 20, 20);
--#
-- source: merge.sql:1687
INSERT INTO new_measurement VALUES (1, '2006-03-27', NULL, NULL);
--#
-- source: merge.sql:1688
INSERT INTO new_measurement VALUES (1, '2007-01-17', NULL, NULL);
--#
-- source: merge.sql:1689
INSERT INTO new_measurement VALUES (1, '2007-01-15', 5, NULL);
--#
-- source: merge.sql:1690
INSERT INTO new_measurement VALUES (1, '2007-01-16', 10, 10);
--#
-- source: merge.sql:1693
MERGE INTO ONLY measurement m
 USING new_measurement nm ON
      (m.city_id = nm.city_id and m.logdate=nm.logdate)
WHEN MATCHED AND nm.peaktemp IS NULL THEN DELETE
WHEN MATCHED THEN UPDATE
     SET peaktemp = greatest(m.peaktemp, nm.peaktemp),
        unitsales = m.unitsales + coalesce(nm.unitsales, 0)
WHEN NOT MATCHED THEN INSERT
     (city_id, logdate, peaktemp, unitsales)
   VALUES (city_id, logdate, peaktemp, unitsales);
--#
-- source: merge.sql:1704
SELECT tableoid::regclass, * FROM measurement ORDER BY city_id, logdate, peaktemp;
--#
-- source: merge.sql:1707
MERGE into measurement m
 USING new_measurement nm ON
      (m.city_id = nm.city_id and m.logdate=nm.logdate)
WHEN MATCHED AND nm.peaktemp IS NULL THEN DELETE
WHEN MATCHED THEN UPDATE
     SET peaktemp = greatest(m.peaktemp, nm.peaktemp),
        unitsales = m.unitsales + coalesce(nm.unitsales, 0)
WHEN NOT MATCHED THEN INSERT
     (city_id, logdate, peaktemp, unitsales)
   VALUES (city_id, logdate, peaktemp, unitsales);
--#
-- source: merge.sql:1721
MERGE INTO new_measurement nm
 USING ONLY measurement m ON
      (nm.city_id = m.city_id and nm.logdate=m.logdate)
WHEN MATCHED THEN DELETE;
--#
-- source: merge.sql:1726
SELECT * FROM new_measurement ORDER BY city_id, logdate;
--#
-- source: merge.sql:1729
MERGE INTO new_measurement nm
 USING measurement m ON
      (nm.city_id = m.city_id and nm.logdate=m.logdate)
WHEN MATCHED THEN DELETE;
--#
-- source: merge.sql:1737
DROP TRIGGER insert_measurement_trigger ON measurement;
--#
-- source: merge.sql:1738
ALTER TABLE measurement ADD CONSTRAINT mcheck CHECK (city_id = 0) NO INHERIT;
--#
-- source: merge.sql:1740
EXPLAIN (COSTS OFF)
MERGE INTO measurement m
 USING (VALUES (1, '01-17-2007'::date)) nm(city_id, logdate) ON
      (m.city_id = nm.city_id and m.logdate=nm.logdate)
WHEN NOT MATCHED THEN INSERT
     (city_id, logdate, peaktemp, unitsales)
   VALUES (city_id - 1, logdate, 25, 100);
--#
-- source: merge.sql:1749
MERGE INTO measurement m
 USING (VALUES (1, '01-17-2007'::date)) nm(city_id, logdate) ON
      (m.city_id = nm.city_id and m.logdate=nm.logdate)
WHEN NOT MATCHED THEN INSERT
     (city_id, logdate, peaktemp, unitsales)
   VALUES (city_id - 1, logdate, 25, 100);
--#
-- source: merge.sql:1755
SELECT * FROM ONLY measurement ORDER BY city_id, logdate;
--#
-- source: merge.sql:1758
ALTER TABLE measurement ENABLE ROW LEVEL SECURITY;
--#
-- source: merge.sql:1759
ALTER TABLE measurement FORCE ROW LEVEL SECURITY;
--#
-- source: merge.sql:1760
CREATE POLICY measurement_p ON measurement USING (peaktemp IS NOT NULL);
--#
-- source: merge.sql:1762
MERGE INTO measurement m
 USING (VALUES (1, '01-17-2007'::date)) nm(city_id, logdate) ON
      (m.city_id = nm.city_id and m.logdate=nm.logdate)
WHEN NOT MATCHED THEN INSERT
     (city_id, logdate, peaktemp, unitsales)
   VALUES (city_id - 1, logdate, NULL, 100);
--#
-- source: merge.sql:1777
MERGE INTO measurement m
 USING (VALUES (1, '01-18-2007'::date)) nm(city_id, logdate) ON
      (m.city_id = nm.city_id and m.logdate=nm.logdate)
WHEN NOT MATCHED THEN INSERT
     (city_id, logdate, peaktemp, unitsales)
   VALUES (city_id - 1, logdate, 25, 200)
RETURNING merge_action(), m.*;
--#
-- source: merge.sql:1786
ALTER TABLE measurement_y2007m01 ADD COLUMN extra integer;
--#
-- source: merge.sql:1789
SET LOCAL constraint_exclusion = on;
--#
-- source: merge.sql:1790
MERGE INTO measurement m
 USING (VALUES (1, '2007-01-19'::date)) nm(city_id, logdate) ON
      (m.city_id = nm.city_id AND m.logdate = nm.logdate)
WHEN NOT MATCHED THEN INSERT
     (city_id, logdate, peaktemp, unitsales)
   VALUES (0, nm.logdate, 25, 100);
--#
-- source: merge.sql:1797
MERGE INTO measurement m
 USING (VALUES (1, '2007-01-19'::date)) nm(city_id, logdate) ON
      (m.city_id = nm.city_id AND m.logdate = nm.logdate)
WHEN NOT MATCHED THEN INSERT
     (city_id, logdate, peaktemp, unitsales)
   VALUES (0, nm.logdate, NULL, 100);
--#
-- source: merge.sql:1807
ALTER TABLE measurement DISABLE ROW LEVEL SECURITY;
--#
-- source: merge.sql:1808
MERGE INTO measurement m
 USING (VALUES (1, '2007-01-19'::date)) nm(city_id, logdate) ON
      (m.city_id = nm.city_id AND m.logdate = nm.logdate)
WHEN NOT MATCHED THEN INSERT
     (city_id, logdate, peaktemp, unitsales)
   VALUES (0, nm.logdate, 25, 100)
RETURNING m.city_id, m.peaktemp, m;
--#
-- source: merge.sql:1817
DROP TABLE measurement, new_measurement CASCADE;
--#
-- source: merge.sql:1818
DROP FUNCTION measurement_insert_trigger();
--#
-- source: merge.sql:1823
CREATE TABLE src (a int, b text);
--#
-- source: merge.sql:1824
INSERT INTO src VALUES (1, 'src row');
--#
-- source: merge.sql:1826
CREATE TABLE tgt (a int, b text);
--#
-- source: merge.sql:1827
INSERT INTO tgt VALUES (NULL, 'tgt row');
--#
-- source: merge.sql:1829
MERGE INTO tgt USING src ON tgt.a IS NOT DISTINCT FROM src.a
  WHEN MATCHED THEN UPDATE SET a = src.a, b = src.b
  WHEN NOT MATCHED BY SOURCE THEN DELETE
  RETURNING merge_action(), src.*, tgt.*;
--#
-- source: merge.sql:1834
SELECT * FROM tgt;
--#
-- source: merge.sql:1836
DROP TABLE src, tgt;
--#
-- source: merge.sql:1841
CREATE TABLE bug18634t (a int, b int, c text);
--#
-- source: merge.sql:1842
INSERT INTO bug18634t VALUES(1, 10, 'tgt1'), (2, 20, 'tgt2');
--#
-- source: merge.sql:1843
CREATE VIEW bug18634v AS
  SELECT * FROM bug18634t WHERE EXISTS (SELECT 1 FROM bug18634t);
--#
-- source: merge.sql:1846
CREATE TABLE bug18634s (a int, b int, c text);
--#
-- source: merge.sql:1847
INSERT INTO bug18634s VALUES (1, 2, 'src1');
--#
-- source: merge.sql:1850
MERGE INTO bug18634v t USING bug18634s s ON s.a = t.a
  WHEN MATCHED THEN UPDATE SET b = s.b
  WHEN NOT MATCHED BY SOURCE THEN DELETE
  RETURNING merge_action(), s.c, t.*;
--#
-- source: merge.sql:1855
SELECT * FROM bug18634t;
--#
-- source: merge.sql:1859
CREATE TABLE bug18634s2 (a int, b int, c text NOT NULL);
--#
-- source: merge.sql:1860
INSERT INTO bug18634s2 VALUES (1, 2, 'src2');
--#
-- source: merge.sql:1863
MERGE INTO bug18634t t
  USING (bug18634s s JOIN bug18634s2 s2 ON s.a = s2.a) ON s.a = t.a
  WHEN MATCHED THEN UPDATE SET b = s.b
  WHEN NOT MATCHED BY SOURCE THEN DELETE
  RETURNING merge_action(), s.c, s2.c AS c2,
            s.c IS NULL AS c_null, s2.c IS NULL c2_null, t.*;
--#
-- source: merge.sql:1873
MERGE INTO bug18634v t
  USING (bug18634s s JOIN bug18634s2 s2 ON s.a = s2.a) ON s.a = t.a
  WHEN MATCHED THEN UPDATE SET b = s.b
  WHEN NOT MATCHED BY SOURCE THEN DELETE
  RETURNING merge_action(), s.c, s2.c AS c2,
            s.c IS NULL AS c_null, s2.c IS NULL c2_null, t.*;
--#
-- source: merge.sql:1882
DROP TABLE bug18634t CASCADE;
--#
-- source: merge.sql:1883
DROP TABLE bug18634s, bug18634s2;
--#
-- source: merge.sql:1890
MERGE INTO pg_class c
USING (SELECT 'pg_depend'::regclass AS oid) AS j
ON j.oid = c.oid
WHEN MATCHED THEN
	UPDATE SET reltuples = reltuples + 1
RETURNING j.oid;
--#
-- source: merge.sql:1897
CREATE VIEW classv AS SELECT * FROM pg_class;
--#
-- source: merge.sql:1898
MERGE INTO classv c
USING pg_namespace n
ON n.oid = c.relnamespace
WHEN MATCHED AND c.oid = 'pg_depend'::regclass THEN
	UPDATE SET reltuples = reltuples - 1
RETURNING c.oid;
--#
-- source: merge.sql:1905
DROP TABLE target, target2;
--#
-- source: merge.sql:1906
DROP TABLE source, source2;
--#
-- source: merge.sql:1907
DROP FUNCTION merge_trigfunc();
--#
-- source: merge.sql:1908
DROP USER regress_merge_privs;
--#
-- source: merge.sql:1909
DROP USER regress_merge_no_privs;
--#
-- source: merge.sql:1910
DROP USER regress_merge_none;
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
-- source: returning.sql:93
CREATE RULE voo_i AS ON INSERT TO voo DO INSTEAD
  INSERT INTO foo VALUES(new.*, 57);
--#
-- source: returning.sql:96
INSERT INTO voo VALUES(11,'zit');
--#
-- source: returning.sql:98
INSERT INTO voo VALUES(12,'zoo') RETURNING *, f1*2;
--#
-- source: returning.sql:101
CREATE OR REPLACE RULE voo_i AS ON INSERT TO voo DO INSTEAD
  INSERT INTO foo VALUES(new.*, 57) RETURNING *;
--#
-- source: returning.sql:104
CREATE OR REPLACE RULE voo_i AS ON INSERT TO voo DO INSTEAD
  INSERT INTO foo VALUES(new.*, 57) RETURNING f1, f2;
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
-- source: returning.sql:115
CREATE OR REPLACE RULE voo_u AS ON UPDATE TO voo DO INSTEAD
  UPDATE foo SET f1 = new.f1, f2 = new.f2 WHERE f1 = old.f1
  RETURNING f1, f2;
--#
-- source: returning.sql:119
update voo set f1 = f1 + 1 where f2 = 'zoo2';
--#
-- source: returning.sql:120
update voo set f1 = f1 + 1 where f2 = 'zoo2' RETURNING *, f1*2;
--#
-- source: returning.sql:125
CREATE OR REPLACE RULE voo_d AS ON DELETE TO voo DO INSTEAD
  DELETE FROM foo WHERE f1 = old.f1
  RETURNING f1, f2;
--#
-- source: returning.sql:129
DELETE FROM foo WHERE f1 = 13;
--#
-- source: returning.sql:130
DELETE FROM foo WHERE f2 = 'zit' RETURNING *;
--#
-- source: returning.sql:136
CREATE TEMP VIEW foo_v AS SELECT * FROM foo OFFSET 0;
--#
-- source: returning.sql:137
UPDATE foo SET f2 = foo_v.f2 FROM foo_v WHERE foo_v.f1 = foo.f1
  RETURNING foo_v;
--#
-- source: returning.sql:142
CREATE FUNCTION foo_f() RETURNS SETOF foo AS
  $$ SELECT * FROM foo OFFSET 0 $$ LANGUAGE sql STABLE;
--#
-- source: returning.sql:144
UPDATE foo SET f2 = foo_f.f2 FROM foo_f() WHERE foo_f.f1 = foo.f1
  RETURNING foo_f;
--#
-- source: returning.sql:147
DROP FUNCTION foo_f();
--#
-- source: returning.sql:150
CREATE TYPE foo_t AS (f1 int, f2 text, f3 int, f4 int8);
--#
-- source: returning.sql:151
CREATE FUNCTION foo_f() RETURNS SETOF foo_t AS
  $$ SELECT * FROM foo OFFSET 0 $$ LANGUAGE sql STABLE;
--#
-- source: returning.sql:157
DROP TYPE foo_t;
--#
-- source: returning.sql:161
CREATE TEMP TABLE joinme (f2j text, other int);
--#
-- source: returning.sql:162
INSERT INTO joinme VALUES('more', 12345);
--#
-- source: returning.sql:163
INSERT INTO joinme VALUES('zoo2', 54321);
--#
-- source: returning.sql:164
INSERT INTO joinme VALUES('other', 0);
--#
-- source: returning.sql:166
CREATE TEMP VIEW joinview AS
  SELECT foo.*, other FROM foo JOIN joinme ON (f2 = f2j);
--#
-- source: returning.sql:169
SELECT * FROM joinview;
--#
-- source: returning.sql:171
CREATE RULE joinview_u AS ON UPDATE TO joinview DO INSTEAD
  UPDATE foo SET f1 = new.f1, f3 = new.f3
    FROM joinme WHERE f2 = f2j AND f2 = old.f2
    RETURNING foo.*, other;
--#
-- source: returning.sql:176
UPDATE joinview SET f1 = f1 + 1 WHERE f3 = 57 RETURNING *, other + 1;
--#
-- source: returning.sql:183
INSERT INTO foo AS bar DEFAULT VALUES RETURNING *;
--#
-- source: returning.sql:184
INSERT INTO foo AS bar DEFAULT VALUES RETURNING foo.*;
--#
-- source: returning.sql:185
INSERT INTO foo AS bar DEFAULT VALUES RETURNING bar.*;
--#
-- source: returning.sql:186
INSERT INTO foo AS bar DEFAULT VALUES RETURNING bar.f3;
--#
-- source: returning.sql:193
TRUNCATE foo;
--#
-- source: returning.sql:194
INSERT INTO foo VALUES (1, 'xxx', 10, 20), (2, 'more', 42, 141), (3, 'zoo2', 57, 99);
--#
-- source: returning.sql:197
INSERT INTO foo DEFAULT VALUES RETURNING WITH (nonsuch AS something) *;
--#
-- source: returning.sql:198
INSERT INTO foo DEFAULT VALUES RETURNING WITH (new AS foo) *;
--#
-- source: returning.sql:199
INSERT INTO foo DEFAULT VALUES RETURNING WITH (old AS o, new AS n, old AS o) *;
--#
-- source: returning.sql:200
INSERT INTO foo DEFAULT VALUES RETURNING WITH (old AS o, new AS n, new AS n) *;
--#
-- source: returning.sql:201
INSERT INTO foo DEFAULT VALUES RETURNING WITH (old AS x, new AS x) *;
--#
-- source: returning.sql:204
EXPLAIN (verbose, costs off)
INSERT INTO foo VALUES (4)
  RETURNING old.tableoid::regclass, old.ctid, old.*,
            new.tableoid::regclass, new.ctid, new.*, *;
--#
-- source: returning.sql:208
INSERT INTO foo VALUES (4)
  RETURNING old.tableoid::regclass, old.ctid, old.*,
            new.tableoid::regclass, new.ctid, new.*, *;
--#
-- source: returning.sql:213
CREATE UNIQUE INDEX foo_f1_idx ON foo (f1);
--#
-- source: returning.sql:214
EXPLAIN (verbose, costs off)
INSERT INTO foo VALUES (4, 'conflict'), (5, 'ok')
  ON CONFLICT (f1) DO UPDATE SET f2 = excluded.f2||'ed', f3 = -1
  RETURNING WITH (OLD AS o, NEW AS n)
            o.tableoid::regclass, o.ctid, o.*,
            n.tableoid::regclass, n.ctid, n.*, *;
--#
-- source: returning.sql:220
INSERT INTO foo VALUES (4, 'conflict'), (5, 'ok')
  ON CONFLICT (f1) DO UPDATE SET f2 = excluded.f2||'ed', f3 = -1
  RETURNING WITH (OLD AS o, NEW AS n)
            o.tableoid::regclass, o.ctid, o.*,
            n.tableoid::regclass, n.ctid, n.*, *;
--#
-- source: returning.sql:227
EXPLAIN (verbose, costs off)
UPDATE foo SET f4 = 100 WHERE f1 = 5
  RETURNING old.tableoid::regclass, old.ctid, old.*, old,
            new.tableoid::regclass, new.ctid, new.*, new,
            old.f4::text||'->'||new.f4::text AS change;
