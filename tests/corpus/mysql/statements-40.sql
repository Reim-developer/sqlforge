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
-- source: suite/ndb_rpl/t/ndb_rpl_logging.test:34
create table t1 (a int key, b varchar(32), c varchar(32)) engine ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_logging.test:35
create table t2 (a int key, b varchar(32), c varchar(32)) engine ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_logging.test:36
insert into t1 values (1,"t1.b from master", "t1.c from master");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_logging.test:37
insert into t2 values (1,"t2.b from master", "t2.c from master");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_logging.test:55
insert into mysql.ndb_replication values ("test", "t1", 0, 2, NULL);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_logging.test:75
update t1 set c="t1.c from slave";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_logging.test:76
update t2 set c="t2.c from slave";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_logging.test:81
update t1 set b="updated t1.b from master";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_logging.test:82
update t2 set b="updated t2.b from master";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_logging.test:101
insert into mysql.ndb_replication values ("test", "t1", 0, 3, NULL);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:28
CREATE TABLE tmyisam (a int) ENGINE = MYISAM;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:29
CREATE TABLE tinnodb (a int) ENGINE = INNODB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:30
CREATE TABLE tndb (a int) ENGINE = NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:48
INSERT INTO tmyisam VALUES (0);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:49
INSERT INTO tinnodb VALUES (1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:50
INSERT INTO tndb VALUES (2);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:55
INSERT INTO tmyisam VALUES (3);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:56
INSERT INTO tmyisam VALUES (4);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:60
INSERT INTO tinnodb VALUES (5);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:61
INSERT INTO tinnodb VALUES (6);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:65
INSERT INTO tndb VALUES (7);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:66
INSERT INTO tndb VALUES (8);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:72
INSERT INTO tmyisam VALUES (9);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:73
INSERT INTO tmyisam VALUES (10);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:77
INSERT INTO tinnodb VALUES (11);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:78
INSERT INTO tinnodb VALUES (12);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:82
INSERT INTO tndb VALUES (13);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:83
INSERT INTO tndb VALUES (14);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:91
INSERT INTO tmyisam VALUES (15);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:92
INSERT INTO tmyisam VALUES (16);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:95
INSERT INTO tinnodb VALUES (17);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:96
INSERT INTO tinnodb VALUES (18);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:99
INSERT INTO tndb VALUES (19);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:100
INSERT INTO tndb VALUES (20);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:105
INSERT INTO tmyisam VALUES (21);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:106
INSERT INTO tmyisam VALUES (22);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:109
INSERT INTO tinnodb VALUES (23);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:110
INSERT INTO tinnodb VALUES (24);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:113
INSERT INTO tndb VALUES (25);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:114
INSERT INTO tndb VALUES (26);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:125
INSERT INTO tmyisam VALUES (27);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:126
INSERT INTO tinnodb VALUES (28);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:130
INSERT INTO tinnodb VALUES (29);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:131
INSERT INTO tmyisam VALUES (30);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:137
INSERT INTO tmyisam VALUES (31);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:138
INSERT INTO tinnodb VALUES (32);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:142
INSERT INTO tinnodb VALUES (33);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:143
INSERT INTO tmyisam VALUES (34);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:150
INSERT INTO tmyisam VALUES (35);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:151
INSERT INTO tinnodb VALUES (36);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:154
INSERT INTO tinnodb VALUES (37);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:155
INSERT INTO tmyisam VALUES (38);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:160
INSERT INTO tmyisam VALUES (39);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:161
INSERT INTO tinnodb VALUES (40);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:164
INSERT INTO tinnodb VALUES (41);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:165
INSERT INTO tmyisam VALUES (42);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:176
INSERT INTO tmyisam VALUES (43);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:177
INSERT INTO tndb VALUES (44);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:181
INSERT INTO tndb VALUES (45);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:182
INSERT INTO tmyisam VALUES (46);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:188
INSERT INTO tmyisam VALUES (47);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:189
INSERT INTO tndb VALUES (48);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:193
INSERT INTO tndb VALUES (49);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:194
INSERT INTO tmyisam VALUES (50);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:201
INSERT INTO tmyisam VALUES (51);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:202
INSERT INTO tndb VALUES (52);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:205
INSERT INTO tndb VALUES (53);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:206
INSERT INTO tmyisam VALUES (54);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:211
INSERT INTO tmyisam VALUES (55);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:212
INSERT INTO tndb VALUES (56);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:215
INSERT INTO tndb VALUES (57);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:216
INSERT INTO tmyisam VALUES (58);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:227
INSERT INTO tinnodb VALUES (59);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:228
INSERT INTO tndb VALUES (60);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:232
INSERT INTO tndb VALUES (61);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:233
INSERT INTO tinnodb VALUES (62);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:239
INSERT INTO tinnodb VALUES (63);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:240
INSERT INTO tndb VALUES (64);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:244
INSERT INTO tndb VALUES (65);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:245
INSERT INTO tinnodb VALUES (66);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:252
INSERT INTO tinnodb VALUES (67);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:253
INSERT INTO tndb VALUES (68);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:256
INSERT INTO tndb VALUES (69);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:257
INSERT INTO tinnodb VALUES (70);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:262
INSERT INTO tinnodb VALUES (71);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:263
INSERT INTO tndb VALUES (72);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:266
INSERT INTO tndb VALUES (73);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:267
INSERT INTO tinnodb VALUES (74);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:278
INSERT INTO tmyisam VALUES (75);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:279
INSERT INTO tinnodb VALUES (76);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:280
INSERT INTO tndb VALUES (77);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:284
INSERT INTO tmyisam VALUES (78);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:285
INSERT INTO tndb VALUES (79);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:286
INSERT INTO tinnodb VALUES (80);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:290
INSERT INTO tinnodb VALUES (81);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:291
INSERT INTO tmyisam VALUES (82);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:292
INSERT INTO tndb VALUES (83);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:296
INSERT INTO tinnodb VALUES (84);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:297
INSERT INTO tndb VALUES (85);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:298
INSERT INTO tmyisam VALUES (86);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:302
INSERT INTO tndb VALUES (87);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:303
INSERT INTO tmyisam VALUES (88);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:304
INSERT INTO tinnodb VALUES (89);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:308
INSERT INTO tndb VALUES (90);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:309
INSERT INTO tinnodb VALUES (91);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:310
INSERT INTO tmyisam VALUES (92);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:316
INSERT INTO tmyisam VALUES (93);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:317
INSERT INTO tinnodb VALUES (94);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:318
INSERT INTO tndb VALUES (95);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:322
INSERT INTO tmyisam VALUES (96);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:323
INSERT INTO tndb VALUES (97);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:324
INSERT INTO tinnodb VALUES (98);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:328
INSERT INTO tinnodb VALUES (99);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:329
INSERT INTO tmyisam VALUES (100);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:330
INSERT INTO tndb VALUES (101);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:334
INSERT INTO tinnodb VALUES (102);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:335
INSERT INTO tndb VALUES (103);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:336
INSERT INTO tmyisam VALUES (104);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:340
INSERT INTO tndb VALUES (105);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:341
INSERT INTO tmyisam VALUES (106);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:342
INSERT INTO tinnodb VALUES (107);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:346
INSERT INTO tndb VALUES (108);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:347
INSERT INTO tinnodb VALUES (109);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:348
INSERT INTO tmyisam VALUES (110);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:355
INSERT INTO tmyisam VALUES (111);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:356
INSERT INTO tinnodb VALUES (112);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:357
INSERT INTO tndb VALUES (113);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:360
INSERT INTO tmyisam VALUES (114);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:361
INSERT INTO tndb VALUES (115);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:362
INSERT INTO tinnodb VALUES (116);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:365
INSERT INTO tinnodb VALUES (117);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:366
INSERT INTO tmyisam VALUES (118);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:367
INSERT INTO tndb VALUES (119);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:370
INSERT INTO tinnodb VALUES (120);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:371
INSERT INTO tndb VALUES (121);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:372
INSERT INTO tmyisam VALUES (122);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:375
INSERT INTO tndb VALUES (123);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:376
INSERT INTO tmyisam VALUES (124);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:377
INSERT INTO tinnodb VALUES (125);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:380
INSERT INTO tndb VALUES (126);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:381
INSERT INTO tinnodb VALUES (127);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:382
INSERT INTO tmyisam VALUES (128);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:387
INSERT INTO tmyisam VALUES (129);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:388
INSERT INTO tinnodb VALUES (130);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:389
INSERT INTO tndb VALUES (131);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:392
INSERT INTO tmyisam VALUES (132);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:393
INSERT INTO tndb VALUES (133);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:394
INSERT INTO tinnodb VALUES (134);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:397
INSERT INTO tinnodb VALUES (135);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:398
INSERT INTO tmyisam VALUES (136);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:399
INSERT INTO tndb VALUES (137);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:402
INSERT INTO tinnodb VALUES (138);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:403
INSERT INTO tndb VALUES (139);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:404
INSERT INTO tmyisam VALUES (140);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:407
INSERT INTO tndb VALUES (141);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:408
INSERT INTO tmyisam VALUES (142);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:409
INSERT INTO tinnodb VALUES (143);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:412
INSERT INTO tndb VALUES (144);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:413
INSERT INTO tinnodb VALUES (145);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:414
INSERT INTO tmyisam VALUES (146);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:422
INSERT INTO tndb VALUES (147);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:423
INSERT INTO tinnodb SELECT * FROM tndb ORDER BY a DESC LIMIT 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:426
INSERT INTO tndb VALUES (148);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:429
INSERT INTO tndb VALUES (149);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:433
INSERT INTO tndb VALUES (150);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:434
INSERT INTO tmyisam SELECT * FROM tndb ORDER BY a DESC LIMIT 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:437
INSERT INTO tndb VALUES (151);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:440
INSERT INTO tndb VALUES (152);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:445
SELECT * FROM tmyisam ORDER BY a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:446
SELECT * FROM tinnodb ORDER BY a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:447
SELECT * FROM tndb ORDER BY a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:466
DROP TABLE tmyisam, tinnodb, tndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:50
CREATE TABLE myisam_innodb (a INT) ENGINE=MYISAM;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:51
CREATE TABLE innodb_myisam (a INT) ENGINE=INNODB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:52
CREATE TABLE myisam_ndb    (a INT) ENGINE=MYISAM;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:53
CREATE TABLE ndb_myisam    (a INT) ENGINE=NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:54
CREATE TABLE innodb_ndb    (a INT) ENGINE=INNODB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:55
CREATE TABLE ndb_innodb    (a INT) ENGINE=NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:72
DROP TABLE myisam_innodb, innodb_myisam;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:73
DROP TABLE myisam_ndb, ndb_myisam;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:74
DROP TABLE innodb_ndb, ndb_innodb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:76
CREATE TABLE myisam_innodb (a INT) ENGINE=INNODB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:77
CREATE TABLE innodb_myisam (a INT) ENGINE=MYISAM;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:78
CREATE TABLE myisam_ndb    (a INT) ENGINE=NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:79
CREATE TABLE ndb_myisam    (a INT) ENGINE=MYISAM;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:80
CREATE TABLE innodb_ndb    (a INT) ENGINE=NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:81
CREATE TABLE ndb_innodb    (a INT) ENGINE=INNODB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:104
INSERT INTO myisam_innodb VALUES (1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:105
INSERT INTO myisam_innodb VALUES (2);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:110
INSERT INTO innodb_myisam VALUES (3);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:111
INSERT INTO innodb_myisam VALUES (4);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:117
INSERT INTO myisam_ndb VALUES (5);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:118
INSERT INTO myisam_ndb VALUES (6);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:123
INSERT INTO ndb_myisam VALUES (7);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:124
INSERT INTO ndb_myisam VALUES (8);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:130
INSERT INTO ndb_innodb VALUES (9);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:131
INSERT INTO ndb_innodb VALUES (10);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:136
INSERT INTO innodb_ndb VALUES (11);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:137
INSERT INTO innodb_ndb VALUES (12);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:145
INSERT INTO myisam_innodb VALUES (13);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:146
INSERT INTO myisam_innodb VALUES (14);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:151
INSERT INTO innodb_myisam VALUES (15);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:152
INSERT INTO innodb_myisam VALUES (16);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:158
INSERT INTO myisam_ndb VALUES (17);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:159
INSERT INTO myisam_ndb VALUES (18);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:164
INSERT INTO ndb_myisam VALUES (19);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:165
INSERT INTO ndb_myisam VALUES (20);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:171
INSERT INTO ndb_innodb VALUES (21);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:172
INSERT INTO ndb_innodb VALUES (22);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:177
INSERT INTO innodb_ndb VALUES (23);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:178
INSERT INTO innodb_ndb VALUES (24);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:191
INSERT INTO myisam_innodb VALUES (25);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:192
INSERT INTO myisam_innodb VALUES (26);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:197
INSERT INTO innodb_myisam VALUES (27);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:198
INSERT INTO innodb_myisam VALUES (28);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:204
INSERT INTO myisam_ndb VALUES (29);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:205
INSERT INTO myisam_ndb VALUES (30);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:210
INSERT INTO ndb_myisam VALUES (31);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:211
INSERT INTO ndb_myisam VALUES (32);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:217
INSERT INTO ndb_innodb VALUES (33);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:218
INSERT INTO ndb_innodb VALUES (34);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:223
INSERT INTO innodb_ndb VALUES (35);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:224
INSERT INTO innodb_ndb VALUES (36);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:232
INSERT INTO myisam_innodb VALUES (37);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:233
INSERT INTO myisam_innodb VALUES (38);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:238
INSERT INTO innodb_myisam VALUES (39);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:239
INSERT INTO innodb_myisam VALUES (40);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:245
INSERT INTO myisam_ndb VALUES (41);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:246
INSERT INTO myisam_ndb VALUES (42);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:251
INSERT INTO ndb_myisam VALUES (43);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:252
INSERT INTO ndb_myisam VALUES (44);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:258
INSERT INTO ndb_innodb VALUES (45);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:259
INSERT INTO ndb_innodb VALUES (46);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:264
INSERT INTO innodb_ndb VALUES (47);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:265
INSERT INTO innodb_ndb VALUES (48);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:273
INSERT INTO myisam_innodb VALUES (49);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:274
INSERT INTO myisam_innodb VALUES (50);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:277
INSERT INTO innodb_myisam VALUES (51);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:278
INSERT INTO innodb_myisam VALUES (52);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:282
INSERT INTO myisam_ndb VALUES (53);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:283
INSERT INTO myisam_ndb VALUES (54);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:286
INSERT INTO ndb_myisam VALUES (55);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:287
INSERT INTO ndb_myisam VALUES (56);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:291
INSERT INTO ndb_innodb VALUES (57);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:292
INSERT INTO ndb_innodb VALUES (58);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:295
INSERT INTO innodb_ndb VALUES (59);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:296
INSERT INTO innodb_ndb VALUES (60);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:306
INSERT INTO myisam_innodb VALUES (61);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:307
INSERT INTO myisam_innodb VALUES (62);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:311
INSERT INTO myisam_ndb VALUES (63);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:312
INSERT INTO myisam_ndb VALUES (64);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:319
SELECT * FROM myisam_innodb ORDER BY a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:320
SELECT * FROM innodb_myisam ORDER BY a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:321
SELECT * FROM myisam_ndb    ORDER BY a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:322
SELECT * FROM ndb_myisam    ORDER BY a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:323
SELECT * FROM innodb_ndb    ORDER BY a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:324
SELECT * FROM ndb_innodb    ORDER BY a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:347
drop table myisam_innodb, innodb_myisam;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:348
drop table myisam_ndb, ndb_myisam;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:349
drop table innodb_ndb, ndb_innodb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_multi.test:20
CREATE TABLE t2 (a int key) ENGINE = NDB ;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_multi.test:80
INSERT INTO t1 VALUES ("row5","E",5);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:43
create table t1 (a int key, X int) engine ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:130
insert into mysql.ndb_replication values ("test", "t1", 0, 7);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:145
insert into mysql.ndb_replication values ("test", "t1", 0, NULL);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:175
insert into mysql.ndb_replication values ("test", "t1", 0, NULL, "NDB$X(X)");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:196
insert into mysql.ndb_replication values ("test", "t1", 0, NULL, "NDB$MAX()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:205
insert into mysql.ndb_replication values ("test", "t1", 0, NULL, "NDB$MAX(X Y)");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:224
insert into mysql.ndb_replication values ("europenorth", "france", 1, NULL, "NDB$A()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:225
insert into mysql.ndb_replication values ("europenorth", "france", 0, NULL, "NDB$B()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:229
create table europenorth.france (a int primary key) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:232
delete from mysql.ndb_replication where server_id=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:242
insert into mysql.ndb_replication values ("europenorth", "fr_nce", 1, NULL, "NDB$A()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:243
insert into mysql.ndb_replication values ("europenorth", "%any", 1, NULL, "NDB$B()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:252
create table europenorth.germany (a int primary key) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:257
create table europenorth.romany (a int primary key) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:261
create table europenorth.uk (a int primary key) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:263
drop table europenorth.uk;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:268
insert into mysql.ndb_replication values ("%north", "countries", 1, NULL, "NDB$A()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:269
insert into mysql.ndb_replication values ("%south", "countries", 1, NULL, "NDB$B()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:273
create table europenorth.countries (a int primary key) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:278
create table usnorth.countries (a int primary key) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:283
create table europesouth.countries (a int primary key) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:288
create table ussouth.countries (a int primary key) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:315
insert into mysql.ndb_replication values ("europenorth", "netherlands", 1, NULL, "NDB$A()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:318
insert into mysql.ndb_replication values ("europenorth", "netherlands", 0, NULL, "NDB$B()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:321
insert into mysql.ndb_replication values ("europenorth", "%lands", 1, NULL, "NDB$C()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:322
insert into mysql.ndb_replication values ("europenorth", "nether%s", 1, NULL, "NDB$D()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:325
insert into mysql.ndb_replication values ("europenorth", "%lands", 0, NULL, "NDB$E()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:326
insert into mysql.ndb_replication values ("europenorth", "nether%s", 0, NULL, "NDB$F()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:329
insert into mysql.ndb_replication values ("Europe%", "netherlands", 1, NULL, "NDB$G()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:330
insert into mysql.ndb_replication values ("%North", "netherlands", 1, NULL, "NDB$H()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:334
insert into mysql.ndb_replication values ("Europe%", "netherlands", 0, NULL, "NDB$I()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:335
insert into mysql.ndb_replication values ("%North", "netherlands", 0, NULL, "NDB$J()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:339
insert into mysql.ndb_replication values ("Europe%", "%lands", 1, NULL, "NDB$K()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:340
insert into mysql.ndb_replication values ("%North", "nether%s", 1, NULL, "NDB$L()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:344
insert into mysql.ndb_replication values ("Europe%", "%lands", 0, NULL, "NDB$M()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:345
insert into mysql.ndb_replication values ("%North", "nether%s", 0, NULL, "NDB$N()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:350
create table europenorth.netherlands (a int primary key) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:353
delete from mysql.ndb_replication where db="europenorth" and table_name="netherlands" and server_id=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:360
delete from mysql.ndb_replication where db="europenorth" and table_name="netherlands" and server_id=0;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:365
drop table europenorth.netherlands;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:367
delete from mysql.ndb_replication where db="europenorth" and table_name="%lands" and server_id=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:374
delete from mysql.ndb_replication where db="europenorth" and table_name="nether%s" and server_id=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:381
delete from mysql.ndb_replication where db="europenorth" and table_name="nether%s" and server_id=0;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:388
delete from mysql.ndb_replication where db="europenorth" and table_name="%lands" and server_id=0;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:395
delete from mysql.ndb_replication where db="Europe%" and table_name="netherlands" and server_id=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:402
delete from mysql.ndb_replication where db="%North" and table_name="netherlands" and server_id=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:409
delete from mysql.ndb_replication where db="Europe%" and table_name="netherlands" and server_id=0;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:416
delete from mysql.ndb_replication where db="%North" and table_name="netherlands" and server_id=0;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:423
delete from mysql.ndb_replication where db="Europe%" and table_name="%lands" and server_id=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:430
delete from mysql.ndb_replication where db="%North" and table_name="nether%s" and server_id=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:437
delete from mysql.ndb_replication where db="Europe%" and table_name="%lands" and server_id=0;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:6
CREATE TABLE t1_innodb (b1 BIT, b2 BIT);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:8
CREATE TABLE t1_ndb (c1 BIT, c2 BIT) ENGINE = NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:10
CREATE TABLE t2 (d1 BIT(2), d2 BIT, d3 BIT) ENGINE = NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:12
CREATE TABLE t3 (a INT PRIMARY KEY, e1 BIT, e2 BIT) ENGINE = NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:14
CREATE TABLE t4 (f1 BIT, f2 BIT NOT NULL, f3 BIT NOT NULL, f4 BIT NOT NULL, f5 BIT) ENGINE = NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:16
CREATE TABLE t5 (a INT PRIMARY KEY, g1 BIT(6)) ENGINE = NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:19
INSERT INTO t1_innodb VALUES (1, 1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:20
INSERT INTO t1_ndb VALUES (1, 1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:21
INSERT INTO t2 VALUES (3, 1, 1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:22
INSERT INTO t3 VALUES (1, 1, 1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:23
INSERT INTO t4 VALUES (1, 1, 1, 1, 1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:24
INSERT INTO t5 VALUES (1, 63);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:29
UPDATE t1_innodb SET b1 = NULL WHERE b2 = 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:30
UPDATE t1_ndb SET c1 = NULL WHERE c2 = 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:31
UPDATE t2 SET d1 = NULL WHERE d3 = 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:32
UPDATE t3 SET e1 = NULL WHERE a = 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:33
UPDATE t4 SET f1 = NULL, f5 = NULL WHERE f2 = 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:34
UPDATE t5 SET g1 = NULL WHERE a = 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:38
SELECT * FROM t1_ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:39
SELECT * FROM t1_innodb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:46
DELETE FROM t1_innodb WHERE b2 = 1 LIMIT 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:51
DELETE FROM t1_ndb WHERE c2 = 1 LIMIT 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:56
DELETE FROM t2 WHERE d2 = 1 LIMIT 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:61
DELETE FROM t3 WHERE a = 1 LIMIT 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:66
DELETE FROM t4 WHERE f2 = 1 LIMIT 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:71
DELETE FROM t5 WHERE a = 1 LIMIT 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:76
DROP TABLE t1_innodb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:77
DROP TABLE t1_ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip.test:25
create table t1 (a int not null, b int, c int, unique(c)) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip.test:66
insert into t1 values (1001,1001,1001);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip.test:73
select * from t1 where a=1001;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip.test:77
insert into t1 values (3000,3000,3000);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip.test:85
select * from t1 where a=3000;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip.test:145
update t1 set b=1234 where a < 500;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip.test:147
update t1 set b=1234, c=1003 where a = 500;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip.test:149
update t1 set b=1234 where a > 500 and a <= 1000;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip.test:152
select count(1) from t1 where b=1234;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip.test:161
select * from t1 where a=500;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip_ddl.test:11
create table t1 (a int primary key, rb int) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip_ddl.test:12
create table t3 (a int primary key, b int, c int) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip_ddl.test:13
create table t4 (a int primary key, b int) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip_ddl.test:14
create table t5 (a int primary key, b int, key yale (b)) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip_ddl.test:32
create table t1 (a int primary key, sb int) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip_ddl.test:36
create table t2 (a int primary key, sb int) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip_ddl.test:44
alter table t3 add column c int;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip_ddl.test:48
create table t4 (a int primary key, b int, c int) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip_ddl.test:50
alter table t4 drop column c;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip_ddl.test:54
create table t5 (a int primary key, b int, key chubb (b)) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip_gap_event.test:74
insert into t1 values (1001, 1001);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_binlog_index.test:17
CREATE TABLE `t1` (
  `a` int(11) NOT NULL,
  `b` varchar(1000) DEFAULT NULL,
  PRIMARY KEY (`a`)
) ENGINE=ndbcluster;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:12
create table test.t1 (a int primary key, content varchar(1000)) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:33
select @init_lower_warn_count:=count(1) from test.server_error_log where line like '%Replica%lower than previously applied%Check replica positioning%';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:34
select @init_lower_err_count:=count(1) from test.server_error_log where line like '%Replica%SQL thread stopped%lower than previously applied%';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:35
select @init_repeat_err_count:=count(1) from test.server_error_log where line like '%Replica%SQL thread stopped%reapply already committed epoch%';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:36
select @init_skipped_err_count:=count(1) from test.server_error_log where line like '%Replica%SQL thread stopped%has not been committed%';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:57
select count(1) > 1 from 
  (select distinct epoch from mysql.ndb_binlog_index) as logged_epochs;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:67
select count(1) - @init_lower_warn_count as lower_warn_count from test.server_error_log where line like '%Replica%lower than previously applied%Check replica positioning%';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:68
select count(1) - @init_lower_err_count as lower_err_count from test.server_error_log where line like '%Replica%SQL thread stopped%lower than previously applied%';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:69
select count(1) - @init_repeat_err_count as repeat_err_count from test.server_error_log where line like '%Replica%SQL thread stopped%reapply already committed epoch%';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:70
select count(1) - @init_skipped_err_count as skipped_err_count from test.server_error_log where line like '%Replica%SQL thread stopped%has not been committed%';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:196
insert into test.t1 values (13, repeat('A', 1000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_stored_grants.test:213
INSERT INTO t1 VALUES(3,3);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_stored_grants.test:239
INSERT INTO t1 VALUES(4,4);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_sync.test:21
CREATE TABLE t1 (c1 BIT(1) NOT NULL, c2 BIT(1) NOT NULL, c3 CHAR(15), PRIMARY KEY(c3)) ENGINE = NDB ;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_sync.test:22
INSERT INTO t1 VALUES (1,1,"row1"),(0,1,"row2"),(1,0,"row3"),(0,0,"row4");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_sync.test:23
CREATE TABLE t2 (c1 CHAR(15), c2 BIT(1) NOT NULL, c3 BIT(1) NOT NULL, PRIMARY KEY(c1)) ENGINE = NDB ;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_sync.test:24
INSERT INTO t2 VALUES ("ABC",1,1),("BCDEF",0,1),("CD",1,0),("DEFGHIJKL",0,0);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_sync.test:25
SELECT hex(c1),hex(c2),c3 FROM t1 ORDER BY c3;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_sync.test:26
SELECT hex(c2),hex(c3),c1 FROM t2 ORDER BY c1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_sync.test:32
UPDATE t1 SET c2=0 WHERE c3="row2";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_temp_error_retry.test:25
INSERT INTO t1 VALUES (1,"XYZ1","ABC1");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_temp_error_retry.test:32
UPDATE t1 SET nom="LOCK" WHERE nid=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_temp_error_retry.test:40
UPDATE t1 SET nom="DEAD" WHERE nid=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_temp_error_retry.test:55
SELECT APPLYING_TRANSACTION_RETRIES_COUNT >= 2 FROM
    performance_schema.replication_applier_status_by_worker
      WHERE CHANNEL_NAME = "";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:12
CREATE TABLE t1 (pk int primary key, uk int not null, unique(uk)) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:28
select * from t1 where uk in (1,2,3,4,5);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:31
update t1 set uk=uk-1 order by pk;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:34
select * from t1 where uk in (0,1,2,3,4);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:53
CREATE TABLE t1 (a int not null,
                 b int auto_increment, 
                 uk int null, primary key(a,b), unique(uk)) 
engine=ndb partition by key(a);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:57
CREATE TABLE t2 (a int not null auto_increment primary key) engine = ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:60
insert into t1 values (1,null,1), (1,null, 2), (1,null, 3), (1,null, 4);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:61
insert into t2 values (null), (null), (null), (null);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:62
insert into t2 select null from t2;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:87
create table t1 (a int primary key, b int, c int, unique(c)) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:89
insert into t1 values (1,1,1), (2,2,2), (3,3,3), (4,4,4), (5,5,5), (6,6,6);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:94
insert into t1 values (11,11,11), (12,12,12), (13,13,13), (14,14,14);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:103
insert into t1 values (7,7,11);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:109
delete from t1 where c=11;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:117
update t1 set c=12 where a=2;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:123
delete from t1 where c=12;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:134
create table t2 (a int primary key, b text, c int, unique(c)) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:135
insert into t2 values (1, repeat('VRA', 10000),1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:136
insert into t2 values (2, repeat('VRA', 10000),2);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:137
insert into t2 values (3, repeat('VRA', 10000),3);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:138
insert into t2 values (4, repeat('VRA', 10000),4);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:139
insert into t2 values (5, repeat('VRA', 10000),5);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:140
insert into t2 values (6, repeat('VRA', 10000),6);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:141
insert into t2 values (7, repeat('VRA', 10000),7);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:142
insert into t2 values (8, repeat('VRA', 10000),8);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:143
insert into t2 values (9, repeat('VRA', 10000),9);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:148
insert into t2 values (11, repeat('VRA', 10000), 11);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:151
update t2 set b=repeat('GEO', 20000), c=c+10 order by c desc;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:157
delete from t2 where c=11;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui3.test:12
CREATE TABLE t1 (pk int primary key, uk1 int not null, uk2 int not null,
       unique(uk1), unique(uk2)) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui3.test:29
select * from t1 where uk1 in (1,2,3,4,5);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui3.test:32
update t1 set uk1=uk1-1 order by pk;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui3.test:33
update t1 set uk2=uk2+1 order by pk desc;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui3.test:36
select * from t1 where uk1 in (0,1,2,3,4);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_uktest.test:38
("test", "t1", 0, 7, NULL);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_uktest.test:40
create table test.t1 (
  a int primary key,
  b int,
  c int,
  unique(c)) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_uktest.test:57
insert into test.t1 values (6,6,6), (7,7,7), (8,8,8);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_uktest.test:59
update test.t1 set b=10 where a < 6;
--#
-- source: suite/ndb_rpl/t/replica_pfs_status.test:8
SELECT COUNT(CHANNEL_NAME)
  FROM performance_schema.ndb_replication_applier_status
    WHERE CHANNEL_NAME = "";
--#
-- source: suite/ndb_rpl/t/replica_pfs_status.test:27
SELECT CHANNEL_NAME
  FROM performance_schema.ndb_replication_applier_status
    WHERE CHANNEL_NAME = "";
--#
-- source: suite/ndb_rpl/t/replica_pfs_status.test:34
SELECT API_BYTES_SENT_COUNT != 0, API_BYTES_RECEIVED_COUNT != 0
   FROM performance_schema.ndb_replication_applier_status;
--#
-- source: suite/ndb_rpl/t/replica_purge.test:73
CREATE TEMPORARY TABLE binlogs(
  num INT PRIMARY KEY AUTO_INCREMENT,
  name varchar(512) NOT NULL
);
--#
-- source: suite/ndb_rpl/t/replica_table_def_changed.test:40
INSERT INTO t1 VALUES (1, "row 1"), (2, "row 2"),
                      (3, "row 3"), (4, "row 4"), (5, "row 5");
--#
-- source: suite/ndb_rpl/t/replica_table_def_changed.test:50
UPDATE t1 SET b = "row 2 updated" WHERE a = 2;
--#
-- source: suite/ndb_rpl/t/replica_table_def_changed.test:52
UPDATE t1 SET b = "row 4 updated" WHERE a = 4;
--#
-- source: suite/ndb_rpl/t/replica_table_def_changed.test:71
UPDATE t1 SET b = "row 3 updated in trans" WHERE a = 3;
--#
-- source: suite/ndb_rpl/t/replica_table_def_changed.test:72
INSERT INTO t1 VALUES (6, "row 6 inserted in trans");
--#
-- source: suite/ndb_rpl/t/rpl_truncate_7ndb.test:21
CREATE TABLE t1 (a INT PRIMARY KEY, b LONG) ENGINE=NDB;
--#
-- source: suite/ndb_rpl/t/rpl_truncate_7ndb.test:23
SELECT * FROM t1 ORDER BY a,b;
--#
-- source: suite/network_namespace/t/rpl_network_namespace.test:57
CREATE TABLE t1(a int primary key, b varchar(10));
--#
-- source: suite/network_namespace/t/rpl_network_namespace.test:64
INSERT INTO t1 VALUES (1, 'abc');
--#
-- source: suite/network_namespace/t/rpl_network_namespace.test:78
SELECT network_namespace AS master_network_namespace FROM performance_schema.replication_connection_configuration;
--#
-- source: suite/network_namespace/t/rpl_network_namespace.test:79
SELECT Network_namespace FROM mysql.slave_master_info;
--#
-- source: suite/network_namespace/t/rpl_network_namespace.test:97
INSERT INTO t1 VALUES (3, 'ghi');
--#
-- source: suite/network_namespace/t/rpl_network_namespace.test:152
INSERT INTO t1 VALUES (5, 'mno');
--#
-- source: suite/opt_trace/t/bugs_no_prot_none.test:43
CREATE TABLE t1 (  
  pk INT(11),
  i1 INT(11),
  vc VARCHAR(10),  
  vc2 VARCHAR(10),
  PRIMARY KEY (pk), 
  KEY i1 (i1),
  KEY vc (vc)
) ENGINE=InnoDB, CHARSET utf8mb4;
--#
-- source: suite/opt_trace/t/bugs_no_prot_none.test:53
INSERT INTO t1 VALUES (1, -1281753088,'p','r');
--#
-- source: suite/opt_trace/t/bugs_no_prot_none.test:54
INSERT INTO t1 VALUES (4, NULL,'a','i');
--#
-- source: suite/opt_trace/t/bugs_no_prot_none.test:55
INSERT INTO t1 VALUES (5, NULL,'lhtrovamzq','t');
--#
-- source: suite/opt_trace/t/bugs_no_prot_none.test:56
INSERT INTO t1 VALUES (6, 3,'d','RZDUH');
--#
-- source: suite/opt_trace/t/bugs_no_prot_none.test:57
INSERT INTO t1 VALUES (7, 951910400,'z','it\'s');
--#
-- source: suite/opt_trace/t/bugs_no_prot_none.test:58
INSERT INTO t1 VALUES (8, 1067319296,'get','WZJHD');
--#
-- source: suite/opt_trace/t/bugs_no_prot_none.test:59
INSERT INTO t1 VALUES (9, -1666187264,'zqrdcenchy','me');
--#
-- source: suite/opt_trace/t/bugs_no_prot_none.test:60
INSERT INTO t1 VALUES (10, NULL,'what','there');
--#
-- source: suite/opt_trace/t/bugs_no_prot_none.test:62
CREATE TABLE t2 (
  vc VARCHAR(10),
  pk INT(11),
  PRIMARY KEY (pk),
  KEY vc2 (vc)
);
--#
-- source: suite/opt_trace/t/bugs_no_prot_none.test:69
INSERT INTO t2 VALUES ('ukkoeiwsgp',1);
--#
-- source: suite/opt_trace/t/bugs_no_prot_none.test:74
EXPLAIN
SELECT *
FROM t1 LEFT JOIN t2
     ON t1.i1 < t2.vc
WHERE t1.vc IN ( 'AVZPQ' )
      OR t1.i1 IS NULL AND t1.pk >= 9;
--#
-- source: suite/opt_trace/t/bugs_no_prot_none.test:81
SELECT *
FROM t1 LEFT JOIN t2
     ON t1.i1 < t2.vc
WHERE t1.vc IN ( 'AVZPQ' )
      OR t1.i1 IS NULL AND t1.pk >= 9;
--#
-- source: suite/opt_trace/t/charset.test:27
select (@query:=QUERY)+NULL, (@trace:=TRACE)+NULL from information_schema.OPTIMIZER_TRACE;
--#
-- source: suite/opt_trace/t/charset.test:29
select @query, @trace;
--#
-- source: suite/opt_trace/t/charset.test:53
create table t1(c char(4) primary key) charset latin1;
--#
-- source: suite/opt_trace/t/charset.test:64
create table `t
1	a`(`col
1	a` int, index `index
1	a` (`col
1	a`));
--#
-- source: suite/opt_trace/t/charset.test:69
insert into `t
1	a` values(2),(3);
--#
-- source: suite/opt_trace/t/charset.test:71
create view `v
1	a` as select * from `t
1	a`;
--#
-- source: suite/opt_trace/t/charset.test:74
select `col
1	a` from `v
1	a` where `col
1	a` < 6;
--#
-- source: suite/opt_trace/t/charset.test:78
select query, trace from information_schema.OPTIMIZER_TRACE;
--#
-- source: suite/opt_trace/t/charset.test:79
drop table `t
1	a`;
--#
-- source: suite/opt_trace/t/charset.test:81
drop view `v
1	a`;
--#
-- source: suite/opt_trace/t/debug.test:19
select * from information_schema.OPTIMIZER_TRACE;
--#
-- source: suite/opt_trace/t/derived_condition_pushdown.test:19
INSERT INTO t1 VALUES (1,26,1);
--#
-- source: suite/opt_trace/t/derived_condition_pushdown.test:20
INSERT INTO t1 VALUES (2,32,1);
--#
-- source: suite/opt_trace/t/derived_condition_pushdown.test:21
INSERT INTO t1 VALUES (3,90,1);
--#
-- source: suite/opt_trace/t/derived_condition_pushdown.test:24
SELECT * FROM (SELECT f1, f2, SUM(f3) OVER(PARTITION BY f1,f2)
FROM t1 GROUP BY f1) as dt WHERE f1 > 2 and f2 > 30 and (f1+f2) > 40;
--#
-- source: suite/opt_trace/t/derived_condition_pushdown.test:27
SELECT trace FROM information_schema.optimizer_trace;
--#
-- source: suite/opt_trace/t/derived_condition_pushdown.test:29
SELECT * FROM
(SELECT (i+j) AS g, f1 FROM
 (SELECT (f1+f2) AS i, (f1-f2) AS j FROM
  (SELECT f1+10 AS f1, f2+10 AS f2 FROM t1) AS dt0) AS dt1,
 (SELECT f1, f2 FROM t1) AS dt2) AS dt3
WHERE g > 26 and g+f1 > 31;
--#
-- source: suite/opt_trace/t/derived_condition_pushdown.test:37
SELECT * FROM
(SELECT f1, SUM(f1) OVER() AS f2 FROM t1 GROUP BY f1 UNION
 SELECT f1, CAST(f1 AS DECIMAL(10,2)) FROM t1
) as dt1 WHERE f1 > 26 and f2 > 31;
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:19
CREATE TABLE t1 (
       a INT, 
       b INT, 
       KEY (a,b)
);
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:26
INSERT INTO t1 VALUES (4,1), (4,2), (4,3);
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:27
INSERT INTO t1 VALUES (5,1), (5,2), (5,3);
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:41
EXPLAIN SELECT * FROM t1 WHERE a IN (1,2,3);
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:50
SELECT * FROM t1 WHERE a IN (1,2,3);
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:62
EXPLAIN SELECT * FROM t1 WHERE a=5 OR a>10 OR a IN (1);
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:63
SELECT * FROM information_schema.OPTIMIZER_TRACE;
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:70
EXPLAIN SELECT * FROM t1 WHERE a=5 OR a>10 OR a IN (1,2);
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:77
EXPLAIN SELECT * FROM t1 WHERE a=5 AND (b=2 OR b=3 OR b=4);
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:83
EXPLAIN SELECT * FROM t1 WHERE a=5 AND (b=2 OR b=3 OR b>4);
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:88
EXPLAIN SELECT * FROM t1 WHERE a=5 AND (b=2 OR b=3 OR b IS NULL);
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:93
EXPLAIN SELECT * FROM t1 WHERE a>5 AND (b=2 OR b=3 OR b=4);
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:101
EXPLAIN SELECT * FROM t1 WHERE a=5;
--#
-- source: suite/opt_trace/t/filesort_pack.test:16
CREATE TABLE t1 (
  c1 VARCHAR(1022) NOT NULL DEFAULT '',
  c2 VARCHAR(1022) NOT NULL DEFAULT '',
  c3 VARCHAR(1022) NOT NULL DEFAULT '',
  c4 VARCHAR(1022) NOT NULL DEFAULT '',
  c5 VARCHAR(1022) NOT NULL DEFAULT '',
  c6 VARCHAR(1022) NOT NULL DEFAULT '',
  c7 VARCHAR(1022) NOT NULL DEFAULT '',
  c8 VARCHAR(1022) NOT NULL DEFAULT '',
  c9 VARCHAR(1022) NOT NULL DEFAULT '',
  c10 VARCHAR(1022) NOT NULL DEFAULT '',
  c11 VARCHAR(1022) NOT NULL DEFAULT '',
  c12 VARCHAR(1022) NOT NULL DEFAULT '',
  c13 VARCHAR(1022) NOT NULL DEFAULT '',
  c14 VARCHAR(1022) NOT NULL DEFAULT '',
  c15 VARCHAR(1022) NOT NULL DEFAULT '',
  c16 VARCHAR(1022) NOT NULL DEFAULT '',
  c17 VARCHAR(1022) NOT NULL DEFAULT '',
  c18 VARCHAR(1022) NOT NULL DEFAULT '',
  c19 VARCHAR(1022) NOT NULL DEFAULT '',
  c20 VARCHAR(1022) NOT NULL DEFAULT '',
  c21 VARCHAR(1022) NOT NULL DEFAULT '',
  c22 VARCHAR(1022) NOT NULL DEFAULT '',
  c23 VARCHAR(1022) NOT NULL DEFAULT '',
  c24 VARCHAR(1022) NOT NULL DEFAULT '',
  c25 VARCHAR(1022) NOT NULL DEFAULT '',
  c26 VARCHAR(1022) NOT NULL DEFAULT '',
  c27 VARCHAR(1022) NOT NULL DEFAULT '',
  c28 VARCHAR(1022) NOT NULL DEFAULT '',
  c29 VARCHAR(1022) NOT NULL DEFAULT '',
  c30 VARCHAR(1022) NOT NULL DEFAULT '',
  c31 VARCHAR(1022) NOT NULL DEFAULT '',
  c32 VARCHAR(1022) NOT NULL DEFAULT '',
  c33 VARCHAR(1022) NOT NULL DEFAULT '',
  c34 VARCHAR(1022) NOT NULL DEFAULT '',
  c35 VARCHAR(1022) NOT NULL DEFAULT '',
  c36 VARCHAR(1022) NOT NULL DEFAULT '',
  c37 VARCHAR(1022) NOT NULL DEFAULT '',
  c38 VARCHAR(1022) NOT NULL DEFAULT '',
  c39 VARCHAR(1022) NOT NULL DEFAULT '',
  c40 VARCHAR(1022) NOT NULL DEFAULT '',
  c41 VARCHAR(1022) NOT NULL DEFAULT '',
  c42 VARCHAR(1022) NOT NULL DEFAULT '',
  c43 VARCHAR(1022) NOT NULL DEFAULT '',
  c44 VARCHAR(1022) NOT NULL DEFAULT '',
  c45 VARCHAR(1022) NOT NULL DEFAULT '',
  c46 VARCHAR(1022) NOT NULL DEFAULT '',
  c47 VARCHAR(1022) NOT NULL DEFAULT '',
  c48 VARCHAR(1022) NOT NULL DEFAULT '',
  c49 VARCHAR(1022) NOT NULL DEFAULT '',
  c50 VARCHAR(1022) NOT NULL DEFAULT '',
  c51 VARCHAR(1022) NOT NULL DEFAULT '',
  c52 VARCHAR(1022) NOT NULL DEFAULT '',
  c53 VARCHAR(1022) NOT NULL DEFAULT '',
  c54 VARCHAR(1022) NOT NULL DEFAULT '',
  c55 VARCHAR(1022) NOT NULL DEFAULT '',
  c56 VARCHAR(1022) NOT NULL DEFAULT '',
  c57 VARCHAR(1022) NOT NULL DEFAULT '',
  c58 VARCHAR(1022) NOT NULL DEFAULT '',
  c59 VARCHAR(1022) NOT NULL DEFAULT '',
  c60 VARCHAR(1022) NOT NULL DEFAULT '',
  c61 VARCHAR(1022) NOT NULL DEFAULT '',
  c62 VARCHAR(1022) NOT NULL DEFAULT '',
  c63 VARCHAR(1022) NOT NULL DEFAULT '',
  c64 VARCHAR(1021) NOT NULL DEFAULT ''
) ENGINE = INNODB, charset latin1;
--#
-- source: suite/opt_trace/t/filesort_pack.test:108
CREATE TABLE t1 (
  c1 CHAR(255) NOT NULL DEFAULT '',
  c2 CHAR(255) NOT NULL DEFAULT '',
  c3 CHAR(255) NOT NULL DEFAULT '',
  c4 CHAR(255) NOT NULL DEFAULT '',
  c5 CHAR(255) NOT NULL DEFAULT '',
  c6 CHAR(255) NOT NULL DEFAULT '',
  c7 CHAR(255) NOT NULL DEFAULT '',
  c8 CHAR(255) NOT NULL DEFAULT '',
  c9 CHAR(255) NOT NULL DEFAULT '',
  c10 CHAR(255) NOT NULL DEFAULT '',
  c11 CHAR(255) NOT NULL DEFAULT '',
  c12 CHAR(255) NOT NULL DEFAULT '',
  c13 CHAR(255) NOT NULL DEFAULT '',
  c14 CHAR(255) NOT NULL DEFAULT '',
  c15 CHAR(255) NOT NULL DEFAULT '',
  c16 CHAR(255) NOT NULL DEFAULT '',
  c17 CHAR(255) NOT NULL DEFAULT '',
  c18 CHAR(255) NOT NULL DEFAULT '',
  c19 CHAR(255) NOT NULL DEFAULT '',
  c20 CHAR(255) NOT NULL DEFAULT '',
  c21 CHAR(255) NOT NULL DEFAULT '',
  c22 CHAR(255) NOT NULL DEFAULT '',
  c23 CHAR(255) NOT NULL DEFAULT '',
  c24 CHAR(255) NOT NULL DEFAULT '',
  c25 CHAR(255) NOT NULL DEFAULT '',
  c26 CHAR(255) NOT NULL DEFAULT '',
  c27 CHAR(255) NOT NULL DEFAULT '',
  c28 CHAR(255) NOT NULL DEFAULT '',
  c29 CHAR(255) NOT NULL DEFAULT '',
  c30 CHAR(255) NOT NULL DEFAULT '',
  c31 CHAR(255) NOT NULL DEFAULT '',
  c32 CHAR(255) NOT NULL DEFAULT '',
  c33 CHAR(255) NOT NULL DEFAULT '',
  c34 CHAR(255) NOT NULL DEFAULT '',
  c35 CHAR(255) NOT NULL DEFAULT '',
  c36 CHAR(255) NOT NULL DEFAULT '',
  c37 CHAR(255) NOT NULL DEFAULT '',
  c38 CHAR(255) NOT NULL DEFAULT '',
  c39 CHAR(255) NOT NULL DEFAULT '',
  c40 CHAR(255) NOT NULL DEFAULT '',
  c41 CHAR(255) NOT NULL DEFAULT '',
  c42 CHAR(255) NOT NULL DEFAULT '',
  c43 CHAR(255) NOT NULL DEFAULT '',
  c44 CHAR(255) NOT NULL DEFAULT '',
  c45 CHAR(255) NOT NULL DEFAULT '',
  c46 CHAR(255) NOT NULL DEFAULT '',
  c47 CHAR(255) NOT NULL DEFAULT '',
  c48 CHAR(255) NOT NULL DEFAULT '',
  c49 CHAR(255) NOT NULL DEFAULT '',
  c50 CHAR(255) NOT NULL DEFAULT '',
  c51 CHAR(255) NOT NULL DEFAULT '',
  c52 CHAR(255) NOT NULL DEFAULT '',
  c53 CHAR(255) NOT NULL DEFAULT '',
  c54 CHAR(255) NOT NULL DEFAULT '',
  c55 CHAR(255) NOT NULL DEFAULT '',
  c56 CHAR(255) NOT NULL DEFAULT '',
  c57 CHAR(255) NOT NULL DEFAULT '',
  c58 CHAR(255) NOT NULL DEFAULT '',
  c59 CHAR(255) NOT NULL DEFAULT '',
  c60 CHAR(255) NOT NULL DEFAULT '',
  c61 CHAR(255) NOT NULL DEFAULT '',
  c62 CHAR(255) NOT NULL DEFAULT '',
  c63 CHAR(255) NOT NULL DEFAULT '',
  c64 CHAR(255) NOT NULL DEFAULT '',
  c65 CHAR(255) NOT NULL DEFAULT '',
  c66 CHAR(255) NOT NULL DEFAULT '',
  c67 CHAR(255) NOT NULL DEFAULT '',
  c68 CHAR(255) NOT NULL DEFAULT '',
  c69 CHAR(255) NOT NULL DEFAULT '',
  c70 CHAR(255) NOT NULL DEFAULT '',
  c71 CHAR(255) NOT NULL DEFAULT '',
  c72 CHAR(255) NOT NULL DEFAULT '',
  c73 CHAR(255) NOT NULL DEFAULT '',
  c74 CHAR(255) NOT NULL DEFAULT '',
  c75 CHAR(255) NOT NULL DEFAULT '',
  c76 CHAR(255) NOT NULL DEFAULT '',
  c77 CHAR(255) NOT NULL DEFAULT '',
  c78 CHAR(255) NOT NULL DEFAULT '',
  c79 CHAR(255) NOT NULL DEFAULT '',
  c80 CHAR(255) NOT NULL DEFAULT '',
  c81 CHAR(255) NOT NULL DEFAULT '',
  c82 CHAR(255) NOT NULL DEFAULT '',
  c83 CHAR(255) NOT NULL DEFAULT '',
  c84 CHAR(255) NOT NULL DEFAULT '',
  c85 CHAR(255) NOT NULL DEFAULT '',
  c86 CHAR(255) NOT NULL DEFAULT '',
  c87 CHAR(255) NOT NULL DEFAULT '',
  c88 CHAR(255) NOT NULL DEFAULT '',
  c89 CHAR(255) NOT NULL DEFAULT '',
  c90 CHAR(255) NOT NULL DEFAULT '',
  c91 CHAR(255) NOT NULL DEFAULT '',
  c92 CHAR(255) NOT NULL DEFAULT '',
  c93 CHAR(255) NOT NULL DEFAULT '',
  c94 CHAR(255) NOT NULL DEFAULT '',
  c95 CHAR(255) NOT NULL DEFAULT '',
  c96 CHAR(255) NOT NULL DEFAULT '',
  c97 CHAR(255) NOT NULL DEFAULT '',
  c98 CHAR(255) NOT NULL DEFAULT '',
  c99 CHAR(255) NOT NULL DEFAULT '',
  c100 CHAR(255) NOT NULL DEFAULT '',
  c101 CHAR(255) NOT NULL DEFAULT '',
  c102 CHAR(255) NOT NULL DEFAULT '',
  c103 CHAR(255) NOT NULL DEFAULT '',
  c104 CHAR(255) NOT NULL DEFAULT '',
  c105 CHAR(255) NOT NULL DEFAULT '',
  c106 CHAR(255) NOT NULL DEFAULT '',
  c107 CHAR(255) NOT NULL DEFAULT '',
  c108 CHAR(255) NOT NULL DEFAULT '',
  c109 CHAR(255) NOT NULL DEFAULT '',
  c110 CHAR(255) NOT NULL DEFAULT '',
  c111 CHAR(255) NOT NULL DEFAULT '',
  c112 CHAR(255) NOT NULL DEFAULT '',
  c113 CHAR(255) NOT NULL DEFAULT '',
  c114 CHAR(255) NOT NULL DEFAULT '',
  c115 CHAR(255) NOT NULL DEFAULT '',
  c116 CHAR(255) NOT NULL DEFAULT '',
  c117 CHAR(255) NOT NULL DEFAULT '',
  c118 CHAR(255) NOT NULL DEFAULT '',
  c119 CHAR(255) NOT NULL DEFAULT '',
  c120 CHAR(255) NOT NULL DEFAULT '',
  c121 CHAR(255) NOT NULL DEFAULT '',
  c122 CHAR(255) NOT NULL DEFAULT '',
  c123 CHAR(255) NOT NULL DEFAULT '',
  c124 CHAR(255) NOT NULL DEFAULT '',
  c125 CHAR(255) NOT NULL DEFAULT '',
  c126 CHAR(255) NOT NULL DEFAULT '',
  c127 CHAR(255) NOT NULL DEFAULT '',
  c128 CHAR(255) NOT NULL DEFAULT '',
  c129 CHAR(255) NOT NULL DEFAULT '',
  c130 CHAR(255) NOT NULL DEFAULT '',
  c131 CHAR(255) NOT NULL DEFAULT '',
  c132 CHAR(255) NOT NULL DEFAULT '',
  c133 CHAR(255) NOT NULL DEFAULT '',
  c134 CHAR(255) NOT NULL DEFAULT '',
  c135 CHAR(255) NOT NULL DEFAULT '',
  c136 CHAR(255) NOT NULL DEFAULT '',
  c137 CHAR(255) NOT NULL DEFAULT '',
  c138 CHAR(255) NOT NULL DEFAULT '',
  c139 CHAR(255) NOT NULL DEFAULT '',
  c140 CHAR(255) NOT NULL DEFAULT '',
  c141 CHAR(255) NOT NULL DEFAULT '',
  c142 CHAR(255) NOT NULL DEFAULT '',
  c143 CHAR(255) NOT NULL DEFAULT '',
  c144 CHAR(255) NOT NULL DEFAULT '',
  c145 CHAR(255) NOT NULL DEFAULT '',
  c146 CHAR(255) NOT NULL DEFAULT '',
  c147 CHAR(255) NOT NULL DEFAULT '',
  c148 CHAR(255) NOT NULL DEFAULT '',
  c149 CHAR(255) NOT NULL DEFAULT '',
  c150 CHAR(255) NOT NULL DEFAULT '',
  c151 CHAR(255) NOT NULL DEFAULT '',
  c152 CHAR(255) NOT NULL DEFAULT '',
  c153 CHAR(255) NOT NULL DEFAULT '',
  c154 CHAR(255) NOT NULL DEFAULT '',
  c155 CHAR(255) NOT NULL DEFAULT '',
  c156 CHAR(255) NOT NULL DEFAULT '',
  c157 CHAR(255) NOT NULL DEFAULT '',
  c158 CHAR(255) NOT NULL DEFAULT '',
  c159 CHAR(255) NOT NULL DEFAULT '',
  c160 CHAR(255) NOT NULL DEFAULT '',
  c161 CHAR(255) NOT NULL DEFAULT '',
  c162 CHAR(255) NOT NULL DEFAULT '',
  c163 CHAR(255) NOT NULL DEFAULT '',
  c164 CHAR(255) NOT NULL DEFAULT '',
  c165 CHAR(255) NOT NULL DEFAULT '',
  c166 CHAR(255) NOT NULL DEFAULT '',
  c167 CHAR(255) NOT NULL DEFAULT '',
  c168 CHAR(255) NOT NULL DEFAULT '',
  c169 CHAR(255) NOT NULL DEFAULT '',
  c170 CHAR(255) NOT NULL DEFAULT '',
  c171 CHAR(255) NOT NULL DEFAULT '',
  c172 CHAR(255) NOT NULL DEFAULT '',
  c173 CHAR(255) NOT NULL DEFAULT '',
  c174 CHAR(255) NOT NULL DEFAULT '',
  c175 CHAR(255) NOT NULL DEFAULT '',
  c176 CHAR(255) NOT NULL DEFAULT '',
  c177 CHAR(255) NOT NULL DEFAULT '',
  c178 CHAR(255) NOT NULL DEFAULT '',
  c179 CHAR(255) NOT NULL DEFAULT '',
  c180 CHAR(255) NOT NULL DEFAULT '',
  c181 CHAR(255) NOT NULL DEFAULT '',
  c182 CHAR(255) NOT NULL DEFAULT '',
  c183 CHAR(255) NOT NULL DEFAULT '',
  c184 CHAR(255) NOT NULL DEFAULT '',
  c185 CHAR(255) NOT NULL DEFAULT '',
  c186 CHAR(255) NOT NULL DEFAULT '',
  c187 CHAR(255) NOT NULL DEFAULT '',
  c188 CHAR(255) NOT NULL DEFAULT '',
  c189 CHAR(255) NOT NULL DEFAULT '',
  c190 CHAR(255) NOT NULL DEFAULT '',
  c191 CHAR(255) NOT NULL DEFAULT '',
  c192 CHAR(255) NOT NULL DEFAULT '',
  c193 CHAR(255) NOT NULL DEFAULT '',
  c194 CHAR(255) NOT NULL DEFAULT '',
  c195 CHAR(255) NOT NULL DEFAULT '',
  c196 CHAR(255) NOT NULL DEFAULT '',
  c197 CHAR(255) NOT NULL DEFAULT '',
  c198 CHAR(255) NOT NULL DEFAULT '',
  c199 CHAR(255) NOT NULL DEFAULT '',
  c200 CHAR(255) NOT NULL DEFAULT '',
  c201 CHAR(255) NOT NULL DEFAULT '',
  c202 CHAR(255) NOT NULL DEFAULT '',
  c203 CHAR(255) NOT NULL DEFAULT '',
  c204 CHAR(255) NOT NULL DEFAULT '',
  c205 CHAR(255) NOT NULL DEFAULT '',
  c206 CHAR(255) NOT NULL DEFAULT '',
  c207 CHAR(255) NOT NULL DEFAULT '',
  c208 CHAR(255) NOT NULL DEFAULT '',
  c209 CHAR(255) NOT NULL DEFAULT '',
  c210 CHAR(255) NOT NULL DEFAULT '',
  c211 CHAR(255) NOT NULL DEFAULT '',
  c212 CHAR(255) NOT NULL DEFAULT '',
  c213 CHAR(255) NOT NULL DEFAULT '',
  c214 CHAR(255) NOT NULL DEFAULT '',
  c215 CHAR(255) NOT NULL DEFAULT '',
  c216 CHAR(255) NOT NULL DEFAULT '',
  c217 CHAR(255) NOT NULL DEFAULT '',
  c218 CHAR(255) NOT NULL DEFAULT '',
  c219 CHAR(255) NOT NULL DEFAULT '',
  c220 CHAR(255) NOT NULL DEFAULT '',
  c221 CHAR(255) NOT NULL DEFAULT '',
  c222 CHAR(255) NOT NULL DEFAULT '',
  c223 CHAR(255) NOT NULL DEFAULT '',
  c224 CHAR(255) NOT NULL DEFAULT '',
  c225 CHAR(255) NOT NULL DEFAULT '',
  c226 CHAR(255) NOT NULL DEFAULT '',
  c227 CHAR(255) NOT NULL DEFAULT '',
  c228 CHAR(255) NOT NULL DEFAULT '',
  c229 CHAR(255) NOT NULL DEFAULT '',
  c230 CHAR(255) NOT NULL DEFAULT '',
  c231 CHAR(255) NOT NULL DEFAULT '',
  c232 CHAR(255) NOT NULL DEFAULT '',
  c233 CHAR(255) NOT NULL DEFAULT '',
  c234 CHAR(255) NOT NULL DEFAULT '',
  c235 CHAR(255) NOT NULL DEFAULT '',
  c236 CHAR(255) NOT NULL DEFAULT '',
  c237 CHAR(255) NOT NULL DEFAULT '',
  c238 CHAR(255) NOT NULL DEFAULT '',
  c239 CHAR(255) NOT NULL DEFAULT '',
  c240 CHAR(255) NOT NULL DEFAULT '',
  c241 CHAR(255) NOT NULL DEFAULT '',
  c242 CHAR(255) NOT NULL DEFAULT '',
  c243 CHAR(255) NOT NULL DEFAULT '',
  c244 CHAR(255) NOT NULL DEFAULT '',
  c245 CHAR(255) NOT NULL DEFAULT '',
  c246 CHAR(255) NOT NULL DEFAULT '',
  c247 CHAR(255) NOT NULL DEFAULT '',
  c248 CHAR(255) NOT NULL DEFAULT '',
  c249 CHAR(255) NOT NULL DEFAULT '',
  c250 CHAR(255) NOT NULL DEFAULT '',
  c251 CHAR(255) NOT NULL DEFAULT '',
  c252 CHAR(255) NOT NULL DEFAULT '',
  c253 CHAR(255) NOT NULL DEFAULT '',
  c254 CHAR(255) NOT NULL DEFAULT '',
  c255 CHAR(255) NOT NULL DEFAULT '',
  c256 CHAR(255) NOT NULL DEFAULT '',
  c257 CHAR(254) NOT NULL DEFAULT ''
) ENGINE = INNODB ROW_FORMAT=COMPACT charset latin1;
--#
-- source: suite/opt_trace/t/fulltext.test:22
INSERT INTO t1 VALUES('Testing how', 'full-text search'),
                     ('is printed to the', 'optimizer trace.'),
                     ('We need test coverage','of that too');
--#
-- source: suite/opt_trace/t/histograms.test:10
SELECT JSON_EXTRACT(trace, @path) FROM information_schema.OPTIMIZER_TRACE;
--#
-- source: suite/opt_trace/t/histograms.test:14
INSERT INTO t1 VALUES (1, 10), (2, 20), (3, 30), (4, 40), (5, 50), (NULL, NULL);
--#
-- source: suite/opt_trace/t/histograms.test:16
UPDATE mysql.innodb_table_stats SET n_rows = 6
WHERE database_name = "test" AND table_name = "t1";
--#
-- source: suite/opt_trace/t/histograms.test:19
EXPLAIN SELECT * FROM t1 WHERE col1 < 4;
--#
-- source: suite/opt_trace/t/histograms.test:22
EXPLAIN SELECT * FROM t1 WHERE col1 > 4;
--#
-- source: suite/opt_trace/t/histograms.test:25
EXPLAIN SELECT * FROM t1 WHERE col1 >= 4;
--#
-- source: suite/opt_trace/t/histograms.test:28
EXPLAIN SELECT * FROM t1 WHERE col1 <= 4;
--#
-- source: suite/opt_trace/t/histograms.test:31
EXPLAIN SELECT * FROM t1 WHERE col1 = 4;
--#
-- source: suite/opt_trace/t/histograms.test:34
EXPLAIN SELECT * FROM t1 WHERE col1 != 4;
--#
-- source: suite/opt_trace/t/histograms.test:37
EXPLAIN SELECT * FROM t1 WHERE col1 <> 4;
--#
-- source: suite/opt_trace/t/histograms.test:40
EXPLAIN SELECT * FROM t1 WHERE col1 BETWEEN 4 AND 6;
--#
-- source: suite/opt_trace/t/histograms.test:43
EXPLAIN SELECT * FROM t1 WHERE col1 NOT BETWEEN 4 AND 6;
--#
-- source: suite/opt_trace/t/histograms.test:46
EXPLAIN SELECT * FROM t1 WHERE col1 IS NULL;
--#
-- source: suite/opt_trace/t/histograms.test:49
EXPLAIN SELECT * FROM t1 WHERE col1 IS NOT NULL;
--#
-- source: suite/opt_trace/t/histograms.test:61
INSERT INTO t1 VALUES (15, 84), (19, 51), (70, 52), (54, 82), (33, 93), (80, 0),
(51, 82), (50, 14), (22, 27), (96, 82), (96, 3), (86, 61), (4, 58), (95, 20),
(28, 56), (64, 99), (10, 85), (30, 81), (13, 85), (28, 94);
--#
-- source: suite/opt_trace/t/histograms.test:64
CREATE INDEX idx1 ON t1 (col1, col2);
--#
-- source: suite/opt_trace/t/histograms.test:68
EXPLAIN SELECT * FROM t1 WHERE col1 > 10 AND col2 < 88;
--#
-- source: suite/opt_trace/t/histograms.test:78
INSERT INTO t1 VALUES (1), (2), (3), (4), (5), (6), (7), (8);
--#
-- source: suite/opt_trace/t/histograms.test:82
EXPLAIN SELECT * FROM t1 WHERE col1 > 2 AND col1 <= 7;
--#
-- source: suite/opt_trace/t/histograms.test:87
SELECT JSON_EXTRACT(trace, "$**.final_filtering_effect")
  FROM information_schema.OPTIMIZER_TRACE;
--#
-- source: suite/opt_trace/t/join_order.test:14
create table json_tab(je json);
--#
-- source: suite/opt_trace/t/join_order.test:16
select json_extract(trace,"$.steps[*].join_optimization.steps[*].join_optimizer[*]") je
         from information_schema.optimizer_trace;
--#
-- source: suite/opt_trace/t/join_order.test:19
json_tab, json_table(json_tab.je, "$[*]" COLUMNS(t text path "$")) as jt
  where jt.t like '%current access paths%join_order%' order by t;
--#
-- source: suite/opt_trace/t/join_order.test:25
create table t1(id int primary key);
--#
-- source: suite/opt_trace/t/join_order.test:28
select * from t1, t1 t2, t1 t3 where t1.id = t2.id and t2.id = t3.id;
--#
-- source: suite/opt_trace/t/join_order.test:40
create table t1 (a int primary key, b int);
--#
-- source: suite/opt_trace/t/join_order.test:44
with x1 as (select max(a) as m1 from t1 group by b)
  select * from t1 y1 left join t1 y2 on y1.a=-y2.a
    where y1.b+y2.b = (select max(m1) from x1);
--#
-- source: suite/opt_trace/t/join_order.test:53
drop table json_tab;
--#
-- source: suite/opt_trace/t/opt_hints_index_merge.test:4
CREATE TABLE t1 (f1 INT, f2 INT, f3 CHAR(1), f4 CHAR(1), f5 CHAR(1), f6 CHAR(1),
PRIMARY KEY (f5, f1), KEY (f2), KEY (f3), KEY (f4)) ENGINE=INNODB;
--#
-- source: suite/opt_trace/t/opt_hints_index_merge.test:6
INSERT INTO t1 VALUES (1, 1, 'a', 'h', 'i', ''), (2, 3, 'a', 'h', 'i', ''), (3, 2, 'b', '', 'j', ''), (4, 2, 'b', '', 'j', '');
--#
-- source: suite/opt_trace/t/opt_hints_index_merge.test:7
INSERT INTO t1 VALUES (5, 1, 'a', 'h', 'i', ''), (6, 3, 'a', 'h', 'i', ''), (7, 2, 'b', '', 'j', ''), (8, 2, 'b', '', 'j', '');
--#
-- source: suite/opt_trace/t/opt_hints_index_merge.test:8
INSERT INTO t1 SELECT f1 + 8, f2, f3, f4, f5, f6 FROM t1;
--#
-- source: suite/opt_trace/t/opt_hints_index_merge.test:9
INSERT INTO t1 SELECT f1 + 16, f2, f3, f4, f5, f6 FROM t1;
--#
-- source: suite/opt_trace/t/opt_hints_index_merge.test:10
INSERT INTO t1 VALUES (33, 3, 'c', 'g', '', ''), (34, 4, 'c', 'g', '', ''), (35, 5, 'd', 'f', '', ''), (36, 6, 'd', 'f', '', '');
--#
-- source: suite/opt_trace/t/opt_hints_index_merge.test:11
INSERT INTO t1 SELECT f1 + 36, f2, f3, f4, f5, f6 FROM t1;
--#
-- source: suite/opt_trace/t/opt_hints_index_merge.test:12
INSERT INTO t1 SELECT f1 + 72, f2, f3, f4, f5, f6 FROM t1;
--#
-- source: suite/opt_trace/t/opt_hints_index_merge.test:13
INSERT INTO t1 SELECT f1 + 144, f2, f3, f4, f5, f6 FROM t1;
--#
-- source: suite/opt_trace/t/opt_hints_index_merge.test:21
EXPLAIN SELECT   f1 FROM t1 WHERE f2 = 5 OR f3 = 'c' OR f4 = 'f';
--#
-- source: suite/opt_trace/t/opt_hints_index_merge.test:25
EXPLAIN SELECT   COUNT(*) FROM t1 WHERE f4 = 'h' AND f2 = 2 AND f3 = 'b';
--#
-- source: suite/opt_trace/t/opt_hints_index_merge.test:30
EXPLAIN SELECT   * FROM t1 WHERE (f2 = 5 OR f3  = 'b') AND (f2 BETWEEN 300 AND 310 OR f4 = 'b');
--#
-- source: suite/opt_trace/t/opt_hints_index_merge.test:33
EXPLAIN SELECT   * FROM t1 WHERE (f2 = 5 OR f3  = 'b') AND (f2 BETWEEN 1 AND 10 OR f4 = 'b');
--#
-- source: suite/opt_trace/t/range_no_prot.test:20
CREATE TABLE t(i INT PRIMARY KEY, b BINARY(16), INDEX i_b(b));
--#
-- source: suite/opt_trace/t/range_no_prot.test:21
INSERT INTO t VALUES (1, x'D95B94336A9946A39CF5B58CFE772D8C');
--#
-- source: suite/opt_trace/t/range_no_prot.test:22
INSERT INTO t VALUES (2, NULL);
--#
-- source: suite/opt_trace/t/range_no_prot.test:24
EXPLAIN SELECT * FROM t WHERE b IN (0xD95B94336A9946A39CF5B58CFE772D8C);
--#
-- source: suite/opt_trace/t/range_no_prot.test:27
EXPLAIN SELECT * FROM t WHERE b IS NULL;
--#
-- source: suite/opt_trace/t/range_no_prot.test:39
CREATE TABLE t1(
 pk INT AUTO_INCREMENT PRIMARY KEY,
 col_geom GEOMETRY NOT NULL SRID 0
) ENGINE=MyISAM;
--#
-- source: suite/opt_trace/t/range_no_prot.test:44
INSERT INTO t1 VALUES (1, ST_GeomFromText('POINT(10 10)'));
--#
-- source: suite/opt_trace/t/range_no_prot.test:45
INSERT INTO t1 VALUES (2, ST_GeomFromText('POINT(11 11)'));
--#
-- source: suite/opt_trace/t/range_no_prot.test:47
CREATE SPATIAL INDEX idx3 on t1(col_geom);
--#
-- source: suite/opt_trace/t/range_no_prot.test:50
EXPLAIN
SELECT pk, ST_AsText(col_geom)
FROM t1 
WHERE MBREquals(t1.col_geom, ST_GeomFromText('POINT(12 13)'));
--#
-- source: suite/opt_trace/t/range_no_prot.test:55
SELECT show_json_object('"range_scan_alternatives": [', TRACE)
FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE;
--#
-- source: suite/opt_trace/t/skip_scan.test:13
EXPLAIN SELECT a, b, c, d FROM t WHERE a = 2 AND d >= 98 AND e = 2;
--#
-- source: suite/opt_trace/t/skip_scan.test:14
SELECT count(*) FROM information_schema.optimizer_trace WHERE trace LIKE '%query_references_nonkey_column%';
--#
-- source: suite/opt_trace/t/skip_scan.test:16
EXPLAIN SELECT a, b, c, d FROM t WHERE a = 5 OR b = 2 AND d >= 98;
--#
-- source: suite/opt_trace/t/skip_scan.test:17
SELECT count(*) FROM information_schema.optimizer_trace WHERE trace LIKE '%disjuntive_predicate_present%';
--#
-- source: suite/opt_trace/t/skip_scan.test:19
EXPLAIN SELECT a, b, c, d FROM t WHERE a = 5 OR b = 2 OR d >= 98;
--#
-- source: suite/opt_trace/t/skip_scan.test:22
EXPLAIN SELECT a, b, c, d FROM t WHERE a = 5 OR d >= 98;
--#
-- source: suite/opt_trace/t/skip_scan.test:25
EXPLAIN SELECT a, b, c, d FROM t WHERE ((a = 5 AND b = 2) OR a = 2) and d >= 98;
--#
-- source: suite/opt_trace/t/skip_scan.test:26
SELECT count(*) FROM information_schema.optimizer_trace WHERE trace LIKE '%keypart_in_disjunctive_query%';
--#
-- source: suite/opt_trace/t/skip_scan.test:28
EXPLAIN SELECT a, b, c, d FROM t WHERE a > 2 AND d >= 98;
--#
-- source: suite/opt_trace/t/skip_scan.test:29
SELECT count(*) FROM information_schema.optimizer_trace WHERE trace LIKE '%prefix_not_const_equality%';
--#
-- source: suite/opt_trace/t/skip_scan.test:31
EXPLAIN SELECT a, b, c, d FROM t WHERE a = 2 AND (d >= 98 OR d < 2);
--#
-- source: suite/opt_trace/t/skip_scan.test:32
SELECT count(*) FROM information_schema.optimizer_trace WHERE trace LIKE '%range_predicate_too_complex%';
--#
-- source: suite/opt_trace/t/skip_scan.test:34
EXPLAIN SELECT a, b, c, d FROM t WHERE a = 2 AND b = 2;
--#
-- source: suite/opt_trace/t/skip_scan.test:35
SELECT count(*) FROM information_schema.optimizer_trace WHERE trace LIKE '%no_range_predicate%';
--#
-- source: suite/opt_trace/t/skip_scan.test:37
EXPLAIN SELECT a, b, c, d FROM t WHERE (a < 1 OR a = 4 OR a = 5) AND b IN (1, 2, 3) AND d >= 98;
--#
-- source: suite/opt_trace/t/skip_scan.test:41
EXPLAIN SELECT a, b, c, d FROM t WHERE a IN (1, 2, 3, 4, 5) AND b IN (1, 2, 3) AND d >= 98;
--#
-- source: suite/opt_trace/t/skip_scan.test:42
SELECT * FROM information_schema.optimizer_trace;
--#
-- source: suite/opt_trace/t/skip_scan.test:44
EXPLAIN SELECT b, c, d FROM t WHERE a = 5 AND c > 4 AND d < 3;
--#
-- source: suite/opt_trace/t/skip_scan.test:47
EXPLAIN SELECT b, c, d FROM t WHERE a = 5 AND d < 3;
--#
-- source: suite/opt_trace/t/skip_scan.test:51
EXPLAIN SELECT b FROM t WHERE d < 2;
--#
-- source: suite/opt_trace/t/skip_scan.test:61
CREATE TABLE t1 (f1 VARCHAR(10), f2 CHAR(10), f3 INT, KEY(f1, f2, f3));
--#
-- source: suite/opt_trace/t/skip_scan.test:62
INSERT INTO t1 VALUES ('a', 'aaaa', 1);
--#
-- source: suite/opt_trace/t/skip_scan.test:64
EXPLAIN SELECT   count(*) FROM t1 WHERE f1 BETWEEN 'a' and 'a ' AND f3 > 0;
--#
-- source: suite/opt_trace/t/skip_scan.test:65
SELECT count(*) FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE WHERE trace LIKE '%prefix_not_const_equality%';
--#
-- source: suite/opt_trace/t/temp_table.test:12
CREATE TABLE tmp (
  pk INT PRIMARY KEY AUTO_INCREMENT,
  col1 CHAR (1)
);
--#
-- source: suite/opt_trace/t/temp_table.test:17
INSERT INTO tmp(col1) VALUES ('a'),('b'),('c'),('d'),('e'),('f'),('g'),('h');
--#
-- source: suite/opt_trace/t/temp_table.test:19
CREATE TABLE t1 (
  uniq VARCHAR(10),
  col1 VARCHAR(10),
  col2 VARCHAR(1024)
) CHARSET utf8mb4;
--#
-- source: suite/opt_trace/t/temp_table.test:25
INSERT INTO t1 SELECT pk, col1, col1 FROM tmp;
--#
-- source: suite/opt_trace/t/temp_table.test:30
SELECT uniq, col1 FROM t1 GROUP BY col2,uniq LIMIT 3;
--#
-- source: suite/opt_trace/t/temp_table.test:36
SELECT uniq, col1, col2 FROM t1 GROUP BY uniq ;
--#
-- source: suite/opt_trace/t/temp_table.test:40
select @@tmp_table_size;
--#
-- source: suite/opt_trace/t/temp_table.test:45
INSERT INTO t1 SELECT pk+8, col1, col1 FROM tmp;
--#
-- source: suite/opt_trace/t/temp_table.test:48
SELECT uniq, col1, col2 FROM t1 GROUP BY uniq;
--#
-- source: suite/opt_trace/t/temp_table.test:57
SELECT pool_id FROM information_schema.INNODB_BUFFER_PAGE LIMIT 1;
--#
-- source: suite/opt_trace/t/temp_table.test:62
DROP TABLE t1, tmp;
--#
-- source: suite/opt_trace/t/temp_table.test:68
CREATE TABLE t1 (
  c1 INT AUTO_INCREMENT PRIMARY KEY,
  c2 VARCHAR(250)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/opt_trace/t/temp_table.test:73
INSERT INTO t1(c2) VALUES ('b'),('b');
--#
-- source: suite/opt_trace/t/temp_table.test:74
INSERT INTO t1(c2) SELECT t1.c2 FROM t1, t1 t2, t1 t3, t1 t4, t1 t5, t1 t6;
--#
-- source: suite/opt_trace/t/temp_table.test:88
SELECT c1,GROUP_CONCAT(c2) cc FROM
  (SELECT * FROM t1 UNION SELECT c1, 'a' FROM t1) tt
  GROUP BY c1
  ORDER BY cc;
--#
-- source: suite/opt_trace/t/temp_table.test:105
CREATE TABLE t1(name VARCHAR(64), type TEXT);
--#
-- source: suite/opt_trace/t/temp_table.test:106
INSERT INTO t1(name, type) VALUES
  ('t1', 'table'),
  ('t2', 'table'),
  ('t3', 'table'),
  ('t4', 'table'),
  ('t5', 'table'),
  ('t6', 'table'),
  ('t7', 'table'),
  ('t8', 'table'),
  ('t9', 'table'),
  ('t10', 'table'),
  ('t11', 'table');
--#
-- source: suite/opt_trace/t/temp_table.test:119
CREATE TABLE t2(name VARCHAR(64), data TEXT);
--#
-- source: suite/opt_trace/t/temp_table.test:120
INSERT INTO t2(name, data) VALUES
  ('t1', 'data'),
  ('t2', 'data'),
  ('t3', 'data'),
  ('t4', 'data'),
  ('t5', 'data'),
  ('t6', 'data'),
  ('t7', 'data'),
  ('t8', 'data');
--#
-- source: suite/opt_trace/t/temp_table.test:146
SELECT name, data FROM t2 WHERE name IN
( SELECT name FROM t1 WHERE type='table');
--#
-- source: suite/parts/t/part_ctype_utf32.test:20
CREATE TABLE t1 (
 a enum('a') CHARACTER SET utf32 COLLATE utf32_spanish2_ci
) PARTITION BY KEY(a) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_analyze.test:12
INSERT INTO t1 VALUES(0,'abc'),(100,'abc'),(200,'abc'),(300,'abc'),(400,'abc');
--#
-- source: suite/parts/t/partition_basic_symlink_innodb.test:58
PARTITION BY HASH (c1) (
  PARTITION p0
    DATA DIRECTORY = '$MYSQLTEST_VARDIR/mysql-test-data-dir'
    INDEX DIRECTORY = '$MYSQLTEST_VARDIR/mysql-test-idx-dir',
  PARTITION p1
    DATA DIRECTORY = '$MYSQLTEST_VARDIR/mysql-test-data-dir'
    INDEX DIRECTORY = '$MYSQLTEST_VARDIR/mysql-test-idx-dir'
);
--#
-- source: suite/parts/t/partition_basic_symlink_innodb.test:80
PARTITION BY HASH (c1)
(PARTITION p0
 DATA DIRECTORY = '$MYSQLTEST_VARDIR/mysql-test-data-dir'
 INDEX DIRECTORY = '$MYSQLTEST_VARDIR/mysql-test-idx-dir',
 PARTITION p1
 DATA DIRECTORY = '$MYSQLTEST_VARDIR/mysql-test-data-dir'
 INDEX DIRECTORY = '$MYSQLTEST_VARDIR/mysql-test-idx-dir'
);
--#
-- source: suite/parts/t/partition_basic_symlink_innodb.test:94
DATA DIRECTORY = '$MYSQLTEST_VARDIR/mysql-test-data-dir'
PARTITION BY HASH (c1)
(PARTITION p0,
 PARTITION p1
);
--#
-- source: suite/parts/t/partition_basic_symlink_innodb.test:199
ENGINE = InnoDB
   DATA DIRECTORY '$MYSQLTEST_VARDIR/tmp'
   PARTITION BY LIST (a) (
    PARTITION p0 VALUES IN (0),
    PARTITION p1 VALUES IN (1)
  );
--#
-- source: suite/parts/t/partition_basic_symlink_innodb.test:244
SELECT * FROM test2.t1;
--#
-- source: suite/parts/t/partition_basic_symlink_innodb.test:246
DROP TABLE test2.t1;
--#
-- source: suite/parts/t/partition_change_from_range_to_hash_key.test:6
INSERT INTO t1 VALUES(0,'abc'),(5,'abc'),(10,'abc'),(15,'abc'),(20,'abc'),(25,'abc'),(30,'abc'),(35,'abc');
--#
-- source: suite/parts/t/partition_debug_sync_innodb.test:14
INSERT INTO t1 VALUES (1), (11), (21), (33);
--#
-- source: suite/parts/t/partition_debug_sync_innodb.test:16
DELETE FROM t1 WHERE a = 11;
--#
-- source: suite/parts/t/partition_debug_sync_innodb.test:28
SELECT COUNT(*) = 1 FROM INFORMATION_SCHEMA.PROCESSLIST
    WHERE STATE = "Waiting for table metadata lock" AND
          INFO = "ALTER TABLE t1 TRUNCATE PARTITION pMax";
--#
-- source: suite/parts/t/partition_debug_sync_innodb.test:65
insert into t1 values (1), (11), (21), (33);
--#
-- source: suite/parts/t/partition_debug_sync_innodb.test:73
SELECT TABLE_SCHEMA, TABLE_NAME, PARTITION_NAME, PARTITION_ORDINAL_POSITION,
       PARTITION_DESCRIPTION, TABLE_ROWS
FROM INFORMATION_SCHEMA.PARTITIONS
WHERE TABLE_NAME = 't1' AND TABLE_SCHEMA = 'test';
--#
-- source: suite/parts/t/partition_debug_sync_innodb.test:89
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" and
        info LIKE "SELECT TABLE_SCHEMA, TABLE_NAME, PARTITION_NAME%";
--#
-- source: suite/parts/t/partition_exch_qa_10.test:19
CREATE PROCEDURE test_p1 ()
BEGIN
ALTER TABLE t_10 ADD UNIQUE INDEX USING BTREE (a);
ALTER TABLE tp   ADD UNIQUE INDEX USING BTREE (a);
ALTER TABLE tp EXCHANGE PARTITION p0 WITH TABLE t_10;
ALTER TABLE tp   DROP INDEX a;
ALTER TABLE t_10 DROP INDEX a;
END|
DELIMITER ;|
CALL test_p1;
--sorted_result
SELECT * FROM t_10;
--sorted_result
SELECT * FROM tp WHERE a BETWEEN 0 AND 9;
DROP PROCEDURE test_p1;

SET @save_autocommit= @@autocommit;
SET @@autocommit= OFF;
SHOW VARIABLES LIKE '%autocommit%';
DELIMITER;
--#
-- source: suite/parts/t/partition_exch_qa_11.test:25
SELECT * FROM t_10;
--#
-- source: suite/parts/t/partition_exch_qa_11.test:33
PREPARE test_stmt2 FROM @s;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:14
DROP TABLE IF EXISTS t_10;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:15
DROP TABLE IF EXISTS t_100;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:16
DROP TABLE IF EXISTS t_1000;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:17
DROP TABLE IF EXISTS tp;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:18
DROP TABLE IF EXISTS tsp;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:19
DROP TABLE IF EXISTS t_empty;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:20
DROP TABLE IF EXISTS t_null;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:88
INSERT INTO t_10 VALUES (1, "One"), (3, "Three"), (5, "Five"), (9, "Nine");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:91
INSERT INTO t_100 VALUES (11, "Eleven"), (13, "Thirdteen"), (15, "Fifeteen"), (19, "Nineteen");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:92
INSERT INTO t_100 VALUES (91, "Ninety-one"), (93, "Ninety-three"), (95, "Ninety-five"), (99, "Ninety-nine");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:95
INSERT INTO t_1000 VALUES (111, "Hundred elven"), (113, "Hundred thirdteen"), (115, "Hundred fiveteen"), (119, "Hundred nineteen");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:96
INSERT INTO t_1000 VALUES (131, "Hundred thirty-one"), (133, "Hundred thirty-three"), (135, "Hundred thirty-five"), (139, "Hundred thirty-nine");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:97
INSERT INTO t_1000 VALUES (151, "Hundred fifty-one"), (153, "Hundred fifty-three"), (155, "Hundred fity-five"), (159, "Hundred fifty-nine");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:98
INSERT INTO t_1000 VALUES (191, "Hundred ninety-one"), (193, "Hundred ninety-three"), (195, "Hundred ninety-five"), (199, "Hundred ninety-nine");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:101
INSERT INTO t_null VALUES (1, "NULL");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:104
INSERT INTO tp VALUES (2, "Two"), (4, "Four"), (6, "Six"), (8, "Eight");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:105
INSERT INTO tp VALUES (12, "twelve"), (14, "Fourteen"), (16, "Sixteen"), (18, "Eightteen");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:106
INSERT INTO tp VALUES (112, "Hundred twelve"), (114, "Hundred fourteen"), (116, "Hundred sixteen"), (118, "Hundred eightteen");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:107
INSERT INTO tp VALUES (122, "Hundred twenty-two"), (124, "Hundred twenty-four"), (126, "Hundred twenty-six"), (128, "Hundred twenty-eight");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:108
INSERT INTO tp VALUES (162, "Hundred sixty-two"), (164, "Hundred sixty-four"), (166, "Hundred sixty-six"), (168, "Hundred sixty-eight");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:109
INSERT INTO tp VALUES (182, "Hundred eighty-two"), (184, "Hundred eighty-four"), (186, "Hundred eighty-six"), (188, "Hundred eighty-eight");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:112
INSERT INTO tsp VALUES (2, "Two"), (4, "Four"), (6, "Six"), (8, "Eight");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:113
INSERT INTO tsp VALUES (12, "twelve"), (14, "Fourteen"), (16, "Sixteen"), (18, "Eightteen");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:114
INSERT INTO tsp VALUES (112, "Hundred twelve"), (114, "Hundred fourteen"), (116, "Hundred sixteen"), (118, "Hundred eightteen");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:115
INSERT INTO tsp VALUES (122, "Hundred twenty-two"), (124, "Hundred twenty-four"), (126, "Hundred twenty-six"), (128, "Hundred twenty-eight");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:116
INSERT INTO tsp VALUES (162, "Hundred sixty-two"), (164, "Hundred sixty-four"), (166, "Hundred sixty-six"), (168, "Hundred sixty-eight");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:117
INSERT INTO tsp VALUES (182, "Hundred eight-two"), (184, "Hundred eighty-four"), (186, "Hundred eighty-six"), (188, "Hundred eighty-eight");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:120
AS SELECT a, b FROM t_10 WHERE MOD(a,5)= 1;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:122
AS SELECT a, b FROM t_10 WHERE MOD(a,5)= 2;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:124
AS SELECT a, b FROM t_10 WHERE MOD(a,5)= 3;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:126
AS SELECT a, b FROM t_10 WHERE MOD(a,5)= 4;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:128
AS SELECT a, b FROM t_10 WHERE MOD(a,5)= 0;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:142
SELECT * FROM t_100;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:144
SELECT * FROM t_1000;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:150
SELECT * FROM tsp_00;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:152
SELECT * FROM tsp_01;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:154
SELECT * FROM tsp_02;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:156
SELECT * FROM tsp_03;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:158
SELECT * FROM tsp_04;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:171
SELECT TABLE_NAME, ROW_FORMAT FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'test'
AND TABLE_NAME IN ('tp', 't_100');
--#
-- source: suite/parts/t/partition_exch_qa_15.test:19
CREATE TABLE t_11 (a INT, b VARCHAR(55), 
             FOREIGN KEY (a) REFERENCES t_10 (a) ON DELETE CASCADE)
             ENGINE= InnoDB;
--#
-- source: suite/parts/t/partition_exch_qa_15.test:26
DROP TABLE IF EXISTS t_11;
--#
-- source: suite/parts/t/partition_exch_qa_2.test:61
PARTITION BY KEY() AS SELECT * FROM t_10;
--#
-- source: suite/parts/t/partition_exch_qa_6.test:30
SELECT * FROM tp WHERE a BETWEEN 0 AND 10;
--#
-- source: suite/parts/t/partition_exch_qa_6.test:41
SELECT * FROM tsp WHERE a BETWEEN 0 AND 10;
--#
-- source: suite/parts/t/partition_hash_date_function.test:4
CREATE TABLE t2 (c1 TINYINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(YEAR(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:7
CREATE TABLE t2 (c1 SMALLINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(YEAR(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:10
CREATE TABLE t2 (c1 MEDIUMINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(YEAR(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:13
CREATE TABLE t2 (c1 INT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(YEAR(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:16
CREATE TABLE t2 (c1 INTEGER NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(YEAR(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:19
CREATE TABLE t2 (c1 BIGINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(YEAR(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:22
CREATE TABLE t2 (c1 TINYINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(YEAR(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:25
CREATE TABLE t2 (c1 SMALLINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(YEAR(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:28
CREATE TABLE t2 (c1 MEDIUMINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(YEAR(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:31
CREATE TABLE t2 (c1 INT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(YEAR(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:34
CREATE TABLE t2 (c1 INTEGER NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(YEAR(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:37
CREATE TABLE t2 (c1 BIGINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(YEAR(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:40
CREATE TABLE t2 (c1 TINYINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(MONTH(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:43
CREATE TABLE t2 (c1 SMALLINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(MONTH(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:46
CREATE TABLE t2 (c1 MEDIUMINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(MONTH(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:49
CREATE TABLE t2 (c1 INT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(MONTH(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:52
CREATE TABLE t2 (c1 INTEGER NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(MONTH(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:55
CREATE TABLE t2 (c1 BIGINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(MONTH(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:58
CREATE TABLE t2 (c1 TINYINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(MONTH(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:61
CREATE TABLE t2 (c1 SMALLINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(MONTH(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:64
CREATE TABLE t2 (c1 MEDIUMINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(MONTH(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:67
CREATE TABLE t2 (c1 INT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(MONTH(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:70
CREATE TABLE t2 (c1 INTEGER NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(MONTH(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:73
CREATE TABLE t2 (c1 BIGINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(MONTH(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:76
CREATE TABLE t2 (c1 TINYINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAY(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:79
CREATE TABLE t2 (c1 SMALLINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAY(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:82
CREATE TABLE t2 (c1 MEDIUMINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAY(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:85
CREATE TABLE t2 (c1 INT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAY(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:88
CREATE TABLE t2 (c1 INTEGER NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAY(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:91
CREATE TABLE t2 (c1 BIGINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAY(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:94
CREATE TABLE t2 (c1 TINYINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAY(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:97
CREATE TABLE t2 (c1 SMALLINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAY(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:100
CREATE TABLE t2 (c1 MEDIUMINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAY(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:103
CREATE TABLE t2 (c1 INT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAY(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:106
CREATE TABLE t2 (c1 INTEGER NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAY(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:109
CREATE TABLE t2 (c1 BIGINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAY(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:112
CREATE TABLE t2 (c1 TINYINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAYOFWEEK(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:115
CREATE TABLE t2 (c1 SMALLINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAYOFWEEK(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:118
CREATE TABLE t2 (c1 MEDIUMINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAYOFWEEK(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:121
CREATE TABLE t2 (c1 INT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAYOFWEEK(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:124
CREATE TABLE t2 (c1 INTEGER NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAYOFWEEK(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:127
CREATE TABLE t2 (c1 BIGINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAYOFWEEK(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:130
CREATE TABLE t2 (c1 TINYINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAYOFWEEK(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:133
CREATE TABLE t2 (c1 SMALLINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAYOFWEEK(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:136
CREATE TABLE t2 (c1 MEDIUMINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAYOFWEEK(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:139
CREATE TABLE t2 (c1 INT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAYOFWEEK(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:142
CREATE TABLE t2 (c1 INTEGER NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAYOFWEEK(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:145
CREATE TABLE t2 (c1 BIGINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAYOFWEEK(c3));
--#
-- source: suite/parts/t/partition_icp.test:7
CREATE TABLE t1 (a int PRIMARY KEY, b BLOB, c varchar(16) DEFAULT 'Filler...', INDEX (b(4), a))
PARTITION BY HASH (a) PARTITIONS 3;
--#
-- source: suite/parts/t/partition_icp.test:12
INSERT INTO t1 (a, b) VALUES (1, 0xdeadbeef), (2, "text filler"),
(3, 'filler...'), (4, " more filler "), (5, "test text"), (6, "testing...");
--#
-- source: suite/parts/t/partition_icp.test:21
SELECT JSON_EXTRACT(@plan, '$**.pushed_index_condition') AS pushed_condition;
--#
-- source: suite/parts/t/partition_innodb_status_file.test:2
CREATE TABLE t1 (a INT) ENGINE = InnoDB PARTITION BY HASH(a);
--#
-- source: suite/parts/t/partition_innodb_status_file.test:3
INSERT INTO t1 VALUES (0), (1), (2);
--#
-- source: suite/parts/t/partition_innodb_status_file.test:5
UPDATE t1 SET a = 5 WHERE a = 1;
--#
-- source: suite/parts/t/partition_innodb_status_file.test:12
UPDATE t1 SET a = 3 WHERE a = 1;
--#
-- source: suite/parts/t/partition_key.test:7
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_key.test:10
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_key.test:13
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_key.test:16
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_key.test:19
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_key.test:22
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_key.test:25
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_key.test:28
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_key.test:31
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_key.test:34
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_key.test:37
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_key.test:40
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_key.test:43
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_key.test:46
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_key.test:49
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_key.test:52
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_key.test:55
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_key.test:58
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_key.test:61
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_key.test:64
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_key.test:67
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_key.test:70
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_key.test:73
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_key.test:76
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_key.test:79
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_key.test:82
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_key.test:85
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_key.test:88
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_key.test:91
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_key.test:94
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_key.test:97
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_key.test:100
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_key.test:103
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_key.test:106
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_key.test:109
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_key.test:112
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_key.test:115
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_key.test:118
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_key.test:121
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_key.test:124
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_key.test:127
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_key.test:130
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_key.test:133
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_key.test:136
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_key.test:139
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_key.test:142
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_key.test:145
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_key.test:148
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_linear_key.test:8
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_linear_key.test:11
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_linear_key.test:14
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_linear_key.test:17
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_linear_key.test:20
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_linear_key.test:23
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_linear_key.test:26
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_linear_key.test:29
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_linear_key.test:32
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_linear_key.test:35
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_linear_key.test:38
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_linear_key.test:41
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_linear_key.test:44
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_linear_key.test:47
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_linear_key.test:50
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_linear_key.test:53
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_linear_key.test:56
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_linear_key.test:59
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_linear_key.test:62
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_linear_key.test:65
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_linear_key.test:68
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_linear_key.test:71
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_linear_key.test:74
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_linear_key.test:77
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_linear_key.test:80
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_linear_key.test:83
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_linear_key.test:86
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_linear_key.test:89
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_linear_key.test:92
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_linear_key.test:95
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_linear_key.test:98
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_linear_key.test:101
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_linear_key.test:104
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_linear_key.test:107
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_linear_key.test:110
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_linear_key.test:113
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_linear_key.test:116
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_linear_key.test:119
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_linear_key.test:122
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_linear_key.test:125
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_linear_key.test:128
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_linear_key.test:131
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_linear_key.test:134
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_linear_key.test:137
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_linear_key.test:140
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_linear_key.test:143
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_linear_key.test:146
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_linear_key.test:149
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_remove.test:5
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1);
--#
-- source: suite/parts/t/partition_remove.test:16
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1);
--#
-- source: suite/parts/t/partition_remove.test:27
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1);
--#
-- source: suite/parts/t/partition_remove.test:38
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY HASH(c1);
--#
-- source: suite/parts/t/partition_remove.test:49
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY HASH(c1);
--#
-- source: suite/parts/t/partition_remove.test:60
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1);
--#
-- source: suite/parts/t/partition_remove.test:71
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1);
--#
-- source: suite/parts/t/partition_remove.test:82
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1);
--#
-- source: suite/parts/t/partition_remove.test:93
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1);
--#
-- source: suite/parts/t/partition_remove.test:104
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1);
--#
-- source: suite/parts/t/partition_remove.test:115
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1);
--#
-- source: suite/parts/t/partition_remove.test:126
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1);
--#
-- source: suite/parts/t/partition_reorg_hash_key.test:129
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 10;
--#
-- source: suite/parts/t/partition_reorg_hash_key.test:150
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 10;
--#
-- source: suite/parts/t/partition_reorg_hash_key.test:171
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 10;
--#
-- source: suite/parts/t/partition_reorg_hash_key.test:192
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 10;
--#
-- source: suite/parts/t/partition_reorg_hash_key.test:213
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 10;
--#
-- source: suite/parts/t/partition_reorg_hash_key.test:234
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 10;
--#
-- source: suite/parts/t/partition_reorg_hash_key.test:253
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 10;
--#
-- source: suite/parts/t/partition_reorg_hash_key.test:274
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 10;
--#
-- source: suite/parts/t/partition_reorg_hash_key.test:295
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 10;
--#
-- source: suite/parts/t/partition_reorg_hash_key.test:316
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 10;
--#
-- source: suite/parts/t/partition_reorg_hash_key.test:337
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 10;
--#
-- source: suite/parts/t/partition_reorg_hash_key.test:358
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 10;
--#
-- source: suite/parts/t/partition_reorganize_innodb.test:27
id INT NOT NULL,
    store_name VARCHAR(30),
    parts VARCHAR(30),
    store_id INT
) engine InnoDB
PARTITION BY RANGE(store_id) SUBPARTITION BY HASH(store_id)
(
  PARTITION northeast VALUES LESS THAN (50)
    DATA DIRECTORY = '$MYSQL_TMP_DIR/alt_dir_northeast'
    (SUBPARTITION ne0, SUBPARTITION ne1),
  PARTITION southwest VALUES LESS THAN (100)
    DATA DIRECTORY = '$MYSQL_TMP_DIR/alt_dir_southwest'
    (SUBPARTITION sw2, SUBPARTITION sw3)
);
--#
-- source: suite/parts/t/partition_reorganize_innodb.test:41
INSERT INTO emp values(1,'Oracle','NUT',10);
--#
-- source: suite/parts/t/partition_reorganize_innodb.test:42
INSERT INTO emp values(2,'SAP','BOLT',40);
--#
-- source: suite/parts/t/partition_reorganize_innodb.test:43
INSERT INTO emp values(3,'IBM','NAIL',60);
--#
-- source: suite/parts/t/partition_reorganize_innodb.test:44
INSERT INTO emp values(4,'SUN','SCREW',90);
--#
-- source: suite/parts/t/partition_reorganize_innodb.test:45
SELECT * FROM emp;
--#
-- source: suite/parts/t/partition_reorganize_innodb.test:67
(
  PARTITION east VALUES LESS THAN (25)
    DATA DIRECTORY = '$MYSQL_TMP_DIR/alt_dir_east'
    (SUBPARTITION e0, SUBPARTITION e1),
  PARTITION north VALUES LESS THAN (50)
    DATA DIRECTORY = '$MYSQL_TMP_DIR/alt_dir_north'
    (SUBPARTITION n0, SUBPARTITION n1)
);
--#
-- source: suite/parts/t/partition_reorganize_innodb.test:78
(
  PARTITION west VALUES LESS THAN (75)
    DATA DIRECTORY = '$MYSQL_TMP_DIR/alt_dir_west'
    (SUBPARTITION w0, SUBPARTITION w1),
  PARTITION south VALUES LESS THAN (100)
    DATA DIRECTORY = '$MYSQL_TMP_DIR/alt_dir_south'
    (SUBPARTITION s0, SUBPARTITION s1)
);
--#
-- source: suite/parts/t/partition_reorganize_innodb.test:113
DROP TABLE emp;
--#
-- source: suite/parts/t/partition_reorganize_innodb.test:191
INSERT INTO tsp VALUES(1, 'one'), (5, 'five'), (15, 'fifteen'), (30, 'thirty'), (40, 'forty'), (61, 'sixty one'), (75, 'seventy five'), (79, 'seventy nine'), (81, 'eighty one'), (83, 'eighty three'), (99, 'ninety nine');
--#
-- source: suite/parts/t/partition_reorganize_innodb.test:193
SELECT * FROM tsp PARTITION(p2);
--#
-- source: suite/parts/t/partition_reorganize_innodb.test:210
SELECT * FROM tsp PARTITION(p20);
--#
-- source: suite/parts/t/partition_reverse_scan_icp.test:21
insert into t1 select date_add('2014-01-01', interval (A.a+10*B.a) day),123456, repeat('raw-data', 5)
	       from t2 A, t2 B, t2 C;
--#
-- source: suite/parts/t/partition_reverse_scan_icp.test:24
insert into t1 select date_add('2015-01-01', interval (A.a+10*B.a) day), 123456,repeat('raw-data', 5)
		from t2 A, t2 B, t2 C;
--#
-- source: suite/parts/t/partition_reverse_scan_icp.test:28
select * from t1 force index(date_col) where
   col1 + 10000000 > (@cnt:=@cnt+1) and date_col >= date('2014-04-01') AND date_col < date('2014-04-01' + interval 1 day)
   ORDER BY date_col DESC;
--#
-- source: suite/parts/t/partition_reverse_scan_icp.test:32
select @cnt;
--#
-- source: suite/parts/t/partition_reverse_scan_icp.test:37
delete from t1 where date_col>='2015-01-01' and date_col<='2016-01-06' limit 500;
--#
-- source: suite/parts/t/partition_reverse_scan_icp.test:42
select * from t1 force index(date_col) where
   col1 + 10000000 > (@cnt:=@cnt+1) and date_col >= date('2014-04-06') AND date_col < date('2015-02-10' + interval 1 day)
ORDER BY date_col DESC;
--#
-- source: suite/parts/t/partition_reverse_scan_icp.test:65
insert into t1 values (123456,@cnt);
--#
-- source: suite/parts/t/partition_reverse_scan_icp.test:70
select * from t1 where (f2>1000 and f2 <1002) or ( f2> 3000 and f2 < 3003) or (f2> 10001 and f2 < 10004) order by f2 desc;
--#
-- source: suite/parts/t/partition_special_innodb.test:49
CREATE TABLE t1 (
  a INT AUTO_INCREMENT,
  b VARCHAR(255),
  PRIMARY KEY (a))
ENGINE = InnoDB
PARTITION BY HASH (a)
PARTITIONS 2;
--#
-- source: suite/parts/t/partition_special_innodb.test:63
INSERT INTO t1 VALUES (NULL, 'first row t2');
--#
-- source: suite/parts/t/partition_special_innodb.test:80
CREATE TABLE t1 ( i INT NOT NULL AUTO_INCREMENT PRIMARY KEY, f INT )
        ENGINE = InnoDB PARTITION BY HASH(i) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_special_innodb.test:82
INSERT INTO t1 VALUES (2, 2), (3, 3), (4, 4), (5, 5);
--#
-- source: suite/parts/t/partition_special_innodb.test:101
INSERT INTO t1 VALUES (NULL, 6), (NULL, 7), (10, 10), (11, 11);
--#
-- source: suite/parts/t/partition_special_innodb.test:103
UPDATE t1 SET i = 5 WHERE f = 2;
--#
-- source: suite/parts/t/partition_special_innodb.test:105
DELETE FROM t1 WHERE i = 10;
--#
-- source: suite/parts/t/partition_special_innodb.test:135
CREATE TABLE t2 ( i INT NOT NULL AUTO_INCREMENT PRIMARY KEY, f INT )
        ENGINE = InnoDB PARTITION BY HASH(i) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_special_innodb.test:165
CREATE TABLE t3 ( i INT NOT NULL AUTO_INCREMENT PRIMARY KEY, f INT )
        ENGINE = InnoDB PARTITION BY HASH(i) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_special_innodb.test:219
INSERT INTO t1 VALUES (3, 3), (4, 4);
--#
-- source: suite/parts/t/partition_special_innodb.test:232
INSERT INTO t1 VALUES (NULL, 1), (NULL, 2), (10, 10), (11, 11);
--#
-- source: suite/parts/t/partition_special_innodb.test:258
CREATE TABLE t1 ( i INT NOT NULL AUTO_INCREMENT PRIMARY KEY, f INT )
        ENGINE = InnoDB PARTITION BY HASH(i) PARTITIONS 3;
--#
-- source: suite/parts/t/rpl_partition.test:14
select @@global.binlog_format, @@session.binlog_format;
--#
-- source: suite/perfschema/t/all_tests.test:31
create table t1 (test_name text);
--#
-- source: suite/perfschema/t/all_tests.test:32
create table t2 (test_name text);
--#
-- source: suite/perfschema/t/all_tests.test:36
insert into t2 select concat('ddl_', table_name, '.test') from information_schema.tables
  where table_schema='performance_schema';
--#
-- source: suite/perfschema/t/all_tests.test:38
insert into t2 select concat('dml_', table_name, '.test') from information_schema.tables
  where table_schema='performance_schema';
--#
-- source: suite/perfschema/t/all_tests.test:40
insert into t2 select concat('idx_', table_name, '.test') from information_schema.tables
  where table_schema='performance_schema';
--#
-- source: suite/perfschema/t/all_tests.test:44
update t2 set test_name= replace(test_name, "events_waits_summary_", "ews_");
--#
-- source: suite/perfschema/t/all_tests.test:45
update t2 set test_name= replace(test_name, "events_stages_summary_", "esgs_");
--#
-- source: suite/perfschema/t/all_tests.test:46
update t2 set test_name= replace(test_name, "events_statements_histogram_", "esmh_");
--#
-- source: suite/perfschema/t/all_tests.test:47
update t2 set test_name= replace(test_name, "events_statements_summary_", "esms_");
--#
-- source: suite/perfschema/t/all_tests.test:48
update t2 set test_name= replace(test_name, "events_transactions_summary_", "ets_");
--#
-- source: suite/perfschema/t/all_tests.test:49
update t2 set test_name= replace(test_name, "events_errors_summary_", "ees_");
--#
-- source: suite/perfschema/t/all_tests.test:50
update t2 set test_name= replace(test_name, "file_summary_", "fs_");
--#
-- source: suite/perfschema/t/all_tests.test:51
update t2 set test_name= replace(test_name, "objects_summary_", "os_");
--#
-- source: suite/perfschema/t/all_tests.test:52
update t2 set test_name= replace(test_name, "table_io_waits_summary_", "tiws_");
--#
-- source: suite/perfschema/t/all_tests.test:53
update t2 set test_name= replace(test_name, "table_lock_waits_summary_", "tlws_");
--#
-- source: suite/perfschema/t/all_tests.test:54
update t2 set test_name= replace(test_name, "memory_summary_", "mems_");
--#
-- source: suite/perfschema/t/all_tests.test:55
update t2 set test_name= replace(test_name, "user_variables_", "uvar_");
--#
-- source: suite/perfschema/t/all_tests.test:61
delete from t2 where t2.test_name in (select t1.test_name from t1);
--#
-- source: suite/perfschema/t/all_tests.test:66
select test_name as `MISSING DDL/DML TESTS` from t2;
--#
-- source: suite/perfschema/t/batch_table_io_func.test:8
UPDATE performance_schema.setup_instruments SET enabled = 'YES'
WHERE name in ('wait/io/table/sql/handler',
               'wait/lock/table/sql/handler');
--#
-- source: suite/perfschema/t/batch_table_io_func.test:19
create procedure before_payload()
begin
  TRUNCATE TABLE performance_schema.table_io_waits_summary_by_index_usage;
  TRUNCATE TABLE performance_schema.table_io_waits_summary_by_table;
  TRUNCATE TABLE performance_schema.events_waits_history_long;
  TRUNCATE TABLE performance_schema.events_waits_history;
  TRUNCATE TABLE performance_schema.events_waits_current;
end
$$

create procedure after_payload()
begin
  select count(1) as number_seen,
    OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, INDEX_NAME,
    OPERATION, NUMBER_OF_BYTES
    from performance_schema.events_waits_history_long
    where OBJECT_SCHEMA = "test"
    group by OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, INDEX_NAME, OPERATION, NUMBER_OF_BYTES;

  select OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, INDEX_NAME,
    COUNT_STAR, COUNT_READ, COUNT_WRITE
    from performance_schema.table_io_waits_summary_by_index_usage
    where OBJECT_SCHEMA = "test"
    order by OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, INDEX_NAME;

  select OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME,
    COUNT_STAR, COUNT_READ, COUNT_WRITE
    from performance_schema.table_io_waits_summary_by_table
    where OBJECT_SCHEMA = "test"
    order by OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME;
end
$$

delimiter ;$$


--disable_warnings
drop table if exists t1;
drop table if exists t2;
drop table if exists t3;
--enable_warnings

create table t0(v int);
create table t1(id1 int, a int);
create table t2(id1 int, id2 int, b int);
create table t3(id2 int, id3 int, c int);

insert into t0 values
  (0), (1), (2), (3), (4),
  (5), (6), (7), (8), (9);

insert into t1(id1, a)
  select v, 100*v from t0;

insert into t2(id1, id2, b)
  select X.v, 10*X.v + Y.v, 100*X.v + 10*Y.v
  from t0 X, t0 Y;

insert into t3(id2, id3, c)
  select 10*X.v + Y.v, 100*X.v + 10*Y.v + Z.v, 100*X.v + 10*Y.v + Z.v
  from t0 X, t0 Y, t0 Z;

analyze table t1;
analyze table t2;
analyze table t3;

select * from t1 order by a;


select * from t2
  where (b >= 180) and (b <= 220)
  order by b;


select * from t3
  where (c >= 587) and (c <= 612)
  order by c;





explain select t1.*, t2.*, t3.*
  from t1 join t2 using (id1) join t3 using (id2);

call before_payload();



--disable_result_log
select t1.*, t2.*, t3.*
  from t1 join t2 using (id1) join t3 using (id2);
--enable_result_log

call after_payload();





alter table t1 add unique index(id1);
alter table t2 add unique index(id2);
alter table t2 add index(id1);
alter table t3 add unique index(id3);
alter table t3 add index(id2);

explain select t1.*, t2.*, t3.*
  from t1 join t2 using (id1) join t3 using (id2);

call before_payload();



--disable_result_log
select t1.*, t2.*, t3.*
  from t1 join t2 using (id1) join t3 using (id2);
--enable_result_log

call after_payload();



drop table t0;
drop table t1;
drop table t2;
drop table t3;

drop procedure before_payload;
drop procedure after_payload;

UPDATE performance_schema.setup_instruments SET enabled = 'YES', timed = 'YES';
--#
-- source: suite/perfschema/t/binary_prepared_statements.test:15
SELECT
  EVENT_NAME, SQL_TEXT, DIGEST, DIGEST_TEXT,
    CURRENT_SCHEMA, RETURNED_SQLSTATE, MESSAGE_TEXT, ERRORS, WARNINGS
  FROM performance_schema.events_statements_history_long
  WHERE EVENT_NAME LIKE 'statement/com/%'
  ORDER BY THREAD_ID, EVENT_ID;
--#
-- source: suite/perfschema/t/column_privilege.test:28
select thread_id from performance_schema.events_waits_current;
--#
-- source: suite/perfschema/t/column_privilege.test:30
select thread_id, event_id from performance_schema.events_waits_current;
--#
-- source: suite/perfschema/t/column_privilege.test:39
select event_name from performance_schema.events_waits_current;
--#
-- source: suite/perfschema/t/column_privilege.test:42
select thread_id, event_id, event_name
  from performance_schema.events_waits_current;
--#
-- source: suite/perfschema/t/column_privilege.test:46
update performance_schema.setup_instruments set name='illegal';
--#
-- source: suite/perfschema/t/column_privilege.test:49
update performance_schema.setup_instruments set timed='NO';
--#
-- source: suite/perfschema/t/column_privilege.test:58
UPDATE performance_schema.setup_instruments SET enabled = 'YES', timed = 'YES';
--#
-- source: suite/perfschema/t/connect_attrs.test:11
SELECT SUM(ISNULL(ATTR_VALUE)), COUNT(*)
  FROM performance_schema.session_connect_attrs
  WHERE ATTR_NAME IN ('_os', '_client_name', '_pid',
                      '_client_version', '_platform', 'program_name')
    AND PROCESSLIST_ID = CONNECTION_ID();
--#
-- source: suite/perfschema/t/connect_attrs.test:19
SELECT COUNT(DISTINCT PROCESSLIST_ID)
  FROM performance_schema.session_connect_attrs;
--#
-- source: suite/perfschema/t/connect_attrs.test:27
SELECT SUM(ISNULL(ATTR_VALUE)), COUNT(*)
  FROM performance_schema.session_account_connect_attrs
  WHERE ATTR_NAME IN ('_os', '_client_name', '_pid',
                      '_client_version', '_platform', 'program_name')
    AND PROCESSLIST_ID = CONNECTION_ID();
--#
-- source: suite/perfschema/t/connect_attrs.test:35
SELECT COUNT(DISTINCT PROCESSLIST_ID)
  FROM performance_schema.session_account_connect_attrs;
--#
-- source: suite/perfschema/t/connection_type_notwin.test:8
select NAME, PROCESSLIST_USER, PROCESSLIST_HOST, CONNECTION_TYPE
  from performance_schema.threads
  where PROCESSLIST_ID = connection_id();
--#
-- source: suite/perfschema/t/connection_type_notwin.test:73
select user_host, command_type, argument from mysql.general_log
  where command_type = "Connect";
--#
-- source: suite/perfschema/t/connection_type_notwin.test:76
select substring(argument, locate("Connect", argument)) from test_log
  where argument like "%Connect%on test%";
--#
-- source: suite/perfschema/t/csv_table_io.test:14
insert into marker set a = 1;
--#
-- source: suite/perfschema/t/ctrl_mem_all.test:2
UPDATE performance_schema.setup_instruments
  SET FLAGS = 'controlled', ENABLED='YES'
  WHERE NAME LIKE 'memory/%';
--#
-- source: suite/perfschema/t/ctrl_mem_all.test:10
SELECT "This is CON1.";
--#
-- source: suite/perfschema/t/ctrl_mem_all.test:14
SELECT "This is CON2.";
--#
-- source: suite/perfschema/t/ctrl_mem_default.test:2
SELECT NAME FROM performance_schema.setup_instruments
  WHERE find_in_set('controlled_by_default', PROPERTIES)
  ORDER BY NAME;
--#
-- source: suite/perfschema/t/ctrl_mem_default.test:6
SELECT NAME, PROPERTIES, FLAGS FROM performance_schema.setup_instruments
  WHERE find_in_set('controlled_by_default', PROPERTIES)
  ORDER BY NAME;
--#
-- source: suite/perfschema/t/ctrl_mem_none.test:2
UPDATE performance_schema.setup_instruments
  SET FLAGS = '';
--#
-- source: suite/perfschema/t/ctrl_mem_ps.test:2
UPDATE performance_schema.setup_instruments
  SET FLAGS = '', ENABLED='NO'
  WHERE NAME LIKE 'memory/%';
--#
-- source: suite/perfschema/t/ctrl_mem_ps.test:6
UPDATE performance_schema.setup_instruments
  SET FLAGS = 'controlled', ENABLED='YES'
  WHERE NAME IN ('memory/sql/Prepared_statement::infrastructure',
  'memory/sql/Prepared_statement::main_mem_root');
--#
-- source: suite/perfschema/t/ctrl_mem_ps_mix.test:6
UPDATE performance_schema.setup_instruments
  SET FLAGS = 'controlled', ENABLED='YES'
  WHERE NAME IN ('memory/sql/Prepared_statement::infrastructure');
--#
-- source: suite/perfschema/t/ctrl_mem_ps_mix.test:10
UPDATE performance_schema.setup_instruments
  SET ENABLED='YES'
  WHERE NAME IN ('memory/sql/Prepared_statement::main_mem_root');
--#
-- source: suite/perfschema/t/ctrl_mem_sp.test:5
UPDATE performance_schema.setup_instruments
  SET FLAGS = 'controlled'
  WHERE NAME IN ('memory/sql/sp_head::call_mem_root', 'memory/sql/sp_head::execute_mem_root');
--#
-- source: suite/perfschema/t/ctrl_mem_sp.test:9
SELECT * FROM performance_schema.setup_instruments
  WHERE FLAGS = 'controlled';
--#
-- source: suite/perfschema/t/ctrl_mem_sp.test:17
CREATE PROCEDURE test.proc_1() BEGIN
  SELECT "P1";
END
$$
delimiter ;$$

--connection con2

delimiter;
--#
-- source: suite/perfschema/t/ctrl_mem_sp.test:26
CREATE PROCEDURE test.proc_2a()
BEGIN
  SELECT "P2A";
END
$$

CREATE PROCEDURE test.proc_2b()
BEGIN
  SELECT "P2B";
END
$$
delimiter ;$$

--source ../include/controlled_memory_dump.inc

--connection con1

CALL test.proc_1();

--connection con2

CALL test.proc_2a();
CALL test.proc_2b();

--source ../include/controlled_memory_dump.inc

--source ../include/controlled_memory_cleanup.inc

DROP PROCEDURE test.proc_1;
DROP PROCEDURE test.proc_2a;
DROP PROCEDURE test.proc_2b;
--#
-- source: suite/perfschema/t/ctrl_mem_sp_cache.test:5
UPDATE performance_schema.setup_instruments
  SET FLAGS = 'controlled'
  WHERE NAME IN ('memory/sql/THD::sp_cache');
--#
-- source: suite/perfschema/t/ctrl_mem_sp_cache.test:26
CREATE PROCEDURE test.proc_2a()
BEGIN
  SELECT "P2A";
END
$$

CREATE PROCEDURE test.proc_2b()
BEGIN
  SELECT "P2B";
END
$$
delimiter ;$$

--source ../include/controlled_memory_dump.inc

--connection con1

CALL test.proc_1();

--connection con2

CALL test.proc_2a();
CALL test.proc_2b();

--source ../include/controlled_memory_dump.inc

--connection con1

CALL test.proc_1();

--connection con2

CALL test.proc_2a();
CALL test.proc_2b();

--source ../include/controlled_memory_dump.inc

--source ../include/controlled_memory_cleanup.inc

DROP PROCEDURE test.proc_1;
DROP PROCEDURE test.proc_2a;
DROP PROCEDURE test.proc_2b;
--#
-- source: suite/perfschema/t/data_lock_waits_join.test:6
CREATE TABLE t1(
  id INT PRIMARY KEY
) Engine=InnoDB;
--#
-- source: suite/perfschema/t/data_lock_waits_join.test:28
CREATE TABLE t2 (
        id INT PRIMARY KEY AUTO_INCREMENT,
        lock_id VARCHAR(200) NOT NULL
    ) Engine=InnoDB;
--#
-- source: suite/perfschema/t/data_lock_waits_join.test:33
INSERT INTO t2 (lock_id)
        SELECT blocking_engine_lock_id
        FROM performance_schema.data_lock_waits;
--#
-- source: suite/perfschema/t/data_lock_waits_join.test:45
SELECT COUNT(t2.id)
    FROM t2
    JOIN performance_schema.data_lock_waits dlw
    ON(dlw.blocking_engine_lock_id = t2.lock_id)
    ORDER BY t2.id;
--#
-- source: suite/perfschema/t/data_lock_waits_join.test:53
CREATE TABLE t3 (
        id INT PRIMARY KEY AUTO_INCREMENT,
        lock_id VARCHAR(200) NOT NULL
    ) Engine=InnoDB;
--#
-- source: suite/perfschema/t/data_lock_waits_join.test:58
INSERT INTO t3 (lock_id)
        SELECT requesting_engine_lock_id
        FROM performance_schema.data_lock_waits
        LIMIT 1;
--#
-- source: suite/perfschema/t/data_lock_waits_join.test:71
SELECT COUNT(DISTINCT t3.id)
    FROM t3
    JOIN performance_schema.data_lock_waits dlw
    ON(dlw.requesting_engine_lock_id = t3.lock_id)
    ORDER BY t3.id;
--#
-- source: suite/perfschema/t/data_lock_waits_join.test:81
SELECT COUNT(*) FROM performance_schema.data_lock_waits;
--#
-- source: suite/perfschema/t/data_lock_waits_join.test:82
SELECT COUNT(*)
    FROM performance_schema.data_lock_waits
    JOIN performance_schema.data_locks r
    ON(r.engine_lock_id = requesting_engine_lock_id)
    JOIN performance_schema.data_locks b
    ON(b.engine_lock_id = blocking_engine_lock_id);
--#
-- source: suite/perfschema/t/data_locks_join.test:22
INSERT INTO t2 (lock_id)
        SELECT engine_lock_id
        FROM performance_schema.data_locks
        WHERE object_name='t1';
--#
-- source: suite/perfschema/t/data_locks_join.test:33
SELECT COUNT(t2.id)
    FROM t2
    JOIN performance_schema.data_locks dl
    ON(dl.engine_lock_id = t2.lock_id)
    ORDER BY t2.id;
--#
-- source: suite/perfschema/t/dd_version_check.test:7
drop table if exists test.pfs_published_schema;
--#
-- source: suite/perfschema/t/dd_version_check.test:8
drop table if exists test.pfs_check_table;
--#
-- source: suite/perfschema/t/dd_version_check.test:15
SELECT SUBSTRING_INDEX(SUBSTRING(properties, LOCATE('PS_VERSION', properties), 30), ';', 1)
  into @actual_dd_version_tag
  FROM mysql.dd_properties;
--#
-- source: suite/perfschema/t/dd_version_check.test:20
SELECT @actual_dd_version_tag as "DATA DICTIONARY TAG";
--#
-- source: suite/perfschema/t/dd_version_check.test:22
SELECT SUBSTRING(@actual_dd_version_tag, 12) into @actual_dd_version;
--#
-- source: suite/perfschema/t/dd_version_check.test:23
SELECT @actual_dd_version as "DATA DICTIONARY VERSION";
--#
-- source: suite/perfschema/t/dd_version_check.test:30
create table test.pfs_published_schema
  (version varchar(20) not null,
   pfs_dd_version integer not null,
   signature varchar(64) not null,
   primary key (version),
   unique key(pfs_dd_version));
--#
-- source: suite/perfschema/t/dd_version_check.test:75
insert into test.pfs_published_schema
 values("MySQL 8.0.17", 80017,
        "b77ece4deaa3c4676d817ed98c3cc33f5b1a08a001bf610a7d02fb52a42b613d");
--#
-- source: suite/perfschema/t/dd_version_check.test:79
insert into test.pfs_published_schema
 values("MySQL 8.0.172", 800172,
        "4b2535cee3a558d09b93caaa1fe9021da9e758ffcacd0922bea81ae9799175dc");
--#
-- source: suite/perfschema/t/dd_version_check.test:83
insert into test.pfs_published_schema
 values("MySQL 8.0.18", 80018,
        "1d6747d842bb2483c860cd7b28e886bdc6111ff61fd6b4d07e367aa7b3e9d9bf");
--#
-- source: suite/perfschema/t/dd_version_check.test:87
insert into test.pfs_published_schema
 values("MySQL 8.0.19", 80019,
        "f58dba20c4234c34cedfcacd3b9a295dcac77a09b79d5f41d5f740878f272d4d");
--#
-- source: suite/perfschema/t/dd_version_check.test:91
insert into test.pfs_published_schema
 values("MySQL 8.0.20", 80020,
        "a9aa0ab4a94ca91622145d735e60bbb03577616970351032d3194d8bfd7a69c7");
--#
-- source: suite/perfschema/t/dd_version_check.test:95
insert into test.pfs_published_schema
 values("MySQL 8.0.21", 80021,
        "112972e1f7d2b3a351a14979ecc3b419efc81e79dc029078a3a94955be218e5a");
--#
-- source: suite/perfschema/t/dd_version_check.test:99
insert into test.pfs_published_schema
 values("MySQL 8.0.22", 80022,
        "b9000c4a106a8351d2274028965f19d7902c3ccb9faa9407603c9258812f77fe");
--#
-- source: suite/perfschema/t/dd_version_check.test:103
insert into test.pfs_published_schema
 values("MySQL 8.0.23", 80023,
        "903e1e93e60651094708033160338ba66b6e59a733111e773cac126adc932488");
--#
-- source: suite/perfschema/t/dd_version_check.test:107
insert into test.pfs_published_schema
 values("MySQL 8.0.24", 80024,
        "2db5b001fae56232df1c5fab4be6bbf10d47873a6ad55f36ad9d9be20632e973");
--#
-- source: suite/perfschema/t/dd_version_check.test:111
insert into test.pfs_published_schema
 values("MySQL 8.0.27", 80027,
        "b229e37b78fcb1a522fb01991615e092888071981515ceca629030d7c9ae66c4");
--#
-- source: suite/perfschema/t/dd_version_check.test:115
insert into test.pfs_published_schema
 values("MySQL 8.0.28", 80028,
        "9984eaa4462410f61339028551966d92815f4287dac45358ca326b5c55333ddf");
--#
-- source: suite/perfschema/t/dd_version_check.test:119
insert into test.pfs_published_schema
 values("MySQL 8.0.29", 80029,
        "94c77e0c2a4f4e6616648a8ec30aebc10eee06889338a06473434fd39dc80b3a");
--#
-- source: suite/perfschema/t/dd_version_check.test:123
insert into test.pfs_published_schema
 values("MySQL 8.0.30", 80030,
        "977641d414b2df02e404d2ca3b9fbdf6d0af30f196f7de729a67d5b6183c17a8");
--#
-- source: suite/perfschema/t/dd_version_check.test:127
insert into test.pfs_published_schema
 values("MySQL 8.0.31", 80031,
        "572cf94b0e4b955d16ae57de514a8d93ef746f7c97e74c16b6666687bff51c6d");
--#
-- source: suite/perfschema/t/dd_version_check.test:131
insert into test.pfs_published_schema
 values("MySQL 8.0.32", 80032,
        "f1f4333cbce3fb0e8840ecacd6d0d417abfdf7dcbf61b01180c73a837ec0753b");
--#
-- source: suite/perfschema/t/dd_version_check.test:135
insert into test.pfs_published_schema
 values("MySQL 8.0.33", 80033,
        "00421db55e31bdc58161e2051c78e6b2040250db74f63afe3e473441d43769b4");
--#
-- source: suite/perfschema/t/dd_version_check.test:139
insert into test.pfs_published_schema
 values("MySQL 8.0.40", 80040,
        "b56610322b2a64779b7cfe96976cd0b5c6542a098bec88dacb0bb8a1fe7be458");
--#
-- source: suite/perfschema/t/dd_version_check.test:143
insert into test.pfs_published_schema
 values("MySQL 8.2.0", 80200,
        "283b7ecc142b0463234dab5ec178f3562dd3fa3c7daa5e3abc67e2a2609226c3");
--#
-- source: suite/perfschema/t/dd_version_check.test:157
insert into test.pfs_published_schema
 values("MySQL 8.3.0", 80300,
        "afbf2a0d7acbbfb83e77e4e3fcf78af9d5d83131c5f275c19017b5d1be6e0d88");
--#
-- source: suite/perfschema/t/dd_version_check.test:161
insert into test.pfs_published_schema
 values("MySQL 8.4.3", 80403,
        "d80d586539a4f2292716e8620fe48360b9a9a2bf34bf06f45e25a0a5616cb0a5");
--#
-- source: suite/perfschema/t/dd_version_check.test:165
insert into test.pfs_published_schema
 values("MySQL 9.0.0", 90000,
        "fefb8c85575ab81e8c5a9517b11d21180bf8ae90213740e8636ef0ebf59cfe94");
--#
-- source: suite/perfschema/t/dd_version_check.test:169
insert into test.pfs_published_schema
 values("MySQL 9.1.0", 90100,
        "b4d93fec13a721f3070b8e87b8025b1e224b35325b3e00085926bbfa1b792b60");
--#
-- source: suite/perfschema/t/dd_version_check.test:173
insert into test.pfs_published_schema
 values("MySQL 9.6.0", 90600,
        "35db2eec06572b58ec3936dae10701cc4beeca120059d5ee7d174181a7b444eb");
--#
-- source: suite/perfschema/t/dd_version_check.test:177
create table test.pfs_check_table
  (id int NOT NULL AUTO_INCREMENT,
   t text NOT NULL,
   row_hash varchar(64) default null,
   PRIMARY KEY (id));
--#
-- source: suite/perfschema/t/dd_version_check.test:185
create procedure test.pfs_check_proc(actual_dd_version integer)
begin
  declare whole_schema longtext;
  declare max_length int;
  declare found_signature varchar(64);
  declare found_version varchar(20);
  declare found_dd_version int;

  insert into test.pfs_check_table(t)
    select concat(CATALOG_NAME, "-",
                  SCHEMA_NAME, "-",
                  DEFAULT_CHARACTER_SET_NAME, "-",
                  DEFAULT_COLLATION_NAME, "-",
                  ifnull(SQL_PATH, "NULL"))
    from INFORMATION_SCHEMA.SCHEMATA
    where SCHEMA_NAME = "performance_schema";

  insert into test.pfs_check_table(t)
    select concat(TABLE_CATALOG, "-",
                  TABLE_SCHEMA, "-",
                  TABLE_NAME, "-",
                  TABLE_TYPE, "-",
                  ENGINE, "-",
                  VERSION, "-",
                  ROW_FORMAT, "-",
                  ifnull(AUTO_INCREMENT, "no_auto_increment"), "-",
                  ifnull(TABLE_COLLATION, "no_collation"), "-",
                  ifnull(CREATE_OPTIONS, "no_create_options"), "-",
                  ifnull(TABLE_COMMENT, "no_table_comments"))
    from INFORMATION_SCHEMA.TABLES
    where TABLE_SCHEMA = "performance_schema"
    order by TABLE_NAME;

  insert into test.pfs_check_table(t)
    select concat(TABLE_CATALOG, "-",
                  TABLE_SCHEMA, "-",
                  TABLE_NAME, "-",
                  COLUMN_NAME, "-",
                  ORDINAL_POSITION, "-",
                  ifnull(COLUMN_DEFAULT, "no_default"), "-",
                  IS_NULLABLE, "-",
                  COLUMN_TYPE, "-",
                  ifnull(CHARACTER_SET_NAME, "no_charset"), "-",
                  ifnull(COLLATION_NAME, "no_collation"), "-",
                  ifnull(COLUMN_COMMENT, "no_comment"))
    from INFORMATION_SCHEMA.COLUMNS
    where TABLE_SCHEMA = "performance_schema"
    order by TABLE_NAME, ORDINAL_POSITION;

  insert into test.pfs_check_table(t)
    select concat(TABLE_CATALOG, "-",
                  TABLE_SCHEMA, "-",
                  TABLE_NAME, "-",
                  NON_UNIQUE, "-",
                  INDEX_SCHEMA, "-",
                  INDEX_NAME, "-",
                  SEQ_IN_INDEX, "-",
                  COLUMN_NAME, "-",
                  NULLABLE, "-",
                  INDEX_TYPE, "-",
                  COMMENT)
    from INFORMATION_SCHEMA.STATISTICS
    where TABLE_SCHEMA = "performance_schema"
    order by TABLE_NAME, INDEX_NAME, SEQ_IN_INDEX;

 

  update test.pfs_check_table
    set row_hash = sha2(t, 256);

 

  select group_concat(row_hash order by id)
    from test.pfs_check_table
    into whole_schema;

  select length(whole_schema) into max_length;

  if (max_length = @@group_concat_max_len)
  then
    signal sqlstate "50000" set message_text = "Failed to check, whole_schema string truncated";
  end if;

  select SHA2(whole_schema, 256) into found_signature;

  select version, pfs_dd_version
         into found_version, found_dd_version
    from test.pfs_published_schema
    where signature = found_signature;

  if found_version is null
  then
    begin
       
      declare full_msg text;

       

      select "YOU MUST READ THE MAINTAINER NOTES IN THIS TEST."
        as MAINTAINER_ACTION_NEEDED, NOW() as "NOW";

      select concat("Unknown signature ",
                    found_signature,
                    ", fix PFS_DD_VERSION now (",
                    now(),
                    ")") into full_msg;

      signal sqlstate "50000" set message_text = full_msg;
    end;
  end if;

  if (actual_dd_version != found_dd_version)
  then
    begin
      declare full_msg text;

       

      select "YOU MUST READ THE MAINTAINER NOTES IN THIS TEST."
        as MAINTAINER_ACTION_NEEDED, NOW() as "NOW";

      select concat("Incoherent PFS_DD_VERSION ",
                    found_dd_version,
                    ", fix PFS_DD_VERSION now (",
                    now(),
                    ")") into full_msg;

      signal sqlstate "50000" set message_text = full_msg;
    end;
  end if;

  select concat("The tables in the performance_schema were last changed in ",
                found_version, ", with a PFS_DD_VERSION = ",
                found_dd_version) as "CHECK STATUS";

end
$$

delimiter ;$$

--echo "Checking the performance schema database structure ..."

call test.pfs_check_proc(@actual_dd_version);




SET group_concat_max_len = @old_group_concat_max_len;

drop table test.pfs_published_schema;
drop table test.pfs_check_table;
drop procedure test.pfs_check_proc;

--enable_query_log
--#
-- source: suite/perfschema/t/ddl_accounts.test:4
alter table performance_schema.accounts
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_accounts.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.accounts(CURRENT_CONNECTIONS);
--#
-- source: suite/perfschema/t/ddl_accounts.test:16
DROP INDEX `PRIMARY` ON performance_schema.accounts;
--#
-- source: suite/perfschema/t/ddl_accounts.test:19
DROP INDEX `ACCOUNT`
  ON performance_schema.accounts;
--#
-- source: suite/perfschema/t/ddl_accounts.test:22
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.accounts;
--#
-- source: suite/perfschema/t/ddl_accounts.test:25
DROP TABLE test.create_select;
--#
-- source: suite/perfschema/t/ddl_cond_instances.test:4
alter table performance_schema.cond_instances add column foo integer;
--#
-- source: suite/perfschema/t/ddl_cond_instances.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.cond_instances(NAME);
--#
-- source: suite/perfschema/t/ddl_cond_instances.test:16
DROP INDEX `PRIMARY`
  ON performance_schema.cond_instances;
--#
-- source: suite/perfschema/t/ddl_cond_instances.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.cond_instances;
--#
-- source: suite/perfschema/t/ddl_data_lock_waits.test:4
alter table performance_schema.data_lock_waits add column foo integer;
--#
-- source: suite/perfschema/t/ddl_data_lock_waits.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.data_lock_waits(BLOCKING_THREAD_ID);
--#
-- source: suite/perfschema/t/ddl_data_lock_waits.test:15
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.data_lock_waits;
--#
-- source: suite/perfschema/t/ddl_data_locks.test:4
alter table performance_schema.data_locks add column foo integer;
--#
-- source: suite/perfschema/t/ddl_data_locks.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.data_locks(LOCK_DATA);
--#
-- source: suite/perfschema/t/ddl_data_locks.test:15
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.data_locks;
--#
-- source: suite/perfschema/t/ddl_ees_by_account_by_error.test:4
alter table performance_schema.events_errors_summary_by_account_by_error
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ees_by_account_by_error.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_errors_summary_by_account_by_error(USERNAME);
--#
-- source: suite/perfschema/t/ddl_ees_by_account_by_error.test:18
DROP INDEX `ACCOUNT`
  ON performance_schema.events_errors_summary_by_account_by_error;
--#
-- source: suite/perfschema/t/ddl_ees_by_account_by_error.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_errors_summary_by_account_by_error;
--#
-- source: suite/perfschema/t/ddl_ees_by_host_by_error.test:4
alter table performance_schema.events_errors_summary_by_host_by_error
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ees_by_host_by_error.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_errors_summary_by_host_by_error(HOSTNAME);
--#
-- source: suite/perfschema/t/ddl_ees_by_host_by_error.test:18
DROP INDEX `HOST`
  ON performance_schema.events_errors_summary_by_host_by_error;
--#
-- source: suite/perfschema/t/ddl_ees_by_host_by_error.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_errors_summary_by_host_by_error;
--#
-- source: suite/perfschema/t/ddl_ees_by_thread_by_error.test:4
alter table performance_schema.events_errors_summary_by_thread_by_error
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ees_by_thread_by_error.test:13
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_errors_summary_by_thread_by_error(THREAD_ID);
--#
-- source: suite/perfschema/t/ddl_ees_by_thread_by_error.test:17
DROP INDEX `THREAD_ID`
  ON performance_schema.events_errors_summary_by_thread_by_error;
--#
-- source: suite/perfschema/t/ddl_ees_by_thread_by_error.test:20
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_errors_summary_by_thread_by_error;
--#
-- source: suite/perfschema/t/ddl_ees_by_user_by_error.test:4
alter table performance_schema.events_errors_summary_by_user_by_error
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ees_by_user_by_error.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_errors_summary_by_user_by_error(USERNAME);
--#
-- source: suite/perfschema/t/ddl_ees_by_user_by_error.test:18
DROP INDEX `USER`
  ON performance_schema.events_errors_summary_by_user_by_error;
--#
-- source: suite/perfschema/t/ddl_ees_by_user_by_error.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_errors_summary_by_user_by_error;
--#
-- source: suite/perfschema/t/ddl_ees_global_by_error.test:4
alter table performance_schema.events_errors_summary_global_by_error
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ees_global_by_error.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_errors_summary_global_by_error(ERROR_NAME);
--#
-- source: suite/perfschema/t/ddl_ees_global_by_error.test:18
DROP INDEX `ERROR_NUMBER`
  ON performance_schema.events_errors_summary_global_by_error;
--#
-- source: suite/perfschema/t/ddl_ees_global_by_error.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_errors_summary_global_by_error;
--#
-- source: suite/perfschema/t/ddl_error_log.test:2
ALTER TABLE performance_schema.error_log
  ADD COLUMN foo INTEGER;
--#
-- source: suite/perfschema/t/ddl_error_log.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.error_log(KEY_ID);
--#
-- source: suite/perfschema/t/ddl_error_log.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.error_log;
--#
-- source: suite/perfschema/t/ddl_error_log.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.error_log;
--#
-- source: suite/perfschema/t/ddl_esgs_by_account_by_event_name.test:4
alter table performance_schema.events_stages_summary_by_account_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_esgs_by_account_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_stages_summary_by_account_by_event_name(USERNAME);
--#
-- source: suite/perfschema/t/ddl_esgs_by_account_by_event_name.test:18
DROP INDEX `ACCOUNT`
  ON performance_schema.events_stages_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esgs_by_account_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_stages_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esgs_by_host_by_event_name.test:4
alter table performance_schema.events_stages_summary_by_host_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_esgs_by_host_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_stages_summary_by_host_by_event_name(HOSTNAME);
--#
-- source: suite/perfschema/t/ddl_esgs_by_host_by_event_name.test:18
DROP INDEX `HOST`
  ON performance_schema.events_stages_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esgs_by_host_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_stages_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esgs_by_thread_by_event_name.test:4
alter table performance_schema.events_stages_summary_by_thread_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_esgs_by_thread_by_event_name.test:13
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_stages_summary_by_thread_by_event_name(THREAD_ID);
--#
-- source: suite/perfschema/t/ddl_esgs_by_thread_by_event_name.test:17
DROP INDEX `PRIMARY`
  ON performance_schema.events_stages_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esgs_by_thread_by_event_name.test:20
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_stages_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esgs_by_user_by_event_name.test:4
alter table performance_schema.events_stages_summary_by_user_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_esgs_by_user_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_stages_summary_by_user_by_event_name(USERNAME);
--#
-- source: suite/perfschema/t/ddl_esgs_by_user_by_event_name.test:18
DROP INDEX `USER`
  ON performance_schema.events_stages_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esgs_by_user_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_stages_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esgs_global_by_event_name.test:4
alter table performance_schema.events_stages_summary_global_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_esgs_global_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_stages_summary_global_by_event_name(EVENT_NAME);
--#
-- source: suite/perfschema/t/ddl_esgs_global_by_event_name.test:18
DROP INDEX `PRIMARY`
  ON performance_schema.events_stages_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esgs_global_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_stages_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esmh_by_digest.test:4
alter table performance_schema.events_statements_histogram_by_digest
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_esmh_by_digest.test:13
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_statements_histogram_by_digest(DIGEST);
--#
-- source: suite/perfschema/t/ddl_esmh_by_digest.test:17
DROP INDEX `SCHEMA_NAME`
  ON performance_schema.events_statements_histogram_by_digest;
--#
-- source: suite/perfschema/t/ddl_esmh_by_digest.test:20
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_statements_histogram_by_digest;
--#
-- source: suite/perfschema/t/ddl_esmh_global.test:4
alter table performance_schema.events_statements_histogram_global
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_esmh_global.test:13
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_statements_histogram_global(DIGEST);
--#
-- source: suite/perfschema/t/ddl_esmh_global.test:17
DROP INDEX `SCHEMA_NAME`
  ON performance_schema.events_statements_histogram_global;
--#
-- source: suite/perfschema/t/ddl_esmh_global.test:20
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_statements_histogram_global;
--#
-- source: suite/perfschema/t/ddl_esms_by_account_by_event_name.test:4
alter table performance_schema.events_statements_summary_by_account_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_esms_by_account_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_statements_summary_by_account_by_event_name(USERNAME);
--#
-- source: suite/perfschema/t/ddl_esms_by_account_by_event_name.test:18
DROP INDEX `ACCOUNT`
  ON performance_schema.events_statements_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esms_by_account_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_statements_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esms_by_digest.test:4
alter table performance_schema.events_statements_summary_by_digest
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_esms_by_digest.test:13
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_statements_summary_by_digest(DIGEST);
--#
-- source: suite/perfschema/t/ddl_esms_by_digest.test:17
DROP INDEX `SCHEMA_NAME`
  ON performance_schema.events_statements_summary_by_digest;
--#
-- source: suite/perfschema/t/ddl_esms_by_digest.test:20
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_statements_summary_by_digest;
--#
-- source: suite/perfschema/t/ddl_esms_by_host_by_event_name.test:4
alter table performance_schema.events_statements_summary_by_host_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_esms_by_host_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_statements_summary_by_host_by_event_name(HOSTNAME);
--#
-- source: suite/perfschema/t/ddl_esms_by_host_by_event_name.test:18
DROP INDEX `HOST`
  ON performance_schema.events_statements_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esms_by_host_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_statements_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esms_by_program.test:7
alter table performance_schema.events_statements_summary_by_program
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_esms_by_program.test:16
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_statements_summary_by_program(OBJECT_NAME);
--#
-- source: suite/perfschema/t/ddl_esms_by_program.test:20
DROP INDEX `PRIMARY`
  ON performance_schema.events_statements_summary_by_program;
--#
-- source: suite/perfschema/t/ddl_esms_by_program.test:23
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_statements_summary_by_program;
--#
-- source: suite/perfschema/t/ddl_esms_by_thread_by_event_name.test:4
alter table performance_schema.events_statements_summary_by_thread_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_esms_by_thread_by_event_name.test:13
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_statements_summary_by_thread_by_event_name(THREAD_ID);
--#
-- source: suite/perfschema/t/ddl_esms_by_thread_by_event_name.test:17
DROP INDEX `PRIMARY`
  ON performance_schema.events_statements_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esms_by_thread_by_event_name.test:20
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_statements_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esms_by_user_by_event_name.test:4
alter table performance_schema.events_statements_summary_by_user_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_esms_by_user_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_statements_summary_by_user_by_event_name(USERNAME);
--#
-- source: suite/perfschema/t/ddl_esms_by_user_by_event_name.test:18
DROP INDEX `USER`
  ON performance_schema.events_statements_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esms_by_user_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_statements_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esms_global_by_event_name.test:4
alter table performance_schema.events_statements_summary_global_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_esms_global_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_statements_summary_global_by_event_name(EVENT_NAME);
--#
-- source: suite/perfschema/t/ddl_esms_global_by_event_name.test:18
DROP INDEX `PRIMARY`
  ON performance_schema.events_statements_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esms_global_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_statements_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ets_by_account_by_event_name.test:4
alter table performance_schema.events_transactions_summary_by_account_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ets_by_account_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_transactions_summary_by_account_by_event_name(USERNAME);
--#
-- source: suite/perfschema/t/ddl_ets_by_account_by_event_name.test:18
DROP INDEX `ACCOUNT`
  ON performance_schema.events_transactions_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ets_by_account_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_transactions_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ets_by_host_by_event_name.test:4
alter table performance_schema.events_transactions_summary_by_host_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ets_by_host_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_transactions_summary_by_host_by_event_name(HOSTNAME);
--#
-- source: suite/perfschema/t/ddl_ets_by_host_by_event_name.test:18
DROP INDEX `HOST`
  ON performance_schema.events_transactions_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ets_by_host_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_transactions_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ets_by_thread_by_event_name.test:4
alter table performance_schema.events_transactions_summary_by_thread_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ets_by_thread_by_event_name.test:13
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_transactions_summary_by_thread_by_event_name(THREAD_ID);
--#
-- source: suite/perfschema/t/ddl_ets_by_thread_by_event_name.test:17
DROP INDEX `PRIMARY`
  ON performance_schema.events_transactions_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ets_by_thread_by_event_name.test:20
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_transactions_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ets_by_user_by_event_name.test:4
alter table performance_schema.events_transactions_summary_by_user_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ets_by_user_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_transactions_summary_by_user_by_event_name(USERNAME);
--#
-- source: suite/perfschema/t/ddl_ets_by_user_by_event_name.test:18
DROP INDEX `USER`
  ON performance_schema.events_transactions_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ets_by_user_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_transactions_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ets_global_by_event_name.test:4
alter table performance_schema.events_transactions_summary_global_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ets_global_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_transactions_summary_global_by_event_name(EVENT_NAME);
--#
-- source: suite/perfschema/t/ddl_ets_global_by_event_name.test:18
DROP INDEX `PRIMARY`
  ON performance_schema.events_transactions_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ets_global_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_transactions_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/ddl_events_stages_current.test:4
alter table performance_schema.events_stages_current add column foo integer;
--#
-- source: suite/perfschema/t/ddl_events_stages_current.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.events_stages_current(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_stages_current.test:17
select * from information_schema.columns where TABLE_NAME = 'events_stages_current' and column_name in ('WORK_COMPLETED','WORK_ESTIMATED')
and table_schema='performance_schema';
--#
-- source: suite/perfschema/t/ddl_events_stages_current.test:21
DROP INDEX `PRIMARY`
  ON performance_schema.events_stages_current;
--#
-- source: suite/perfschema/t/ddl_events_stages_current.test:24
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_stages_current;
--#
-- source: suite/perfschema/t/ddl_events_stages_history.test:4
alter table performance_schema.events_stages_history add column foo integer;
--#
-- source: suite/perfschema/t/ddl_events_stages_history.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.events_stages_history(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_stages_history.test:17
select * from information_schema.columns where TABLE_NAME ='events_stages_history' and column_name in ('WORK_COMPLETED','WORK_ESTIMATED')
and table_schema='performance_schema';
--#
-- source: suite/perfschema/t/ddl_events_stages_history.test:21
DROP INDEX `PRIMARY`
  ON performance_schema.events_stages_history;
--#
-- source: suite/perfschema/t/ddl_events_stages_history.test:24
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_stages_history;
--#
-- source: suite/perfschema/t/ddl_events_stages_history_long.test:4
alter table performance_schema.events_stages_history_long add column foo integer;
--#
-- source: suite/perfschema/t/ddl_events_stages_history_long.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.events_stages_history_long(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_stages_history_long.test:17
select * from information_schema.columns where TABLE_NAME ='events_stages_history_long' and column_name in ('WORK_COMPLETED','WORK_ESTIMATED')
and table_schema='performance_schema';
--#
-- source: suite/perfschema/t/ddl_events_stages_history_long.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_stages_history_long;
--#
-- source: suite/perfschema/t/ddl_events_statements_current.test:4
alter table performance_schema.events_statements_current add column foo integer;
--#
-- source: suite/perfschema/t/ddl_events_statements_current.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.events_statements_current(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_statements_current.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.events_statements_current;
--#
-- source: suite/perfschema/t/ddl_events_statements_current.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_statements_current;
--#
-- source: suite/perfschema/t/ddl_events_statements_history.test:4
alter table performance_schema.events_statements_history add column foo integer;
--#
-- source: suite/perfschema/t/ddl_events_statements_history.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.events_statements_history(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_statements_history.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.events_statements_history;
--#
-- source: suite/perfschema/t/ddl_events_statements_history.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_statements_history;
--#
-- source: suite/perfschema/t/ddl_events_statements_history_long.test:4
alter table performance_schema.events_statements_history_long add column foo integer;
--#
-- source: suite/perfschema/t/ddl_events_statements_history_long.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.events_statements_history_long(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_statements_history_long.test:14
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_statements_history_long;
--#
-- source: suite/perfschema/t/ddl_events_transactions_current.test:4
alter table performance_schema.events_transactions_current add column foo integer;
--#
-- source: suite/perfschema/t/ddl_events_transactions_current.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.events_transactions_current(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_transactions_current.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.events_transactions_current;
--#
-- source: suite/perfschema/t/ddl_events_transactions_current.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_transactions_current;
--#
-- source: suite/perfschema/t/ddl_events_transactions_history.test:4
alter table performance_schema.events_transactions_history add column foo integer;
--#
-- source: suite/perfschema/t/ddl_events_transactions_history.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.events_transactions_history(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_transactions_history.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.events_transactions_history;
--#
-- source: suite/perfschema/t/ddl_events_transactions_history.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_transactions_history;
--#
-- source: suite/perfschema/t/ddl_events_transactions_history_long.test:4
alter table performance_schema.events_transactions_history_long add column foo integer;
--#
-- source: suite/perfschema/t/ddl_events_transactions_history_long.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.events_transactions_history_long(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_transactions_history_long.test:14
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_transactions_history_long;
--#
-- source: suite/perfschema/t/ddl_events_waits_current.test:4
alter table performance_schema.events_waits_current add column foo integer;
--#
-- source: suite/perfschema/t/ddl_events_waits_current.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.events_waits_current(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_waits_current.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.events_waits_current;
--#
-- source: suite/perfschema/t/ddl_events_waits_current.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_waits_current;
--#
-- source: suite/perfschema/t/ddl_events_waits_history.test:4
alter table performance_schema.events_waits_history add column foo integer;
--#
-- source: suite/perfschema/t/ddl_events_waits_history.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.events_waits_history(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_waits_history.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.events_waits_history;
--#
-- source: suite/perfschema/t/ddl_events_waits_history.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_waits_history;
--#
-- source: suite/perfschema/t/ddl_events_waits_history_long.test:4
alter table performance_schema.events_waits_history_long add column foo integer;
--#
-- source: suite/perfschema/t/ddl_events_waits_history_long.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.events_waits_history_long(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_waits_history_long.test:14
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_waits_history_long;
--#
-- source: suite/perfschema/t/ddl_ews_by_account_by_event_name.test:4
alter table performance_schema.events_waits_summary_by_account_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ews_by_account_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_waits_summary_by_account_by_event_name(USERNAME);
--#
-- source: suite/perfschema/t/ddl_ews_by_account_by_event_name.test:18
DROP INDEX `ACCOUNT`
  ON performance_schema.events_waits_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ews_by_account_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_waits_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ews_by_host_by_event_name.test:4
alter table performance_schema.events_waits_summary_by_host_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ews_by_host_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_waits_summary_by_host_by_event_name(HOSTNAME);
--#
-- source: suite/perfschema/t/ddl_ews_by_host_by_event_name.test:18
DROP INDEX `HOST`
  ON performance_schema.events_waits_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ews_by_host_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_waits_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ews_by_instance.test:4
alter table performance_schema.events_waits_summary_by_instance add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ews_by_instance.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.events_waits_summary_by_instance(EVENT_NAME);
--#
-- source: suite/perfschema/t/ddl_ews_by_instance.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.events_waits_summary_by_instance;
--#
-- source: suite/perfschema/t/ddl_ews_by_instance.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_waits_summary_by_instance;
--#
-- source: suite/perfschema/t/ddl_ews_by_thread_by_event_name.test:4
alter table performance_schema.events_waits_summary_by_thread_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ews_by_thread_by_event_name.test:13
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_waits_summary_by_thread_by_event_name(THREAD_ID);
--#
-- source: suite/perfschema/t/ddl_ews_by_thread_by_event_name.test:17
DROP INDEX `PRIMARY`
  ON performance_schema.events_waits_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ews_by_thread_by_event_name.test:20
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_waits_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ews_by_user_by_event_name.test:4
alter table performance_schema.events_waits_summary_by_user_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ews_by_user_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_waits_summary_by_user_by_event_name(USERNAME);
--#
-- source: suite/perfschema/t/ddl_ews_by_user_by_event_name.test:18
DROP INDEX `USER`
  ON performance_schema.events_waits_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ews_by_user_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_waits_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ews_global_by_event_name.test:4
alter table performance_schema.events_waits_summary_global_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ews_global_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_waits_summary_global_by_event_name(EVENT_NAME);
--#
-- source: suite/perfschema/t/ddl_ews_global_by_event_name.test:18
DROP INDEX `PRIMARY`
  ON performance_schema.events_waits_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ews_global_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_waits_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/ddl_file_instances.test:4
alter table performance_schema.file_instances add column foo integer;
--#
-- source: suite/perfschema/t/ddl_file_instances.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.file_instances(FILE_NAME);
--#
-- source: suite/perfschema/t/ddl_file_instances.test:16
DROP INDEX `PRIMARY`
  ON performance_schema.file_instances;
--#
-- source: suite/perfschema/t/ddl_file_instances.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.file_instances;
--#
-- source: suite/perfschema/t/ddl_fs_by_event_name.test:4
alter table performance_schema.file_summary_by_event_name add column foo integer;
--#
-- source: suite/perfschema/t/ddl_fs_by_event_name.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.file_summary_by_event_name(NAME);
--#
-- source: suite/perfschema/t/ddl_fs_by_event_name.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.file_summary_by_event_name;
--#
-- source: suite/perfschema/t/ddl_fs_by_event_name.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.file_summary_by_event_name;
--#
-- source: suite/perfschema/t/ddl_fs_by_instance.test:4
alter table performance_schema.file_summary_by_instance add column foo integer;
--#
-- source: suite/perfschema/t/ddl_fs_by_instance.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.file_summary_by_instance(NAME);
--#
-- source: suite/perfschema/t/ddl_fs_by_instance.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.file_summary_by_instance;
--#
-- source: suite/perfschema/t/ddl_fs_by_instance.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.file_summary_by_instance;
--#
-- source: suite/perfschema/t/ddl_global_status.test:4
alter table performance_schema.global_status
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_global_status.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.global_status(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_global_status.test:18
DROP INDEX `PRIMARY`
  ON performance_schema.global_status;
--#
-- source: suite/perfschema/t/ddl_global_status.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.global_status;
--#
-- source: suite/perfschema/t/ddl_global_variable_attributes.test:4
alter table performance_schema.global_variable_attributes
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_global_variable_attributes.test:15
CREATE UNIQUE INDEX test_index
  ON performance_schema.global_variable_attributes(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_global_variable_attributes.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.global_variable_attributes;
--#
-- source: suite/perfschema/t/ddl_global_variables.test:4
alter table performance_schema.global_variables
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_global_variables.test:15
CREATE UNIQUE INDEX test_index
  ON performance_schema.global_variables(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_global_variables.test:19
DROP INDEX `PRIMARY`
  ON performance_schema.global_variables;
--#
-- source: suite/perfschema/t/ddl_global_variables.test:22
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.global_variables;
--#
-- source: suite/perfschema/t/ddl_host_cache.test:4
alter table performance_schema.host_cache add column foo integer;
--#
-- source: suite/perfschema/t/ddl_host_cache.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.host_cache(IP);
--#
-- source: suite/perfschema/t/ddl_host_cache.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.host_cache;
--#
-- source: suite/perfschema/t/ddl_host_cache.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.host_cache;
--#
-- source: suite/perfschema/t/ddl_hosts.test:4
alter table performance_schema.hosts
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_hosts.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.hosts(CURRENT_CONNECTIONS);
--#
-- source: suite/perfschema/t/ddl_hosts.test:16
DROP INDEX `HOST`
  ON performance_schema.hosts;
--#
-- source: suite/perfschema/t/ddl_hosts.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.hosts;
--#
-- source: suite/perfschema/t/ddl_innodb_redo_log_files.test:4
alter table performance_schema.innodb_redo_log_files add column foo integer;
--#
-- source: suite/perfschema/t/ddl_innodb_redo_log_files.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.innodb_redo_log_files(FILE_ID);
--#
-- source: suite/perfschema/t/ddl_keyring_component_status.test:2
ALTER TABLE performance_schema.keyring_component_status
  ADD COLUMN foo INTEGER;
--#
-- source: suite/perfschema/t/ddl_keyring_component_status.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.keyring_component_status(KEY_ID);
--#
-- source: suite/perfschema/t/ddl_keyring_component_status.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.keyring_component_status;
--#
-- source: suite/perfschema/t/ddl_keyring_component_status.test:20
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.keyring_component_status;
--#
-- source: suite/perfschema/t/ddl_keyring_keys.test:2
ALTER TABLE performance_schema.keyring_keys
  ADD COLUMN foo INTEGER;
--#
-- source: suite/perfschema/t/ddl_keyring_keys.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.keyring_keys(KEY_ID);
--#
-- source: suite/perfschema/t/ddl_keyring_keys.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.keyring_keys;
--#
-- source: suite/perfschema/t/ddl_keyring_keys.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.keyring_keys;
--#
-- source: suite/perfschema/t/ddl_log_status.test:14
ALTER TABLE performance_schema.log_status
  ADD COLUMN foo integer;
--#
-- source: suite/perfschema/t/ddl_log_status.test:25
CREATE UNIQUE INDEX test_index ON
  performance_schema.log_status(server_uuid);
--#
-- source: suite/perfschema/t/ddl_log_status.test:28
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.log_status;
--#
-- source: suite/perfschema/t/ddl_mems_by_account_by_event_name.test:4
alter table performance_schema.memory_summary_by_account_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_mems_by_account_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.memory_summary_by_account_by_event_name(USERNAME);
--#
-- source: suite/perfschema/t/ddl_mems_by_account_by_event_name.test:18
DROP INDEX `ACCOUNT`
  ON performance_schema.memory_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/ddl_mems_by_account_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.memory_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/ddl_mems_by_host_by_event_name.test:4
alter table performance_schema.memory_summary_by_host_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_mems_by_host_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.memory_summary_by_host_by_event_name(USERNAME);
--#
-- source: suite/perfschema/t/ddl_mems_by_host_by_event_name.test:18
DROP INDEX `HOST`
  ON performance_schema.memory_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/ddl_mems_by_host_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.memory_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/ddl_mems_by_thread_by_event_name.test:4
alter table performance_schema.memory_summary_by_thread_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_mems_by_thread_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.memory_summary_by_thread_by_event_name(USERNAME);
--#
-- source: suite/perfschema/t/ddl_mems_by_thread_by_event_name.test:18
DROP INDEX `PRIMARY`
  ON performance_schema.memory_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/ddl_mems_by_thread_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.memory_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/ddl_mems_by_user_by_event_name.test:4
alter table performance_schema.memory_summary_by_user_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_mems_by_user_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.memory_summary_by_user_by_event_name(USERNAME);
--#
-- source: suite/perfschema/t/ddl_mems_by_user_by_event_name.test:18
DROP INDEX `USER`
  ON performance_schema.memory_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/ddl_mems_by_user_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.memory_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/ddl_mems_global_by_event_name.test:4
alter table performance_schema.memory_summary_global_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_mems_global_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.memory_summary_global_by_event_name(USERNAME);
--#
-- source: suite/perfschema/t/ddl_mems_global_by_event_name.test:18
DROP INDEX `PRIMARY`
  ON performance_schema.memory_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/ddl_mems_global_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.memory_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/ddl_metadata_locks.test:4
alter table performance_schema.metadata_locks add column foo integer;
--#
-- source: suite/perfschema/t/ddl_metadata_locks.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.metadata_locks(TIMER_NAME);
--#
-- source: suite/perfschema/t/ddl_metadata_locks.test:16
DROP INDEX `PRIMARY`
  ON performance_schema.metadata_locks;
--#
-- source: suite/perfschema/t/ddl_metadata_locks.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.metadata_locks;
--#
-- source: suite/perfschema/t/ddl_mutex_instances.test:4
alter table performance_schema.mutex_instances add column foo integer;
--#
-- source: suite/perfschema/t/ddl_mutex_instances.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.mutex_instances(NAME);
--#
-- source: suite/perfschema/t/ddl_mutex_instances.test:16
DROP INDEX `PRIMARY`
  ON performance_schema.mutex_instances;
--#
-- source: suite/perfschema/t/ddl_mutex_instances.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.mutex_instances;
--#
-- source: suite/perfschema/t/ddl_os_global_by_type.test:4
alter table performance_schema.objects_summary_global_by_type
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_os_global_by_type.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.objects_summary_global_by_type(OBJECT_NAME);
--#
-- source: suite/perfschema/t/ddl_os_global_by_type.test:18
DROP INDEX `OBJECT`
  ON performance_schema.objects_summary_global_by_type;
--#
-- source: suite/perfschema/t/ddl_os_global_by_type.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.objects_summary_global_by_type;
--#
-- source: suite/perfschema/t/ddl_performance_timers.test:4
alter table performance_schema.performance_timers add column foo integer;
--#
-- source: suite/perfschema/t/ddl_performance_timers.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.performance_timers(TIMER_NAME);
--#
-- source: suite/perfschema/t/ddl_performance_timers.test:15
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.performance_timers;
--#
-- source: suite/perfschema/t/ddl_persisted_variables.test:4
alter table performance_schema.persisted_variables
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_persisted_variables.test:15
CREATE UNIQUE INDEX test_index
  ON performance_schema.persisted_variables(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_persisted_variables.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.persisted_variables;
--#
-- source: suite/perfschema/t/ddl_prepared_statements_instances.test:7
alter table performance_schema.prepared_statements_instances
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_prepared_statements_instances.test:16
CREATE UNIQUE INDEX test_index
  ON performance_schema.prepared_statements_instances(OWNER_OBJECT_NAME);
--#
-- source: suite/perfschema/t/ddl_prepared_statements_instances.test:20
DROP INDEX `PRIMARY`
  ON performance_schema.prepared_statements_instances;
--#
-- source: suite/perfschema/t/ddl_prepared_statements_instances.test:23
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.prepared_statements_instances;
--#
-- source: suite/perfschema/t/ddl_processlist.test:3
select @@global.performance_schema_show_processlist into @save_processlist;
--#
-- source: suite/perfschema/t/ddl_processlist.test:7
alter table performance_schema.processlist
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_processlist.test:18
create unique index test_index
  on performance_schema.processlist(host);
--#
-- source: suite/perfschema/t/ddl_processlist.test:22
drop index `PRIMARY`
  on performance_schema.processlist;
--#
-- source: suite/perfschema/t/ddl_processlist.test:25
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.processlist;
--#
-- source: suite/perfschema/t/ddl_replication_applier_configuration.test:7
ALTER TABLE performance_schema.replication_applier_configuration
  ADD COLUMN foo integer;
--#
-- source: suite/perfschema/t/ddl_replication_applier_configuration.test:18
CREATE UNIQUE INDEX test_index ON
  performance_schema.replication_applier_configuration(desired_delay);
--#
-- source: suite/perfschema/t/ddl_replication_applier_configuration.test:22
DROP INDEX `PRIMARY`
  ON performance_schema.replication_applier_configuration;
--#
-- source: suite/perfschema/t/ddl_replication_applier_configuration.test:25
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.replication_applier_configuration;
--#
-- source: suite/perfschema/t/ddl_replication_applier_filters.test:14
ALTER TABLE performance_schema.replication_applier_filters
  ADD COLUMN foo integer;
--#
-- source: suite/perfschema/t/ddl_replication_applier_filters.test:25
CREATE UNIQUE INDEX test_index ON
  performance_schema.replication_applier_filters(filter_name);
--#
-- source: suite/perfschema/t/ddl_replication_applier_filters.test:28
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.replication_applier_filters;
--#
-- source: suite/perfschema/t/ddl_replication_applier_global_filters.test:14
ALTER TABLE performance_schema.replication_applier_global_filters
  ADD COLUMN foo integer;
--#
-- source: suite/perfschema/t/ddl_replication_applier_global_filters.test:25
CREATE UNIQUE INDEX test_index ON
  performance_schema.replication_applier_global_filters(filter_name);
--#
-- source: suite/perfschema/t/ddl_replication_applier_global_filters.test:28
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.replication_applier_global_filters;
--#
-- source: suite/perfschema/t/ddl_replication_applier_status.test:7
ALTER TABLE performance_schema.replication_applier_status
  ADD COLUMN foo integer;
--#
-- source: suite/perfschema/t/ddl_replication_applier_status.test:18
CREATE UNIQUE INDEX test_index ON
  performance_schema.replication_applier_status(remaining_delay);
--#
-- source: suite/perfschema/t/ddl_replication_applier_status.test:22
DROP INDEX `PRIMARY`
  ON performance_schema.replication_applier_status;
--#
-- source: suite/perfschema/t/ddl_replication_applier_status.test:25
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.replication_applier_status;
--#
-- source: suite/perfschema/t/ddl_replication_applier_status_by_coordinator.test:7
ALTER TABLE performance_schema.replication_applier_status_by_coordinator
  ADD COLUMN foo integer;
--#
-- source: suite/perfschema/t/ddl_replication_applier_status_by_coordinator.test:18
CREATE UNIQUE INDEX test_index ON
  performance_schema.replication_applier_status_by_coordinator(thread_id);
--#
-- source: suite/perfschema/t/ddl_replication_applier_status_by_coordinator.test:22
DROP INDEX `PRIMARY`
  ON performance_schema.replication_applier_status_by_coordinator;
--#
-- source: suite/perfschema/t/ddl_replication_applier_status_by_coordinator.test:25
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.replication_applier_status_by_coordinator;
--#
-- source: suite/perfschema/t/ddl_replication_applier_status_by_worker.test:7
ALTER TABLE performance_schema.replication_applier_status_by_worker
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_replication_applier_status_by_worker.test:18
CREATE UNIQUE INDEX test_index ON
  performance_schema.replication_applier_status_by_worker(worker_id);
--#
-- source: suite/perfschema/t/ddl_replication_applier_status_by_worker.test:22
DROP INDEX `PRIMARY`
  ON performance_schema.replication_applier_status_by_worker;
--#
-- source: suite/perfschema/t/ddl_replication_applier_status_by_worker.test:25
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.replication_applier_status_by_worker;
--#
-- source: suite/perfschema/t/ddl_replication_connection_configuration.test:7
ALTER TABLE performance_schema.replication_connection_configuration
  ADD COLUMN foo integer;
--#
-- source: suite/perfschema/t/ddl_replication_connection_configuration.test:18
CREATE UNIQUE INDEX test_index
  ON performance_schema.replication_connection_configuration(HOST);
--#
-- source: suite/perfschema/t/ddl_replication_connection_configuration.test:22
DROP INDEX `PRIMARY`
  ON performance_schema.replication_connection_configuration;
--#
-- source: suite/perfschema/t/ddl_replication_connection_configuration.test:25
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.replication_connection_configuration;
--#
-- source: suite/perfschema/t/ddl_replication_connection_status.test:7
ALTER TABLE performance_schema.replication_connection_status
  ADD COLUMN foo integer;
--#
-- source: suite/perfschema/t/ddl_replication_connection_status.test:18
CREATE UNIQUE INDEX test_index
  ON performance_schema.replication_connection_status(Thread_Id);
--#
-- source: suite/perfschema/t/ddl_replication_connection_status.test:22
DROP INDEX `PRIMARY`
  ON performance_schema.replication_connection_status;
--#
-- source: suite/perfschema/t/ddl_replication_connection_status.test:25
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.replication_connection_status;
--#
-- source: suite/perfschema/t/ddl_replication_group_member_stats.test:6
ALTER TABLE performance_schema.replication_group_member_stats
  ADD COLUMN foo INTEGER;
--#
-- source: suite/perfschema/t/ddl_replication_group_member_stats.test:17
CREATE UNIQUE INDEX test_index
  ON performance_schema.replication_group_member_stats(Member_Id);
--#
-- source: suite/perfschema/t/ddl_replication_group_member_stats.test:21
DROP INDEX `PRIMARY`
  ON performance_schema.replication_group_member_stats;
--#
-- source: suite/perfschema/t/ddl_replication_group_member_stats.test:24
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.replication_group_member_stats;
--#
-- source: suite/perfschema/t/ddl_replication_group_members.test:7
ALTER TABLE performance_schema.replication_group_members
  ADD COLUMN foo INTEGER;
--#
-- source: suite/perfschema/t/ddl_replication_group_members.test:18
CREATE UNIQUE INDEX test_index
  ON performance_schema.replication_group_members(Member_Id);
--#
-- source: suite/perfschema/t/ddl_replication_group_members.test:22
DROP INDEX `PRIMARY`
  ON performance_schema.replication_group_members;
--#
-- source: suite/perfschema/t/ddl_replication_group_members.test:25
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.replication_group_members;
--#
-- source: suite/perfschema/t/ddl_rwlock_instances.test:4
alter table performance_schema.rwlock_instances add column foo integer;
--#
-- source: suite/perfschema/t/ddl_rwlock_instances.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.rwlock_instances(NAME);
--#
-- source: suite/perfschema/t/ddl_rwlock_instances.test:16
DROP INDEX `PRIMARY`
  ON performance_schema.rwlock_instances;
--#
-- source: suite/perfschema/t/ddl_rwlock_instances.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.rwlock_instances;
--#
-- source: suite/perfschema/t/ddl_session_account_connect_attrs.test:2
ALTER TABLE performance_schema.session_account_connect_attrs
  ADD COLUMN foo INTEGER;
--#
-- source: suite/perfschema/t/ddl_session_account_connect_attrs.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.session_account_connect_attrs(ATTR_NAME);
--#
-- source: suite/perfschema/t/ddl_session_account_connect_attrs.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.session_account_connect_attrs;
--#
-- source: suite/perfschema/t/ddl_session_account_connect_attrs.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.session_account_connect_attrs;
--#
-- source: suite/perfschema/t/ddl_session_connect_attrs.test:2
ALTER TABLE performance_schema.session_connect_attrs
  ADD COLUMN foo INTEGER;
--#
-- source: suite/perfschema/t/ddl_session_connect_attrs.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.session_connect_attrs(ATTR_NAME);
--#
-- source: suite/perfschema/t/ddl_session_connect_attrs.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.session_connect_attrs;
--#
-- source: suite/perfschema/t/ddl_session_connect_attrs.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.session_connect_attrs;
--#
-- source: suite/perfschema/t/ddl_session_status.test:4
alter table performance_schema.session_status
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_session_status.test:15
CREATE UNIQUE INDEX test_index
  ON performance_schema.session_status(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_session_status.test:19
DROP INDEX `PRIMARY`
  ON performance_schema.session_status;
--#
-- source: suite/perfschema/t/ddl_session_status.test:22
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.session_status;
--#
-- source: suite/perfschema/t/ddl_session_variables.test:4
alter table performance_schema.session_variables
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_session_variables.test:15
CREATE UNIQUE INDEX test_index
  ON performance_schema.session_variables(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_session_variables.test:19
DROP INDEX `PRIMARY`
  ON performance_schema.session_variables;
--#
-- source: suite/perfschema/t/ddl_session_variables.test:22
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.session_variables;
--#
-- source: suite/perfschema/t/ddl_setup_actors.test:4
alter table performance_schema.setup_actors add column foo integer;
--#
-- source: suite/perfschema/t/ddl_setup_actors.test:7
drop table if exists test.setup_actors;
--#
-- source: suite/perfschema/t/ddl_setup_actors.test:10
create table test.setup_actors as
  select * from performance_schema.setup_actors;
--#
-- source: suite/perfschema/t/ddl_setup_actors.test:15
select count(*) from performance_schema.setup_actors;
--#
-- source: suite/perfschema/t/ddl_setup_actors.test:17
insert into performance_schema.setup_actors
  select * from test.setup_actors;
--#
-- source: suite/perfschema/t/ddl_setup_actors.test:19
drop table test.setup_actors;
--#
-- source: suite/perfschema/t/ddl_setup_actors.test:25
CREATE UNIQUE INDEX test_index ON performance_schema.setup_actors(HOST);
--#
-- source: suite/perfschema/t/ddl_setup_actors.test:31
DROP INDEX `PRIMARY`
  ON performance_schema.setup_actors;
--#
-- source: suite/perfschema/t/ddl_setup_actors.test:34
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.setup_actors;
--#
-- source: suite/perfschema/t/ddl_setup_consumers.test:4
alter table performance_schema.setup_consumers add column foo integer;
--#
-- source: suite/perfschema/t/ddl_setup_consumers.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.setup_consumers(NAME);
--#
-- source: suite/perfschema/t/ddl_setup_consumers.test:16
DROP INDEX `PRIMARY`
  ON performance_schema.setup_consumers;
--#
-- source: suite/perfschema/t/ddl_setup_consumers.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.setup_consumers;
--#
-- source: suite/perfschema/t/ddl_setup_instruments.test:4
alter table performance_schema.setup_instruments add column foo integer;
--#
-- source: suite/perfschema/t/ddl_setup_instruments.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.setup_instruments(NAME);
--#
-- source: suite/perfschema/t/ddl_setup_instruments.test:16
DROP INDEX `PRIMARY`
  ON performance_schema.setup_instruments;
--#
-- source: suite/perfschema/t/ddl_setup_instruments.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.setup_instruments;
--#
-- source: suite/perfschema/t/ddl_setup_loggers.test:4
alter table performance_schema.setup_loggers
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_setup_loggers.test:15
CREATE UNIQUE INDEX test_index
  ON performance_schema.setup_loggers(NAME);
--#
-- source: suite/perfschema/t/ddl_setup_loggers.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.setup_loggers;
--#
-- source: suite/perfschema/t/ddl_setup_meters.test:4
ALTER TABLE performance_schema.setup_meters ADD COLUMN foo integer;
--#
-- source: suite/perfschema/t/ddl_setup_meters.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.setup_meters(NAME);
--#
-- source: suite/perfschema/t/ddl_setup_meters.test:16
DROP INDEX `PRIMARY` ON performance_schema.setup_meters;
--#
-- source: suite/perfschema/t/ddl_setup_meters.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.setup_meters;
--#
-- source: suite/perfschema/t/ddl_setup_metrics.test:4
alter table performance_schema.setup_metrics add column foo integer;
--#
-- source: suite/perfschema/t/ddl_setup_metrics.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.setup_metrics(NAME);
--#
-- source: suite/perfschema/t/ddl_setup_metrics.test:16
DROP INDEX `PRIMARY` ON performance_schema.setup_metrics;
--#
-- source: suite/perfschema/t/ddl_setup_metrics.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.setup_metrics;
--#
-- source: suite/perfschema/t/ddl_setup_objects.test:4
alter table performance_schema.setup_objects add column foo integer;
--#
-- source: suite/perfschema/t/ddl_setup_objects.test:7
drop table if exists test.setup_objects;
--#
-- source: suite/perfschema/t/ddl_setup_objects.test:10
create table test.setup_objects as
  select * from performance_schema.setup_objects;
--#
-- source: suite/perfschema/t/ddl_setup_objects.test:15
select count(*) from performance_schema.setup_objects;
--#
-- source: suite/perfschema/t/ddl_setup_objects.test:17
insert into performance_schema.setup_objects
  select * from test.setup_objects;
--#
-- source: suite/perfschema/t/ddl_setup_objects.test:19
drop table test.setup_objects;
--#
-- source: suite/perfschema/t/ddl_setup_objects.test:25
CREATE UNIQUE INDEX test_index ON performance_schema.setup_objects(OBJECT_NAME);
--#
-- source: suite/perfschema/t/ddl_setup_objects.test:28
DROP INDEX `OBJECT`
  ON performance_schema.setup_objects;
--#
-- source: suite/perfschema/t/ddl_setup_objects.test:31
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.setup_objects;
--#
-- source: suite/perfschema/t/ddl_setup_threads.test:4
alter table performance_schema.setup_threads add column foo integer;
--#
-- source: suite/perfschema/t/ddl_setup_threads.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.setup_threads(NAME);
--#
-- source: suite/perfschema/t/ddl_setup_threads.test:16
DROP INDEX `PRIMARY` ON performance_schema.setup_threads;
--#
-- source: suite/perfschema/t/ddl_setup_threads.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.setup_threads;
--#
-- source: suite/perfschema/t/ddl_socket_instances.test:4
alter table performance_schema.socket_instances add column foo integer;
--#
-- source: suite/perfschema/t/ddl_socket_instances.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.socket_instances(FILE_NAME);
--#
-- source: suite/perfschema/t/ddl_socket_instances.test:16
DROP INDEX `PRIMARY`
  ON performance_schema.socket_instances;
--#
-- source: suite/perfschema/t/ddl_socket_instances.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.socket_instances;
--#
-- source: suite/perfschema/t/ddl_socket_summary_by_event_name.test:4
alter table performance_schema.socket_summary_by_instance add column foo integer;
--#
-- source: suite/perfschema/t/ddl_socket_summary_by_event_name.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.socket_summary_by_instance(FILE_NAME);
--#
-- source: suite/perfschema/t/ddl_socket_summary_by_event_name.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.socket_summary_by_event_name;
--#
-- source: suite/perfschema/t/ddl_socket_summary_by_event_name.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.socket_summary_by_event_name;
--#
-- source: suite/perfschema/t/ddl_socket_summary_by_instance.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.socket_summary_by_instance;
--#
-- source: suite/perfschema/t/ddl_socket_summary_by_instance.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.socket_summary_by_instance;
--#
-- source: suite/perfschema/t/ddl_status_by_account.test:4
alter table performance_schema.status_by_account
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_status_by_account.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.status_by_account(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_status_by_account.test:18
DROP INDEX `ACCOUNT`
  ON performance_schema.status_by_account;
--#
-- source: suite/perfschema/t/ddl_status_by_account.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.status_by_account;
--#
-- source: suite/perfschema/t/ddl_status_by_host.test:4
alter table performance_schema.status_by_host
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_status_by_host.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.status_by_host(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_status_by_host.test:18
DROP INDEX `HOST`
  ON performance_schema.status_by_host;
--#
-- source: suite/perfschema/t/ddl_status_by_host.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.status_by_host;
--#
-- source: suite/perfschema/t/ddl_status_by_thread.test:4
alter table performance_schema.status_by_thread
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_status_by_thread.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.status_by_thread(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_status_by_thread.test:18
DROP INDEX `PRIMARY`
  ON performance_schema.status_by_thread;
--#
-- source: suite/perfschema/t/ddl_status_by_thread.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.status_by_thread;
--#
-- source: suite/perfschema/t/ddl_status_by_user.test:4
alter table performance_schema.status_by_user
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_status_by_user.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.status_by_user(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_status_by_user.test:18
DROP INDEX `USER`
  ON performance_schema.status_by_user;
--#
-- source: suite/perfschema/t/ddl_status_by_user.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.status_by_user;
--#
-- source: suite/perfschema/t/ddl_table_handles.test:4
alter table performance_schema.table_handles add column foo integer;
--#
-- source: suite/perfschema/t/ddl_table_handles.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.table_handles(TIMER_NAME);
--#
-- source: suite/perfschema/t/ddl_table_handles.test:16
DROP INDEX `PRIMARY`
  ON performance_schema.table_handles;
--#
-- source: suite/perfschema/t/ddl_table_handles.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.table_handles;
--#
-- source: suite/perfschema/t/ddl_temporary_account_locks.test:4
alter table performance_schema.temporary_account_locks add column foo integer;
--#
-- source: suite/perfschema/t/ddl_temporary_account_locks.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.temporary_account_locks(LOCKED_SINCE);
--#
-- source: suite/perfschema/t/ddl_temporary_account_locks.test:16
DROP INDEX `ACCOUNT`
  ON performance_schema.temporary_account_locks;
--#
-- source: suite/perfschema/t/ddl_temporary_account_locks.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.temporary_account_locks;
--#
-- source: suite/perfschema/t/ddl_threads.test:4
alter table performance_schema.threads add column foo integer;
--#
-- source: suite/perfschema/t/ddl_threads.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.threads(PROCESSLIST_ID);
--#
-- source: suite/perfschema/t/ddl_threads.test:16
DROP INDEX `PRIMARY`
  ON performance_schema.threads;
--#
-- source: suite/perfschema/t/ddl_threads.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.threads;
--#
-- source: suite/perfschema/t/ddl_tiws_by_index_usage.test:4
alter table performance_schema.table_io_waits_summary_by_index_usage
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_tiws_by_index_usage.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.table_io_waits_summary_by_index_usage(TABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_tiws_by_index_usage.test:16
DROP INDEX `OBJECT`
  ON performance_schema.table_io_waits_summary_by_index_usage;
--#
-- source: suite/perfschema/t/ddl_tiws_by_index_usage.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.table_io_waits_summary_by_index_usage;
--#
-- source: suite/perfschema/t/ddl_tiws_by_table.test:4
alter table performance_schema.table_io_waits_summary_by_table
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_tiws_by_table.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.table_io_waits_summary_by_table(TABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_tiws_by_table.test:16
DROP INDEX `OBJECT`
  ON performance_schema.table_io_waits_summary_by_table;
--#
-- source: suite/perfschema/t/ddl_tiws_by_table.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.table_io_waits_summary_by_table;
--#
-- source: suite/perfschema/t/ddl_tls_channel_status.test:2
ALTER TABLE performance_schema.tls_channel_status
  ADD COLUMN foo INTEGER;
--#
-- source: suite/perfschema/t/ddl_tls_channel_status.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.tls_channel_status(KEY_ID);
--#
-- source: suite/perfschema/t/ddl_tls_channel_status.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.tls_channel_status;
--#
-- source: suite/perfschema/t/ddl_tls_channel_status.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.tls_channel_status;
--#
-- source: suite/perfschema/t/ddl_tlws_by_table.test:4
alter table performance_schema.table_lock_waits_summary_by_table
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_tlws_by_table.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.table_lock_waits_summary_by_table(TABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_tlws_by_table.test:16
DROP INDEX `OBJECT`
  ON performance_schema.table_lock_waits_summary_by_table;
--#
-- source: suite/perfschema/t/ddl_tlws_by_table.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.table_lock_waits_summary_by_table;
--#
-- source: suite/perfschema/t/ddl_user_defined_functions.test:4
alter table performance_schema.user_defined_functions
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_user_defined_functions.test:15
CREATE UNIQUE INDEX test_index
  ON performance_schema.user_defined_functions(UDF_TYPE);
--#
-- source: suite/perfschema/t/ddl_user_defined_functions.test:19
DROP INDEX `PRIMARY`
  ON performance_schema.user_defined_functions;
--#
-- source: suite/perfschema/t/ddl_user_defined_functions.test:22
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.user_defined_functions;
--#
-- source: suite/perfschema/t/ddl_users.test:4
alter table performance_schema.users
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_users.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.users(CURRENT_CONNECTIONS);
--#
-- source: suite/perfschema/t/ddl_users.test:16
DROP INDEX `USER`
  ON performance_schema.users;
--#
-- source: suite/perfschema/t/ddl_users.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.users;
--#
-- source: suite/perfschema/t/ddl_uvar_by_thread.test:4
alter table performance_schema.user_variables_by_thread
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_uvar_by_thread.test:15
CREATE UNIQUE INDEX test_index
  ON performance_schema.user_variables_by_thread(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_uvar_by_thread.test:19
DROP INDEX `PRIMARY`
  ON performance_schema.user_variables_by_thread;
--#
-- source: suite/perfschema/t/ddl_uvar_by_thread.test:22
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.user_variables_by_thread;
--#
-- source: suite/perfschema/t/ddl_variables_by_thread.test:4
alter table performance_schema.variables_by_thread
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_variables_by_thread.test:15
CREATE UNIQUE INDEX test_index
  ON performance_schema.variables_by_thread(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_variables_by_thread.test:19
DROP INDEX `PRIMARY`
  ON performance_schema.variables_by_thread;
--#
-- source: suite/perfschema/t/ddl_variables_by_thread.test:22
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.variables_by_thread;
--#
-- source: suite/perfschema/t/ddl_variables_info.test:4
alter table performance_schema.variables_info
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_variables_info.test:15
CREATE UNIQUE INDEX test_index
  ON performance_schema.variables_info(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_variables_info.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.variables_info;
--#
-- source: suite/perfschema/t/ddl_variables_metadata.test:4
alter table performance_schema.variables_metadata
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_variables_metadata.test:15
CREATE UNIQUE INDEX test_index
  ON performance_schema.variables_metadata(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_variables_metadata.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.variables_metadata;
--#
-- source: suite/perfschema/t/digest_insert_race.test:31
select "Con2";
--#
-- source: suite/perfschema/t/digest_insert_race.test:45
SELECT schema_name, digest, digest_text, count_star
  FROM performance_schema.events_statements_summary_by_digest USE INDEX()
  where schema_name = 'test';
--#
-- source: suite/perfschema/t/digest_insert_race.test:52
SELECT schema_name, digest, digest_text, count_star
  FROM performance_schema.events_statements_summary_by_digest
  WHERE schema_name = 'test';
--#
-- source: suite/perfschema/t/digest_null_literal.test:15
select NULL;
--#
-- source: suite/perfschema/t/digest_null_literal.test:16
select NULL FROM DUAL;
--#
-- source: suite/perfschema/t/digest_null_literal.test:17
select NULL, NULL;
--#
-- source: suite/perfschema/t/digest_null_literal.test:18
select NULL, NULL, NULL, 1, 2, 3, NULL, NULL;
--#
-- source: suite/perfschema/t/digest_null_literal.test:20
select 1 IS NULL;
--#
-- source: suite/perfschema/t/digest_null_literal.test:21
select 2 IS NOT NULL;
--#
-- source: suite/perfschema/t/digest_null_literal.test:22
select 1 IS NULL, 2 IS NULL, 3 IS NOT NULL, 4 IS NOT NULL;
--#
-- source: suite/perfschema/t/digest_null_literal.test:24
create table foo (a int DEFAULT NULL, b int NOT NULL DEFAULT 1, c int NOT NULL);
--#
-- source: suite/perfschema/t/digest_null_literal.test:25
drop table foo;
--#
-- source: suite/perfschema/t/digest_null_literal.test:29
SELECT SCHEMA_NAME, DIGEST_TEXT, COUNT_STAR
  FROM performance_schema.events_statements_summary_by_digest;
--#
-- source: suite/perfschema/t/digest_table_full.test:20
SELECT SCHEMA_NAME, DIGEST, DIGEST_TEXT, COUNT_STAR, SUM_ROWS_AFFECTED, SUM_WARNINGS,
       SUM_ERRORS FROM performance_schema.events_statements_summary_by_digest;
--#
-- source: suite/perfschema/t/digest_table_full.test:25
SELECT COUNT(*) FROM performance_schema.events_statements_summary_by_digest;
--#
-- source: suite/perfschema/t/digest_table_full.test:27
select count(*)
  from performance_schema.events_statements_histogram_by_digest;
--#
-- source: suite/perfschema/t/digest_table_full.test:30
select SCHEMA_NAME, DIGEST IS NULL, BUCKET_NUMBER
  from performance_schema.events_statements_histogram_by_digest
  where BUCKET_NUMBER= 1;
--#
-- source: suite/perfschema/t/digest_view.test:11
CREATE TABLE test.v1 (a int, b int);
--#
-- source: suite/perfschema/t/digest_view.test:12
INSERT INTO test.v1 VALUES (1, 100), (2, 200), (3, 300);
--#
-- source: suite/perfschema/t/digest_view.test:14
CREATE TABLE test.t1 (a int, b int);
--#
-- source: suite/perfschema/t/digest_view.test:15
INSERT INTO test.t1 VALUES (1, 100), (2, 200), (3, 300);
--#
-- source: suite/perfschema/t/digest_view.test:31
EXPLAIN SELECT * from test.v1;
--#
-- source: suite/perfschema/t/digest_view.test:32
EXPLAIN SELECT * from test.v1 where a = 1;
--#
-- source: suite/perfschema/t/digest_view.test:33
EXPLAIN SELECT * from test.v1 where b > 100;
--#
-- source: suite/perfschema/t/digest_view.test:34
EXPLAIN SELECT a, b from test.v1;
--#
-- source: suite/perfschema/t/digest_view.test:35
EXPLAIN SELECT b, a from test.v1;
--#
-- source: suite/perfschema/t/digest_view.test:38
SELECT * from test.v1;
--#
-- source: suite/perfschema/t/digest_view.test:39
SELECT * from test.v1 where a = 1;
--#
-- source: suite/perfschema/t/digest_view.test:40
SELECT * from test.v1 where b > 100;
--#
-- source: suite/perfschema/t/digest_view.test:41
SELECT a, b from test.v1;
--#
-- source: suite/perfschema/t/digest_view.test:42
SELECT b, a from test.v1;
--#
-- source: suite/perfschema/t/digest_view.test:48
SELECT SCHEMA_NAME, DIGEST, DIGEST_TEXT, COUNT_STAR, QUERY_SAMPLE_TEXT
  FROM performance_schema.events_statements_summary_by_digest
  ORDER BY DIGEST_TEXT;
--#
-- source: suite/perfschema/t/digest_view.test:52
DROP TABLE test.v1;
--#
-- source: suite/perfschema/t/dml_accounts.test:4
select * from performance_schema.accounts
  limit 1;
--#
-- source: suite/perfschema/t/dml_accounts.test:7
select * from performance_schema.accounts
  where user='FOO' or host='BAR';
--#
-- source: suite/perfschema/t/dml_accounts.test:12
insert into performance_schema.accounts
  set user='FOO', host='BAR',
  current_connections=1, total_connections=2;
--#
-- source: suite/perfschema/t/dml_accounts.test:17
update performance_schema.accounts
  set current_connections=12;
--#
-- source: suite/perfschema/t/dml_accounts.test:21
update performance_schema.accounts
  set current_connections=12 where host like "FOO";
--#
-- source: suite/perfschema/t/dml_accounts.test:25
delete from performance_schema.accounts
  where total_connections=1;
--#
-- source: suite/perfschema/t/dml_accounts.test:29
delete from performance_schema.accounts;
--#
-- source: suite/perfschema/t/dml_cond_instances.test:4
select * from performance_schema.cond_instances limit 1;
--#
-- source: suite/perfschema/t/dml_cond_instances.test:6
select * from performance_schema.cond_instances
  where name='FOO';
--#
-- source: suite/perfschema/t/dml_cond_instances.test:11
insert into performance_schema.cond_instances
  set name='FOO', object_instance_begin=12;
--#
-- source: suite/perfschema/t/dml_cond_instances.test:15
update performance_schema.cond_instances
  set name='FOO';
--#
-- source: suite/perfschema/t/dml_cond_instances.test:19
delete from performance_schema.cond_instances
  where name like "wait/%";
--#
-- source: suite/perfschema/t/dml_cond_instances.test:23
delete from performance_schema.cond_instances;
--#
-- source: suite/perfschema/t/dml_data_lock_waits.test:4
select * from performance_schema.data_lock_waits;
--#
-- source: suite/perfschema/t/dml_data_lock_waits.test:7
select * from performance_schema.data_lock_waits
  where blocking_thread_id='foo';
--#
-- source: suite/perfschema/t/dml_data_lock_waits.test:11
insert into performance_schema.data_lock_waits
  set blocking_engine='FOO', blocking_thread_id=1;
--#
-- source: suite/perfschema/t/dml_data_lock_waits.test:15
update performance_schema.data_lock_waits
  set blocking_thread_id=12 where blocking_engine='foo';
--#
-- source: suite/perfschema/t/dml_data_lock_waits.test:19
delete from performance_schema.data_lock_waits;
--#
-- source: suite/perfschema/t/dml_data_lock_waits.test:22
delete from performance_schema.data_lock_waits
  where blocking_engine='CYCLE';
--#
-- source: suite/perfschema/t/dml_data_locks.test:4
select * from performance_schema.data_locks;
--#
-- source: suite/perfschema/t/dml_data_locks.test:7
select * from performance_schema.data_locks
  where object_name='foo';
--#
-- source: suite/perfschema/t/dml_data_locks.test:11
insert into performance_schema.data_locks
  set object_name='FOO', thread_id=1;
--#
-- source: suite/perfschema/t/dml_data_locks.test:15
update performance_schema.data_locks
  set thread_id=12 where object_name='foo';
--#
-- source: suite/perfschema/t/dml_data_locks.test:19
delete from performance_schema.data_locks;
--#
-- source: suite/perfschema/t/dml_data_locks.test:22
delete from performance_schema.data_locks
  where lock_mode='CYCLE';
--#
-- source: suite/perfschema/t/dml_ees_by_account_by_error.test:4
select * from performance_schema.events_errors_summary_by_account_by_error limit 1;
--#
-- source: suite/perfschema/t/dml_ees_by_account_by_error.test:6
select * from performance_schema.events_errors_summary_by_account_by_error;
--#
-- source: suite/perfschema/t/dml_ees_by_account_by_error.test:10
insert into performance_schema.events_errors_summary_by_account_by_error
  set error_name='FOO', user='BAR', host='BAZ',
  sum_error_raised=1;
--#
-- source: suite/perfschema/t/dml_ees_by_account_by_error.test:15
update performance_schema.events_errors_summary_by_account_by_error
  set sum_error_raised=12;
--#
-- source: suite/perfschema/t/dml_ees_by_account_by_error.test:19
update performance_schema.events_errors_summary_by_account_by_error
  set sum_error_raised=12 where error_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ees_by_account_by_error.test:23
delete from performance_schema.events_errors_summary_by_account_by_error
  where sum_error_raised=1;
--#
-- source: suite/perfschema/t/dml_ees_by_account_by_error.test:27
delete from performance_schema.events_errors_summary_by_account_by_error;
--#
-- source: suite/perfschema/t/dml_ees_by_host_by_error.test:4
select * from performance_schema.events_errors_summary_by_host_by_error limit 1;
--#
-- source: suite/perfschema/t/dml_ees_by_host_by_error.test:6
select * from performance_schema.events_errors_summary_by_host_by_error;
--#
-- source: suite/perfschema/t/dml_ees_by_host_by_error.test:10
insert into performance_schema.events_errors_summary_by_host_by_error
  set error_name='FOO', sum_error_raised=1;
--#
-- source: suite/perfschema/t/dml_ees_by_host_by_error.test:14
update performance_schema.events_errors_summary_by_host_by_error
  set sum_error_raised=12;
--#
-- source: suite/perfschema/t/dml_ees_by_host_by_error.test:18
update performance_schema.events_errors_summary_by_host_by_error
  set sum_error_raised=12 where error_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ees_by_host_by_error.test:22
delete from performance_schema.events_errors_summary_by_host_by_error
  where sum_error_raised=1;
--#
-- source: suite/perfschema/t/dml_ees_by_host_by_error.test:26
delete from performance_schema.events_errors_summary_by_host_by_error;
--#
-- source: suite/perfschema/t/dml_ees_by_thread_by_error.test:4
select * from performance_schema.events_errors_summary_by_thread_by_error limit 1;
--#
-- source: suite/perfschema/t/dml_ees_by_thread_by_error.test:6
select * from performance_schema.events_errors_summary_by_thread_by_error;
--#
-- source: suite/perfschema/t/dml_ees_by_thread_by_error.test:10
insert into performance_schema.events_errors_summary_by_thread_by_error
  set error_name='FOO', thread_id=1,
  sum_error_raised=1;
--#
-- source: suite/perfschema/t/dml_ees_by_thread_by_error.test:15
update performance_schema.events_errors_summary_by_thread_by_error
  set sum_error_raised=12;
--#
-- source: suite/perfschema/t/dml_ees_by_thread_by_error.test:19
update performance_schema.events_errors_summary_by_thread_by_error
  set sum_error_raised=12 where error_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ees_by_thread_by_error.test:23
delete from performance_schema.events_errors_summary_by_thread_by_error
  where sum_error_raised=1;
--#
-- source: suite/perfschema/t/dml_ees_by_thread_by_error.test:27
delete from performance_schema.events_errors_summary_by_thread_by_error;
--#
-- source: suite/perfschema/t/dml_ees_by_user_by_error.test:4
select * from performance_schema.events_errors_summary_by_user_by_error limit 1;
--#
-- source: suite/perfschema/t/dml_ees_by_user_by_error.test:6
select * from performance_schema.events_errors_summary_by_user_by_error;
--#
-- source: suite/perfschema/t/dml_ees_by_user_by_error.test:10
insert into performance_schema.events_errors_summary_by_user_by_error
  set user='BAR', sum_error_raised=1;
--#
-- source: suite/perfschema/t/dml_ees_by_user_by_error.test:14
update performance_schema.events_errors_summary_by_user_by_error
  set sum_error_raised=12;
--#
-- source: suite/perfschema/t/dml_ees_by_user_by_error.test:18
update performance_schema.events_errors_summary_by_user_by_error
  set sum_error_raised=12 where error_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ees_by_user_by_error.test:22
delete from performance_schema.events_errors_summary_by_user_by_error
  where sum_error_raised=1;
--#
-- source: suite/perfschema/t/dml_ees_by_user_by_error.test:26
delete from performance_schema.events_errors_summary_by_user_by_error;
--#
-- source: suite/perfschema/t/dml_ees_global_by_error.test:4
select * from performance_schema.events_errors_summary_global_by_error limit 1;
--#
-- source: suite/perfschema/t/dml_ees_global_by_error.test:6
select * from performance_schema.events_errors_summary_global_by_error;
--#
-- source: suite/perfschema/t/dml_ees_global_by_error.test:10
insert into performance_schema.events_errors_summary_global_by_error
  set error_name='FOO', sum_error_raised=1;
--#
-- source: suite/perfschema/t/dml_ees_global_by_error.test:14
update performance_schema.events_errors_summary_global_by_error
  set sum_error_raised=12;
--#
-- source: suite/perfschema/t/dml_ees_global_by_error.test:18
update performance_schema.events_errors_summary_global_by_error
  set sum_error_raised=12 where error_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ees_global_by_error.test:22
delete from performance_schema.events_errors_summary_global_by_error
  where sum_error_raised=1;
--#
-- source: suite/perfschema/t/dml_ees_global_by_error.test:26
delete from performance_schema.events_errors_summary_global_by_error;
--#
-- source: suite/perfschema/t/dml_error_log.test:3
SELECT * FROM performance_schema.error_log
  LIMIT 1;
--#
-- source: suite/perfschema/t/dml_error_log.test:6
SELECT * FROM performance_schema.error_log
 WHERE error_code="MY-014069"
    OR data LIKE "% MySQL Server - start. %"
 LIMIT 1;
--#
-- source: suite/perfschema/t/dml_error_log.test:14
INSERT INTO performance_schema.error_log
   SET logged=0,thread_id=0,prio="System",error_code="MY-123456",
       subsystem="Server",data="This is a test. One that should fail.";
--#
-- source: suite/perfschema/t/dml_error_log.test:23
UPDATE performance_schema.error_log
   SET subsystem='Server';
--#
-- source: suite/perfschema/t/dml_error_log.test:27
UPDATE performance_schema.error_log
   SET subsystem='Server' WHERE prio!='System';
--#
-- source: suite/perfschema/t/dml_error_log.test:32
DELETE FROM performance_schema.error_log
  WHERE subsystem='Server';
--#
-- source: suite/perfschema/t/dml_error_log.test:36
DELETE FROM performance_schema.error_log;
--#
-- source: suite/perfschema/t/dml_esgs_by_account_by_event_name.test:4
select * from performance_schema.events_stages_summary_by_account_by_event_name
  where event_name like 'stage/%' limit 1;
--#
-- source: suite/perfschema/t/dml_esgs_by_account_by_event_name.test:7
select * from performance_schema.events_stages_summary_by_account_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_esgs_by_account_by_event_name.test:12
insert into performance_schema.events_stages_summary_by_account_by_event_name
  set event_name='FOO', user='BAR', host='BAZ',
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_esgs_by_account_by_event_name.test:18
update performance_schema.events_stages_summary_by_account_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_esgs_by_account_by_event_name.test:22
update performance_schema.events_stages_summary_by_account_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_esgs_by_account_by_event_name.test:26
delete from performance_schema.events_stages_summary_by_account_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_esgs_by_account_by_event_name.test:30
delete from performance_schema.events_stages_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/dml_esgs_by_host_by_event_name.test:4
select * from performance_schema.events_stages_summary_by_host_by_event_name
  where event_name like 'stage/%' limit 1;
--#
-- source: suite/perfschema/t/dml_esgs_by_host_by_event_name.test:7
select * from performance_schema.events_stages_summary_by_host_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_esgs_by_host_by_event_name.test:12
insert into performance_schema.events_stages_summary_by_host_by_event_name
  set event_name='FOO', thread_id=1,
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_esgs_by_host_by_event_name.test:18
update performance_schema.events_stages_summary_by_host_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_esgs_by_host_by_event_name.test:22
update performance_schema.events_stages_summary_by_host_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_esgs_by_host_by_event_name.test:26
delete from performance_schema.events_stages_summary_by_host_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_esgs_by_host_by_event_name.test:30
delete from performance_schema.events_stages_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/dml_esgs_by_thread_by_event_name.test:4
select * from performance_schema.events_stages_summary_by_thread_by_event_name
  where event_name like 'stage/%' limit 1;
--#
-- source: suite/perfschema/t/dml_esgs_by_thread_by_event_name.test:7
select * from performance_schema.events_stages_summary_by_thread_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_esgs_by_thread_by_event_name.test:12
insert into performance_schema.events_stages_summary_by_thread_by_event_name
  set event_name='FOO', thread_id=1,
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_esgs_by_thread_by_event_name.test:18
update performance_schema.events_stages_summary_by_thread_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_esgs_by_thread_by_event_name.test:22
update performance_schema.events_stages_summary_by_thread_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_esgs_by_thread_by_event_name.test:26
delete from performance_schema.events_stages_summary_by_thread_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_esgs_by_thread_by_event_name.test:30
delete from performance_schema.events_stages_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/dml_esgs_by_user_by_event_name.test:4
select * from performance_schema.events_stages_summary_by_user_by_event_name
  where event_name like 'stage/%' limit 1;
--#
-- source: suite/perfschema/t/dml_esgs_by_user_by_event_name.test:7
select * from performance_schema.events_stages_summary_by_user_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_esgs_by_user_by_event_name.test:12
insert into performance_schema.events_stages_summary_by_user_by_event_name
  set event_name='FOO', user='BAR',
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_esgs_by_user_by_event_name.test:18
update performance_schema.events_stages_summary_by_user_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_esgs_by_user_by_event_name.test:22
update performance_schema.events_stages_summary_by_user_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_esgs_by_user_by_event_name.test:26
delete from performance_schema.events_stages_summary_by_user_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_esgs_by_user_by_event_name.test:30
delete from performance_schema.events_stages_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/dml_esgs_global_by_event_name.test:4
select * from performance_schema.events_stages_summary_global_by_event_name
  where event_name like 'stage/%' limit 1;
--#
-- source: suite/perfschema/t/dml_esgs_global_by_event_name.test:7
select * from performance_schema.events_stages_summary_global_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_esgs_global_by_event_name.test:12
insert into performance_schema.events_stages_summary_global_by_event_name
  set event_name='FOO', count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_esgs_global_by_event_name.test:17
update performance_schema.events_stages_summary_global_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_esgs_global_by_event_name.test:21
update performance_schema.events_stages_summary_global_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_esgs_global_by_event_name.test:25
delete from performance_schema.events_stages_summary_global_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_esgs_global_by_event_name.test:29
delete from performance_schema.events_stages_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/dml_esmh_by_digest.test:4
select * from performance_schema.events_statements_histogram_by_digest
  where digest like 'XXYYZZ%' limit 1;
--#
-- source: suite/perfschema/t/dml_esmh_by_digest.test:7
select * from performance_schema.events_statements_histogram_by_digest
  where digest='XXYYZZ';
--#
-- source: suite/perfschema/t/dml_esmh_by_digest.test:12
insert into performance_schema.events_statements_histogram_by_digest
  set digest='XXYYZZ', count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_esmh_by_digest.test:17
update performance_schema.events_statements_histogram_by_digest
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_esmh_by_digest.test:21
update performance_schema.events_statements_histogram_by_digest
  set count_star=12 where digest like "XXYYZZ";
--#
-- source: suite/perfschema/t/dml_esmh_by_digest.test:25
delete from performance_schema.events_statements_histogram_by_digest
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_esmh_by_digest.test:29
delete from performance_schema.events_statements_histogram_by_digest;
--#
-- source: suite/perfschema/t/dml_esmh_global.test:4
select * from performance_schema.events_statements_histogram_global
  where bucket_number = 1000 limit 1;
--#
-- source: suite/perfschema/t/dml_esmh_global.test:7
select * from performance_schema.events_statements_histogram_global
  where count_bucket=0;
--#
-- source: suite/perfschema/t/dml_esmh_global.test:12
insert into performance_schema.events_statements_histogram_global
  set digest='XXYYZZ', count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_esmh_global.test:17
update performance_schema.events_statements_histogram_global
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_esmh_global.test:21
update performance_schema.events_statements_histogram_global
  set count_star=12 where digest like "XXYYZZ";
--#
-- source: suite/perfschema/t/dml_esmh_global.test:25
delete from performance_schema.events_statements_histogram_global
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_esmh_global.test:29
delete from performance_schema.events_statements_histogram_global;
--#
-- source: suite/perfschema/t/dml_esms_by_account_by_event_name.test:4
select * from performance_schema.events_statements_summary_by_account_by_event_name
  where event_name like 'statement/%' limit 1;
--#
-- source: suite/perfschema/t/dml_esms_by_account_by_event_name.test:7
select * from performance_schema.events_statements_summary_by_account_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_esms_by_account_by_event_name.test:12
insert into performance_schema.events_statements_summary_by_account_by_event_name
  set event_name='FOO', user='BAR', host='BAZ',
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_esms_by_account_by_event_name.test:18
update performance_schema.events_statements_summary_by_account_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_esms_by_account_by_event_name.test:22
update performance_schema.events_statements_summary_by_account_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_esms_by_account_by_event_name.test:26
delete from performance_schema.events_statements_summary_by_account_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_esms_by_account_by_event_name.test:30
delete from performance_schema.events_statements_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/dml_esms_by_digest.test:4
select * from performance_schema.events_statements_summary_by_digest
  where digest like 'XXYYZZ%' limit 1;
--#
-- source: suite/perfschema/t/dml_esms_by_digest.test:7
select * from performance_schema.events_statements_summary_by_digest
  where digest='XXYYZZ';
--#
-- source: suite/perfschema/t/dml_esms_by_digest.test:12
insert into performance_schema.events_statements_summary_by_digest
  set digest='XXYYZZ', count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_esms_by_digest.test:17
update performance_schema.events_statements_summary_by_digest
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_esms_by_digest.test:21
update performance_schema.events_statements_summary_by_digest
  set count_star=12 where digest like "XXYYZZ";
--#
-- source: suite/perfschema/t/dml_esms_by_digest.test:25
delete from performance_schema.events_statements_summary_by_digest
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_esms_by_digest.test:29
delete from performance_schema.events_statements_summary_by_digest;
--#
-- source: suite/perfschema/t/dml_esms_by_host_by_event_name.test:4
select * from performance_schema.events_statements_summary_by_host_by_event_name
  where event_name like 'statement/%' limit 1;
--#
-- source: suite/perfschema/t/dml_esms_by_host_by_event_name.test:7
select * from performance_schema.events_statements_summary_by_host_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_esms_by_host_by_event_name.test:12
insert into performance_schema.events_statements_summary_by_host_by_event_name
  set event_name='FOO', thread_id=1,
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_esms_by_host_by_event_name.test:18
update performance_schema.events_statements_summary_by_host_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_esms_by_host_by_event_name.test:22
update performance_schema.events_statements_summary_by_host_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_esms_by_host_by_event_name.test:26
delete from performance_schema.events_statements_summary_by_host_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_esms_by_host_by_event_name.test:30
delete from performance_schema.events_statements_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/dml_esms_by_program.test:7
select * from performance_schema.events_statements_summary_by_program
  where object_name like 'XXYYZZ%' limit 1;
--#
-- source: suite/perfschema/t/dml_esms_by_program.test:10
select * from performance_schema.events_statements_summary_by_program
  where object_name='XXYYZZ';
--#
-- source: suite/perfschema/t/dml_esms_by_program.test:15
insert into performance_schema.events_statements_summary_by_program
  set object_name='XXYYZZ', count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_esms_by_program.test:20
update performance_schema.events_statements_summary_by_program
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_esms_by_program.test:24
update performance_schema.events_statements_summary_by_program
  set count_star=12 where object_name like "XXYYZZ";
--#
-- source: suite/perfschema/t/dml_esms_by_program.test:28
delete from performance_schema.events_statements_summary_by_program
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_esms_by_program.test:32
delete from performance_schema.events_statements_summary_by_program;
--#
-- source: suite/perfschema/t/dml_esms_by_thread_by_event_name.test:4
select * from performance_schema.events_statements_summary_by_thread_by_event_name
  where event_name like 'statement/%' limit 1;
--#
-- source: suite/perfschema/t/dml_esms_by_thread_by_event_name.test:7
select * from performance_schema.events_statements_summary_by_thread_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_esms_by_thread_by_event_name.test:12
insert into performance_schema.events_statements_summary_by_thread_by_event_name
  set event_name='FOO', thread_id=1,
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_esms_by_thread_by_event_name.test:18
update performance_schema.events_statements_summary_by_thread_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_esms_by_thread_by_event_name.test:22
update performance_schema.events_statements_summary_by_thread_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_esms_by_thread_by_event_name.test:26
delete from performance_schema.events_statements_summary_by_thread_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_esms_by_thread_by_event_name.test:30
delete from performance_schema.events_statements_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/dml_esms_by_user_by_event_name.test:4
select * from performance_schema.events_statements_summary_by_user_by_event_name
  where event_name like 'statement/%' limit 1;
--#
-- source: suite/perfschema/t/dml_esms_by_user_by_event_name.test:7
select * from performance_schema.events_statements_summary_by_user_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_esms_by_user_by_event_name.test:12
insert into performance_schema.events_statements_summary_by_user_by_event_name
  set event_name='FOO', user='BAR',
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_esms_by_user_by_event_name.test:18
update performance_schema.events_statements_summary_by_user_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_esms_by_user_by_event_name.test:22
update performance_schema.events_statements_summary_by_user_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_esms_by_user_by_event_name.test:26
delete from performance_schema.events_statements_summary_by_user_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_esms_by_user_by_event_name.test:30
delete from performance_schema.events_statements_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/dml_esms_global_by_event_name.test:4
select * from performance_schema.events_statements_summary_global_by_event_name
  where event_name like 'statement/%' limit 1;
--#
-- source: suite/perfschema/t/dml_esms_global_by_event_name.test:7
select * from performance_schema.events_statements_summary_global_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_esms_global_by_event_name.test:12
insert into performance_schema.events_statements_summary_global_by_event_name
  set event_name='FOO', count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_esms_global_by_event_name.test:17
update performance_schema.events_statements_summary_global_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_esms_global_by_event_name.test:21
update performance_schema.events_statements_summary_global_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_esms_global_by_event_name.test:25
delete from performance_schema.events_statements_summary_global_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_esms_global_by_event_name.test:29
delete from performance_schema.events_statements_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/dml_ets_by_account_by_event_name.test:4
select * from performance_schema.events_transactions_summary_by_account_by_event_name
  where event_name in ('transaction') limit 1;
--#
-- source: suite/perfschema/t/dml_ets_by_account_by_event_name.test:7
select * from performance_schema.events_transactions_summary_by_account_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_ets_by_account_by_event_name.test:12
insert into performance_schema.events_transactions_summary_by_account_by_event_name
  set event_name='FOO', user='BAR', host='BAZ',
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_ets_by_account_by_event_name.test:18
update performance_schema.events_transactions_summary_by_account_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_ets_by_account_by_event_name.test:22
update performance_schema.events_transactions_summary_by_account_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ets_by_account_by_event_name.test:26
delete from performance_schema.events_transactions_summary_by_account_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_ets_by_account_by_event_name.test:30
delete from performance_schema.events_transactions_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/dml_ets_by_host_by_event_name.test:4
select * from performance_schema.events_transactions_summary_by_host_by_event_name
  where event_name in ('transaction') limit 1;
--#
-- source: suite/perfschema/t/dml_ets_by_host_by_event_name.test:7
select * from performance_schema.events_transactions_summary_by_host_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_ets_by_host_by_event_name.test:12
insert into performance_schema.events_transactions_summary_by_host_by_event_name
  set event_name='FOO', thread_id=1,
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_ets_by_host_by_event_name.test:18
update performance_schema.events_transactions_summary_by_host_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_ets_by_host_by_event_name.test:22
update performance_schema.events_transactions_summary_by_host_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ets_by_host_by_event_name.test:26
delete from performance_schema.events_transactions_summary_by_host_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_ets_by_host_by_event_name.test:30
delete from performance_schema.events_transactions_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/dml_ets_by_thread_by_event_name.test:4
select * from performance_schema.events_transactions_summary_by_thread_by_event_name
  where event_name in ('transaction') limit 1;
--#
-- source: suite/perfschema/t/dml_ets_by_thread_by_event_name.test:7
select * from performance_schema.events_transactions_summary_by_thread_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_ets_by_thread_by_event_name.test:12
insert into performance_schema.events_transactions_summary_by_thread_by_event_name
  set event_name='FOO', thread_id=1,
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_ets_by_thread_by_event_name.test:18
update performance_schema.events_transactions_summary_by_thread_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_ets_by_thread_by_event_name.test:22
update performance_schema.events_transactions_summary_by_thread_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ets_by_thread_by_event_name.test:26
delete from performance_schema.events_transactions_summary_by_thread_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_ets_by_thread_by_event_name.test:30
delete from performance_schema.events_transactions_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/dml_ets_by_user_by_event_name.test:4
select * from performance_schema.events_transactions_summary_by_user_by_event_name
  where event_name in ('transaction') limit 1;
--#
-- source: suite/perfschema/t/dml_ets_by_user_by_event_name.test:7
select * from performance_schema.events_transactions_summary_by_user_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_ets_by_user_by_event_name.test:12
insert into performance_schema.events_transactions_summary_by_user_by_event_name
  set event_name='FOO', user='BAR',
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_ets_by_user_by_event_name.test:18
update performance_schema.events_transactions_summary_by_user_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_ets_by_user_by_event_name.test:22
update performance_schema.events_transactions_summary_by_user_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ets_by_user_by_event_name.test:26
delete from performance_schema.events_transactions_summary_by_user_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_ets_by_user_by_event_name.test:30
delete from performance_schema.events_transactions_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/dml_ets_global_by_event_name.test:4
select * from performance_schema.events_transactions_summary_global_by_event_name
  where event_name in ('transaction') limit 1;
--#
-- source: suite/perfschema/t/dml_ets_global_by_event_name.test:7
select * from performance_schema.events_transactions_summary_global_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_ets_global_by_event_name.test:12
insert into performance_schema.events_transactions_summary_global_by_event_name
  set event_name='FOO', count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_ets_global_by_event_name.test:17
update performance_schema.events_transactions_summary_global_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_ets_global_by_event_name.test:21
update performance_schema.events_transactions_summary_global_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ets_global_by_event_name.test:25
delete from performance_schema.events_transactions_summary_global_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_ets_global_by_event_name.test:29
delete from performance_schema.events_transactions_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/dml_events_stages_current.test:4
select * from performance_schema.events_stages_current
  where event_name like 'stage/%' limit 1;
--#
-- source: suite/perfschema/t/dml_events_stages_current.test:7
select * from performance_schema.events_stages_current
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_events_stages_current.test:12
insert into performance_schema.events_stages_current
  set thread_id='1', event_id=1,
  event_name='FOO', timer_start=1, timer_end=2, timer_wait=3;
--#
-- source: suite/perfschema/t/dml_events_stages_current.test:17
update performance_schema.events_stages_current
  set timer_start=12;
--#
-- source: suite/perfschema/t/dml_events_stages_current.test:21
update performance_schema.events_stages_current
  set timer_start=12 where thread_id=0;
--#
-- source: suite/perfschema/t/dml_events_stages_current.test:25
delete from performance_schema.events_stages_current
  where thread_id=1;
--#
-- source: suite/perfschema/t/dml_events_stages_current.test:29
delete from performance_schema.events_stages_current;
--#
-- source: suite/perfschema/t/dml_events_stages_history.test:4
select * from performance_schema.events_stages_history
  where event_name like 'stage/%' limit 1;
--#
-- source: suite/perfschema/t/dml_events_stages_history.test:7
select * from performance_schema.events_stages_history
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_events_stages_history.test:10
select * from performance_schema.events_stages_history
  where event_name like 'stage/%' order by timer_wait limit 1;
--#
-- source: suite/perfschema/t/dml_events_stages_history.test:13
select * from performance_schema.events_stages_history
  where event_name like 'stage/%' order by timer_wait desc limit 1;
--#
-- source: suite/perfschema/t/dml_events_stages_history.test:18
insert into performance_schema.events_stages_history
  set thread_id='1', event_id=1,
  event_name='FOO', timer_start=1, timer_end=2, timer_wait=3;
--#
-- source: suite/perfschema/t/dml_events_stages_history.test:23
update performance_schema.events_stages_history
  set timer_start=12;
--#
-- source: suite/perfschema/t/dml_events_stages_history.test:27
update performance_schema.events_stages_history
  set timer_start=12 where thread_id=0;
--#
-- source: suite/perfschema/t/dml_events_stages_history.test:31
delete from performance_schema.events_stages_history
  where thread_id=1;
--#
-- source: suite/perfschema/t/dml_events_stages_history.test:35
delete from performance_schema.events_stages_history;
--#
-- source: suite/perfschema/t/dml_events_stages_history_long.test:4
select * from performance_schema.events_stages_history_long
  where event_name like 'stage/%' limit 1;
--#
-- source: suite/perfschema/t/dml_events_stages_history_long.test:7
select * from performance_schema.events_stages_history_long
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_events_stages_history_long.test:10
select * from performance_schema.events_stages_history_long
  where event_name like 'stage/%' order by timer_wait limit 1;
--#
-- source: suite/perfschema/t/dml_events_stages_history_long.test:13
select * from performance_schema.events_stages_history_long
  where event_name like 'stage/%' order by timer_wait desc limit 1;
--#
-- source: suite/perfschema/t/dml_events_stages_history_long.test:18
insert into performance_schema.events_stages_history_long
  set thread_id='1', event_id=1,
  event_name='FOO', timer_start=1, timer_end=2, timer_wait=3;
--#
-- source: suite/perfschema/t/dml_events_stages_history_long.test:23
update performance_schema.events_stages_history_long
  set timer_start=12;
--#
-- source: suite/perfschema/t/dml_events_stages_history_long.test:27
update performance_schema.events_stages_history_long
  set timer_start=12 where thread_id=0;
--#
-- source: suite/perfschema/t/dml_events_stages_history_long.test:31
delete from performance_schema.events_stages_history_long
  where thread_id=1;
--#
-- source: suite/perfschema/t/dml_events_stages_history_long.test:35
delete from performance_schema.events_stages_history_long;
--#
-- source: suite/perfschema/t/dml_events_statements_current.test:4
select * from performance_schema.events_statements_current
  where event_name like 'statement/%' limit 1;
--#
-- source: suite/perfschema/t/dml_events_statements_current.test:7
select * from performance_schema.events_statements_current
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_events_statements_current.test:12
insert into performance_schema.events_statements_current
  set thread_id='1', event_id=1,
  event_name='FOO', timer_start=1, timer_end=2, timer_wait=3;
--#
-- source: suite/perfschema/t/dml_events_statements_current.test:17
update performance_schema.events_statements_current
  set timer_start=12;
--#
-- source: suite/perfschema/t/dml_events_statements_current.test:21
update performance_schema.events_statements_current
  set timer_start=12 where thread_id=0;
--#
-- source: suite/perfschema/t/dml_events_statements_current.test:25
delete from performance_schema.events_statements_current
  where thread_id=1;
--#
-- source: suite/perfschema/t/dml_events_statements_current.test:29
delete from performance_schema.events_statements_current;
--#
-- source: suite/perfschema/t/dml_events_statements_history.test:4
select * from performance_schema.events_statements_history
  where event_name like 'statement/%' limit 1;
--#
-- source: suite/perfschema/t/dml_events_statements_history.test:7
select * from performance_schema.events_statements_history
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_events_statements_history.test:10
select * from performance_schema.events_statements_history
  where event_name like 'statement/%' order by timer_wait limit 1;
--#
-- source: suite/perfschema/t/dml_events_statements_history.test:13
select * from performance_schema.events_statements_history
  where event_name like 'statement/%' order by timer_wait desc limit 1;
--#
-- source: suite/perfschema/t/dml_events_statements_history.test:18
insert into performance_schema.events_statements_history
  set thread_id='1', event_id=1,
  event_name='FOO', timer_start=1, timer_end=2, timer_wait=3;
--#
-- source: suite/perfschema/t/dml_events_statements_history.test:23
update performance_schema.events_statements_history
  set timer_start=12;
--#
-- source: suite/perfschema/t/dml_events_statements_history.test:27
update performance_schema.events_statements_history
  set timer_start=12 where thread_id=0;
--#
-- source: suite/perfschema/t/dml_events_statements_history.test:31
delete from performance_schema.events_statements_history
  where thread_id=1;
--#
-- source: suite/perfschema/t/dml_events_statements_history.test:35
delete from performance_schema.events_statements_history;
--#
-- source: suite/perfschema/t/dml_events_statements_history_long.test:4
select * from performance_schema.events_statements_history_long
  where event_name like 'statement/%' limit 1;
--#
-- source: suite/perfschema/t/dml_events_statements_history_long.test:7
select * from performance_schema.events_statements_history_long
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_events_statements_history_long.test:10
select * from performance_schema.events_statements_history_long
  where event_name like 'statement/%' order by timer_wait limit 1;
--#
-- source: suite/perfschema/t/dml_events_statements_history_long.test:13
select * from performance_schema.events_statements_history_long
  where event_name like 'statement/%' order by timer_wait desc limit 1;
--#
-- source: suite/perfschema/t/dml_events_statements_history_long.test:18
insert into performance_schema.events_statements_history_long
  set thread_id='1', event_id=1,
  event_name='FOO', timer_start=1, timer_end=2, timer_wait=3;
--#
-- source: suite/perfschema/t/dml_events_statements_history_long.test:23
update performance_schema.events_statements_history_long
  set timer_start=12;
--#
-- source: suite/perfschema/t/dml_events_statements_history_long.test:27
update performance_schema.events_statements_history_long
  set timer_start=12 where thread_id=0;
--#
-- source: suite/perfschema/t/dml_events_statements_history_long.test:31
delete from performance_schema.events_statements_history_long
  where thread_id=1;
--#
-- source: suite/perfschema/t/dml_events_statements_history_long.test:35
delete from performance_schema.events_statements_history_long;
--#
-- source: suite/perfschema/t/dml_events_transactions_current.test:4
select * from performance_schema.events_transactions_current
  where event_name in ('transaction') limit 1;
--#
-- source: suite/perfschema/t/dml_events_transactions_current.test:7
select * from performance_schema.events_transactions_current
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_events_transactions_current.test:12
insert into performance_schema.events_transactions_current
  set thread_id='1', event_id=1,
  event_name='FOO', timer_start=1, timer_end=2, timer_wait=3;
--#
-- source: suite/perfschema/t/dml_events_transactions_current.test:17
update performance_schema.events_transactions_current
  set timer_start=12;
--#
-- source: suite/perfschema/t/dml_events_transactions_current.test:21
update performance_schema.events_transactions_current
  set timer_start=12 where thread_id=0;
--#
-- source: suite/perfschema/t/dml_events_transactions_current.test:25
delete from performance_schema.events_transactions_current
  where thread_id=1;
--#
-- source: suite/perfschema/t/dml_events_transactions_current.test:29
delete from performance_schema.events_transactions_current;
--#
-- source: suite/perfschema/t/dml_events_transactions_history.test:4
select * from performance_schema.events_transactions_history
  where event_name in ('transaction') limit 1;
--#
-- source: suite/perfschema/t/dml_events_transactions_history.test:7
select * from performance_schema.events_transactions_history
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_events_transactions_history.test:10
select * from performance_schema.events_transactions_history
  where event_name in ('transaction') order by timer_wait limit 1;
--#
-- source: suite/perfschema/t/dml_events_transactions_history.test:13
select * from performance_schema.events_transactions_history
  where event_name in ('transaction') order by timer_wait desc limit 1;
--#
-- source: suite/perfschema/t/dml_events_transactions_history.test:18
insert into performance_schema.events_transactions_history
  set thread_id='1', event_id=1,
  event_name='FOO', timer_start=1, timer_end=2, timer_wait=3;
--#
-- source: suite/perfschema/t/dml_events_transactions_history.test:23
update performance_schema.events_transactions_history
  set timer_start=12;
--#
-- source: suite/perfschema/t/dml_events_transactions_history.test:27
update performance_schema.events_transactions_history
  set timer_start=12 where thread_id=0;
--#
-- source: suite/perfschema/t/dml_events_transactions_history.test:31
delete from performance_schema.events_transactions_history
  where thread_id=1;
--#
-- source: suite/perfschema/t/dml_events_transactions_history.test:35
delete from performance_schema.events_transactions_history;
--#
-- source: suite/perfschema/t/dml_events_transactions_history_long.test:4
select * from performance_schema.events_transactions_history_long
  where event_name in ('transaction') limit 1;
--#
-- source: suite/perfschema/t/dml_events_transactions_history_long.test:7
select * from performance_schema.events_transactions_history_long
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_events_transactions_history_long.test:10
select * from performance_schema.events_transactions_history_long
  where event_name in ('transaction') order by timer_wait limit 1;
--#
-- source: suite/perfschema/t/dml_events_transactions_history_long.test:13
select * from performance_schema.events_transactions_history_long
  where event_name in ('transaction') order by timer_wait desc limit 1;
--#
-- source: suite/perfschema/t/dml_events_transactions_history_long.test:18
insert into performance_schema.events_transactions_history_long
  set thread_id='1', event_id=1,
  event_name='FOO', timer_start=1, timer_end=2, timer_wait=3;
--#
-- source: suite/perfschema/t/dml_events_transactions_history_long.test:23
update performance_schema.events_transactions_history_long
  set timer_start=12;
--#
-- source: suite/perfschema/t/dml_events_transactions_history_long.test:27
update performance_schema.events_transactions_history_long
  set timer_start=12 where thread_id=0;
--#
-- source: suite/perfschema/t/dml_events_transactions_history_long.test:31
delete from performance_schema.events_transactions_history_long
  where thread_id=1;
--#
-- source: suite/perfschema/t/dml_events_transactions_history_long.test:35
delete from performance_schema.events_transactions_history_long;
--#
-- source: suite/perfschema/t/dml_events_waits_current.test:4
select * from performance_schema.events_waits_current
  where event_name like 'Wait/Synch/%' limit 1;
--#
-- source: suite/perfschema/t/dml_events_waits_current.test:7
select * from performance_schema.events_waits_current
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_events_waits_current.test:12
insert into performance_schema.events_waits_current
  set thread_id='1', event_id=1,
  event_name='FOO', timer_start=1, timer_end=2, timer_wait=3;
--#
-- source: suite/perfschema/t/dml_events_waits_current.test:17
update performance_schema.events_waits_current
  set timer_start=12;
--#
-- source: suite/perfschema/t/dml_events_waits_current.test:21
update performance_schema.events_waits_current
  set timer_start=12 where thread_id=0;
--#
-- source: suite/perfschema/t/dml_events_waits_current.test:25
delete from performance_schema.events_waits_current
  where thread_id=1;
--#
-- source: suite/perfschema/t/dml_events_waits_current.test:29
delete from performance_schema.events_waits_current;
--#
-- source: suite/perfschema/t/dml_events_waits_history.test:4
select * from performance_schema.events_waits_history
  where event_name like 'Wait/Synch/%' limit 1;
--#
-- source: suite/perfschema/t/dml_events_waits_history.test:7
select * from performance_schema.events_waits_history
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_events_waits_history.test:10
select * from performance_schema.events_waits_history
  where event_name like 'Wait/Synch/%' order by timer_wait limit 1;
--#
-- source: suite/perfschema/t/dml_events_waits_history.test:13
select * from performance_schema.events_waits_history
  where event_name like 'Wait/Synch/%' order by timer_wait desc limit 1;
--#
-- source: suite/perfschema/t/dml_events_waits_history.test:18
insert into performance_schema.events_waits_history
  set thread_id='1', event_id=1,
  event_name='FOO', timer_start=1, timer_end=2, timer_wait=3;
--#
-- source: suite/perfschema/t/dml_events_waits_history.test:23
update performance_schema.events_waits_history
  set timer_start=12;
--#
-- source: suite/perfschema/t/dml_events_waits_history.test:27
update performance_schema.events_waits_history
  set timer_start=12 where thread_id=0;
--#
-- source: suite/perfschema/t/dml_events_waits_history.test:31
delete from performance_schema.events_waits_history
  where thread_id=1;
--#
-- source: suite/perfschema/t/dml_events_waits_history.test:35
delete from performance_schema.events_waits_history;
--#
-- source: suite/perfschema/t/dml_events_waits_history_long.test:4
select * from performance_schema.events_waits_history_long
  where event_name like 'Wait/Synch/%' limit 1;
--#
-- source: suite/perfschema/t/dml_events_waits_history_long.test:7
select * from performance_schema.events_waits_history_long
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_events_waits_history_long.test:10
select * from performance_schema.events_waits_history_long
  where event_name like 'Wait/Synch/%' order by timer_wait limit 1;
--#
-- source: suite/perfschema/t/dml_events_waits_history_long.test:13
select * from performance_schema.events_waits_history_long
  where event_name like 'Wait/Synch/%' order by timer_wait desc limit 1;
--#
-- source: suite/perfschema/t/dml_events_waits_history_long.test:18
insert into performance_schema.events_waits_history_long
  set thread_id='1', event_id=1,
  event_name='FOO', timer_start=1, timer_end=2, timer_wait=3;
--#
-- source: suite/perfschema/t/dml_events_waits_history_long.test:23
update performance_schema.events_waits_history_long
  set timer_start=12;
--#
-- source: suite/perfschema/t/dml_events_waits_history_long.test:27
update performance_schema.events_waits_history_long
  set timer_start=12 where thread_id=0;
--#
-- source: suite/perfschema/t/dml_events_waits_history_long.test:31
delete from performance_schema.events_waits_history_long
  where thread_id=1;
--#
-- source: suite/perfschema/t/dml_events_waits_history_long.test:35
delete from performance_schema.events_waits_history_long;
--#
-- source: suite/perfschema/t/dml_ews_by_account_by_event_name.test:4
select * from performance_schema.events_waits_summary_by_account_by_event_name
  where event_name like 'Wait/Synch/%' limit 1;
--#
-- source: suite/perfschema/t/dml_ews_by_account_by_event_name.test:7
select * from performance_schema.events_waits_summary_by_account_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_ews_by_account_by_event_name.test:11
insert into performance_schema.events_waits_summary_by_account_by_event_name
  set event_name='FOO', user='BAR', host='BAZ',
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_ews_by_account_by_event_name.test:17
update performance_schema.events_waits_summary_by_account_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_ews_by_account_by_event_name.test:21
update performance_schema.events_waits_summary_by_account_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ews_by_account_by_event_name.test:25
delete from performance_schema.events_waits_summary_by_account_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_ews_by_account_by_event_name.test:29
delete from performance_schema.events_waits_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/dml_ews_by_host_by_event_name.test:4
select * from performance_schema.events_waits_summary_by_host_by_event_name
  where event_name like 'Wait/Synch/%' limit 1;
--#
-- source: suite/perfschema/t/dml_ews_by_host_by_event_name.test:7
select * from performance_schema.events_waits_summary_by_host_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_ews_by_host_by_event_name.test:11
insert into performance_schema.events_waits_summary_by_host_by_event_name
  set event_name='FOO', thread_id=1,
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_ews_by_host_by_event_name.test:17
update performance_schema.events_waits_summary_by_host_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_ews_by_host_by_event_name.test:21
update performance_schema.events_waits_summary_by_host_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ews_by_host_by_event_name.test:25
delete from performance_schema.events_waits_summary_by_host_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_ews_by_host_by_event_name.test:29
delete from performance_schema.events_waits_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/dml_ews_by_instance.test:4
select * from performance_schema.events_waits_summary_by_instance
  where event_name like 'Wait/Synch/%' limit 1;
--#
-- source: suite/perfschema/t/dml_ews_by_instance.test:7
select * from performance_schema.events_waits_summary_by_instance
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_ews_by_instance.test:10
select * from performance_schema.events_waits_summary_by_instance
  order by count_star limit 1;
--#
-- source: suite/perfschema/t/dml_ews_by_instance.test:13
select * from performance_schema.events_waits_summary_by_instance
  order by count_star desc limit 1;
--#
-- source: suite/perfschema/t/dml_ews_by_instance.test:16
select * from performance_schema.events_waits_summary_by_instance
  where min_timer_wait > 0 order by count_star limit 1;
--#
-- source: suite/perfschema/t/dml_ews_by_instance.test:19
select * from performance_schema.events_waits_summary_by_instance
  where min_timer_wait > 0 order by count_star desc limit 1;
--#
-- source: suite/perfschema/t/dml_ews_by_instance.test:24
insert into performance_schema.events_waits_summary_by_instance
  set event_name='FOO', object_instance_begin=0,
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_ews_by_instance.test:30
update performance_schema.events_waits_summary_by_instance
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_ews_by_instance.test:34
update performance_schema.events_waits_summary_by_instance
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ews_by_instance.test:38
delete from performance_schema.events_waits_summary_by_instance
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_ews_by_instance.test:42
delete from performance_schema.events_waits_summary_by_instance;
--#
-- source: suite/perfschema/t/dml_ews_by_thread_by_event_name.test:4
select * from performance_schema.events_waits_summary_by_thread_by_event_name
  where event_name like 'Wait/Synch/%' limit 1;
--#
-- source: suite/perfschema/t/dml_ews_by_thread_by_event_name.test:7
select * from performance_schema.events_waits_summary_by_thread_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_ews_by_thread_by_event_name.test:12
insert into performance_schema.events_waits_summary_by_thread_by_event_name
  set event_name='FOO', thread_id=1,
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_ews_by_thread_by_event_name.test:18
update performance_schema.events_waits_summary_by_thread_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_ews_by_thread_by_event_name.test:22
update performance_schema.events_waits_summary_by_thread_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ews_by_thread_by_event_name.test:26
delete from performance_schema.events_waits_summary_by_thread_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_ews_by_thread_by_event_name.test:30
delete from performance_schema.events_waits_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/dml_ews_by_user_by_event_name.test:4
select * from performance_schema.events_waits_summary_by_user_by_event_name
  where event_name like 'Wait/Synch/%' limit 1;
--#
-- source: suite/perfschema/t/dml_ews_by_user_by_event_name.test:7
select * from performance_schema.events_waits_summary_by_user_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_ews_by_user_by_event_name.test:11
insert into performance_schema.events_waits_summary_by_user_by_event_name
  set event_name='FOO', user='BAR',
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_ews_by_user_by_event_name.test:17
update performance_schema.events_waits_summary_by_user_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_ews_by_user_by_event_name.test:21
update performance_schema.events_waits_summary_by_user_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ews_by_user_by_event_name.test:25
delete from performance_schema.events_waits_summary_by_user_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_ews_by_user_by_event_name.test:29
delete from performance_schema.events_waits_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/dml_ews_global_by_event_name.test:4
select * from performance_schema.events_waits_summary_global_by_event_name
  where event_name like 'Wait/Synch/%' limit 1;
--#
-- source: suite/perfschema/t/dml_ews_global_by_event_name.test:7
select * from performance_schema.events_waits_summary_global_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_ews_global_by_event_name.test:12
insert into performance_schema.events_waits_summary_global_by_event_name
  set event_name='FOO', count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_ews_global_by_event_name.test:17
update performance_schema.events_waits_summary_global_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_ews_global_by_event_name.test:21
update performance_schema.events_waits_summary_global_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ews_global_by_event_name.test:25
delete from performance_schema.events_waits_summary_global_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_ews_global_by_event_name.test:29
delete from performance_schema.events_waits_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/dml_file_instances.test:4
select * from performance_schema.file_instances limit 1;
--#
-- source: suite/perfschema/t/dml_file_instances.test:6
select * from performance_schema.file_instances
  where file_name='FOO';
--#
-- source: suite/perfschema/t/dml_file_instances.test:11
insert into performance_schema.file_instances
  set file_name='FOO', event_name='BAR', open_count=12;
--#
-- source: suite/perfschema/t/dml_file_instances.test:15
update performance_schema.file_instances
  set file_name='FOO';
--#
-- source: suite/perfschema/t/dml_file_instances.test:19
delete from performance_schema.file_instances
  where event_name like "wait/%";
--#
-- source: suite/perfschema/t/dml_file_instances.test:23
delete from performance_schema.file_instances;
--#
-- source: suite/perfschema/t/dml_file_instances.test:41
SELECT FILE_NAME FROM performance_schema.file_instances WHERE FILE_NAME LIKE "%t_db_26152751%";
--#
-- source: suite/perfschema/t/dml_file_instances.test:43
CREATE TABLE t_db_26152751 (a INT) ENGINE=INNODB;
--#
-- source: suite/perfschema/t/dml_file_instances.test:58
ALTER TABLE t_db_26152751 ADD COLUMN b INT;
--#
-- source: suite/perfschema/t/dml_file_instances.test:63
DROP TABLE t_db_26152751;
--#
-- source: suite/perfschema/t/dml_file_instances_myisam.test:45
CREATE TABLE t_db_26152751 (a INT) ENGINE=MYISAM;
--#
-- source: suite/perfschema/t/dml_fs_by_event_name.test:4
select * from performance_schema.file_summary_by_event_name
  where event_name like 'Wait/io/%' limit 1;
--#
-- source: suite/perfschema/t/dml_fs_by_event_name.test:7
select * from performance_schema.file_summary_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_fs_by_event_name.test:12
insert into performance_schema.file_summary_by_event_name
  set event_name='FOO', count_read=1, count_write=2,
  sum_number_of_bytes_read=4, sum_number_of_bytes_write=5;
--#
-- source: suite/perfschema/t/dml_fs_by_event_name.test:17
update performance_schema.file_summary_by_event_name
  set count_read=12;
--#
-- source: suite/perfschema/t/dml_fs_by_event_name.test:21
update performance_schema.file_summary_by_event_name
  set count_write=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_fs_by_event_name.test:25
delete from performance_schema.file_summary_by_event_name
  where count_read=1;
--#
-- source: suite/perfschema/t/dml_fs_by_event_name.test:29
delete from performance_schema.file_summary_by_event_name;
--#
-- source: suite/perfschema/t/dml_fs_by_instance.test:4
select * from performance_schema.file_summary_by_instance
  where event_name like 'Wait/io/%' limit 1;
--#
-- source: suite/perfschema/t/dml_fs_by_instance.test:7
select * from performance_schema.file_summary_by_instance
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_fs_by_instance.test:12
insert into performance_schema.file_summary_by_instance
  set event_name='FOO', count_read=1, count_write=2,
  sum_number_of_bytes_read=4, sum_number_of_bytes_write=5;
--#
-- source: suite/perfschema/t/dml_fs_by_instance.test:17
update performance_schema.file_summary_by_instance
  set count_read=12;
--#
-- source: suite/perfschema/t/dml_fs_by_instance.test:21
update performance_schema.file_summary_by_instance
  set count_write=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_fs_by_instance.test:25
delete from performance_schema.file_summary_by_instance
  where count_read=1;
--#
-- source: suite/perfschema/t/dml_fs_by_instance.test:29
delete from performance_schema.file_summary_by_instance;
--#
-- source: suite/perfschema/t/dml_global_status.test:4
select * from performance_schema.global_status
  where variable_name like 'bytes_%' limit 1;
--#
-- source: suite/perfschema/t/dml_global_status.test:7
select * from performance_schema.global_status
  where variable_name='FOO';
--#
-- source: suite/perfschema/t/dml_global_status.test:12
insert into performance_schema.global_status
  set variable_name='FOO', variable_value='BAR';
--#
-- source: suite/perfschema/t/dml_global_status.test:16
update performance_schema.global_status
  set variable_name='FOO', variable_value='BAR';
--#
-- source: suite/perfschema/t/dml_global_status.test:20
delete from performance_schema.global_status
  where variable_name <> 'FOO';
--#
-- source: suite/perfschema/t/dml_global_status.test:24
delete from performance_schema.global_status;
--#
-- source: suite/perfschema/t/dml_global_variable_attributes.test:4
select * from performance_schema.global_variable_attributes
  where variable_name like 'autocommit%' limit 1;
--#
-- source: suite/perfschema/t/dml_global_variable_attributes.test:7
select * from performance_schema.global_variable_attributes
  where variable_name='FOO';
--#
-- source: suite/perfschema/t/dml_global_variable_attributes.test:12
insert into performance_schema.global_variable_attributes
  set variable_name='FOO', attr_name='BAR';
--#
-- source: suite/perfschema/t/dml_global_variable_attributes.test:16
insert into performance_schema.global_variable_attributes
  set variable_name='FOO', attr_name='BAR', attr_value='BAZ';
--#
-- source: suite/perfschema/t/dml_global_variable_attributes.test:20
update performance_schema.global_variable_attributes
  set variable_name='FOO', attr_value='BAZ';
--#
-- source: suite/perfschema/t/dml_global_variable_attributes.test:24
delete from performance_schema.global_variable_attributes
  where variable_name <> 'FOO';
--#
-- source: suite/perfschema/t/dml_global_variable_attributes.test:28
delete from performance_schema.global_variable_attributes;
--#
-- source: suite/perfschema/t/dml_global_variables.test:4
select * from performance_schema.global_variables
  where variable_name like 'autocommit%' limit 1;
--#
-- source: suite/perfschema/t/dml_global_variables.test:7
select * from performance_schema.global_variables
  where variable_name='FOO';
--#
-- source: suite/perfschema/t/dml_global_variables.test:12
insert into performance_schema.global_variables
  set variable_name='FOO', variable_value='BAR';
--#
-- source: suite/perfschema/t/dml_global_variables.test:16
update performance_schema.global_variables
  set variable_name='FOO', variable_value='BAR';
--#
-- source: suite/perfschema/t/dml_global_variables.test:20
delete from performance_schema.global_variables
  where variable_name <> 'FOO';
--#
-- source: suite/perfschema/t/dml_global_variables.test:24
delete from performance_schema.global_variables;
--#
-- source: suite/perfschema/t/dml_handler.test:20
SELECT COUNT(*) FROM table_list INTO @table_count;
--#
-- source: suite/perfschema/t/dml_host_cache.test:4
select * from performance_schema.host_cache
  where IP like '%' limit 1;
--#
-- source: suite/perfschema/t/dml_host_cache.test:7
select * from performance_schema.host_cache
  where IP='localhost';
--#
-- source: suite/perfschema/t/dml_host_cache.test:12
insert into performance_schema.host_cache
  set IP='FOO', SUM_BLOCKING_ERRORS=1, COUNT_FCRDNS_ERRORS=2;
--#
-- source: suite/perfschema/t/dml_host_cache.test:16
update performance_schema.host_cache
  set COUNT_UNKNOWN_ERRORS=12;
--#
-- source: suite/perfschema/t/dml_host_cache.test:20
update performance_schema.host_cache
  set SUM_BLOCKING_ERRORS=12 where IP='127.0.0.1';
--#
-- source: suite/perfschema/t/dml_host_cache.test:23
select HOST from performance_schema.host_cache
  where IP='::1';
--#
-- source: suite/perfschema/t/dml_host_cache.test:27
delete from performance_schema.host_cache
  where IP='::1';
--#
-- source: suite/perfschema/t/dml_host_cache.test:31
delete from performance_schema.host_cache;
--#
-- source: suite/perfschema/t/dml_hosts.test:4
select * from performance_schema.hosts
  limit 1;
--#
-- source: suite/perfschema/t/dml_hosts.test:7
select * from performance_schema.hosts
  where host='FOO';
--#
-- source: suite/perfschema/t/dml_hosts.test:12
insert into performance_schema.hosts
  set host='FOO',
  current_connections=1, total_connections=2;
--#
-- source: suite/perfschema/t/dml_hosts.test:17
update performance_schema.hosts
  set current_connections=12;
--#
-- source: suite/perfschema/t/dml_hosts.test:21
update performance_schema.hosts
  set current_connections=12 where host like "FOO";
--#
-- source: suite/perfschema/t/dml_hosts.test:25
delete from performance_schema.hosts
  where total_connections=1;
--#
-- source: suite/perfschema/t/dml_hosts.test:29
delete from performance_schema.hosts;
--#
-- source: suite/perfschema/t/dml_innodb_redo_log_files.test:4
select * from performance_schema.innodb_redo_log_files;
--#
-- source: suite/perfschema/t/dml_innodb_redo_log_files.test:7
select * from performance_schema.innodb_redo_log_files
  where file_name='foo';
--#
-- source: suite/perfschema/t/dml_innodb_redo_log_files.test:11
insert into performance_schema.innodb_redo_log_files
  set file_name='#ib_redo1', file_id=1, start_lsn=8192, end_lsn=10240, size_in_bytes=4096,
      is_full='YES', consumer_level=0;
--#
-- source: suite/perfschema/t/dml_innodb_redo_log_files.test:16
update performance_schema.innodb_redo_log_files
  set file_name='#ib_redo2' where file_id=1;
--#
-- source: suite/perfschema/t/dml_innodb_redo_log_files.test:20
delete from performance_schema.innodb_redo_log_files;
--#
-- source: suite/perfschema/t/dml_innodb_redo_log_files.test:23
delete from performance_schema.innodb_redo_log_files
  where file_name='#ib_redo1';
--#
-- source: suite/perfschema/t/dml_keyring_component_status.test:6
SELECT * FROM performance_schema.keyring_component_status
  LIMIT 1;
--#
-- source: suite/perfschema/t/dml_keyring_component_status.test:9
SELECT * FROM performance_schema.keyring_component_status
  where STATUS_KEY ='FOO' OR STATUS_VALUE ='BAR';
--#
-- source: suite/perfschema/t/dml_keyring_component_status.test:14
INSERT INTO performance_schema.keyring_component_status
  SET CHANNEL='FOO', PROPERTY='BAR', VALUE='BAZ';
--#
-- source: suite/perfschema/t/dml_keyring_component_status.test:18
UPDATE performance_schema.keyring_component_status
  SET STATUS_KEY='FOO';
--#
-- source: suite/perfschema/t/dml_keyring_component_status.test:22
UPDATE performance_schema.keyring_component_status
  SET STATUS_KEY ='FOO' OR STATUS_VALUE ='BAR';
--#
-- source: suite/perfschema/t/dml_keyring_component_status.test:26
DELETE FROM performance_schema.keyring_component_status
  WHERE STATUS_VALUE='BAR';
--#
-- source: suite/perfschema/t/dml_keyring_component_status.test:30
DELETE FROM performance_schema.keyring_component_status;
--#
-- source: suite/perfschema/t/dml_keyring_keys.test:2
SELECT * FROM performance_schema.keyring_keys
  LIMIT 1;
--#
-- source: suite/perfschema/t/dml_keyring_keys.test:5
SELECT * FROM performance_schema.keyring_keys
  where KEY_ID='FOO' OR KEY_OWNER='BAR';
--#
-- source: suite/perfschema/t/dml_keyring_keys.test:10
INSERT INTO performance_schema.keyring_keys
  SET KEY_ID='FOO', KEY_OWNER='BAR';
--#
-- source: suite/perfschema/t/dml_keyring_keys.test:14
UPDATE performance_schema.keyring_keys
  SET KEY_ID='FOO';
--#
-- source: suite/perfschema/t/dml_keyring_keys.test:18
UPDATE performance_schema.keyring_keys
  SET KEY_ID='FOO' WHERE KEY_OWNER='BAR';
--#
-- source: suite/perfschema/t/dml_keyring_keys.test:22
DELETE FROM performance_schema.keyring_keys
  WHERE KEY_OWNER='BAR';
--#
-- source: suite/perfschema/t/dml_keyring_keys.test:26
DELETE FROM performance_schema.keyring_keys;
--#
-- source: suite/perfschema/t/dml_log_status.test:14
SELECT * FROM performance_schema.log_status
  LIMIT 1;
--#
-- source: suite/perfschema/t/dml_log_status.test:19
INSERT INTO performance_schema.log_status
  SET server_uuid='ABC123';
--#
-- source: suite/perfschema/t/dml_log_status.test:23
UPDATE performance_schema.log_status
  SET server_uuid='ABC123' WHERE server_uuid=@@server_uuid;
--#
-- source: suite/perfschema/t/dml_log_status.test:27
DELETE FROM performance_schema.log_status
  WHERE server_uuid=@@server_uuid;
--#
-- source: suite/perfschema/t/dml_log_status.test:31
DELETE FROM performance_schema.log_status;
--#
-- source: suite/perfschema/t/dml_mems_by_account_by_event_name.test:4
select * from performance_schema.memory_summary_by_account_by_event_name
  where event_name like 'memory/%' limit 1;
--#
-- source: suite/perfschema/t/dml_mems_by_account_by_event_name.test:7
select * from performance_schema.memory_summary_by_account_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_mems_by_account_by_event_name.test:12
insert into performance_schema.memory_summary_by_account_by_event_name
  set event_name='FOO', user='BAR', host='BAZ',
  count_alloc=1, count_free=2, sum_number_of_bytes_alloc=3,
  sum_number_of_bytes_free=4, low_count_used=5;
--#
-- source: suite/perfschema/t/dml_mems_by_account_by_event_name.test:18
update performance_schema.memory_summary_by_account_by_event_name
  set count_alloc=12;
--#
-- source: suite/perfschema/t/dml_mems_by_account_by_event_name.test:22
update performance_schema.memory_summary_by_account_by_event_name
  set count_alloc=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_mems_by_account_by_event_name.test:26
delete from performance_schema.memory_summary_by_account_by_event_name
  where count_alloc=1;
--#
-- source: suite/perfschema/t/dml_mems_by_account_by_event_name.test:30
delete from performance_schema.memory_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/dml_mems_by_host_by_event_name.test:4
select * from performance_schema.memory_summary_by_host_by_event_name
  where event_name like 'memory/%' limit 1;
--#
-- source: suite/perfschema/t/dml_mems_by_host_by_event_name.test:7
select * from performance_schema.memory_summary_by_host_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_mems_by_host_by_event_name.test:12
insert into performance_schema.memory_summary_by_host_by_event_name
  set event_name='FOO', host='BAZ',
  count_alloc=1, count_free=2, sum_number_of_bytes_alloc=3,
  sum_number_of_bytes_free=4, low_count_used=5;
--#
-- source: suite/perfschema/t/dml_mems_by_host_by_event_name.test:18
update performance_schema.memory_summary_by_host_by_event_name
  set count_alloc=12;
--#
-- source: suite/perfschema/t/dml_mems_by_host_by_event_name.test:22
update performance_schema.memory_summary_by_host_by_event_name
  set count_alloc=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_mems_by_host_by_event_name.test:26
delete from performance_schema.memory_summary_by_host_by_event_name
  where count_alloc=1;
--#
-- source: suite/perfschema/t/dml_mems_by_host_by_event_name.test:30
delete from performance_schema.memory_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/dml_mems_by_thread_by_event_name.test:4
select * from performance_schema.memory_summary_by_thread_by_event_name
  where event_name like 'memory/%' limit 1;
--#
-- source: suite/perfschema/t/dml_mems_by_thread_by_event_name.test:7
select * from performance_schema.memory_summary_by_thread_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_mems_by_thread_by_event_name.test:12
insert into performance_schema.memory_summary_by_thread_by_event_name
  set event_name='FOO', thread_id=12,
  count_alloc=1, count_free=2, sum_number_of_bytes_alloc=3,
  sum_number_of_bytes_free=4, low_count_used=5;
--#
-- source: suite/perfschema/t/dml_mems_by_thread_by_event_name.test:18
update performance_schema.memory_summary_by_thread_by_event_name
  set count_alloc=12;
--#
-- source: suite/perfschema/t/dml_mems_by_thread_by_event_name.test:22
update performance_schema.memory_summary_by_thread_by_event_name
  set count_alloc=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_mems_by_thread_by_event_name.test:26
delete from performance_schema.memory_summary_by_thread_by_event_name
  where count_alloc=1;
--#
-- source: suite/perfschema/t/dml_mems_by_thread_by_event_name.test:30
delete from performance_schema.memory_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/dml_mems_by_user_by_event_name.test:4
select * from performance_schema.memory_summary_by_user_by_event_name
  where event_name like 'memory/%' limit 1;
--#
-- source: suite/perfschema/t/dml_mems_by_user_by_event_name.test:7
select * from performance_schema.memory_summary_by_user_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_mems_by_user_by_event_name.test:12
insert into performance_schema.memory_summary_by_user_by_event_name
  set event_name='FOO', user='BAR',
  count_alloc=1, count_free=2, sum_number_of_bytes_alloc=3,
  sum_number_of_bytes_free=4, low_count_used=5;
--#
-- source: suite/perfschema/t/dml_mems_by_user_by_event_name.test:18
update performance_schema.memory_summary_by_user_by_event_name
  set count_alloc=12;
--#
-- source: suite/perfschema/t/dml_mems_by_user_by_event_name.test:22
update performance_schema.memory_summary_by_user_by_event_name
  set count_alloc=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_mems_by_user_by_event_name.test:26
delete from performance_schema.memory_summary_by_user_by_event_name
  where count_alloc=1;
--#
-- source: suite/perfschema/t/dml_mems_by_user_by_event_name.test:30
delete from performance_schema.memory_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/dml_mems_global_by_event_name.test:4
select * from performance_schema.memory_summary_global_by_event_name
  where event_name like 'memory/%' limit 1;
--#
-- source: suite/perfschema/t/dml_mems_global_by_event_name.test:7
select * from performance_schema.memory_summary_global_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_mems_global_by_event_name.test:12
insert into performance_schema.memory_summary_global_by_event_name
  set event_name='FOO',
  count_alloc=1, count_free=2, sum_number_of_bytes_alloc=3,
  sum_number_of_bytes_free=4, low_count_used=5;
--#
-- source: suite/perfschema/t/dml_mems_global_by_event_name.test:18
update performance_schema.memory_summary_global_by_event_name
  set count_alloc=12;
--#
-- source: suite/perfschema/t/dml_mems_global_by_event_name.test:22
update performance_schema.memory_summary_global_by_event_name
  set count_alloc=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_mems_global_by_event_name.test:26
delete from performance_schema.memory_summary_global_by_event_name
  where count_alloc=1;
--#
-- source: suite/perfschema/t/dml_mems_global_by_event_name.test:30
delete from performance_schema.memory_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/dml_metadata_locks.test:4
select * from performance_schema.metadata_locks;
--#
-- source: suite/perfschema/t/dml_metadata_locks.test:7
select * from performance_schema.metadata_locks
  where object_name='foo';
--#
-- source: suite/perfschema/t/dml_metadata_locks.test:11
insert into performance_schema.metadata_locks
  set object_name='FOO', owner_thread_id=1;
--#
-- source: suite/perfschema/t/dml_metadata_locks.test:15
update performance_schema.metadata_locks
  set owner_thread_id=12 where object_name='foo';
--#
-- source: suite/perfschema/t/dml_metadata_locks.test:19
delete from performance_schema.metadata_locks;
--#
-- source: suite/perfschema/t/dml_metadata_locks.test:22
delete from performance_schema.metadata_locks
  where timer_name='CYCLE';
--#
-- source: suite/perfschema/t/dml_mutex_instances.test:4
select * from performance_schema.mutex_instances limit 1;
--#
-- source: suite/perfschema/t/dml_mutex_instances.test:6
select * from performance_schema.mutex_instances
  where name='FOO';
--#
-- source: suite/perfschema/t/dml_mutex_instances.test:11
insert into performance_schema.mutex_instances
  set name='FOO', object_instance_begin=12;
--#
-- source: suite/perfschema/t/dml_mutex_instances.test:15
update performance_schema.mutex_instances
  set name='FOO';
--#
-- source: suite/perfschema/t/dml_mutex_instances.test:19
delete from performance_schema.mutex_instances
  where name like "wait/%";
--#
-- source: suite/perfschema/t/dml_mutex_instances.test:23
delete from performance_schema.mutex_instances;
--#
-- source: suite/perfschema/t/dml_os_global_by_type.test:4
select * from performance_schema.objects_summary_global_by_type
  where object_schema = 'performance_schema' limit 1;
--#
-- source: suite/perfschema/t/dml_os_global_by_type.test:7
select * from performance_schema.objects_summary_global_by_type
  where object_schema='FOO';
--#
-- source: suite/perfschema/t/dml_os_global_by_type.test:11
select * from performance_schema.objects_summary_global_by_type
  order by count_star limit 1;
--#
-- source: suite/perfschema/t/dml_os_global_by_type.test:15
select * from performance_schema.objects_summary_global_by_type
  order by count_star desc limit 1;
--#
-- source: suite/perfschema/t/dml_os_global_by_type.test:19
select * from performance_schema.objects_summary_global_by_type
  where object_type = 'TABLE' order by object_schema, object_name limit 1;
--#
-- source: suite/perfschema/t/dml_os_global_by_type.test:23
select * from performance_schema.objects_summary_global_by_type
  where object_type = 'TABLE' order by object_schema desc, object_name desc limit 1;
--#
-- source: suite/perfschema/t/dml_os_global_by_type.test:27
insert into performance_schema.objects_summary_global_by_type
  set object_type='TABLE', schema_name='FOO', object_name='BAR',
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_os_global_by_type.test:33
update performance_schema.objects_summary_global_by_type
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_os_global_by_type.test:37
update performance_schema.objects_summary_global_by_type
  set count_star=12 where object_name like "FOO";
--#
-- source: suite/perfschema/t/dml_os_global_by_type.test:41
delete from performance_schema.objects_summary_global_by_type
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_os_global_by_type.test:45
delete from performance_schema.objects_summary_global_by_type;
--#
-- source: suite/perfschema/t/dml_performance_timers.test:4
select * from performance_schema.performance_timers;
--#
-- source: suite/perfschema/t/dml_performance_timers.test:7
select * from performance_schema.performance_timers
  where timer_name='CYCLE';
--#
-- source: suite/perfschema/t/dml_performance_timers.test:11
insert into performance_schema.performance_timers
  set timer_name='FOO', timer_frequency=1,
  timer_resolution=2, timer_overhead=3;
--#
-- source: suite/perfschema/t/dml_performance_timers.test:16
update performance_schema.performance_timers
  set timer_frequency=12 where timer_name='CYCLE';
--#
-- source: suite/perfschema/t/dml_performance_timers.test:20
delete from performance_schema.performance_timers;
--#
-- source: suite/perfschema/t/dml_performance_timers.test:23
delete from performance_schema.performance_timers
  where timer_name='CYCLE';
--#
-- source: suite/perfschema/t/dml_persisted_variables.test:4
select * from performance_schema.persisted_variables
  where variable_name like 'autocommit%' limit 1;
--#
-- source: suite/perfschema/t/dml_persisted_variables.test:7
select * from performance_schema.persisted_variables
  where variable_name='FOO';
--#
-- source: suite/perfschema/t/dml_persisted_variables.test:12
insert into performance_schema.persisted_variables
  set variable_name='FOO', variable_value='BAR';
--#
-- source: suite/perfschema/t/dml_persisted_variables.test:16
update performance_schema.persisted_variables
  set variable_name='FOO', variable_value='BAR';
--#
-- source: suite/perfschema/t/dml_persisted_variables.test:20
delete from performance_schema.persisted_variables
  where variable_name <> 'FOO';
--#
-- source: suite/perfschema/t/dml_persisted_variables.test:24
delete from performance_schema.persisted_variables;
--#
-- source: suite/perfschema/t/dml_prepared_statements_instances.test:7
select * from performance_schema.prepared_statements_instances
  where owner_object_name like 'XXYYZZ%' limit 1;
--#
-- source: suite/perfschema/t/dml_prepared_statements_instances.test:10
select * from performance_schema.prepared_statements_instances
  where owner_object_name='XXYYZZ';
--#
-- source: suite/perfschema/t/dml_prepared_statements_instances.test:15
insert into performance_schema.prepared_statements_instances
  set owner_object_name='XXYYZZ', count_execute=1, sum_timer_execute=2,
  min_timer_execute=3, avg_timer_execute=4, max_timer_execute=5;
--#
-- source: suite/perfschema/t/dml_prepared_statements_instances.test:20
update performance_schema.prepared_statements_instances set count_execute=12;
--#
-- source: suite/perfschema/t/dml_prepared_statements_instances.test:23
update performance_schema.prepared_statements_instances
  set count_execute=12 where owner_object_name like "XXYYZZ";
--#
-- source: suite/perfschema/t/dml_prepared_statements_instances.test:27
delete from performance_schema.prepared_statements_instances
  where count_execute=1;
--#
-- source: suite/perfschema/t/dml_prepared_statements_instances.test:31
delete from performance_schema.prepared_statements_instances;
--#
-- source: suite/perfschema/t/dml_processlist.test:7
select * from performance_schema.processlist
  where user like 'event_scheduler';
--#
-- source: suite/perfschema/t/dml_processlist.test:10
select * from performance_schema.processlist
  where user = 'FOO';
--#
-- source: suite/perfschema/t/dml_processlist.test:15
insert into performance_schema.processlist
  values (12, 'foo', 'bar', 'test', null, 1000, 'state', 'info');
--#
-- source: suite/perfschema/t/dml_processlist.test:19
update performance_schema.processlist
  set id=12, user='foo';
--#
-- source: suite/perfschema/t/dml_processlist.test:23
delete from performance_schema.processlist
  where id <> 99;
--#
-- source: suite/perfschema/t/dml_processlist.test:27
delete from performance_schema.processlist;
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:7
SELECT * FROM performance_schema.replication_applier_configuration
  LIMIT 1;
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:10
SELECT * FROM performance_schema.replication_applier_configuration
  WHERE desired_delay=12;
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:13
SELECT * FROM performance_schema.replication_applier_configuration
  WHERE privilege_checks_user=NULL;
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:16
SELECT * FROM performance_schema.replication_applier_configuration
  WHERE require_row_format="NO";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:19
SELECT * FROM performance_schema.replication_applier_configuration
  WHERE require_table_primary_key_check="STREAM";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:22
SELECT * FROM performance_schema.replication_applier_configuration
  WHERE assign_gtids_to_anonymous_transactions_type="OFF";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:25
SELECT * FROM performance_schema.replication_applier_configuration
  WHERE assign_gtids_to_anonymous_transactions_value=NULL;
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:30
INSERT INTO performance_schema.replication_applier_configuration
  SET desired_delay=2;
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:34
INSERT INTO performance_schema.replication_applier_configuration
  SET privilege_checks_user="'user'@'%'";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:38
INSERT INTO performance_schema.replication_applier_configuration
  SET require_row_format="YES";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:42
INSERT INTO performance_schema.replication_applier_configuration
  SET require_table_primary_key_check="ON";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:46
INSERT INTO performance_schema.replication_applier_configuration
  SET assign_gtids_to_anonymous_transactions="LOCAL";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:50
UPDATE performance_schema.replication_applier_configuration
  SET desired_delay=12 WHERE desired_delay=2;
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:54
UPDATE performance_schema.replication_applier_configuration
  SET privilege_checks_user="'user'@'%'" WHERE privilege_checks_user=NULL;
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:58
UPDATE performance_schema.replication_applier_configuration
  SET require_row_format="YES" WHERE require_row_format="NO";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:62
UPDATE performance_schema.replication_applier_configuration
  SET require_table_primary_key_check="OFF" WHERE require_table_primary_key_check="STREAM";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:66
UPDATE performance_schema.replication_applier_configuration
  SET assign_gtids_to_anonymous_transactions="LOCAL" WHERE assign_gtids_to_anonymous_transactions="OFF";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:70
DELETE FROM performance_schema.replication_applier_configuration
  WHERE desired_delay=12;
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:74
DELETE FROM performance_schema.replication_applier_configuration
  WHERE privilege_checks_user="'user'@'%'";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:78
DELETE FROM performance_schema.replication_applier_configuration
  WHERE require_row_format="NO";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:82
DELETE FROM performance_schema.replication_applier_configuration
  WHERE require_table_primary_key_check="STREAM";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:86
DELETE FROM performance_schema.replication_applier_configuration
  WHERE assign_gtids_to_anonymous_transactions_type="OFF";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:90
DELETE FROM performance_schema.replication_applier_configuration
  WHERE assign_gtids_to_anonymous_transactions_value="OFF";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:94
DELETE FROM performance_schema.replication_applier_configuration;
--#
-- source: suite/perfschema/t/dml_replication_applier_filters.test:14
SELECT * FROM performance_schema.replication_applier_filters
  LIMIT 1;
--#
-- source: suite/perfschema/t/dml_replication_applier_filters.test:19
INSERT INTO performance_schema.replication_applier_filters
  SET COUNTER=2;
--#
-- source: suite/perfschema/t/dml_replication_applier_filters.test:23
UPDATE performance_schema.replication_applier_filters
  SET COUNTER=12 WHERE COUNTER=0;
--#
-- source: suite/perfschema/t/dml_replication_applier_filters.test:27
DELETE FROM performance_schema.replication_applier_filters
  WHERE COUNTER=0;
--#
-- source: suite/perfschema/t/dml_replication_applier_filters.test:31
DELETE FROM performance_schema.replication_applier_filters;
--#
-- source: suite/perfschema/t/dml_replication_applier_global_filters.test:14
SELECT * FROM performance_schema.replication_applier_global_filters
  LIMIT 1;
--#
-- source: suite/perfschema/t/dml_replication_applier_global_filters.test:19
INSERT INTO performance_schema.replication_applier_global_filters
  SET COUNTER=2;
--#
-- source: suite/perfschema/t/dml_replication_applier_global_filters.test:23
UPDATE performance_schema.replication_applier_global_filters
  SET COUNTER=12 WHERE COUNTER=0;
--#
-- source: suite/perfschema/t/dml_replication_applier_global_filters.test:27
DELETE FROM performance_schema.replication_applier_global_filters
  WHERE COUNTER=0;
--#
-- source: suite/perfschema/t/dml_replication_applier_global_filters.test:31
DELETE FROM performance_schema.replication_applier_global_filters;
--#
-- source: suite/perfschema/t/dml_replication_applier_status.test:7
SELECT * FROM performance_schema.replication_applier_status
  LIMIT 1;
--#
-- source: suite/perfschema/t/dml_replication_applier_status.test:10
SELECT * FROM performance_schema.replication_applier_status
  WHERE service_state='YES' OR remaining_delay=12;
--#
-- source: suite/perfschema/t/dml_replication_applier_status.test:15
INSERT INTO performance_schema.replication_applier_status
  SET service_state='YES', remaining_delay=12;
--#
-- source: suite/perfschema/t/dml_replication_applier_status.test:19
UPDATE performance_schema.replication_applier_status
  SET remaining_delay=12;
--#
-- source: suite/perfschema/t/dml_replication_applier_status.test:23
UPDATE performance_schema.replication_applier_status
  SET remaining_delay=12 WHERE service_state='YES';
--#
-- source: suite/perfschema/t/dml_replication_applier_status.test:27
DELETE FROM performance_schema.replication_applier_status
  WHERE service_state='YES';
--#
-- source: suite/perfschema/t/dml_replication_applier_status.test:31
DELETE FROM performance_schema.replication_applier_status;
--#
-- source: suite/perfschema/t/dml_replication_applier_status_by_coordinator.test:7
SELECT * FROM performance_schema.replication_applier_status_by_coordinator
  LIMIT 1;
--#
-- source: suite/perfschema/t/dml_replication_applier_status_by_coordinator.test:10
SELECT * FROM performance_schema.replication_applier_status_by_coordinator
  WHERE service_state='YES' or last_error_message='ERROR';
--#
-- source: suite/perfschema/t/dml_replication_applier_status_by_coordinator.test:15
INSERT INTO performance_schema.replication_applier_status_by_coordinator
  SET service_state='YES', last_error_message='ERROR', thread_id=2,
  last_error_number=1234;
--#
-- source: suite/perfschema/t/dml_replication_applier_status_by_coordinator.test:20
UPDATE performance_schema.replication_applier_status_by_coordinator
  SET last_error_number=1234;
--#
-- source: suite/perfschema/t/dml_replication_applier_status_by_coordinator.test:24
UPDATE performance_schema.replication_applier_status_by_coordinator
  SET last_error_number=1234 where service_state like "YES";
--#
-- source: suite/perfschema/t/dml_replication_applier_status_by_coordinator.test:28
DELETE FROM performance_schema.replication_applier_status_by_coordinator
  WHERE thread_id=1;
--#
-- source: suite/perfschema/t/dml_replication_applier_status_by_coordinator.test:32
DELETE FROM performance_schema.replication_applier_status_by_coordinator;
