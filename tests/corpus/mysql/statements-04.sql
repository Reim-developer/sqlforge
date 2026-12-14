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
-- source: t/ctype_ujis_ucs2.test:209
update t1 set name='U+3007 IDEOGRAPHIC NUMBER ZERO' where ujis=0xA1BB;
--#
-- source: t/ctype_ujis_ucs2.test:210
update t1 set name='U+30FC KATAKANA-HIRAGANA PROLONGED SOUND MARK' where ujis=0xA1BC;
--#
-- source: t/ctype_ujis_ucs2.test:211
update t1 set name='U+2015 HORIZONTAL BAR' where ujis=0xA1BD;
--#
-- source: t/ctype_ujis_ucs2.test:212
update t1 set name='U+2010 HYPHEN' where ujis=0xA1BE;
--#
-- source: t/ctype_ujis_ucs2.test:213
update t1 set name='U+FF0F FULLWIDTH SOLIDUS' where ujis=0xA1BF;
--#
-- source: t/ctype_ujis_ucs2.test:214
update t1 set name='U+005C REVERSE SOLIDUS' where ujis=0xA1C0;
--#
-- source: t/ctype_ujis_ucs2.test:215
update t1 set name='U+301C WAVE DASH' where ujis=0xA1C1;
--#
-- source: t/ctype_ujis_ucs2.test:216
update t1 set name='U+2016 DOUBLE VERTICAL LINE' where ujis=0xA1C2;
--#
-- source: t/ctype_ujis_ucs2.test:217
update t1 set name='U+FF5C FULLWIDTH VERTICAL LINE' where ujis=0xA1C3;
--#
-- source: t/ctype_ujis_ucs2.test:218
update t1 set name='U+2026 HORIZONTAL ELLIPSIS' where ujis=0xA1C4;
--#
-- source: t/ctype_ujis_ucs2.test:219
update t1 set name='U+2025 TWO DOT LEADER' where ujis=0xA1C5;
--#
-- source: t/ctype_ujis_ucs2.test:220
update t1 set name='U+2018 LEFT SINGLE QUOTATION MARK' where ujis=0xA1C6;
--#
-- source: t/ctype_ujis_ucs2.test:221
update t1 set name='U+2019 RIGHT SINGLE QUOTATION MARK' where ujis=0xA1C7;
--#
-- source: t/ctype_ujis_ucs2.test:222
update t1 set name='U+201C LEFT DOUBLE QUOTATION MARK' where ujis=0xA1C8;
--#
-- source: t/ctype_ujis_ucs2.test:223
update t1 set name='U+201D RIGHT DOUBLE QUOTATION MARK' where ujis=0xA1C9;
--#
-- source: t/ctype_ujis_ucs2.test:224
update t1 set name='U+FF08 FULLWIDTH LEFT PARENTHESIS' where ujis=0xA1CA;
--#
-- source: t/ctype_ujis_ucs2.test:225
update t1 set name='U+FF09 FULLWIDTH RIGHT PARENTHESIS' where ujis=0xA1CB;
--#
-- source: t/ctype_ujis_ucs2.test:226
update t1 set name='U+3014 LEFT TORTOISE SHELL BRACKET' where ujis=0xA1CC;
--#
-- source: t/ctype_ujis_ucs2.test:227
update t1 set name='U+3015 RIGHT TORTOISE SHELL BRACKET' where ujis=0xA1CD;
--#
-- source: t/ctype_ujis_ucs2.test:228
update t1 set name='U+FF3B FULLWIDTH LEFT SQUARE BRACKET' where ujis=0xA1CE;
--#
-- source: t/ctype_ujis_ucs2.test:229
update t1 set name='U+FF3D FULLWIDTH RIGHT SQUARE BRACKET' where ujis=0xA1CF;
--#
-- source: t/ctype_ujis_ucs2.test:230
update t1 set name='U+FF5B FULLWIDTH LEFT CURLY BRACKET' where ujis=0xA1D0;
--#
-- source: t/ctype_ujis_ucs2.test:231
update t1 set name='U+FF5D FULLWIDTH RIGHT CURLY BRACKET' where ujis=0xA1D1;
--#
-- source: t/ctype_ujis_ucs2.test:232
update t1 set name='U+3008 LEFT ANGLE BRACKET' where ujis=0xA1D2;
--#
-- source: t/ctype_ujis_ucs2.test:233
update t1 set name='U+3009 RIGHT ANGLE BRACKET' where ujis=0xA1D3;
--#
-- source: t/ctype_ujis_ucs2.test:234
update t1 set name='U+300A LEFT DOUBLE ANGLE BRACKET' where ujis=0xA1D4;
--#
-- source: t/ctype_ujis_ucs2.test:235
update t1 set name='U+300B RIGHT DOUBLE ANGLE BRACKET' where ujis=0xA1D5;
--#
-- source: t/ctype_ujis_ucs2.test:236
update t1 set name='U+300C LEFT CORNER BRACKET' where ujis=0xA1D6;
--#
-- source: t/ctype_ujis_ucs2.test:237
update t1 set name='U+300D RIGHT CORNER BRACKET' where ujis=0xA1D7;
--#
-- source: t/ctype_ujis_ucs2.test:238
update t1 set name='U+300E LEFT WHITE CORNER BRACKET' where ujis=0xA1D8;
--#
-- source: t/ctype_ujis_ucs2.test:239
update t1 set name='U+300F RIGHT WHITE CORNER BRACKET' where ujis=0xA1D9;
--#
-- source: t/ctype_ujis_ucs2.test:240
update t1 set name='U+3010 LEFT BLACK LENTICULAR BRACKET' where ujis=0xA1DA;
--#
-- source: t/ctype_ujis_ucs2.test:241
update t1 set name='U+3011 RIGHT BLACK LENTICULAR BRACKET' where ujis=0xA1DB;
--#
-- source: t/ctype_ujis_ucs2.test:242
update t1 set name='U+FF0B FULLWIDTH PLUS SIGN' where ujis=0xA1DC;
--#
-- source: t/ctype_ujis_ucs2.test:243
update t1 set name='U+2212 MINUS SIGN' where ujis=0xA1DD;
--#
-- source: t/ctype_ujis_ucs2.test:244
update t1 set name='U+00B1 PLUS-MINUS SIGN' where ujis=0xA1DE;
--#
-- source: t/ctype_ujis_ucs2.test:245
update t1 set name='U+00D7 MULTIPLICATION SIGN' where ujis=0xA1DF;
--#
-- source: t/ctype_ujis_ucs2.test:246
update t1 set name='U+00F7 DIVISION SIGN' where ujis=0xA1E0;
--#
-- source: t/ctype_ujis_ucs2.test:247
update t1 set name='U+FF1D FULLWIDTH EQUALS SIGN' where ujis=0xA1E1;
--#
-- source: t/ctype_ujis_ucs2.test:248
update t1 set name='U+2260 NOT EQUAL TO' where ujis=0xA1E2;
--#
-- source: t/ctype_ujis_ucs2.test:249
update t1 set name='U+FF1C FULLWIDTH LESS-THAN SIGN' where ujis=0xA1E3;
--#
-- source: t/ctype_ujis_ucs2.test:250
update t1 set name='U+FF1E FULLWIDTH GREATER-THAN SIGN' where ujis=0xA1E4;
--#
-- source: t/ctype_ujis_ucs2.test:251
update t1 set name='U+2266 LESS-THAN OVER EQUAL TO' where ujis=0xA1E5;
--#
-- source: t/ctype_ujis_ucs2.test:252
update t1 set name='U+2267 GREATER-THAN OVER EQUAL TO' where ujis=0xA1E6;
--#
-- source: t/ctype_ujis_ucs2.test:253
update t1 set name='U+221E INFINITY' where ujis=0xA1E7;
--#
-- source: t/ctype_ujis_ucs2.test:254
update t1 set name='U+2234 THEREFORE' where ujis=0xA1E8;
--#
-- source: t/ctype_ujis_ucs2.test:255
update t1 set name='U+2642 MALE SIGN' where ujis=0xA1E9;
--#
-- source: t/ctype_ujis_ucs2.test:256
update t1 set name='U+2640 FEMALE SIGN' where ujis=0xA1EA;
--#
-- source: t/ctype_ujis_ucs2.test:257
update t1 set name='U+00B0 DEGREE SIGN' where ujis=0xA1EB;
--#
-- source: t/ctype_ujis_ucs2.test:258
update t1 set name='U+2032 PRIME' where ujis=0xA1EC;
--#
-- source: t/ctype_ujis_ucs2.test:259
update t1 set name='U+2033 DOUBLE PRIME' where ujis=0xA1ED;
--#
-- source: t/ctype_ujis_ucs2.test:260
update t1 set name='U+2103 DEGREE CELSIUS' where ujis=0xA1EE;
--#
-- source: t/ctype_ujis_ucs2.test:261
update t1 set name='U+FFE5 FULLWIDTH YEN SIGN' where ujis=0xA1EF;
--#
-- source: t/ctype_ujis_ucs2.test:262
update t1 set name='U+FF04 FULLWIDTH DOLLAR SIGN' where ujis=0xA1F0;
--#
-- source: t/ctype_ujis_ucs2.test:263
update t1 set name='U+00A2 CENT SIGN' where ujis=0xA1F1;
--#
-- source: t/ctype_ujis_ucs2.test:264
update t1 set name='U+00A3 POUND SIGN' where ujis=0xA1F2;
--#
-- source: t/ctype_ujis_ucs2.test:265
update t1 set name='U+FF05 FULLWIDTH PERCENT SIGN' where ujis=0xA1F3;
--#
-- source: t/ctype_ujis_ucs2.test:266
update t1 set name='U+FF03 FULLWIDTH NUMBER SIGN' where ujis=0xA1F4;
--#
-- source: t/ctype_ujis_ucs2.test:267
update t1 set name='U+FF06 FULLWIDTH AMPERSAND' where ujis=0xA1F5;
--#
-- source: t/ctype_ujis_ucs2.test:268
update t1 set name='U+FF0A FULLWIDTH ASTERISK' where ujis=0xA1F6;
--#
-- source: t/ctype_ujis_ucs2.test:269
update t1 set name='U+FF20 FULLWIDTH COMMERCIAL AT' where ujis=0xA1F7;
--#
-- source: t/ctype_ujis_ucs2.test:270
update t1 set name='U+00A7 SECTION SIGN' where ujis=0xA1F8;
--#
-- source: t/ctype_ujis_ucs2.test:271
update t1 set name='U+2606 WHITE STAR' where ujis=0xA1F9;
--#
-- source: t/ctype_ujis_ucs2.test:272
update t1 set name='U+2605 BLACK STAR' where ujis=0xA1FA;
--#
-- source: t/ctype_ujis_ucs2.test:273
update t1 set name='U+25CB WHITE CIRCLE' where ujis=0xA1FB;
--#
-- source: t/ctype_ujis_ucs2.test:274
update t1 set name='U+25CF BLACK CIRCLE' where ujis=0xA1FC;
--#
-- source: t/ctype_ujis_ucs2.test:275
update t1 set name='U+25CE BULLSEYE' where ujis=0xA1FD;
--#
-- source: t/ctype_ujis_ucs2.test:276
update t1 set name='U+25C7 WHITE DIAMOND' where ujis=0xA1FE;
--#
-- source: t/ctype_ujis_ucs2.test:277
update t1 set name='U+25C6 BLACK DIAMOND' where ujis=0xA2A1;
--#
-- source: t/ctype_ujis_ucs2.test:278
update t1 set name='U+25A1 WHITE SQUARE' where ujis=0xA2A2;
--#
-- source: t/ctype_ujis_ucs2.test:279
update t1 set name='U+25A0 BLACK SQUARE' where ujis=0xA2A3;
--#
-- source: t/ctype_ujis_ucs2.test:280
update t1 set name='U+25B3 WHITE UP-POINTING TRIANGLE' where ujis=0xA2A4;
--#
-- source: t/ctype_ujis_ucs2.test:281
update t1 set name='U+25B2 BLACK UP-POINTING TRIANGLE' where ujis=0xA2A5;
--#
-- source: t/ctype_ujis_ucs2.test:282
update t1 set name='U+25BD WHITE DOWN-POINTING TRIANGLE' where ujis=0xA2A6;
--#
-- source: t/ctype_ujis_ucs2.test:283
update t1 set name='U+25BC BLACK DOWN-POINTING TRIANGLE' where ujis=0xA2A7;
--#
-- source: t/ctype_ujis_ucs2.test:284
update t1 set name='U+203B REFERENCE MARK' where ujis=0xA2A8;
--#
-- source: t/ctype_ujis_ucs2.test:285
update t1 set name='U+3012 POSTAL MARK' where ujis=0xA2A9;
--#
-- source: t/ctype_ujis_ucs2.test:286
update t1 set name='U+2192 RIGHTWARDS ARROW' where ujis=0xA2AA;
--#
-- source: t/ctype_ujis_ucs2.test:287
update t1 set name='U+2190 LEFTWARDS ARROW' where ujis=0xA2AB;
--#
-- source: t/ctype_ujis_ucs2.test:288
update t1 set name='U+2191 UPWARDS ARROW' where ujis=0xA2AC;
--#
-- source: t/ctype_ujis_ucs2.test:289
update t1 set name='U+2193 DOWNWARDS ARROW' where ujis=0xA2AD;
--#
-- source: t/ctype_ujis_ucs2.test:290
update t1 set name='U+3013 GETA MARK' where ujis=0xA2AE;
--#
-- source: t/ctype_ujis_ucs2.test:291
update t1 set name='U+2208 ELEMENT OF' where ujis=0xA2BA;
--#
-- source: t/ctype_ujis_ucs2.test:292
update t1 set name='U+220B CONTAINS AS MEMBER' where ujis=0xA2BB;
--#
-- source: t/ctype_ujis_ucs2.test:293
update t1 set name='U+2286 SUBset OF OR EQUAL TO' where ujis=0xA2BC;
--#
-- source: t/ctype_ujis_ucs2.test:294
update t1 set name='U+2287 SUPERset OF OR EQUAL TO' where ujis=0xA2BD;
--#
-- source: t/ctype_ujis_ucs2.test:295
update t1 set name='U+2282 SUBset OF' where ujis=0xA2BE;
--#
-- source: t/ctype_ujis_ucs2.test:296
update t1 set name='U+2283 SUPERset OF' where ujis=0xA2BF;
--#
-- source: t/ctype_ujis_ucs2.test:297
update t1 set name='U+222A UNION' where ujis=0xA2C0;
--#
-- source: t/ctype_ujis_ucs2.test:298
update t1 set name='U+2229 INTERSECTION' where ujis=0xA2C1;
--#
-- source: t/ctype_ujis_ucs2.test:299
update t1 set name='U+2227 LOGICAL AND' where ujis=0xA2CA;
--#
-- source: t/ctype_ujis_ucs2.test:300
update t1 set name='U+2228 LOGICAL OR' where ujis=0xA2CB;
--#
-- source: t/ctype_ujis_ucs2.test:301
update t1 set name='U+00AC NOT SIGN' where ujis=0xA2CC;
--#
-- source: t/ctype_ujis_ucs2.test:302
update t1 set name='U+21D2 RIGHTWARDS DOUBLE ARROW' where ujis=0xA2CD;
--#
-- source: t/ctype_ujis_ucs2.test:303
update t1 set name='U+21D4 LEFT RIGHT DOUBLE ARROW' where ujis=0xA2CE;
--#
-- source: t/ctype_ujis_ucs2.test:304
update t1 set name='U+2200 FOR ALL' where ujis=0xA2CF;
--#
-- source: t/ctype_ujis_ucs2.test:305
update t1 set name='U+2203 THERE EXISTS' where ujis=0xA2D0;
--#
-- source: t/ctype_ujis_ucs2.test:306
update t1 set name='U+2220 ANGLE' where ujis=0xA2DC;
--#
-- source: t/ctype_ujis_ucs2.test:307
update t1 set name='U+22A5 UP TACK' where ujis=0xA2DD;
--#
-- source: t/ctype_ujis_ucs2.test:308
update t1 set name='U+2312 ARC' where ujis=0xA2DE;
--#
-- source: t/ctype_ujis_ucs2.test:309
update t1 set name='U+2202 PARTIAL DIFFERENTIAL' where ujis=0xA2DF;
--#
-- source: t/ctype_ujis_ucs2.test:310
update t1 set name='U+2207 NABLA' where ujis=0xA2E0;
--#
-- source: t/ctype_ujis_ucs2.test:311
update t1 set name='U+2261 IDENTICAL TO' where ujis=0xA2E1;
--#
-- source: t/ctype_ujis_ucs2.test:312
update t1 set name='U+2252 APPROXIMATELY EQUAL TO OR THE IMAGE OF' where ujis=0xA2E2;
--#
-- source: t/ctype_ujis_ucs2.test:313
update t1 set name='U+226A MUCH LESS-THAN' where ujis=0xA2E3;
--#
-- source: t/ctype_ujis_ucs2.test:314
update t1 set name='U+226B MUCH GREATER-THAN' where ujis=0xA2E4;
--#
-- source: t/ctype_ujis_ucs2.test:315
update t1 set name='U+221A SQUARE ROOT' where ujis=0xA2E5;
--#
-- source: t/ctype_ujis_ucs2.test:316
update t1 set name='U+223D REVERSED TILDE' where ujis=0xA2E6;
--#
-- source: t/ctype_ujis_ucs2.test:317
update t1 set name='U+221D PROPORTIONAL TO' where ujis=0xA2E7;
--#
-- source: t/ctype_ujis_ucs2.test:318
update t1 set name='U+2235 BECAUSE' where ujis=0xA2E8;
--#
-- source: t/ctype_ujis_ucs2.test:319
update t1 set name='U+222B INTEGRAL' where ujis=0xA2E9;
--#
-- source: t/ctype_ujis_ucs2.test:320
update t1 set name='U+222C DOUBLE INTEGRAL' where ujis=0xA2EA;
--#
-- source: t/ctype_ujis_ucs2.test:321
update t1 set name='U+212B ANGSTROM SIGN' where ujis=0xA2F2;
--#
-- source: t/ctype_ujis_ucs2.test:322
update t1 set name='U+2030 PER MILLE SIGN' where ujis=0xA2F3;
--#
-- source: t/ctype_ujis_ucs2.test:323
update t1 set name='U+266F MUSIC SHARP SIGN' where ujis=0xA2F4;
--#
-- source: t/ctype_ujis_ucs2.test:324
update t1 set name='U+266D MUSIC FLAT SIGN' where ujis=0xA2F5;
--#
-- source: t/ctype_ujis_ucs2.test:325
update t1 set name='U+266A EIGHTH NOTE' where ujis=0xA2F6;
--#
-- source: t/ctype_ujis_ucs2.test:326
update t1 set name='U+2020 DAGGER' where ujis=0xA2F7;
--#
-- source: t/ctype_ujis_ucs2.test:327
update t1 set name='U+2021 DOUBLE DAGGER' where ujis=0xA2F8;
--#
-- source: t/ctype_ujis_ucs2.test:328
update t1 set name='U+00B6 PILCROW SIGN' where ujis=0xA2F9;
--#
-- source: t/ctype_ujis_ucs2.test:329
update t1 set name='U+25EF LARGE CIRCLE' where ujis=0xA2FE;
--#
-- source: t/ctype_ujis_ucs2.test:330
update t1 set name='U+FF10 FULLWIDTH DIGIT ZERO' where ujis=0xA3B0;
--#
-- source: t/ctype_ujis_ucs2.test:331
update t1 set name='U+FF11 FULLWIDTH DIGIT ONE' where ujis=0xA3B1;
--#
-- source: t/ctype_ujis_ucs2.test:332
update t1 set name='U+FF12 FULLWIDTH DIGIT TWO' where ujis=0xA3B2;
--#
-- source: t/ctype_ujis_ucs2.test:333
update t1 set name='U+FF13 FULLWIDTH DIGIT THREE' where ujis=0xA3B3;
--#
-- source: t/ctype_ujis_ucs2.test:334
update t1 set name='U+FF14 FULLWIDTH DIGIT FOUR' where ujis=0xA3B4;
--#
-- source: t/ctype_ujis_ucs2.test:335
update t1 set name='U+FF15 FULLWIDTH DIGIT FIVE' where ujis=0xA3B5;
--#
-- source: t/ctype_ujis_ucs2.test:336
update t1 set name='U+FF16 FULLWIDTH DIGIT SIX' where ujis=0xA3B6;
--#
-- source: t/ctype_ujis_ucs2.test:337
update t1 set name='U+FF17 FULLWIDTH DIGIT SEVEN' where ujis=0xA3B7;
--#
-- source: t/ctype_ujis_ucs2.test:338
update t1 set name='U+FF18 FULLWIDTH DIGIT EIGHT' where ujis=0xA3B8;
--#
-- source: t/ctype_ujis_ucs2.test:339
update t1 set name='U+FF19 FULLWIDTH DIGIT NINE' where ujis=0xA3B9;
--#
-- source: t/ctype_ujis_ucs2.test:340
update t1 set name='U+FF21 FULLWIDTH LATIN CAPITAL LETTER A' where ujis=0xA3C1;
--#
-- source: t/ctype_ujis_ucs2.test:341
update t1 set name='U+FF22 FULLWIDTH LATIN CAPITAL LETTER B' where ujis=0xA3C2;
--#
-- source: t/ctype_ujis_ucs2.test:342
update t1 set name='U+FF23 FULLWIDTH LATIN CAPITAL LETTER C' where ujis=0xA3C3;
--#
-- source: t/ctype_ujis_ucs2.test:343
update t1 set name='U+FF24 FULLWIDTH LATIN CAPITAL LETTER D' where ujis=0xA3C4;
--#
-- source: t/ctype_ujis_ucs2.test:344
update t1 set name='U+FF25 FULLWIDTH LATIN CAPITAL LETTER E' where ujis=0xA3C5;
--#
-- source: t/ctype_ujis_ucs2.test:345
update t1 set name='U+FF26 FULLWIDTH LATIN CAPITAL LETTER F' where ujis=0xA3C6;
--#
-- source: t/ctype_ujis_ucs2.test:346
update t1 set name='U+FF27 FULLWIDTH LATIN CAPITAL LETTER G' where ujis=0xA3C7;
--#
-- source: t/ctype_ujis_ucs2.test:347
update t1 set name='U+FF28 FULLWIDTH LATIN CAPITAL LETTER H' where ujis=0xA3C8;
--#
-- source: t/ctype_ujis_ucs2.test:348
update t1 set name='U+FF29 FULLWIDTH LATIN CAPITAL LETTER I' where ujis=0xA3C9;
--#
-- source: t/ctype_ujis_ucs2.test:349
update t1 set name='U+FF2A FULLWIDTH LATIN CAPITAL LETTER J' where ujis=0xA3CA;
--#
-- source: t/ctype_ujis_ucs2.test:350
update t1 set name='U+FF2B FULLWIDTH LATIN CAPITAL LETTER K' where ujis=0xA3CB;
--#
-- source: t/ctype_ujis_ucs2.test:351
update t1 set name='U+FF2C FULLWIDTH LATIN CAPITAL LETTER L' where ujis=0xA3CC;
--#
-- source: t/ctype_ujis_ucs2.test:352
update t1 set name='U+FF2D FULLWIDTH LATIN CAPITAL LETTER M' where ujis=0xA3CD;
--#
-- source: t/ctype_ujis_ucs2.test:353
update t1 set name='U+FF2E FULLWIDTH LATIN CAPITAL LETTER N' where ujis=0xA3CE;
--#
-- source: t/ctype_ujis_ucs2.test:354
update t1 set name='U+FF2F FULLWIDTH LATIN CAPITAL LETTER O' where ujis=0xA3CF;
--#
-- source: t/ctype_ujis_ucs2.test:355
update t1 set name='U+FF30 FULLWIDTH LATIN CAPITAL LETTER P' where ujis=0xA3D0;
--#
-- source: t/ctype_ujis_ucs2.test:356
update t1 set name='U+FF31 FULLWIDTH LATIN CAPITAL LETTER Q' where ujis=0xA3D1;
--#
-- source: t/ctype_ujis_ucs2.test:357
update t1 set name='U+FF32 FULLWIDTH LATIN CAPITAL LETTER R' where ujis=0xA3D2;
--#
-- source: t/ctype_ujis_ucs2.test:358
update t1 set name='U+FF33 FULLWIDTH LATIN CAPITAL LETTER S' where ujis=0xA3D3;
--#
-- source: t/ctype_ujis_ucs2.test:359
update t1 set name='U+FF34 FULLWIDTH LATIN CAPITAL LETTER T' where ujis=0xA3D4;
--#
-- source: t/ctype_ujis_ucs2.test:360
update t1 set name='U+FF35 FULLWIDTH LATIN CAPITAL LETTER U' where ujis=0xA3D5;
--#
-- source: t/ctype_ujis_ucs2.test:361
update t1 set name='U+FF36 FULLWIDTH LATIN CAPITAL LETTER V' where ujis=0xA3D6;
--#
-- source: t/ctype_ujis_ucs2.test:362
update t1 set name='U+FF37 FULLWIDTH LATIN CAPITAL LETTER W' where ujis=0xA3D7;
--#
-- source: t/ctype_ujis_ucs2.test:363
update t1 set name='U+FF38 FULLWIDTH LATIN CAPITAL LETTER X' where ujis=0xA3D8;
--#
-- source: t/ctype_ujis_ucs2.test:364
update t1 set name='U+FF39 FULLWIDTH LATIN CAPITAL LETTER Y' where ujis=0xA3D9;
--#
-- source: t/ctype_ujis_ucs2.test:365
update t1 set name='U+FF3A FULLWIDTH LATIN CAPITAL LETTER Z' where ujis=0xA3DA;
--#
-- source: t/ctype_ujis_ucs2.test:366
update t1 set name='U+FF41 FULLWIDTH LATIN SMALL LETTER A' where ujis=0xA3E1;
--#
-- source: t/ctype_ujis_ucs2.test:367
update t1 set name='U+FF42 FULLWIDTH LATIN SMALL LETTER B' where ujis=0xA3E2;
--#
-- source: t/ctype_ujis_ucs2.test:368
update t1 set name='U+FF43 FULLWIDTH LATIN SMALL LETTER C' where ujis=0xA3E3;
--#
-- source: t/ctype_ujis_ucs2.test:369
update t1 set name='U+FF44 FULLWIDTH LATIN SMALL LETTER D' where ujis=0xA3E4;
--#
-- source: t/ctype_ujis_ucs2.test:370
update t1 set name='U+FF45 FULLWIDTH LATIN SMALL LETTER E' where ujis=0xA3E5;
--#
-- source: t/ctype_ujis_ucs2.test:371
update t1 set name='U+FF46 FULLWIDTH LATIN SMALL LETTER F' where ujis=0xA3E6;
--#
-- source: t/ctype_ujis_ucs2.test:372
update t1 set name='U+FF47 FULLWIDTH LATIN SMALL LETTER G' where ujis=0xA3E7;
--#
-- source: t/ctype_ujis_ucs2.test:373
update t1 set name='U+FF48 FULLWIDTH LATIN SMALL LETTER H' where ujis=0xA3E8;
--#
-- source: t/ctype_ujis_ucs2.test:374
update t1 set name='U+FF49 FULLWIDTH LATIN SMALL LETTER I' where ujis=0xA3E9;
--#
-- source: t/ctype_ujis_ucs2.test:375
update t1 set name='U+FF4A FULLWIDTH LATIN SMALL LETTER J' where ujis=0xA3EA;
--#
-- source: t/ctype_ujis_ucs2.test:376
update t1 set name='U+FF4B FULLWIDTH LATIN SMALL LETTER K' where ujis=0xA3EB;
--#
-- source: t/ctype_ujis_ucs2.test:377
update t1 set name='U+FF4C FULLWIDTH LATIN SMALL LETTER L' where ujis=0xA3EC;
--#
-- source: t/ctype_ujis_ucs2.test:378
update t1 set name='U+FF4D FULLWIDTH LATIN SMALL LETTER M' where ujis=0xA3ED;
--#
-- source: t/ctype_ujis_ucs2.test:379
update t1 set name='U+FF4E FULLWIDTH LATIN SMALL LETTER N' where ujis=0xA3EE;
--#
-- source: t/ctype_ujis_ucs2.test:380
update t1 set name='U+FF4F FULLWIDTH LATIN SMALL LETTER O' where ujis=0xA3EF;
--#
-- source: t/ctype_ujis_ucs2.test:381
update t1 set name='U+FF50 FULLWIDTH LATIN SMALL LETTER P' where ujis=0xA3F0;
--#
-- source: t/ctype_ujis_ucs2.test:382
update t1 set name='U+FF51 FULLWIDTH LATIN SMALL LETTER Q' where ujis=0xA3F1;
--#
-- source: t/ctype_ujis_ucs2.test:383
update t1 set name='U+FF52 FULLWIDTH LATIN SMALL LETTER R' where ujis=0xA3F2;
--#
-- source: t/ctype_ujis_ucs2.test:384
update t1 set name='U+FF53 FULLWIDTH LATIN SMALL LETTER S' where ujis=0xA3F3;
--#
-- source: t/ctype_ujis_ucs2.test:385
update t1 set name='U+FF54 FULLWIDTH LATIN SMALL LETTER T' where ujis=0xA3F4;
--#
-- source: t/ctype_ujis_ucs2.test:386
update t1 set name='U+FF55 FULLWIDTH LATIN SMALL LETTER U' where ujis=0xA3F5;
--#
-- source: t/ctype_ujis_ucs2.test:387
update t1 set name='U+FF56 FULLWIDTH LATIN SMALL LETTER V' where ujis=0xA3F6;
--#
-- source: t/ctype_ujis_ucs2.test:388
update t1 set name='U+FF57 FULLWIDTH LATIN SMALL LETTER W' where ujis=0xA3F7;
--#
-- source: t/ctype_ujis_ucs2.test:389
update t1 set name='U+FF58 FULLWIDTH LATIN SMALL LETTER X' where ujis=0xA3F8;
--#
-- source: t/ctype_ujis_ucs2.test:390
update t1 set name='U+FF59 FULLWIDTH LATIN SMALL LETTER Y' where ujis=0xA3F9;
--#
-- source: t/ctype_ujis_ucs2.test:391
update t1 set name='U+FF5A FULLWIDTH LATIN SMALL LETTER Z' where ujis=0xA3FA;
--#
-- source: t/ctype_ujis_ucs2.test:392
update t1 set name='U+3041 HIRAGANA LETTER SMALL A' where ujis=0xA4A1;
--#
-- source: t/ctype_ujis_ucs2.test:393
update t1 set name='U+3042 HIRAGANA LETTER A' where ujis=0xA4A2;
--#
-- source: t/ctype_ujis_ucs2.test:394
update t1 set name='U+3043 HIRAGANA LETTER SMALL I' where ujis=0xA4A3;
--#
-- source: t/ctype_ujis_ucs2.test:395
update t1 set name='U+3044 HIRAGANA LETTER I' where ujis=0xA4A4;
--#
-- source: t/ctype_ujis_ucs2.test:396
update t1 set name='U+3045 HIRAGANA LETTER SMALL U' where ujis=0xA4A5;
--#
-- source: t/ctype_ujis_ucs2.test:397
update t1 set name='U+3046 HIRAGANA LETTER U' where ujis=0xA4A6;
--#
-- source: t/ctype_ujis_ucs2.test:398
update t1 set name='U+3047 HIRAGANA LETTER SMALL E' where ujis=0xA4A7;
--#
-- source: t/ctype_ujis_ucs2.test:399
update t1 set name='U+3048 HIRAGANA LETTER E' where ujis=0xA4A8;
--#
-- source: t/ctype_ujis_ucs2.test:400
update t1 set name='U+3049 HIRAGANA LETTER SMALL O' where ujis=0xA4A9;
--#
-- source: t/ctype_ujis_ucs2.test:401
update t1 set name='U+304A HIRAGANA LETTER O' where ujis=0xA4AA;
--#
-- source: t/ctype_ujis_ucs2.test:402
update t1 set name='U+304B HIRAGANA LETTER KA' where ujis=0xA4AB;
--#
-- source: t/ctype_ujis_ucs2.test:403
update t1 set name='U+304C HIRAGANA LETTER GA' where ujis=0xA4AC;
--#
-- source: t/ctype_ujis_ucs2.test:404
update t1 set name='U+304D HIRAGANA LETTER KI' where ujis=0xA4AD;
--#
-- source: t/ctype_ujis_ucs2.test:405
update t1 set name='U+304E HIRAGANA LETTER GI' where ujis=0xA4AE;
--#
-- source: t/ctype_ujis_ucs2.test:406
update t1 set name='U+304F HIRAGANA LETTER KU' where ujis=0xA4AF;
--#
-- source: t/ctype_ujis_ucs2.test:407
update t1 set name='U+3050 HIRAGANA LETTER GU' where ujis=0xA4B0;
--#
-- source: t/ctype_ujis_ucs2.test:408
update t1 set name='U+3051 HIRAGANA LETTER KE' where ujis=0xA4B1;
--#
-- source: t/ctype_ujis_ucs2.test:409
update t1 set name='U+3052 HIRAGANA LETTER GE' where ujis=0xA4B2;
--#
-- source: t/ctype_ujis_ucs2.test:410
update t1 set name='U+3053 HIRAGANA LETTER KO' where ujis=0xA4B3;
--#
-- source: t/ctype_ujis_ucs2.test:411
update t1 set name='U+3054 HIRAGANA LETTER GO' where ujis=0xA4B4;
--#
-- source: t/ctype_ujis_ucs2.test:412
update t1 set name='U+3055 HIRAGANA LETTER SA' where ujis=0xA4B5;
--#
-- source: t/ctype_ujis_ucs2.test:413
update t1 set name='U+3056 HIRAGANA LETTER ZA' where ujis=0xA4B6;
--#
-- source: t/ctype_ujis_ucs2.test:414
update t1 set name='U+3057 HIRAGANA LETTER SI' where ujis=0xA4B7;
--#
-- source: t/ctype_ujis_ucs2.test:415
update t1 set name='U+3058 HIRAGANA LETTER ZI' where ujis=0xA4B8;
--#
-- source: t/ctype_ujis_ucs2.test:416
update t1 set name='U+3059 HIRAGANA LETTER SU' where ujis=0xA4B9;
--#
-- source: t/ctype_ujis_ucs2.test:417
update t1 set name='U+305A HIRAGANA LETTER ZU' where ujis=0xA4BA;
--#
-- source: t/ctype_ujis_ucs2.test:418
update t1 set name='U+305B HIRAGANA LETTER SE' where ujis=0xA4BB;
--#
-- source: t/ctype_ujis_ucs2.test:419
update t1 set name='U+305C HIRAGANA LETTER ZE' where ujis=0xA4BC;
--#
-- source: t/ctype_ujis_ucs2.test:420
update t1 set name='U+305D HIRAGANA LETTER SO' where ujis=0xA4BD;
--#
-- source: t/ctype_ujis_ucs2.test:421
update t1 set name='U+305E HIRAGANA LETTER ZO' where ujis=0xA4BE;
--#
-- source: t/ctype_ujis_ucs2.test:422
update t1 set name='U+305F HIRAGANA LETTER TA' where ujis=0xA4BF;
--#
-- source: t/ctype_ujis_ucs2.test:423
update t1 set name='U+3060 HIRAGANA LETTER DA' where ujis=0xA4C0;
--#
-- source: t/ctype_ujis_ucs2.test:424
update t1 set name='U+3061 HIRAGANA LETTER TI' where ujis=0xA4C1;
--#
-- source: t/ctype_ujis_ucs2.test:425
update t1 set name='U+3062 HIRAGANA LETTER DI' where ujis=0xA4C2;
--#
-- source: t/ctype_ujis_ucs2.test:426
update t1 set name='U+3063 HIRAGANA LETTER SMALL TU' where ujis=0xA4C3;
--#
-- source: t/ctype_ujis_ucs2.test:427
update t1 set name='U+3064 HIRAGANA LETTER TU' where ujis=0xA4C4;
--#
-- source: t/ctype_ujis_ucs2.test:428
update t1 set name='U+3065 HIRAGANA LETTER DU' where ujis=0xA4C5;
--#
-- source: t/ctype_ujis_ucs2.test:429
update t1 set name='U+3066 HIRAGANA LETTER TE' where ujis=0xA4C6;
--#
-- source: t/ctype_ujis_ucs2.test:430
update t1 set name='U+3067 HIRAGANA LETTER DE' where ujis=0xA4C7;
--#
-- source: t/ctype_ujis_ucs2.test:431
update t1 set name='U+3068 HIRAGANA LETTER TO' where ujis=0xA4C8;
--#
-- source: t/ctype_ujis_ucs2.test:432
update t1 set name='U+3069 HIRAGANA LETTER DO' where ujis=0xA4C9;
--#
-- source: t/ctype_ujis_ucs2.test:433
update t1 set name='U+306A HIRAGANA LETTER NA' where ujis=0xA4CA;
--#
-- source: t/ctype_ujis_ucs2.test:434
update t1 set name='U+306B HIRAGANA LETTER NI' where ujis=0xA4CB;
--#
-- source: t/ctype_ujis_ucs2.test:435
update t1 set name='U+306C HIRAGANA LETTER NU' where ujis=0xA4CC;
--#
-- source: t/ctype_ujis_ucs2.test:436
update t1 set name='U+306D HIRAGANA LETTER NE' where ujis=0xA4CD;
--#
-- source: t/ctype_ujis_ucs2.test:437
update t1 set name='U+306E HIRAGANA LETTER NO' where ujis=0xA4CE;
--#
-- source: t/ctype_ujis_ucs2.test:438
update t1 set name='U+306F HIRAGANA LETTER HA' where ujis=0xA4CF;
--#
-- source: t/ctype_ujis_ucs2.test:439
update t1 set name='U+3070 HIRAGANA LETTER BA' where ujis=0xA4D0;
--#
-- source: t/ctype_ujis_ucs2.test:440
update t1 set name='U+3071 HIRAGANA LETTER PA' where ujis=0xA4D1;
--#
-- source: t/ctype_ujis_ucs2.test:441
update t1 set name='U+3072 HIRAGANA LETTER HI' where ujis=0xA4D2;
--#
-- source: t/ctype_ujis_ucs2.test:442
update t1 set name='U+3073 HIRAGANA LETTER BI' where ujis=0xA4D3;
--#
-- source: t/ctype_ujis_ucs2.test:443
update t1 set name='U+3074 HIRAGANA LETTER PI' where ujis=0xA4D4;
--#
-- source: t/ctype_ujis_ucs2.test:444
update t1 set name='U+3075 HIRAGANA LETTER HU' where ujis=0xA4D5;
--#
-- source: t/ctype_ujis_ucs2.test:445
update t1 set name='U+3076 HIRAGANA LETTER BU' where ujis=0xA4D6;
--#
-- source: t/ctype_ujis_ucs2.test:446
update t1 set name='U+3077 HIRAGANA LETTER PU' where ujis=0xA4D7;
--#
-- source: t/ctype_ujis_ucs2.test:447
update t1 set name='U+3078 HIRAGANA LETTER HE' where ujis=0xA4D8;
--#
-- source: t/ctype_ujis_ucs2.test:448
update t1 set name='U+3079 HIRAGANA LETTER BE' where ujis=0xA4D9;
--#
-- source: t/ctype_ujis_ucs2.test:449
update t1 set name='U+307A HIRAGANA LETTER PE' where ujis=0xA4DA;
--#
-- source: t/ctype_ujis_ucs2.test:450
update t1 set name='U+307B HIRAGANA LETTER HO' where ujis=0xA4DB;
--#
-- source: t/ctype_ujis_ucs2.test:451
update t1 set name='U+307C HIRAGANA LETTER BO' where ujis=0xA4DC;
--#
-- source: t/ctype_ujis_ucs2.test:452
update t1 set name='U+307D HIRAGANA LETTER PO' where ujis=0xA4DD;
--#
-- source: t/ctype_ujis_ucs2.test:453
update t1 set name='U+307E HIRAGANA LETTER MA' where ujis=0xA4DE;
--#
-- source: t/ctype_ujis_ucs2.test:454
update t1 set name='U+307F HIRAGANA LETTER MI' where ujis=0xA4DF;
--#
-- source: t/ctype_ujis_ucs2.test:455
update t1 set name='U+3080 HIRAGANA LETTER MU' where ujis=0xA4E0;
--#
-- source: t/ctype_ujis_ucs2.test:456
update t1 set name='U+3081 HIRAGANA LETTER ME' where ujis=0xA4E1;
--#
-- source: t/ctype_ujis_ucs2.test:457
update t1 set name='U+3082 HIRAGANA LETTER MO' where ujis=0xA4E2;
--#
-- source: t/ctype_ujis_ucs2.test:458
update t1 set name='U+3083 HIRAGANA LETTER SMALL YA' where ujis=0xA4E3;
--#
-- source: t/ctype_ujis_ucs2.test:459
update t1 set name='U+3084 HIRAGANA LETTER YA' where ujis=0xA4E4;
--#
-- source: t/ctype_ujis_ucs2.test:460
update t1 set name='U+3085 HIRAGANA LETTER SMALL YU' where ujis=0xA4E5;
--#
-- source: t/ctype_ujis_ucs2.test:461
update t1 set name='U+3086 HIRAGANA LETTER YU' where ujis=0xA4E6;
--#
-- source: t/ctype_ujis_ucs2.test:462
update t1 set name='U+3087 HIRAGANA LETTER SMALL YO' where ujis=0xA4E7;
--#
-- source: t/ctype_ujis_ucs2.test:463
update t1 set name='U+3088 HIRAGANA LETTER YO' where ujis=0xA4E8;
--#
-- source: t/ctype_ujis_ucs2.test:464
update t1 set name='U+3089 HIRAGANA LETTER RA' where ujis=0xA4E9;
--#
-- source: t/ctype_ujis_ucs2.test:465
update t1 set name='U+308A HIRAGANA LETTER RI' where ujis=0xA4EA;
--#
-- source: t/ctype_ujis_ucs2.test:466
update t1 set name='U+308B HIRAGANA LETTER RU' where ujis=0xA4EB;
--#
-- source: t/ctype_ujis_ucs2.test:467
update t1 set name='U+308C HIRAGANA LETTER RE' where ujis=0xA4EC;
--#
-- source: t/ctype_ujis_ucs2.test:468
update t1 set name='U+308D HIRAGANA LETTER RO' where ujis=0xA4ED;
--#
-- source: t/ctype_ujis_ucs2.test:469
update t1 set name='U+308E HIRAGANA LETTER SMALL WA' where ujis=0xA4EE;
--#
-- source: t/ctype_ujis_ucs2.test:470
update t1 set name='U+308F HIRAGANA LETTER WA' where ujis=0xA4EF;
--#
-- source: t/ctype_ujis_ucs2.test:471
update t1 set name='U+3090 HIRAGANA LETTER WI' where ujis=0xA4F0;
--#
-- source: t/ctype_ujis_ucs2.test:472
update t1 set name='U+3091 HIRAGANA LETTER WE' where ujis=0xA4F1;
--#
-- source: t/ctype_ujis_ucs2.test:473
update t1 set name='U+3092 HIRAGANA LETTER WO' where ujis=0xA4F2;
--#
-- source: t/ctype_ujis_ucs2.test:474
update t1 set name='U+3093 HIRAGANA LETTER N' where ujis=0xA4F3;
--#
-- source: t/ctype_ujis_ucs2.test:475
update t1 set name='U+30A1 KATAKANA LETTER SMALL A' where ujis=0xA5A1;
--#
-- source: t/ctype_ujis_ucs2.test:476
update t1 set name='U+30A2 KATAKANA LETTER A' where ujis=0xA5A2;
--#
-- source: t/ctype_ujis_ucs2.test:477
update t1 set name='U+30A3 KATAKANA LETTER SMALL I' where ujis=0xA5A3;
--#
-- source: t/ctype_ujis_ucs2.test:478
update t1 set name='U+30A4 KATAKANA LETTER I' where ujis=0xA5A4;
--#
-- source: t/ctype_ujis_ucs2.test:479
update t1 set name='U+30A5 KATAKANA LETTER SMALL U' where ujis=0xA5A5;
--#
-- source: t/ctype_ujis_ucs2.test:480
update t1 set name='U+30A6 KATAKANA LETTER U' where ujis=0xA5A6;
--#
-- source: t/ctype_ujis_ucs2.test:481
update t1 set name='U+30A7 KATAKANA LETTER SMALL E' where ujis=0xA5A7;
--#
-- source: t/ctype_ujis_ucs2.test:482
update t1 set name='U+30A8 KATAKANA LETTER E' where ujis=0xA5A8;
--#
-- source: t/ctype_ujis_ucs2.test:483
update t1 set name='U+30A9 KATAKANA LETTER SMALL O' where ujis=0xA5A9;
--#
-- source: t/ctype_ujis_ucs2.test:484
update t1 set name='U+30AA KATAKANA LETTER O' where ujis=0xA5AA;
--#
-- source: t/ctype_ujis_ucs2.test:485
update t1 set name='U+30AB KATAKANA LETTER KA' where ujis=0xA5AB;
--#
-- source: t/ctype_ujis_ucs2.test:486
update t1 set name='U+30AC KATAKANA LETTER GA' where ujis=0xA5AC;
--#
-- source: t/ctype_ujis_ucs2.test:487
update t1 set name='U+30AD KATAKANA LETTER KI' where ujis=0xA5AD;
--#
-- source: t/ctype_ujis_ucs2.test:488
update t1 set name='U+30AE KATAKANA LETTER GI' where ujis=0xA5AE;
--#
-- source: t/ctype_ujis_ucs2.test:489
update t1 set name='U+30AF KATAKANA LETTER KU' where ujis=0xA5AF;
--#
-- source: t/ctype_ujis_ucs2.test:490
update t1 set name='U+30B0 KATAKANA LETTER GU' where ujis=0xA5B0;
--#
-- source: t/ctype_ujis_ucs2.test:491
update t1 set name='U+30B1 KATAKANA LETTER KE' where ujis=0xA5B1;
--#
-- source: t/ctype_ujis_ucs2.test:492
update t1 set name='U+30B2 KATAKANA LETTER GE' where ujis=0xA5B2;
--#
-- source: t/ctype_ujis_ucs2.test:493
update t1 set name='U+30B3 KATAKANA LETTER KO' where ujis=0xA5B3;
--#
-- source: t/ctype_ujis_ucs2.test:494
update t1 set name='U+30B4 KATAKANA LETTER GO' where ujis=0xA5B4;
--#
-- source: t/ctype_ujis_ucs2.test:495
update t1 set name='U+30B5 KATAKANA LETTER SA' where ujis=0xA5B5;
--#
-- source: t/ctype_ujis_ucs2.test:496
update t1 set name='U+30B6 KATAKANA LETTER ZA' where ujis=0xA5B6;
--#
-- source: t/ctype_ujis_ucs2.test:497
update t1 set name='U+30B7 KATAKANA LETTER SI' where ujis=0xA5B7;
--#
-- source: t/ctype_ujis_ucs2.test:498
update t1 set name='U+30B8 KATAKANA LETTER ZI' where ujis=0xA5B8;
--#
-- source: t/ctype_ujis_ucs2.test:499
update t1 set name='U+30B9 KATAKANA LETTER SU' where ujis=0xA5B9;
--#
-- source: t/ctype_ujis_ucs2.test:500
update t1 set name='U+30BA KATAKANA LETTER ZU' where ujis=0xA5BA;
--#
-- source: t/ctype_ujis_ucs2.test:501
update t1 set name='U+30BB KATAKANA LETTER SE' where ujis=0xA5BB;
--#
-- source: t/ctype_ujis_ucs2.test:502
update t1 set name='U+30BC KATAKANA LETTER ZE' where ujis=0xA5BC;
--#
-- source: t/ctype_ujis_ucs2.test:503
update t1 set name='U+30BD KATAKANA LETTER SO' where ujis=0xA5BD;
--#
-- source: t/ctype_ujis_ucs2.test:504
update t1 set name='U+30BE KATAKANA LETTER ZO' where ujis=0xA5BE;
--#
-- source: t/ctype_ujis_ucs2.test:505
update t1 set name='U+30BF KATAKANA LETTER TA' where ujis=0xA5BF;
--#
-- source: t/ctype_ujis_ucs2.test:506
update t1 set name='U+30C0 KATAKANA LETTER DA' where ujis=0xA5C0;
--#
-- source: t/ctype_ujis_ucs2.test:507
update t1 set name='U+30C1 KATAKANA LETTER TI' where ujis=0xA5C1;
--#
-- source: t/ctype_ujis_ucs2.test:508
update t1 set name='U+30C2 KATAKANA LETTER DI' where ujis=0xA5C2;
--#
-- source: t/ctype_ujis_ucs2.test:509
update t1 set name='U+30C3 KATAKANA LETTER SMALL TU' where ujis=0xA5C3;
--#
-- source: t/ctype_ujis_ucs2.test:510
update t1 set name='U+30C4 KATAKANA LETTER TU' where ujis=0xA5C4;
--#
-- source: t/ctype_ujis_ucs2.test:511
update t1 set name='U+30C5 KATAKANA LETTER DU' where ujis=0xA5C5;
--#
-- source: t/ctype_ujis_ucs2.test:512
update t1 set name='U+30C6 KATAKANA LETTER TE' where ujis=0xA5C6;
--#
-- source: t/ctype_ujis_ucs2.test:513
update t1 set name='U+30C7 KATAKANA LETTER DE' where ujis=0xA5C7;
--#
-- source: t/ctype_ujis_ucs2.test:514
update t1 set name='U+30C8 KATAKANA LETTER TO' where ujis=0xA5C8;
--#
-- source: t/ctype_ujis_ucs2.test:515
update t1 set name='U+30C9 KATAKANA LETTER DO' where ujis=0xA5C9;
--#
-- source: t/ctype_ujis_ucs2.test:516
update t1 set name='U+30CA KATAKANA LETTER NA' where ujis=0xA5CA;
--#
-- source: t/ctype_ujis_ucs2.test:517
update t1 set name='U+30CB KATAKANA LETTER NI' where ujis=0xA5CB;
--#
-- source: t/ctype_ujis_ucs2.test:518
update t1 set name='U+30CC KATAKANA LETTER NU' where ujis=0xA5CC;
--#
-- source: t/ctype_ujis_ucs2.test:519
update t1 set name='U+30CD KATAKANA LETTER NE' where ujis=0xA5CD;
--#
-- source: t/ctype_ujis_ucs2.test:520
update t1 set name='U+30CE KATAKANA LETTER NO' where ujis=0xA5CE;
--#
-- source: t/ctype_ujis_ucs2.test:521
update t1 set name='U+30CF KATAKANA LETTER HA' where ujis=0xA5CF;
--#
-- source: t/ctype_ujis_ucs2.test:522
update t1 set name='U+30D0 KATAKANA LETTER BA' where ujis=0xA5D0;
--#
-- source: t/ctype_ujis_ucs2.test:523
update t1 set name='U+30D1 KATAKANA LETTER PA' where ujis=0xA5D1;
--#
-- source: t/ctype_ujis_ucs2.test:524
update t1 set name='U+30D2 KATAKANA LETTER HI' where ujis=0xA5D2;
--#
-- source: t/ctype_ujis_ucs2.test:525
update t1 set name='U+30D3 KATAKANA LETTER BI' where ujis=0xA5D3;
--#
-- source: t/ctype_ujis_ucs2.test:526
update t1 set name='U+30D4 KATAKANA LETTER PI' where ujis=0xA5D4;
--#
-- source: t/ctype_ujis_ucs2.test:527
update t1 set name='U+30D5 KATAKANA LETTER HU' where ujis=0xA5D5;
--#
-- source: t/ctype_ujis_ucs2.test:528
update t1 set name='U+30D6 KATAKANA LETTER BU' where ujis=0xA5D6;
--#
-- source: t/ctype_ujis_ucs2.test:529
update t1 set name='U+30D7 KATAKANA LETTER PU' where ujis=0xA5D7;
--#
-- source: t/ctype_ujis_ucs2.test:530
update t1 set name='U+30D8 KATAKANA LETTER HE' where ujis=0xA5D8;
--#
-- source: t/ctype_ujis_ucs2.test:531
update t1 set name='U+30D9 KATAKANA LETTER BE' where ujis=0xA5D9;
--#
-- source: t/ctype_ujis_ucs2.test:532
update t1 set name='U+30DA KATAKANA LETTER PE' where ujis=0xA5DA;
--#
-- source: t/ctype_ujis_ucs2.test:533
update t1 set name='U+30DB KATAKANA LETTER HO' where ujis=0xA5DB;
--#
-- source: t/ctype_ujis_ucs2.test:534
update t1 set name='U+30DC KATAKANA LETTER BO' where ujis=0xA5DC;
--#
-- source: t/ctype_ujis_ucs2.test:535
update t1 set name='U+30DD KATAKANA LETTER PO' where ujis=0xA5DD;
--#
-- source: t/ctype_ujis_ucs2.test:536
update t1 set name='U+30DE KATAKANA LETTER MA' where ujis=0xA5DE;
--#
-- source: t/ctype_ujis_ucs2.test:537
update t1 set name='U+30DF KATAKANA LETTER MI' where ujis=0xA5DF;
--#
-- source: t/ctype_ujis_ucs2.test:538
update t1 set name='U+30E0 KATAKANA LETTER MU' where ujis=0xA5E0;
--#
-- source: t/ctype_ujis_ucs2.test:539
update t1 set name='U+30E1 KATAKANA LETTER ME' where ujis=0xA5E1;
--#
-- source: t/ctype_ujis_ucs2.test:540
update t1 set name='U+30E2 KATAKANA LETTER MO' where ujis=0xA5E2;
--#
-- source: t/ctype_ujis_ucs2.test:541
update t1 set name='U+30E3 KATAKANA LETTER SMALL YA' where ujis=0xA5E3;
--#
-- source: t/ctype_ujis_ucs2.test:542
update t1 set name='U+30E4 KATAKANA LETTER YA' where ujis=0xA5E4;
--#
-- source: t/ctype_ujis_ucs2.test:543
update t1 set name='U+30E5 KATAKANA LETTER SMALL YU' where ujis=0xA5E5;
--#
-- source: t/ctype_ujis_ucs2.test:544
update t1 set name='U+30E6 KATAKANA LETTER YU' where ujis=0xA5E6;
--#
-- source: t/ctype_ujis_ucs2.test:545
update t1 set name='U+30E7 KATAKANA LETTER SMALL YO' where ujis=0xA5E7;
--#
-- source: t/ctype_ujis_ucs2.test:546
update t1 set name='U+30E8 KATAKANA LETTER YO' where ujis=0xA5E8;
--#
-- source: t/ctype_ujis_ucs2.test:547
update t1 set name='U+30E9 KATAKANA LETTER RA' where ujis=0xA5E9;
--#
-- source: t/ctype_ujis_ucs2.test:548
update t1 set name='U+30EA KATAKANA LETTER RI' where ujis=0xA5EA;
--#
-- source: t/ctype_ujis_ucs2.test:549
update t1 set name='U+30EB KATAKANA LETTER RU' where ujis=0xA5EB;
--#
-- source: t/ctype_ujis_ucs2.test:550
update t1 set name='U+30EC KATAKANA LETTER RE' where ujis=0xA5EC;
--#
-- source: t/ctype_ujis_ucs2.test:551
update t1 set name='U+30ED KATAKANA LETTER RO' where ujis=0xA5ED;
--#
-- source: t/ctype_ujis_ucs2.test:552
update t1 set name='U+30EE KATAKANA LETTER SMALL WA' where ujis=0xA5EE;
--#
-- source: t/ctype_ujis_ucs2.test:553
update t1 set name='U+30EF KATAKANA LETTER WA' where ujis=0xA5EF;
--#
-- source: t/ctype_ujis_ucs2.test:554
update t1 set name='U+30F0 KATAKANA LETTER WI' where ujis=0xA5F0;
--#
-- source: t/ctype_ujis_ucs2.test:555
update t1 set name='U+30F1 KATAKANA LETTER WE' where ujis=0xA5F1;
--#
-- source: t/ctype_ujis_ucs2.test:556
update t1 set name='U+30F2 KATAKANA LETTER WO' where ujis=0xA5F2;
--#
-- source: t/ctype_ujis_ucs2.test:557
update t1 set name='U+30F3 KATAKANA LETTER N' where ujis=0xA5F3;
--#
-- source: t/ctype_ujis_ucs2.test:558
update t1 set name='U+30F4 KATAKANA LETTER VU' where ujis=0xA5F4;
--#
-- source: t/ctype_ujis_ucs2.test:559
update t1 set name='U+30F5 KATAKANA LETTER SMALL KA' where ujis=0xA5F5;
--#
-- source: t/ctype_ujis_ucs2.test:560
update t1 set name='U+30F6 KATAKANA LETTER SMALL KE' where ujis=0xA5F6;
--#
-- source: t/ctype_ujis_ucs2.test:561
update t1 set name='U+0391 GREEK CAPITAL LETTER ALPHA' where ujis=0xA6A1;
--#
-- source: t/ctype_ujis_ucs2.test:562
update t1 set name='U+0392 GREEK CAPITAL LETTER BETA' where ujis=0xA6A2;
--#
-- source: t/ctype_ujis_ucs2.test:563
update t1 set name='U+0393 GREEK CAPITAL LETTER GAMMA' where ujis=0xA6A3;
--#
-- source: t/ctype_ujis_ucs2.test:564
update t1 set name='U+0394 GREEK CAPITAL LETTER DELTA' where ujis=0xA6A4;
--#
-- source: t/ctype_ujis_ucs2.test:565
update t1 set name='U+0395 GREEK CAPITAL LETTER EPSILON' where ujis=0xA6A5;
--#
-- source: t/ctype_ujis_ucs2.test:566
update t1 set name='U+0396 GREEK CAPITAL LETTER ZETA' where ujis=0xA6A6;
--#
-- source: t/ctype_ujis_ucs2.test:567
update t1 set name='U+0397 GREEK CAPITAL LETTER ETA' where ujis=0xA6A7;
--#
-- source: t/ctype_ujis_ucs2.test:568
update t1 set name='U+0398 GREEK CAPITAL LETTER THETA' where ujis=0xA6A8;
--#
-- source: t/ctype_ujis_ucs2.test:569
update t1 set name='U+0399 GREEK CAPITAL LETTER IOTA' where ujis=0xA6A9;
--#
-- source: t/ctype_ujis_ucs2.test:570
update t1 set name='U+039A GREEK CAPITAL LETTER KAPPA' where ujis=0xA6AA;
--#
-- source: t/ctype_ujis_ucs2.test:571
update t1 set name='U+039B GREEK CAPITAL LETTER LAMDA' where ujis=0xA6AB;
--#
-- source: t/ctype_ujis_ucs2.test:572
update t1 set name='U+039C GREEK CAPITAL LETTER MU' where ujis=0xA6AC;
--#
-- source: t/ctype_ujis_ucs2.test:573
update t1 set name='U+039D GREEK CAPITAL LETTER NU' where ujis=0xA6AD;
--#
-- source: t/ctype_ujis_ucs2.test:574
update t1 set name='U+039E GREEK CAPITAL LETTER XI' where ujis=0xA6AE;
--#
-- source: t/ctype_ujis_ucs2.test:575
update t1 set name='U+039F GREEK CAPITAL LETTER OMICRON' where ujis=0xA6AF;
--#
-- source: t/ctype_ujis_ucs2.test:576
update t1 set name='U+03A0 GREEK CAPITAL LETTER PI' where ujis=0xA6B0;
--#
-- source: t/ctype_ujis_ucs2.test:577
update t1 set name='U+03A1 GREEK CAPITAL LETTER RHO' where ujis=0xA6B1;
--#
-- source: t/ctype_ujis_ucs2.test:578
update t1 set name='U+03A3 GREEK CAPITAL LETTER SIGMA' where ujis=0xA6B2;
--#
-- source: t/ctype_ujis_ucs2.test:579
update t1 set name='U+03A4 GREEK CAPITAL LETTER TAU' where ujis=0xA6B3;
--#
-- source: t/ctype_ujis_ucs2.test:580
update t1 set name='U+03A5 GREEK CAPITAL LETTER UPSILON' where ujis=0xA6B4;
--#
-- source: t/ctype_ujis_ucs2.test:581
update t1 set name='U+03A6 GREEK CAPITAL LETTER PHI' where ujis=0xA6B5;
--#
-- source: t/ctype_ujis_ucs2.test:582
update t1 set name='U+03A7 GREEK CAPITAL LETTER CHI' where ujis=0xA6B6;
--#
-- source: t/ctype_ujis_ucs2.test:583
update t1 set name='U+03A8 GREEK CAPITAL LETTER PSI' where ujis=0xA6B7;
--#
-- source: t/ctype_ujis_ucs2.test:584
update t1 set name='U+03A9 GREEK CAPITAL LETTER OMEGA' where ujis=0xA6B8;
--#
-- source: t/ctype_ujis_ucs2.test:585
update t1 set name='U+03B1 GREEK SMALL LETTER ALPHA' where ujis=0xA6C1;
--#
-- source: t/ctype_ujis_ucs2.test:586
update t1 set name='U+03B2 GREEK SMALL LETTER BETA' where ujis=0xA6C2;
--#
-- source: t/ctype_ujis_ucs2.test:587
update t1 set name='U+03B3 GREEK SMALL LETTER GAMMA' where ujis=0xA6C3;
--#
-- source: t/ctype_ujis_ucs2.test:588
update t1 set name='U+03B4 GREEK SMALL LETTER DELTA' where ujis=0xA6C4;
--#
-- source: t/ctype_ujis_ucs2.test:589
update t1 set name='U+03B5 GREEK SMALL LETTER EPSILON' where ujis=0xA6C5;
--#
-- source: t/ctype_ujis_ucs2.test:590
update t1 set name='U+03B6 GREEK SMALL LETTER ZETA' where ujis=0xA6C6;
--#
-- source: t/ctype_ujis_ucs2.test:591
update t1 set name='U+03B7 GREEK SMALL LETTER ETA' where ujis=0xA6C7;
--#
-- source: t/ctype_ujis_ucs2.test:592
update t1 set name='U+03B8 GREEK SMALL LETTER THETA' where ujis=0xA6C8;
--#
-- source: t/ctype_ujis_ucs2.test:593
update t1 set name='U+03B9 GREEK SMALL LETTER IOTA' where ujis=0xA6C9;
--#
-- source: t/ctype_ujis_ucs2.test:594
update t1 set name='U+03BA GREEK SMALL LETTER KAPPA' where ujis=0xA6CA;
--#
-- source: t/ctype_ujis_ucs2.test:595
update t1 set name='U+03BB GREEK SMALL LETTER LAMDA' where ujis=0xA6CB;
--#
-- source: t/ctype_ujis_ucs2.test:596
update t1 set name='U+03BC GREEK SMALL LETTER MU' where ujis=0xA6CC;
--#
-- source: t/ctype_ujis_ucs2.test:597
update t1 set name='U+03BD GREEK SMALL LETTER NU' where ujis=0xA6CD;
--#
-- source: t/ctype_ujis_ucs2.test:598
update t1 set name='U+03BE GREEK SMALL LETTER XI' where ujis=0xA6CE;
--#
-- source: t/ctype_ujis_ucs2.test:599
update t1 set name='U+03BF GREEK SMALL LETTER OMICRON' where ujis=0xA6CF;
--#
-- source: t/ctype_ujis_ucs2.test:600
update t1 set name='U+03C0 GREEK SMALL LETTER PI' where ujis=0xA6D0;
--#
-- source: t/ctype_ujis_ucs2.test:601
update t1 set name='U+03C1 GREEK SMALL LETTER RHO' where ujis=0xA6D1;
--#
-- source: t/ctype_ujis_ucs2.test:602
update t1 set name='U+03C3 GREEK SMALL LETTER SIGMA' where ujis=0xA6D2;
--#
-- source: t/ctype_ujis_ucs2.test:603
update t1 set name='U+03C4 GREEK SMALL LETTER TAU' where ujis=0xA6D3;
--#
-- source: t/ctype_ujis_ucs2.test:604
update t1 set name='U+03C5 GREEK SMALL LETTER UPSILON' where ujis=0xA6D4;
--#
-- source: t/ctype_ujis_ucs2.test:605
update t1 set name='U+03C6 GREEK SMALL LETTER PHI' where ujis=0xA6D5;
--#
-- source: t/ctype_ujis_ucs2.test:606
update t1 set name='U+03C7 GREEK SMALL LETTER CHI' where ujis=0xA6D6;
--#
-- source: t/ctype_ujis_ucs2.test:607
update t1 set name='U+03C8 GREEK SMALL LETTER PSI' where ujis=0xA6D7;
--#
-- source: t/ctype_ujis_ucs2.test:608
update t1 set name='U+03C9 GREEK SMALL LETTER OMEGA' where ujis=0xA6D8;
--#
-- source: t/ctype_ujis_ucs2.test:609
update t1 set name='U+0410 CYRILLIC CAPITAL LETTER A' where ujis=0xA7A1;
--#
-- source: t/ctype_ujis_ucs2.test:610
update t1 set name='U+0411 CYRILLIC CAPITAL LETTER BE' where ujis=0xA7A2;
--#
-- source: t/ctype_ujis_ucs2.test:611
update t1 set name='U+0412 CYRILLIC CAPITAL LETTER VE' where ujis=0xA7A3;
--#
-- source: t/ctype_ujis_ucs2.test:612
update t1 set name='U+0413 CYRILLIC CAPITAL LETTER GHE' where ujis=0xA7A4;
--#
-- source: t/ctype_ujis_ucs2.test:613
update t1 set name='U+0414 CYRILLIC CAPITAL LETTER DE' where ujis=0xA7A5;
--#
-- source: t/ctype_ujis_ucs2.test:614
update t1 set name='U+0415 CYRILLIC CAPITAL LETTER IE' where ujis=0xA7A6;
--#
-- source: t/ctype_ujis_ucs2.test:615
update t1 set name='U+0401 CYRILLIC CAPITAL LETTER IO' where ujis=0xA7A7;
--#
-- source: t/ctype_ujis_ucs2.test:616
update t1 set name='U+0416 CYRILLIC CAPITAL LETTER ZHE' where ujis=0xA7A8;
--#
-- source: t/ctype_ujis_ucs2.test:617
update t1 set name='U+0417 CYRILLIC CAPITAL LETTER ZE' where ujis=0xA7A9;
--#
-- source: t/ctype_ujis_ucs2.test:618
update t1 set name='U+0418 CYRILLIC CAPITAL LETTER I' where ujis=0xA7AA;
--#
-- source: t/ctype_ujis_ucs2.test:619
update t1 set name='U+0419 CYRILLIC CAPITAL LETTER SHORT I' where ujis=0xA7AB;
--#
-- source: t/ctype_ujis_ucs2.test:620
update t1 set name='U+041A CYRILLIC CAPITAL LETTER KA' where ujis=0xA7AC;
--#
-- source: t/ctype_ujis_ucs2.test:621
update t1 set name='U+041B CYRILLIC CAPITAL LETTER EL' where ujis=0xA7AD;
--#
-- source: t/ctype_ujis_ucs2.test:622
update t1 set name='U+041C CYRILLIC CAPITAL LETTER EM' where ujis=0xA7AE;
--#
-- source: t/ctype_ujis_ucs2.test:623
update t1 set name='U+041D CYRILLIC CAPITAL LETTER EN' where ujis=0xA7AF;
--#
-- source: t/ctype_ujis_ucs2.test:624
update t1 set name='U+041E CYRILLIC CAPITAL LETTER O' where ujis=0xA7B0;
--#
-- source: t/ctype_ujis_ucs2.test:625
update t1 set name='U+041F CYRILLIC CAPITAL LETTER PE' where ujis=0xA7B1;
--#
-- source: t/ctype_ujis_ucs2.test:626
update t1 set name='U+0420 CYRILLIC CAPITAL LETTER ER' where ujis=0xA7B2;
--#
-- source: t/ctype_ujis_ucs2.test:627
update t1 set name='U+0421 CYRILLIC CAPITAL LETTER ES' where ujis=0xA7B3;
--#
-- source: t/ctype_ujis_ucs2.test:628
update t1 set name='U+0422 CYRILLIC CAPITAL LETTER TE' where ujis=0xA7B4;
--#
-- source: t/ctype_ujis_ucs2.test:629
update t1 set name='U+0423 CYRILLIC CAPITAL LETTER U' where ujis=0xA7B5;
--#
-- source: t/ctype_ujis_ucs2.test:630
update t1 set name='U+0424 CYRILLIC CAPITAL LETTER EF' where ujis=0xA7B6;
--#
-- source: t/ctype_ujis_ucs2.test:631
update t1 set name='U+0425 CYRILLIC CAPITAL LETTER HA' where ujis=0xA7B7;
--#
-- source: t/ctype_ujis_ucs2.test:632
update t1 set name='U+0426 CYRILLIC CAPITAL LETTER TSE' where ujis=0xA7B8;
--#
-- source: t/ctype_ujis_ucs2.test:633
update t1 set name='U+0427 CYRILLIC CAPITAL LETTER CHE' where ujis=0xA7B9;
--#
-- source: t/ctype_ujis_ucs2.test:634
update t1 set name='U+0428 CYRILLIC CAPITAL LETTER SHA' where ujis=0xA7BA;
--#
-- source: t/ctype_ujis_ucs2.test:635
update t1 set name='U+0429 CYRILLIC CAPITAL LETTER SHCHA' where ujis=0xA7BB;
--#
-- source: t/ctype_ujis_ucs2.test:636
update t1 set name='U+042A CYRILLIC CAPITAL LETTER HARD SIGN' where ujis=0xA7BC;
--#
-- source: t/ctype_ujis_ucs2.test:637
update t1 set name='U+042B CYRILLIC CAPITAL LETTER YERU' where ujis=0xA7BD;
--#
-- source: t/ctype_ujis_ucs2.test:638
update t1 set name='U+042C CYRILLIC CAPITAL LETTER SOFT SIGN' where ujis=0xA7BE;
--#
-- source: t/ctype_ujis_ucs2.test:639
update t1 set name='U+042D CYRILLIC CAPITAL LETTER E' where ujis=0xA7BF;
--#
-- source: t/ctype_ujis_ucs2.test:640
update t1 set name='U+042E CYRILLIC CAPITAL LETTER YU' where ujis=0xA7C0;
--#
-- source: t/ctype_ujis_ucs2.test:641
update t1 set name='U+042F CYRILLIC CAPITAL LETTER YA' where ujis=0xA7C1;
--#
-- source: t/ctype_ujis_ucs2.test:642
update t1 set name='U+0430 CYRILLIC SMALL LETTER A' where ujis=0xA7D1;
--#
-- source: t/ctype_ujis_ucs2.test:643
update t1 set name='U+0431 CYRILLIC SMALL LETTER BE' where ujis=0xA7D2;
--#
-- source: t/ctype_ujis_ucs2.test:644
update t1 set name='U+0432 CYRILLIC SMALL LETTER VE' where ujis=0xA7D3;
--#
-- source: t/ctype_ujis_ucs2.test:645
update t1 set name='U+0433 CYRILLIC SMALL LETTER GHE' where ujis=0xA7D4;
--#
-- source: t/ctype_ujis_ucs2.test:646
update t1 set name='U+0434 CYRILLIC SMALL LETTER DE' where ujis=0xA7D5;
--#
-- source: t/ctype_ujis_ucs2.test:647
update t1 set name='U+0435 CYRILLIC SMALL LETTER IE' where ujis=0xA7D6;
--#
-- source: t/ctype_ujis_ucs2.test:648
update t1 set name='U+0451 CYRILLIC SMALL LETTER IO' where ujis=0xA7D7;
--#
-- source: t/ctype_ujis_ucs2.test:649
update t1 set name='U+0436 CYRILLIC SMALL LETTER ZHE' where ujis=0xA7D8;
--#
-- source: t/ctype_ujis_ucs2.test:650
update t1 set name='U+0437 CYRILLIC SMALL LETTER ZE' where ujis=0xA7D9;
--#
-- source: t/ctype_ujis_ucs2.test:651
update t1 set name='U+0438 CYRILLIC SMALL LETTER I' where ujis=0xA7DA;
--#
-- source: t/ctype_ujis_ucs2.test:652
update t1 set name='U+0439 CYRILLIC SMALL LETTER SHORT I' where ujis=0xA7DB;
--#
-- source: t/ctype_ujis_ucs2.test:653
update t1 set name='U+043A CYRILLIC SMALL LETTER KA' where ujis=0xA7DC;
--#
-- source: t/ctype_ujis_ucs2.test:654
update t1 set name='U+043B CYRILLIC SMALL LETTER EL' where ujis=0xA7DD;
--#
-- source: t/ctype_ujis_ucs2.test:655
update t1 set name='U+043C CYRILLIC SMALL LETTER EM' where ujis=0xA7DE;
--#
-- source: t/ctype_ujis_ucs2.test:656
update t1 set name='U+043D CYRILLIC SMALL LETTER EN' where ujis=0xA7DF;
--#
-- source: t/ctype_ujis_ucs2.test:657
update t1 set name='U+043E CYRILLIC SMALL LETTER O' where ujis=0xA7E0;
--#
-- source: t/ctype_ujis_ucs2.test:658
update t1 set name='U+043F CYRILLIC SMALL LETTER PE' where ujis=0xA7E1;
--#
-- source: t/ctype_ujis_ucs2.test:659
update t1 set name='U+0440 CYRILLIC SMALL LETTER ER' where ujis=0xA7E2;
--#
-- source: t/ctype_ujis_ucs2.test:660
update t1 set name='U+0441 CYRILLIC SMALL LETTER ES' where ujis=0xA7E3;
--#
-- source: t/ctype_ujis_ucs2.test:661
update t1 set name='U+0442 CYRILLIC SMALL LETTER TE' where ujis=0xA7E4;
--#
-- source: t/ctype_ujis_ucs2.test:662
update t1 set name='U+0443 CYRILLIC SMALL LETTER U' where ujis=0xA7E5;
--#
-- source: t/ctype_ujis_ucs2.test:663
update t1 set name='U+0444 CYRILLIC SMALL LETTER EF' where ujis=0xA7E6;
--#
-- source: t/ctype_ujis_ucs2.test:664
update t1 set name='U+0445 CYRILLIC SMALL LETTER HA' where ujis=0xA7E7;
--#
-- source: t/ctype_ujis_ucs2.test:665
update t1 set name='U+0446 CYRILLIC SMALL LETTER TSE' where ujis=0xA7E8;
--#
-- source: t/ctype_ujis_ucs2.test:666
update t1 set name='U+0447 CYRILLIC SMALL LETTER CHE' where ujis=0xA7E9;
--#
-- source: t/ctype_ujis_ucs2.test:667
update t1 set name='U+0448 CYRILLIC SMALL LETTER SHA' where ujis=0xA7EA;
--#
-- source: t/ctype_ujis_ucs2.test:668
update t1 set name='U+0449 CYRILLIC SMALL LETTER SHCHA' where ujis=0xA7EB;
--#
-- source: t/ctype_ujis_ucs2.test:669
update t1 set name='U+044A CYRILLIC SMALL LETTER HARD SIGN' where ujis=0xA7EC;
--#
-- source: t/ctype_ujis_ucs2.test:670
update t1 set name='U+044B CYRILLIC SMALL LETTER YERU' where ujis=0xA7ED;
--#
-- source: t/ctype_ujis_ucs2.test:671
update t1 set name='U+044C CYRILLIC SMALL LETTER SOFT SIGN' where ujis=0xA7EE;
--#
-- source: t/ctype_ujis_ucs2.test:672
update t1 set name='U+044D CYRILLIC SMALL LETTER E' where ujis=0xA7EF;
--#
-- source: t/ctype_ujis_ucs2.test:673
update t1 set name='U+044E CYRILLIC SMALL LETTER YU' where ujis=0xA7F0;
--#
-- source: t/ctype_ujis_ucs2.test:674
update t1 set name='U+044F CYRILLIC SMALL LETTER YA' where ujis=0xA7F1;
--#
-- source: t/ctype_ujis_ucs2.test:675
update t1 set name='U+2500 BOX DRAWINGS LIGHT HORIZONTAL' where ujis=0xA8A1;
--#
-- source: t/ctype_ujis_ucs2.test:676
update t1 set name='U+2502 BOX DRAWINGS LIGHT VERTICAL' where ujis=0xA8A2;
--#
-- source: t/ctype_ujis_ucs2.test:677
update t1 set name='U+250C BOX DRAWINGS LIGHT DOWN AND RIGHT' where ujis=0xA8A3;
--#
-- source: t/ctype_ujis_ucs2.test:678
update t1 set name='U+2510 BOX DRAWINGS LIGHT DOWN AND LEFT' where ujis=0xA8A4;
--#
-- source: t/ctype_ujis_ucs2.test:679
update t1 set name='U+2518 BOX DRAWINGS LIGHT UP AND LEFT' where ujis=0xA8A5;
--#
-- source: t/ctype_ujis_ucs2.test:680
update t1 set name='U+2514 BOX DRAWINGS LIGHT UP AND RIGHT' where ujis=0xA8A6;
--#
-- source: t/ctype_ujis_ucs2.test:681
update t1 set name='U+251C BOX DRAWINGS LIGHT VERTICAL AND RIGHT' where ujis=0xA8A7;
--#
-- source: t/ctype_ujis_ucs2.test:682
update t1 set name='U+252C BOX DRAWINGS LIGHT DOWN AND HORIZONTAL' where ujis=0xA8A8;
--#
-- source: t/ctype_ujis_ucs2.test:683
update t1 set name='U+2524 BOX DRAWINGS LIGHT VERTICAL AND LEFT' where ujis=0xA8A9;
--#
-- source: t/ctype_ujis_ucs2.test:684
update t1 set name='U+2534 BOX DRAWINGS LIGHT UP AND HORIZONTAL' where ujis=0xA8AA;
--#
-- source: t/ctype_ujis_ucs2.test:685
update t1 set name='U+253C BOX DRAWINGS LIGHT VERTICAL AND HORIZONTAL' where ujis=0xA8AB;
--#
-- source: t/ctype_ujis_ucs2.test:686
update t1 set name='U+2501 BOX DRAWINGS HEAVY HORIZONTAL' where ujis=0xA8AC;
--#
-- source: t/ctype_ujis_ucs2.test:687
update t1 set name='U+2503 BOX DRAWINGS HEAVY VERTICAL' where ujis=0xA8AD;
--#
-- source: t/ctype_ujis_ucs2.test:688
update t1 set name='U+250F BOX DRAWINGS HEAVY DOWN AND RIGHT' where ujis=0xA8AE;
--#
-- source: t/ctype_ujis_ucs2.test:689
update t1 set name='U+2513 BOX DRAWINGS HEAVY DOWN AND LEFT' where ujis=0xA8AF;
--#
-- source: t/ctype_ujis_ucs2.test:690
update t1 set name='U+251B BOX DRAWINGS HEAVY UP AND LEFT' where ujis=0xA8B0;
--#
-- source: t/ctype_ujis_ucs2.test:691
update t1 set name='U+2517 BOX DRAWINGS HEAVY UP AND RIGHT' where ujis=0xA8B1;
--#
-- source: t/ctype_ujis_ucs2.test:692
update t1 set name='U+2523 BOX DRAWINGS HEAVY VERTICAL AND RIGHT' where ujis=0xA8B2;
--#
-- source: t/ctype_ujis_ucs2.test:693
update t1 set name='U+2533 BOX DRAWINGS HEAVY DOWN AND HORIZONTAL' where ujis=0xA8B3;
--#
-- source: t/ctype_ujis_ucs2.test:694
update t1 set name='U+252B BOX DRAWINGS HEAVY VERTICAL AND LEFT' where ujis=0xA8B4;
--#
-- source: t/ctype_ujis_ucs2.test:695
update t1 set name='U+253B BOX DRAWINGS HEAVY UP AND HORIZONTAL' where ujis=0xA8B5;
--#
-- source: t/ctype_ujis_ucs2.test:696
update t1 set name='U+254B BOX DRAWINGS HEAVY VERTICAL AND HORIZONTAL' where ujis=0xA8B6;
--#
-- source: t/ctype_ujis_ucs2.test:697
update t1 set name='U+2520 BOX DRAWINGS VERTICAL HEAVY AND RIGHT LIGHT' where ujis=0xA8B7;
--#
-- source: t/ctype_ujis_ucs2.test:698
update t1 set name='U+252F BOX DRAWINGS DOWN LIGHT AND HORIZONTAL HEAVY' where ujis=0xA8B8;
--#
-- source: t/ctype_ujis_ucs2.test:699
update t1 set name='U+2528 BOX DRAWINGS VERTICAL HEAVY AND LEFT LIGHT' where ujis=0xA8B9;
--#
-- source: t/ctype_ujis_ucs2.test:700
update t1 set name='U+2537 BOX DRAWINGS UP LIGHT AND HORIZONTAL HEAVY' where ujis=0xA8BA;
--#
-- source: t/ctype_ujis_ucs2.test:701
update t1 set name='U+253F BOX DRAWINGS VERTICAL LIGHT AND HORIZONTAL HEAVY' where ujis=0xA8BB;
--#
-- source: t/ctype_ujis_ucs2.test:702
update t1 set name='U+251D BOX DRAWINGS VERTICAL LIGHT AND RIGHT HEAVY' where ujis=0xA8BC;
--#
-- source: t/ctype_ujis_ucs2.test:703
update t1 set name='U+2530 BOX DRAWINGS DOWN HEAVY AND HORIZONTAL LIGHT' where ujis=0xA8BD;
--#
-- source: t/ctype_ujis_ucs2.test:704
update t1 set name='U+2525 BOX DRAWINGS VERTICAL LIGHT AND LEFT HEAVY' where ujis=0xA8BE;
--#
-- source: t/ctype_ujis_ucs2.test:705
update t1 set name='U+2538 BOX DRAWINGS UP HEAVY AND HORIZONTAL LIGHT' where ujis=0xA8BF;
--#
-- source: t/ctype_ujis_ucs2.test:706
update t1 set name='U+2542 BOX DRAWINGS VERTICAL HEAVY AND HORIZONTAL LIGHT' where ujis=0xA8C0;
--#
-- source: t/ctype_ujis_ucs2.test:711
update t1 set name='<CJK>' where ujis >= 0xB0A1 AND ujis <= 0xBFFE;
--#
-- source: t/ctype_ujis_ucs2.test:716
update t1 set name='<CJK>' where ujis >= 0xC0A1 AND ujis <= 0xCEFE;
--#
-- source: t/ctype_ujis_ucs2.test:721
update t1 set name='U+84EE <CJK>' where ujis=0xCFA1;
--#
-- source: t/ctype_ujis_ucs2.test:722
update t1 set name='U+9023 <CJK>' where ujis=0xCFA2;
--#
-- source: t/ctype_ujis_ucs2.test:723
update t1 set name='U+932C <CJK>' where ujis=0xCFA3;
--#
-- source: t/ctype_ujis_ucs2.test:724
update t1 set name='U+5442 <CJK>' where ujis=0xCFA4;
--#
-- source: t/ctype_ujis_ucs2.test:725
update t1 set name='U+9B6F <CJK>' where ujis=0xCFA5;
--#
-- source: t/ctype_ujis_ucs2.test:726
update t1 set name='U+6AD3 <CJK>' where ujis=0xCFA6;
--#
-- source: t/ctype_ujis_ucs2.test:727
update t1 set name='U+7089 <CJK>' where ujis=0xCFA7;
--#
-- source: t/ctype_ujis_ucs2.test:728
update t1 set name='U+8CC2 <CJK>' where ujis=0xCFA8;
--#
-- source: t/ctype_ujis_ucs2.test:729
update t1 set name='U+8DEF <CJK>' where ujis=0xCFA9;
--#
-- source: t/ctype_ujis_ucs2.test:730
update t1 set name='U+9732 <CJK>' where ujis=0xCFAA;
--#
-- source: t/ctype_ujis_ucs2.test:731
update t1 set name='U+52B4 <CJK>' where ujis=0xCFAB;
--#
-- source: t/ctype_ujis_ucs2.test:732
update t1 set name='U+5A41 <CJK>' where ujis=0xCFAC;
--#
-- source: t/ctype_ujis_ucs2.test:733
update t1 set name='U+5ECA <CJK>' where ujis=0xCFAD;
--#
-- source: t/ctype_ujis_ucs2.test:734
update t1 set name='U+5F04 <CJK>' where ujis=0xCFAE;
--#
-- source: t/ctype_ujis_ucs2.test:735
update t1 set name='U+6717 <CJK>' where ujis=0xCFAF;
--#
-- source: t/ctype_ujis_ucs2.test:736
update t1 set name='U+697C <CJK>' where ujis=0xCFB0;
--#
-- source: t/ctype_ujis_ucs2.test:737
update t1 set name='U+6994 <CJK>' where ujis=0xCFB1;
--#
-- source: t/ctype_ujis_ucs2.test:738
update t1 set name='U+6D6A <CJK>' where ujis=0xCFB2;
--#
-- source: t/ctype_ujis_ucs2.test:739
update t1 set name='U+6F0F <CJK>' where ujis=0xCFB3;
--#
-- source: t/ctype_ujis_ucs2.test:740
update t1 set name='U+7262 <CJK>' where ujis=0xCFB4;
--#
-- source: t/ctype_ujis_ucs2.test:741
update t1 set name='U+72FC <CJK>' where ujis=0xCFB5;
--#
-- source: t/ctype_ujis_ucs2.test:742
update t1 set name='U+7BED <CJK>' where ujis=0xCFB6;
--#
-- source: t/ctype_ujis_ucs2.test:743
update t1 set name='U+8001 <CJK>' where ujis=0xCFB7;
--#
-- source: t/ctype_ujis_ucs2.test:744
update t1 set name='U+807E <CJK>' where ujis=0xCFB8;
--#
-- source: t/ctype_ujis_ucs2.test:745
update t1 set name='U+874B <CJK>' where ujis=0xCFB9;
--#
-- source: t/ctype_ujis_ucs2.test:746
update t1 set name='U+90CE <CJK>' where ujis=0xCFBA;
--#
-- source: t/ctype_ujis_ucs2.test:747
update t1 set name='U+516D <CJK>' where ujis=0xCFBB;
--#
-- source: t/ctype_ujis_ucs2.test:748
update t1 set name='U+9E93 <CJK>' where ujis=0xCFBC;
--#
-- source: t/ctype_ujis_ucs2.test:749
update t1 set name='U+7984 <CJK>' where ujis=0xCFBD;
--#
-- source: t/ctype_ujis_ucs2.test:750
update t1 set name='U+808B <CJK>' where ujis=0xCFBE;
--#
-- source: t/ctype_ujis_ucs2.test:751
update t1 set name='U+9332 <CJK>' where ujis=0xCFBF;
--#
-- source: t/ctype_ujis_ucs2.test:752
update t1 set name='U+8AD6 <CJK>' where ujis=0xCFC0;
--#
-- source: t/ctype_ujis_ucs2.test:753
update t1 set name='U+502D <CJK>' where ujis=0xCFC1;
--#
-- source: t/ctype_ujis_ucs2.test:754
update t1 set name='U+548C <CJK>' where ujis=0xCFC2;
--#
-- source: t/ctype_ujis_ucs2.test:755
update t1 set name='U+8A71 <CJK>' where ujis=0xCFC3;
--#
-- source: t/ctype_ujis_ucs2.test:756
update t1 set name='U+6B6A <CJK>' where ujis=0xCFC4;
--#
-- source: t/ctype_ujis_ucs2.test:757
update t1 set name='U+8CC4 <CJK>' where ujis=0xCFC5;
--#
-- source: t/ctype_ujis_ucs2.test:758
update t1 set name='U+8107 <CJK>' where ujis=0xCFC6;
--#
-- source: t/ctype_ujis_ucs2.test:759
update t1 set name='U+60D1 <CJK>' where ujis=0xCFC7;
--#
-- source: t/ctype_ujis_ucs2.test:760
update t1 set name='U+67A0 <CJK>' where ujis=0xCFC8;
--#
-- source: t/ctype_ujis_ucs2.test:761
update t1 set name='U+9DF2 <CJK>' where ujis=0xCFC9;
--#
-- source: t/ctype_ujis_ucs2.test:762
update t1 set name='U+4E99 <CJK>' where ujis=0xCFCA;
--#
-- source: t/ctype_ujis_ucs2.test:763
update t1 set name='U+4E98 <CJK>' where ujis=0xCFCB;
--#
-- source: t/ctype_ujis_ucs2.test:764
update t1 set name='U+9C10 <CJK>' where ujis=0xCFCC;
--#
-- source: t/ctype_ujis_ucs2.test:765
update t1 set name='U+8A6B <CJK>' where ujis=0xCFCD;
--#
-- source: t/ctype_ujis_ucs2.test:766
update t1 set name='U+85C1 <CJK>' where ujis=0xCFCE;
--#
-- source: t/ctype_ujis_ucs2.test:767
update t1 set name='U+8568 <CJK>' where ujis=0xCFCF;
--#
-- source: t/ctype_ujis_ucs2.test:768
update t1 set name='U+6900 <CJK>' where ujis=0xCFD0;
--#
-- source: t/ctype_ujis_ucs2.test:769
update t1 set name='U+6E7E <CJK>' where ujis=0xCFD1;
--#
-- source: t/ctype_ujis_ucs2.test:770
update t1 set name='U+7897 <CJK>' where ujis=0xCFD2;
--#
-- source: t/ctype_ujis_ucs2.test:771
update t1 set name='U+8155 <CJK>' where ujis=0xCFD3;
--#
-- source: t/ctype_ujis_ucs2.test:776
update t1 set name='<CJK>' where ujis >= 0xD0A1 AND ujis <= 0xDFFE;
--#
-- source: t/ctype_ujis_ucs2.test:781
update t1 set name='<CJK>' where ujis >= 0xE0A1 AND ujis <= 0xEFFE;
--#
-- source: t/ctype_ujis_ucs2.test:786
update t1 set name='<CJK>' where ujis >= 0xF0A1 AND ujis <= 0xF3FE;
--#
-- source: t/ctype_ujis_ucs2.test:789
update t1 set name='U+582F <CJK>' where ujis=0xF4A1;
--#
-- source: t/ctype_ujis_ucs2.test:790
update t1 set name='U+69C7 <CJK>' where ujis=0xF4A2;
--#
-- source: t/ctype_ujis_ucs2.test:791
update t1 set name='U+9059 <CJK>' where ujis=0xF4A3;
--#
-- source: t/ctype_ujis_ucs2.test:792
update t1 set name='U+7464 <CJK>' where ujis=0xF4A4;
--#
-- source: t/ctype_ujis_ucs2.test:793
update t1 set name='U+51DC <CJK>' where ujis=0xF4A5;
--#
-- source: t/ctype_ujis_ucs2.test:794
update t1 set name='U+7199 <CJK>' where ujis=0xF4A6;
--#
-- source: t/ctype_ujis_ucs2.test:797
update t1 set name='User defined range #1' where ujis >= 0xF5A1 AND ujis <= 0xFEFE;
--#
-- source: t/ctype_ujis_ucs2.test:808
insert into t1 (ujis,name) values (0x8EA1,'U+FF61 HALFWIDTH IDEOGRAPHIC FULL STOP');
--#
-- source: t/ctype_ujis_ucs2.test:809
insert into t1 (ujis,name) values (0x8EA2,'U+FF62 HALFWIDTH LEFT CORNER BRACKET');
--#
-- source: t/ctype_ujis_ucs2.test:810
insert into t1 (ujis,name) values (0x8EA3,'U+FF63 HALFWIDTH RIGHT CORNER BRACKET');
--#
-- source: t/ctype_ujis_ucs2.test:811
insert into t1 (ujis,name) values (0x8EA4,'U+FF64 HALFWIDTH IDEOGRAPHIC COMMA');
--#
-- source: t/ctype_ujis_ucs2.test:812
insert into t1 (ujis,name) values (0x8EA5,'U+FF65 HALFWIDTH KATAKANA MIDDLE DOT');
--#
-- source: t/ctype_ujis_ucs2.test:813
insert into t1 (ujis,name) values (0x8EA6,'U+FF66 HALFWIDTH KATAKANA LETTER WO');
--#
-- source: t/ctype_ujis_ucs2.test:814
insert into t1 (ujis,name) values (0x8EA7,'U+FF67 HALFWIDTH KATAKANA LETTER SMALL A');
--#
-- source: t/ctype_ujis_ucs2.test:815
insert into t1 (ujis,name) values (0x8EA8,'U+FF68 HALFWIDTH KATAKANA LETTER SMALL I');
--#
-- source: t/ctype_ujis_ucs2.test:816
insert into t1 (ujis,name) values (0x8EA9,'U+FF69 HALFWIDTH KATAKANA LETTER SMALL U');
--#
-- source: t/ctype_ujis_ucs2.test:817
insert into t1 (ujis,name) values (0x8EAA,'U+FF6A HALFWIDTH KATAKANA LETTER SMALL E');
--#
-- source: t/ctype_ujis_ucs2.test:818
insert into t1 (ujis,name) values (0x8EAB,'U+FF6B HALFWIDTH KATAKANA LETTER SMALL O');
--#
-- source: t/ctype_ujis_ucs2.test:819
insert into t1 (ujis,name) values (0x8EAC,'U+FF6C HALFWIDTH KATAKANA LETTER SMALL YA');
--#
-- source: t/ctype_ujis_ucs2.test:820
insert into t1 (ujis,name) values (0x8EAD,'U+FF6D HALFWIDTH KATAKANA LETTER SMALL YU');
--#
-- source: t/ctype_ujis_ucs2.test:821
insert into t1 (ujis,name) values (0x8EAE,'U+FF6E HALFWIDTH KATAKANA LETTER SMALL YO');
--#
-- source: t/ctype_ujis_ucs2.test:822
insert into t1 (ujis,name) values (0x8EAF,'U+FF6F HALFWIDTH KATAKANA LETTER SMALL TU');
--#
-- source: t/ctype_ujis_ucs2.test:823
insert into t1 (ujis,name) values (0x8EB0,'U+FF70 HALFWIDTH KATAKANA-HIRAGANA PROLONGED SOUND MARK');
--#
-- source: t/ctype_ujis_ucs2.test:824
insert into t1 (ujis,name) values (0x8EB1,'U+FF71 HALFWIDTH KATAKANA LETTER A');
--#
-- source: t/ctype_ujis_ucs2.test:825
insert into t1 (ujis,name) values (0x8EB2,'U+FF72 HALFWIDTH KATAKANA LETTER I');
--#
-- source: t/ctype_ujis_ucs2.test:826
insert into t1 (ujis,name) values (0x8EB3,'U+FF73 HALFWIDTH KATAKANA LETTER U');
--#
-- source: t/ctype_ujis_ucs2.test:827
insert into t1 (ujis,name) values (0x8EB4,'U+FF74 HALFWIDTH KATAKANA LETTER E');
--#
-- source: t/ctype_ujis_ucs2.test:828
insert into t1 (ujis,name) values (0x8EB5,'U+FF75 HALFWIDTH KATAKANA LETTER O');
--#
-- source: t/ctype_ujis_ucs2.test:829
insert into t1 (ujis,name) values (0x8EB6,'U+FF76 HALFWIDTH KATAKANA LETTER KA');
--#
-- source: t/ctype_ujis_ucs2.test:830
insert into t1 (ujis,name) values (0x8EB7,'U+FF77 HALFWIDTH KATAKANA LETTER KI');
--#
-- source: t/ctype_ujis_ucs2.test:831
insert into t1 (ujis,name) values (0x8EB8,'U+FF78 HALFWIDTH KATAKANA LETTER KU');
--#
-- source: t/ctype_ujis_ucs2.test:832
insert into t1 (ujis,name) values (0x8EB9,'U+FF79 HALFWIDTH KATAKANA LETTER KE');
--#
-- source: t/ctype_ujis_ucs2.test:833
insert into t1 (ujis,name) values (0x8EBA,'U+FF7A HALFWIDTH KATAKANA LETTER KO');
--#
-- source: t/ctype_ujis_ucs2.test:834
insert into t1 (ujis,name) values (0x8EBB,'U+FF7B HALFWIDTH KATAKANA LETTER SA');
--#
-- source: t/ctype_ujis_ucs2.test:835
insert into t1 (ujis,name) values (0x8EBC,'U+FF7C HALFWIDTH KATAKANA LETTER SI');
--#
-- source: t/ctype_ujis_ucs2.test:836
insert into t1 (ujis,name) values (0x8EBD,'U+FF7D HALFWIDTH KATAKANA LETTER SU');
--#
-- source: t/ctype_ujis_ucs2.test:837
insert into t1 (ujis,name) values (0x8EBE,'U+FF7E HALFWIDTH KATAKANA LETTER SE');
--#
-- source: t/ctype_ujis_ucs2.test:838
insert into t1 (ujis,name) values (0x8EBF,'U+FF7F HALFWIDTH KATAKANA LETTER SO');
--#
-- source: t/ctype_ujis_ucs2.test:839
insert into t1 (ujis,name) values (0x8EC0,'U+FF80 HALFWIDTH KATAKANA LETTER TA');
--#
-- source: t/ctype_ujis_ucs2.test:840
insert into t1 (ujis,name) values (0x8EC1,'U+FF81 HALFWIDTH KATAKANA LETTER TI');
--#
-- source: t/ctype_ujis_ucs2.test:841
insert into t1 (ujis,name) values (0x8EC2,'U+FF82 HALFWIDTH KATAKANA LETTER TU');
--#
-- source: t/ctype_ujis_ucs2.test:842
insert into t1 (ujis,name) values (0x8EC3,'U+FF83 HALFWIDTH KATAKANA LETTER TE');
--#
-- source: t/ctype_ujis_ucs2.test:843
insert into t1 (ujis,name) values (0x8EC4,'U+FF84 HALFWIDTH KATAKANA LETTER TO');
--#
-- source: t/ctype_ujis_ucs2.test:844
insert into t1 (ujis,name) values (0x8EC5,'U+FF85 HALFWIDTH KATAKANA LETTER NA');
--#
-- source: t/ctype_ujis_ucs2.test:845
insert into t1 (ujis,name) values (0x8EC6,'U+FF86 HALFWIDTH KATAKANA LETTER NI');
--#
-- source: t/ctype_ujis_ucs2.test:846
insert into t1 (ujis,name) values (0x8EC7,'U+FF87 HALFWIDTH KATAKANA LETTER NU');
--#
-- source: t/ctype_ujis_ucs2.test:847
insert into t1 (ujis,name) values (0x8EC8,'U+FF88 HALFWIDTH KATAKANA LETTER NE');
--#
-- source: t/ctype_ujis_ucs2.test:848
insert into t1 (ujis,name) values (0x8EC9,'U+FF89 HALFWIDTH KATAKANA LETTER NO');
--#
-- source: t/ctype_ujis_ucs2.test:849
insert into t1 (ujis,name) values (0x8ECA,'U+FF8A HALFWIDTH KATAKANA LETTER HA');
--#
-- source: t/ctype_ujis_ucs2.test:850
insert into t1 (ujis,name) values (0x8ECB,'U+FF8B HALFWIDTH KATAKANA LETTER HI');
--#
-- source: t/ctype_ujis_ucs2.test:851
insert into t1 (ujis,name) values (0x8ECC,'U+FF8C HALFWIDTH KATAKANA LETTER HU');
--#
-- source: t/ctype_ujis_ucs2.test:852
insert into t1 (ujis,name) values (0x8ECD,'U+FF8D HALFWIDTH KATAKANA LETTER HE');
--#
-- source: t/ctype_ujis_ucs2.test:853
insert into t1 (ujis,name) values (0x8ECE,'U+FF8E HALFWIDTH KATAKANA LETTER HO');
--#
-- source: t/ctype_ujis_ucs2.test:854
insert into t1 (ujis,name) values (0x8ECF,'U+FF8F HALFWIDTH KATAKANA LETTER MA');
--#
-- source: t/ctype_ujis_ucs2.test:855
insert into t1 (ujis,name) values (0x8ED0,'U+FF90 HALFWIDTH KATAKANA LETTER MI');
--#
-- source: t/ctype_ujis_ucs2.test:856
insert into t1 (ujis,name) values (0x8ED1,'U+FF91 HALFWIDTH KATAKANA LETTER MU');
--#
-- source: t/ctype_ujis_ucs2.test:857
insert into t1 (ujis,name) values (0x8ED2,'U+FF92 HALFWIDTH KATAKANA LETTER ME');
--#
-- source: t/ctype_ujis_ucs2.test:858
insert into t1 (ujis,name) values (0x8ED3,'U+FF93 HALFWIDTH KATAKANA LETTER MO');
--#
-- source: t/ctype_ujis_ucs2.test:859
insert into t1 (ujis,name) values (0x8ED4,'U+FF94 HALFWIDTH KATAKANA LETTER YA');
--#
-- source: t/ctype_ujis_ucs2.test:860
insert into t1 (ujis,name) values (0x8ED5,'U+FF95 HALFWIDTH KATAKANA LETTER YU');
--#
-- source: t/ctype_ujis_ucs2.test:861
insert into t1 (ujis,name) values (0x8ED6,'U+FF96 HALFWIDTH KATAKANA LETTER YO');
--#
-- source: t/ctype_ujis_ucs2.test:862
insert into t1 (ujis,name) values (0x8ED7,'U+FF97 HALFWIDTH KATAKANA LETTER RA');
--#
-- source: t/ctype_ujis_ucs2.test:863
insert into t1 (ujis,name) values (0x8ED8,'U+FF98 HALFWIDTH KATAKANA LETTER RI');
--#
-- source: t/ctype_ujis_ucs2.test:864
insert into t1 (ujis,name) values (0x8ED9,'U+FF99 HALFWIDTH KATAKANA LETTER RU');
--#
-- source: t/ctype_ujis_ucs2.test:865
insert into t1 (ujis,name) values (0x8EDA,'U+FF9A HALFWIDTH KATAKANA LETTER RE');
--#
-- source: t/ctype_ujis_ucs2.test:866
insert into t1 (ujis,name) values (0x8EDB,'U+FF9B HALFWIDTH KATAKANA LETTER RO');
--#
-- source: t/ctype_ujis_ucs2.test:867
insert into t1 (ujis,name) values (0x8EDC,'U+FF9C HALFWIDTH KATAKANA LETTER WA');
--#
-- source: t/ctype_ujis_ucs2.test:868
insert into t1 (ujis,name) values (0x8EDD,'U+FF9D HALFWIDTH KATAKANA LETTER N');
--#
-- source: t/ctype_ujis_ucs2.test:869
insert into t1 (ujis,name) values (0x8EDE,'U+FF9E HALFWIDTH KATAKANA VOICED SOUND MARK');
--#
-- source: t/ctype_ujis_ucs2.test:870
insert into t1 (ujis,name) values (0x8EDF,'U+FF9F HALFWIDTH KATAKANA SEMI-VOICED SOUND MARK');
--#
-- source: t/ctype_ujis_ucs2.test:883
insert into t1 (ujis) select concat(0x8F,t21.code,t22.code) from t2 t21, t2 t22 order by 1;
--#
-- source: t/ctype_ujis_ucs2.test:885
update t1 set name='U+02D8 BREVE' where ujis=0x8FA2AF;
--#
-- source: t/ctype_ujis_ucs2.test:886
update t1 set name='U+02C7 CARON (Mandarin Chinese third tone)' where ujis=0x8FA2B0;
--#
-- source: t/ctype_ujis_ucs2.test:887
update t1 set name='U+00B8 CEDILLA' where ujis=0x8FA2B1;
--#
-- source: t/ctype_ujis_ucs2.test:888
update t1 set name='U+02D9 DOT ABOVE (Mandarin Chinese light tone)' where ujis=0x8FA2B2;
--#
-- source: t/ctype_ujis_ucs2.test:889
update t1 set name='U+02DD DOUBLE ACUTE ACCENT' where ujis=0x8FA2B3;
--#
-- source: t/ctype_ujis_ucs2.test:890
update t1 set name='U+00AF MACRON' where ujis=0x8FA2B4;
--#
-- source: t/ctype_ujis_ucs2.test:891
update t1 set name='U+02DB OGONEK' where ujis=0x8FA2B5;
--#
-- source: t/ctype_ujis_ucs2.test:892
update t1 set name='U+02DA RING ABOVE' where ujis=0x8FA2B6;
--#
-- source: t/ctype_ujis_ucs2.test:893
update t1 set name='U+007E TILDE' where ujis=0x8FA2B7;
--#
-- source: t/ctype_ujis_ucs2.test:894
update t1 set name='U+0384 GREEK TONOS' where ujis=0x8FA2B8;
--#
-- source: t/ctype_ujis_ucs2.test:895
update t1 set name='U+0385 GREEK DIALYTIKA TONOS' where ujis=0x8FA2B9;
--#
-- source: t/ctype_ujis_ucs2.test:896
update t1 set name='U+00A1 INVERTED EXCLAMATION MARK' where ujis=0x8FA2C2;
--#
-- source: t/ctype_ujis_ucs2.test:897
update t1 set name='U+00A6 BROKEN BAR' where ujis=0x8FA2C3;
--#
-- source: t/ctype_ujis_ucs2.test:898
update t1 set name='U+00BF INVERTED QUESTION MARK' where ujis=0x8FA2C4;
--#
-- source: t/ctype_ujis_ucs2.test:899
update t1 set name='U+00BA MASCULINE ORDINAL INDICATOR' where ujis=0x8FA2EB;
--#
-- source: t/ctype_ujis_ucs2.test:900
update t1 set name='U+00AA FEMININE ORDINAL INDICATOR' where ujis=0x8FA2EC;
--#
-- source: t/ctype_ujis_ucs2.test:901
update t1 set name='U+00A9 COPYRIGHT SIGN' where ujis=0x8FA2ED;
--#
-- source: t/ctype_ujis_ucs2.test:902
update t1 set name='U+00AE REGISTERED SIGN' where ujis=0x8FA2EE;
--#
-- source: t/ctype_ujis_ucs2.test:903
update t1 set name='U+2122 TRADE MARK SIGN' where ujis=0x8FA2EF;
--#
-- source: t/ctype_ujis_ucs2.test:904
update t1 set name='U+00A4 CURRENCY SIGN' where ujis=0x8FA2F0;
--#
-- source: t/ctype_ujis_ucs2.test:905
update t1 set name='U+2116 NUMERO SIGN' where ujis=0x8FA2F1;
--#
-- source: t/ctype_ujis_ucs2.test:906
update t1 set name='U+0386 GREEK CAPITAL LETTER ALPHA WITH TONOS' where ujis=0x8FA6E1;
--#
-- source: t/ctype_ujis_ucs2.test:907
update t1 set name='U+0388 GREEK CAPITAL LETTER EPSILON WITH TONOS' where ujis=0x8FA6E2;
--#
-- source: t/ctype_ujis_ucs2.test:908
update t1 set name='U+0389 GREEK CAPITAL LETTER ETA WITH TONOS' where ujis=0x8FA6E3;
--#
-- source: t/ctype_ujis_ucs2.test:909
update t1 set name='U+038A GREEK CAPITAL LETTER IOTA WITH TONOS' where ujis=0x8FA6E4;
--#
-- source: t/ctype_ujis_ucs2.test:910
update t1 set name='U+03AA GREEK CAPITAL LETTER IOTA WITH DIALYTIKA' where ujis=0x8FA6E5;
--#
-- source: t/ctype_ujis_ucs2.test:911
update t1 set name='U+038C GREEK CAPITAL LETTER OMICRON WITH TONOS' where ujis=0x8FA6E7;
--#
-- source: t/ctype_ujis_ucs2.test:912
update t1 set name='U+038E GREEK CAPITAL LETTER UPSILON WITH TONOS' where ujis=0x8FA6E9;
--#
-- source: t/ctype_ujis_ucs2.test:913
update t1 set name='U+03AB GREEK CAPITAL LETTER UPSILON WITH DIALYTIKA' where ujis=0x8FA6EA;
--#
-- source: t/ctype_ujis_ucs2.test:914
update t1 set name='U+038F GREEK CAPITAL LETTER OMEGA WITH TONOS' where ujis=0x8FA6EC;
--#
-- source: t/ctype_ujis_ucs2.test:915
update t1 set name='U+03AC GREEK SMALL LETTER ALPHA WITH TONOS' where ujis=0x8FA6F1;
--#
-- source: t/ctype_ujis_ucs2.test:916
update t1 set name='U+03AD GREEK SMALL LETTER EPSILON WITH TONOS' where ujis=0x8FA6F2;
--#
-- source: t/ctype_ujis_ucs2.test:917
update t1 set name='U+03AE GREEK SMALL LETTER ETA WITH TONOS' where ujis=0x8FA6F3;
--#
-- source: t/ctype_ujis_ucs2.test:918
update t1 set name='U+03AF GREEK SMALL LETTER IOTA WITH TONOS' where ujis=0x8FA6F4;
--#
-- source: t/ctype_ujis_ucs2.test:919
update t1 set name='U+03CA GREEK SMALL LETTER IOTA WITH DIALYTIKA' where ujis=0x8FA6F5;
--#
-- source: t/ctype_ujis_ucs2.test:920
update t1 set name='U+0390 GREEK SMALL LETTER IOTA WITH DIALYTIKA AND TONOS' where ujis=0x8FA6F6;
--#
-- source: t/ctype_ujis_ucs2.test:921
update t1 set name='U+03CC GREEK SMALL LETTER OMICRON WITH TONOS' where ujis=0x8FA6F7;
--#
-- source: t/ctype_ujis_ucs2.test:922
update t1 set name='U+03C2 GREEK SMALL LETTER FINAL SIGMA' where ujis=0x8FA6F8;
--#
-- source: t/ctype_ujis_ucs2.test:923
update t1 set name='U+03CD GREEK SMALL LETTER UPSILON WITH TONOS' where ujis=0x8FA6F9;
--#
-- source: t/ctype_ujis_ucs2.test:924
update t1 set name='U+03CB GREEK SMALL LETTER UPSILON WITH DIALYTIKA' where ujis=0x8FA6FA;
--#
-- source: t/ctype_ujis_ucs2.test:925
update t1 set name='U+03B0 GREEK SMALL LETTER UPSILON WITH DIALYTIKA AND TONOS' where ujis=0x8FA6FB;
--#
-- source: t/ctype_ujis_ucs2.test:926
update t1 set name='U+03CE GREEK SMALL LETTER OMEGA WITH TONOS' where ujis=0x8FA6FC;
--#
-- source: t/ctype_ujis_ucs2.test:927
update t1 set name='U+0402 CYRILLIC CAPITAL LETTER DJE' where ujis=0x8FA7C2;
--#
-- source: t/ctype_ujis_ucs2.test:928
update t1 set name='U+0403 CYRILLIC CAPITAL LETTER GJE' where ujis=0x8FA7C3;
--#
-- source: t/ctype_ujis_ucs2.test:929
update t1 set name='U+0404 CYRILLIC CAPITAL LETTER UKRAINIAN IE' where ujis=0x8FA7C4;
--#
-- source: t/ctype_ujis_ucs2.test:930
update t1 set name='U+0405 CYRILLIC CAPITAL LETTER DZE' where ujis=0x8FA7C5;
--#
-- source: t/ctype_ujis_ucs2.test:931
update t1 set name='U+0406 CYRILLIC CAPITAL LETTER BYELORUSSIAN-UKRAINIAN I' where ujis=0x8FA7C6;
--#
-- source: t/ctype_ujis_ucs2.test:932
update t1 set name='U+0407 CYRILLIC CAPITAL LETTER YI' where ujis=0x8FA7C7;
--#
-- source: t/ctype_ujis_ucs2.test:933
update t1 set name='U+0408 CYRILLIC CAPITAL LETTER JE' where ujis=0x8FA7C8;
--#
-- source: t/ctype_ujis_ucs2.test:934
update t1 set name='U+0409 CYRILLIC CAPITAL LETTER LJE' where ujis=0x8FA7C9;
--#
-- source: t/ctype_ujis_ucs2.test:935
update t1 set name='U+040A CYRILLIC CAPITAL LETTER NJE' where ujis=0x8FA7CA;
--#
-- source: t/ctype_ujis_ucs2.test:936
update t1 set name='U+040B CYRILLIC CAPITAL LETTER TSHE' where ujis=0x8FA7CB;
--#
-- source: t/ctype_ujis_ucs2.test:937
update t1 set name='U+040C CYRILLIC CAPITAL LETTER KJE' where ujis=0x8FA7CC;
--#
-- source: t/ctype_ujis_ucs2.test:938
update t1 set name='U+040E CYRILLIC CAPITAL LETTER SHORT U' where ujis=0x8FA7CD;
--#
-- source: t/ctype_ujis_ucs2.test:939
update t1 set name='U+040F CYRILLIC CAPITAL LETTER DZHE' where ujis=0x8FA7CE;
--#
-- source: t/ctype_ujis_ucs2.test:940
update t1 set name='U+0452 CYRILLIC SMALL LETTER DJE' where ujis=0x8FA7F2;
--#
-- source: t/ctype_ujis_ucs2.test:941
update t1 set name='U+0453 CYRILLIC SMALL LETTER GJE' where ujis=0x8FA7F3;
--#
-- source: t/ctype_ujis_ucs2.test:942
update t1 set name='U+0454 CYRILLIC SMALL LETTER UKRAINIAN IE' where ujis=0x8FA7F4;
--#
-- source: t/ctype_ujis_ucs2.test:943
update t1 set name='U+0455 CYRILLIC SMALL LETTER DZE' where ujis=0x8FA7F5;
--#
-- source: t/ctype_ujis_ucs2.test:944
update t1 set name='U+0456 CYRILLIC SMALL LETTER BYELORUSSIAN-UKRAINIAN I' where ujis=0x8FA7F6;
--#
-- source: t/ctype_ujis_ucs2.test:945
update t1 set name='U+0457 CYRILLIC SMALL LETTER YI' where ujis=0x8FA7F7;
--#
-- source: t/ctype_ujis_ucs2.test:946
update t1 set name='U+0458 CYRILLIC SMALL LETTER JE' where ujis=0x8FA7F8;
--#
-- source: t/ctype_ujis_ucs2.test:947
update t1 set name='U+0459 CYRILLIC SMALL LETTER LJE' where ujis=0x8FA7F9;
--#
-- source: t/ctype_ujis_ucs2.test:948
update t1 set name='U+045A CYRILLIC SMALL LETTER NJE' where ujis=0x8FA7FA;
--#
-- source: t/ctype_ujis_ucs2.test:949
update t1 set name='U+045B CYRILLIC SMALL LETTER TSHE' where ujis=0x8FA7FB;
--#
-- source: t/ctype_ujis_ucs2.test:950
update t1 set name='U+045C CYRILLIC SMALL LETTER KJE' where ujis=0x8FA7FC;
--#
-- source: t/ctype_ujis_ucs2.test:951
update t1 set name='U+045E CYRILLIC SMALL LETTER SHORT U' where ujis=0x8FA7FD;
--#
-- source: t/ctype_ujis_ucs2.test:952
update t1 set name='U+045F CYRILLIC SMALL LETTER DZHE' where ujis=0x8FA7FE;
--#
-- source: t/ctype_ujis_ucs2.test:953
update t1 set name='U+00C6 LATIN CAPITAL LIGATURE AE' where ujis=0x8FA9A1;
--#
-- source: t/ctype_ujis_ucs2.test:954
update t1 set name='U+0110 LATIN CAPITAL LETTER D WITH STROKE' where ujis=0x8FA9A2;
--#
-- source: t/ctype_ujis_ucs2.test:955
update t1 set name='U+0126 LATIN CAPITAL LETTER H WITH STROKE' where ujis=0x8FA9A4;
--#
-- source: t/ctype_ujis_ucs2.test:956
update t1 set name='U+0132 LATIN CAPITAL LIGATURE IJ' where ujis=0x8FA9A6;
--#
-- source: t/ctype_ujis_ucs2.test:957
update t1 set name='U+0141 LATIN CAPITAL LETTER L WITH STROKE' where ujis=0x8FA9A8;
--#
-- source: t/ctype_ujis_ucs2.test:958
update t1 set name='U+013F LATIN CAPITAL LETTER L WITH MIDDLE DOT' where ujis=0x8FA9A9;
--#
-- source: t/ctype_ujis_ucs2.test:959
update t1 set name='U+014A LATIN CAPITAL LETTER ENG' where ujis=0x8FA9AB;
--#
-- source: t/ctype_ujis_ucs2.test:960
update t1 set name='U+00D8 LATIN CAPITAL LETTER O WITH STROKE' where ujis=0x8FA9AC;
--#
-- source: t/ctype_ujis_ucs2.test:961
update t1 set name='U+0152 LATIN CAPITAL LIGATURE OE' where ujis=0x8FA9AD;
--#
-- source: t/ctype_ujis_ucs2.test:962
update t1 set name='U+0166 LATIN CAPITAL LETTER T WITH STROKE' where ujis=0x8FA9AF;
--#
-- source: t/ctype_ujis_ucs2.test:963
update t1 set name='U+00DE LATIN CAPITAL LETTER THORN' where ujis=0x8FA9B0;
--#
-- source: t/ctype_ujis_ucs2.test:964
update t1 set name='U+00E6 LATIN SMALL LIGATURE AE' where ujis=0x8FA9C1;
--#
-- source: t/ctype_ujis_ucs2.test:965
update t1 set name='U+0111 LATIN SMALL LETTER D WITH STROKE' where ujis=0x8FA9C2;
--#
-- source: t/ctype_ujis_ucs2.test:966
update t1 set name='U+00F0 LATIN SMALL LETTER ETH' where ujis=0x8FA9C3;
--#
-- source: t/ctype_ujis_ucs2.test:967
update t1 set name='U+0127 LATIN SMALL LETTER H WITH STROKE' where ujis=0x8FA9C4;
--#
-- source: t/ctype_ujis_ucs2.test:968
update t1 set name='U+0131 LATIN SMALL LETTER DOTLESS I' where ujis=0x8FA9C5;
--#
-- source: t/ctype_ujis_ucs2.test:969
update t1 set name='U+0133 LATIN SMALL LIGATURE IJ' where ujis=0x8FA9C6;
--#
-- source: t/ctype_ujis_ucs2.test:970
update t1 set name='U+0138 LATIN SMALL LETTER KRA' where ujis=0x8FA9C7;
--#
-- source: t/ctype_ujis_ucs2.test:971
update t1 set name='U+0142 LATIN SMALL LETTER L WITH STROKE' where ujis=0x8FA9C8;
--#
-- source: t/ctype_ujis_ucs2.test:972
update t1 set name='U+0140 LATIN SMALL LETTER L WITH MIDDLE DOT' where ujis=0x8FA9C9;
--#
-- source: t/ctype_ujis_ucs2.test:973
update t1 set name='U+0149 LATIN SMALL LETTER N PRECEDED BY APOSTROPHE' where ujis=0x8FA9CA;
--#
-- source: t/ctype_ujis_ucs2.test:974
update t1 set name='U+014B LATIN SMALL LETTER ENG' where ujis=0x8FA9CB;
--#
-- source: t/ctype_ujis_ucs2.test:975
update t1 set name='U+00F8 LATIN SMALL LETTER O WITH STROKE' where ujis=0x8FA9CC;
--#
-- source: t/ctype_ujis_ucs2.test:976
update t1 set name='U+0153 LATIN SMALL LIGATURE OE' where ujis=0x8FA9CD;
--#
-- source: t/ctype_ujis_ucs2.test:977
update t1 set name='U+00DF LATIN SMALL LETTER SHARP S' where ujis=0x8FA9CE;
--#
-- source: t/ctype_ujis_ucs2.test:978
update t1 set name='U+0167 LATIN SMALL LETTER T WITH STROKE' where ujis=0x8FA9CF;
--#
-- source: t/ctype_ujis_ucs2.test:979
update t1 set name='U+00FE LATIN SMALL LETTER THORN' where ujis=0x8FA9D0;
--#
-- source: t/ctype_ujis_ucs2.test:980
update t1 set name='U+00C1 LATIN CAPITAL LETTER A WITH ACUTE' where ujis=0x8FAAA1;
--#
-- source: t/ctype_ujis_ucs2.test:981
update t1 set name='U+00C0 LATIN CAPITAL LETTER A WITH GRAVE' where ujis=0x8FAAA2;
--#
-- source: t/ctype_ujis_ucs2.test:982
update t1 set name='U+00C4 LATIN CAPITAL LETTER A WITH DIAERESIS' where ujis=0x8FAAA3;
--#
-- source: t/ctype_ujis_ucs2.test:983
update t1 set name='U+00C2 LATIN CAPITAL LETTER A WITH CIRCUMFLEX' where ujis=0x8FAAA4;
--#
-- source: t/ctype_ujis_ucs2.test:984
update t1 set name='U+0102 LATIN CAPITAL LETTER A WITH BREVE' where ujis=0x8FAAA5;
--#
-- source: t/ctype_ujis_ucs2.test:985
update t1 set name='U+01CD LATIN CAPITAL LETTER A WITH CARON' where ujis=0x8FAAA6;
--#
-- source: t/ctype_ujis_ucs2.test:986
update t1 set name='U+0100 LATIN CAPITAL LETTER A WITH MACRON' where ujis=0x8FAAA7;
--#
-- source: t/ctype_ujis_ucs2.test:987
update t1 set name='U+0104 LATIN CAPITAL LETTER A WITH OGONEK' where ujis=0x8FAAA8;
--#
-- source: t/ctype_ujis_ucs2.test:988
update t1 set name='U+00C5 LATIN CAPITAL LETTER A WITH RING ABOVE' where ujis=0x8FAAA9;
--#
-- source: t/ctype_ujis_ucs2.test:989
update t1 set name='U+00C3 LATIN CAPITAL LETTER A WITH TILDE' where ujis=0x8FAAAA;
--#
-- source: t/ctype_ujis_ucs2.test:990
update t1 set name='U+0106 LATIN CAPITAL LETTER C WITH ACUTE' where ujis=0x8FAAAB;
--#
-- source: t/ctype_ujis_ucs2.test:991
update t1 set name='U+0108 LATIN CAPITAL LETTER C WITH CIRCUMFLEX' where ujis=0x8FAAAC;
--#
-- source: t/ctype_ujis_ucs2.test:992
update t1 set name='U+010C LATIN CAPITAL LETTER C WITH CARON' where ujis=0x8FAAAD;
--#
-- source: t/ctype_ujis_ucs2.test:993
update t1 set name='U+00C7 LATIN CAPITAL LETTER C WITH CEDILLA' where ujis=0x8FAAAE;
--#
-- source: t/ctype_ujis_ucs2.test:994
update t1 set name='U+010A LATIN CAPITAL LETTER C WITH DOT ABOVE' where ujis=0x8FAAAF;
--#
-- source: t/ctype_ujis_ucs2.test:995
update t1 set name='U+010E LATIN CAPITAL LETTER D WITH CARON' where ujis=0x8FAAB0;
--#
-- source: t/ctype_ujis_ucs2.test:996
update t1 set name='U+00C9 LATIN CAPITAL LETTER E WITH ACUTE' where ujis=0x8FAAB1;
--#
-- source: t/ctype_ujis_ucs2.test:997
update t1 set name='U+00C8 LATIN CAPITAL LETTER E WITH GRAVE' where ujis=0x8FAAB2;
--#
-- source: t/ctype_ujis_ucs2.test:998
update t1 set name='U+00CB LATIN CAPITAL LETTER E WITH DIAERESIS' where ujis=0x8FAAB3;
--#
-- source: t/ctype_ujis_ucs2.test:999
update t1 set name='U+00CA LATIN CAPITAL LETTER E WITH CIRCUMFLEX' where ujis=0x8FAAB4;
--#
-- source: t/ctype_ujis_ucs2.test:1000
update t1 set name='U+011A LATIN CAPITAL LETTER E WITH CARON' where ujis=0x8FAAB5;
--#
-- source: t/ctype_ujis_ucs2.test:1001
update t1 set name='U+0116 LATIN CAPITAL LETTER E WITH DOT ABOVE' where ujis=0x8FAAB6;
--#
-- source: t/ctype_ujis_ucs2.test:1002
update t1 set name='U+0112 LATIN CAPITAL LETTER E WITH MACRON' where ujis=0x8FAAB7;
--#
-- source: t/ctype_ujis_ucs2.test:1003
update t1 set name='U+0118 LATIN CAPITAL LETTER E WITH OGONEK' where ujis=0x8FAAB8;
--#
-- source: t/ctype_ujis_ucs2.test:1004
update t1 set name='U+011C LATIN CAPITAL LETTER G WITH CIRCUMFLEX' where ujis=0x8FAABA;
--#
-- source: t/ctype_ujis_ucs2.test:1005
update t1 set name='U+011E LATIN CAPITAL LETTER G WITH BREVE' where ujis=0x8FAABB;
--#
-- source: t/ctype_ujis_ucs2.test:1006
update t1 set name='U+0122 LATIN CAPITAL LETTER G WITH CEDILLA' where ujis=0x8FAABC;
--#
-- source: t/ctype_ujis_ucs2.test:1007
update t1 set name='U+0120 LATIN CAPITAL LETTER G WITH DOT ABOVE' where ujis=0x8FAABD;
--#
-- source: t/ctype_ujis_ucs2.test:1008
update t1 set name='U+0124 LATIN CAPITAL LETTER H WITH CIRCUMFLEX' where ujis=0x8FAABE;
--#
-- source: t/ctype_ujis_ucs2.test:1009
update t1 set name='U+00CD LATIN CAPITAL LETTER I WITH ACUTE' where ujis=0x8FAABF;
--#
-- source: t/ctype_ujis_ucs2.test:1010
update t1 set name='U+00CC LATIN CAPITAL LETTER I WITH GRAVE' where ujis=0x8FAAC0;
--#
-- source: t/ctype_ujis_ucs2.test:1011
update t1 set name='U+00CF LATIN CAPITAL LETTER I WITH DIAERESIS' where ujis=0x8FAAC1;
--#
-- source: t/ctype_ujis_ucs2.test:1012
update t1 set name='U+00CE LATIN CAPITAL LETTER I WITH CIRCUMFLEX' where ujis=0x8FAAC2;
--#
-- source: t/ctype_ujis_ucs2.test:1013
update t1 set name='U+01CF LATIN CAPITAL LETTER I WITH CARON' where ujis=0x8FAAC3;
--#
-- source: t/ctype_ujis_ucs2.test:1014
update t1 set name='U+0130 LATIN CAPITAL LETTER I WITH DOT ABOVE' where ujis=0x8FAAC4;
--#
-- source: t/ctype_ujis_ucs2.test:1015
update t1 set name='U+012A LATIN CAPITAL LETTER I WITH MACRON' where ujis=0x8FAAC5;
--#
-- source: t/ctype_ujis_ucs2.test:1016
update t1 set name='U+012E LATIN CAPITAL LETTER I WITH OGONEK' where ujis=0x8FAAC6;
--#
-- source: t/ctype_ujis_ucs2.test:1017
update t1 set name='U+0128 LATIN CAPITAL LETTER I WITH TILDE' where ujis=0x8FAAC7;
--#
-- source: t/ctype_ujis_ucs2.test:1018
update t1 set name='U+0134 LATIN CAPITAL LETTER J WITH CIRCUMFLEX' where ujis=0x8FAAC8;
--#
-- source: t/ctype_ujis_ucs2.test:1019
update t1 set name='U+0136 LATIN CAPITAL LETTER K WITH CEDILLA' where ujis=0x8FAAC9;
--#
-- source: t/ctype_ujis_ucs2.test:1020
update t1 set name='U+0139 LATIN CAPITAL LETTER L WITH ACUTE' where ujis=0x8FAACA;
--#
-- source: t/ctype_ujis_ucs2.test:1021
update t1 set name='U+013D LATIN CAPITAL LETTER L WITH CARON' where ujis=0x8FAACB;
--#
-- source: t/ctype_ujis_ucs2.test:1022
update t1 set name='U+013B LATIN CAPITAL LETTER L WITH CEDILLA' where ujis=0x8FAACC;
--#
-- source: t/ctype_ujis_ucs2.test:1023
update t1 set name='U+0143 LATIN CAPITAL LETTER N WITH ACUTE' where ujis=0x8FAACD;
--#
-- source: t/ctype_ujis_ucs2.test:1024
update t1 set name='U+0147 LATIN CAPITAL LETTER N WITH CARON' where ujis=0x8FAACE;
--#
-- source: t/ctype_ujis_ucs2.test:1025
update t1 set name='U+0145 LATIN CAPITAL LETTER N WITH CEDILLA' where ujis=0x8FAACF;
--#
-- source: t/ctype_ujis_ucs2.test:1026
update t1 set name='U+00D1 LATIN CAPITAL LETTER N WITH TILDE' where ujis=0x8FAAD0;
--#
-- source: t/ctype_ujis_ucs2.test:1027
update t1 set name='U+00D3 LATIN CAPITAL LETTER O WITH ACUTE' where ujis=0x8FAAD1;
--#
-- source: t/ctype_ujis_ucs2.test:1028
update t1 set name='U+00D2 LATIN CAPITAL LETTER O WITH GRAVE' where ujis=0x8FAAD2;
--#
-- source: t/ctype_ujis_ucs2.test:1029
update t1 set name='U+00D6 LATIN CAPITAL LETTER O WITH DIAERESIS' where ujis=0x8FAAD3;
--#
-- source: t/ctype_ujis_ucs2.test:1030
update t1 set name='U+00D4 LATIN CAPITAL LETTER O WITH CIRCUMFLEX' where ujis=0x8FAAD4;
--#
-- source: t/ctype_ujis_ucs2.test:1031
update t1 set name='U+01D1 LATIN CAPITAL LETTER O WITH CARON' where ujis=0x8FAAD5;
--#
-- source: t/ctype_ujis_ucs2.test:1032
update t1 set name='U+0150 LATIN CAPITAL LETTER O WITH DOUBLE ACUTE' where ujis=0x8FAAD6;
--#
-- source: t/ctype_ujis_ucs2.test:1033
update t1 set name='U+014C LATIN CAPITAL LETTER O WITH MACRON' where ujis=0x8FAAD7;
--#
-- source: t/ctype_ujis_ucs2.test:1034
update t1 set name='U+00D5 LATIN CAPITAL LETTER O WITH TILDE' where ujis=0x8FAAD8;
--#
-- source: t/ctype_ujis_ucs2.test:1035
update t1 set name='U+0154 LATIN CAPITAL LETTER R WITH ACUTE' where ujis=0x8FAAD9;
--#
-- source: t/ctype_ujis_ucs2.test:1036
update t1 set name='U+0158 LATIN CAPITAL LETTER R WITH CARON' where ujis=0x8FAADA;
--#
-- source: t/ctype_ujis_ucs2.test:1037
update t1 set name='U+0156 LATIN CAPITAL LETTER R WITH CEDILLA' where ujis=0x8FAADB;
--#
-- source: t/ctype_ujis_ucs2.test:1038
update t1 set name='U+015A LATIN CAPITAL LETTER S WITH ACUTE' where ujis=0x8FAADC;
--#
-- source: t/ctype_ujis_ucs2.test:1039
update t1 set name='U+015C LATIN CAPITAL LETTER S WITH CIRCUMFLEX' where ujis=0x8FAADD;
--#
-- source: t/ctype_ujis_ucs2.test:1040
update t1 set name='U+0160 LATIN CAPITAL LETTER S WITH CARON' where ujis=0x8FAADE;
--#
-- source: t/ctype_ujis_ucs2.test:1041
update t1 set name='U+015E LATIN CAPITAL LETTER S WITH CEDILLA' where ujis=0x8FAADF;
--#
-- source: t/ctype_ujis_ucs2.test:1042
update t1 set name='U+0164 LATIN CAPITAL LETTER T WITH CARON' where ujis=0x8FAAE0;
--#
-- source: t/ctype_ujis_ucs2.test:1043
update t1 set name='U+0162 LATIN CAPITAL LETTER T WITH CEDILLA' where ujis=0x8FAAE1;
--#
-- source: t/ctype_ujis_ucs2.test:1044
update t1 set name='U+00DA LATIN CAPITAL LETTER U WITH ACUTE' where ujis=0x8FAAE2;
--#
-- source: t/ctype_ujis_ucs2.test:1045
update t1 set name='U+00D9 LATIN CAPITAL LETTER U WITH GRAVE' where ujis=0x8FAAE3;
--#
-- source: t/ctype_ujis_ucs2.test:1046
update t1 set name='U+00DC LATIN CAPITAL LETTER U WITH DIAERESIS' where ujis=0x8FAAE4;
--#
-- source: t/ctype_ujis_ucs2.test:1047
update t1 set name='U+00DB LATIN CAPITAL LETTER U WITH CIRCUMFLEX' where ujis=0x8FAAE5;
--#
-- source: t/ctype_ujis_ucs2.test:1048
update t1 set name='U+016C LATIN CAPITAL LETTER U WITH BREVE' where ujis=0x8FAAE6;
--#
-- source: t/ctype_ujis_ucs2.test:1049
update t1 set name='U+01D3 LATIN CAPITAL LETTER U WITH CARON' where ujis=0x8FAAE7;
--#
-- source: t/ctype_ujis_ucs2.test:1050
update t1 set name='U+0170 LATIN CAPITAL LETTER U WITH DOUBLE ACUTE' where ujis=0x8FAAE8;
--#
-- source: t/ctype_ujis_ucs2.test:1051
update t1 set name='U+016A LATIN CAPITAL LETTER U WITH MACRON' where ujis=0x8FAAE9;
--#
-- source: t/ctype_ujis_ucs2.test:1052
update t1 set name='U+0172 LATIN CAPITAL LETTER U WITH OGONEK' where ujis=0x8FAAEA;
--#
-- source: t/ctype_ujis_ucs2.test:1053
update t1 set name='U+016E LATIN CAPITAL LETTER U WITH RING ABOVE' where ujis=0x8FAAEB;
--#
-- source: t/ctype_ujis_ucs2.test:1054
update t1 set name='U+0168 LATIN CAPITAL LETTER U WITH TILDE' where ujis=0x8FAAEC;
--#
-- source: t/ctype_ujis_ucs2.test:1055
update t1 set name='U+01D7 LATIN CAPITAL LETTER U WITH DIAERESIS AND ACUTE' where ujis=0x8FAAED;
--#
-- source: t/ctype_ujis_ucs2.test:1056
update t1 set name='U+01DB LATIN CAPITAL LETTER U WITH DIAERESIS AND GRAVE' where ujis=0x8FAAEE;
--#
-- source: t/ctype_ujis_ucs2.test:1057
update t1 set name='U+01D9 LATIN CAPITAL LETTER U WITH DIAERESIS AND CARON' where ujis=0x8FAAEF;
--#
-- source: t/ctype_ujis_ucs2.test:1058
update t1 set name='U+01D5 LATIN CAPITAL LETTER U WITH DIAERESIS AND MACRON' where ujis=0x8FAAF0;
--#
-- source: t/ctype_ujis_ucs2.test:1059
update t1 set name='U+0174 LATIN CAPITAL LETTER W WITH CIRCUMFLEX' where ujis=0x8FAAF1;
--#
-- source: t/ctype_ujis_ucs2.test:1060
update t1 set name='U+00DD LATIN CAPITAL LETTER Y WITH ACUTE' where ujis=0x8FAAF2;
--#
-- source: t/ctype_ujis_ucs2.test:1061
update t1 set name='U+0178 LATIN CAPITAL LETTER Y WITH DIAERESIS' where ujis=0x8FAAF3;
--#
-- source: t/ctype_ujis_ucs2.test:1062
update t1 set name='U+0176 LATIN CAPITAL LETTER Y WITH CIRCUMFLEX' where ujis=0x8FAAF4;
--#
-- source: t/ctype_ujis_ucs2.test:1063
update t1 set name='U+0179 LATIN CAPITAL LETTER Z WITH ACUTE' where ujis=0x8FAAF5;
--#
-- source: t/ctype_ujis_ucs2.test:1064
update t1 set name='U+017D LATIN CAPITAL LETTER Z WITH CARON' where ujis=0x8FAAF6;
--#
-- source: t/ctype_ujis_ucs2.test:1065
update t1 set name='U+017B LATIN CAPITAL LETTER Z WITH DOT ABOVE' where ujis=0x8FAAF7;
--#
-- source: t/ctype_ujis_ucs2.test:1066
update t1 set name='U+00E1 LATIN SMALL LETTER A WITH ACUTE' where ujis=0x8FABA1;
--#
-- source: t/ctype_ujis_ucs2.test:1067
update t1 set name='U+00E0 LATIN SMALL LETTER A WITH GRAVE' where ujis=0x8FABA2;
--#
-- source: t/ctype_ujis_ucs2.test:1068
update t1 set name='U+00E4 LATIN SMALL LETTER A WITH DIAERESIS' where ujis=0x8FABA3;
--#
-- source: t/ctype_ujis_ucs2.test:1069
update t1 set name='U+00E2 LATIN SMALL LETTER A WITH CIRCUMFLEX' where ujis=0x8FABA4;
--#
-- source: t/ctype_ujis_ucs2.test:1070
update t1 set name='U+0103 LATIN SMALL LETTER A WITH BREVE' where ujis=0x8FABA5;
--#
-- source: t/ctype_ujis_ucs2.test:1071
update t1 set name='U+01CE LATIN SMALL LETTER A WITH CARON' where ujis=0x8FABA6;
--#
-- source: t/ctype_ujis_ucs2.test:1072
update t1 set name='U+0101 LATIN SMALL LETTER A WITH MACRON' where ujis=0x8FABA7;
--#
-- source: t/ctype_ujis_ucs2.test:1073
update t1 set name='U+0105 LATIN SMALL LETTER A WITH OGONEK' where ujis=0x8FABA8;
--#
-- source: t/ctype_ujis_ucs2.test:1074
update t1 set name='U+00E5 LATIN SMALL LETTER A WITH RING ABOVE' where ujis=0x8FABA9;
--#
-- source: t/ctype_ujis_ucs2.test:1075
update t1 set name='U+00E3 LATIN SMALL LETTER A WITH TILDE' where ujis=0x8FABAA;
--#
-- source: t/ctype_ujis_ucs2.test:1076
update t1 set name='U+0107 LATIN SMALL LETTER C WITH ACUTE' where ujis=0x8FABAB;
--#
-- source: t/ctype_ujis_ucs2.test:1077
update t1 set name='U+0109 LATIN SMALL LETTER C WITH CIRCUMFLEX' where ujis=0x8FABAC;
--#
-- source: t/ctype_ujis_ucs2.test:1078
update t1 set name='U+010D LATIN SMALL LETTER C WITH CARON' where ujis=0x8FABAD;
--#
-- source: t/ctype_ujis_ucs2.test:1079
update t1 set name='U+00E7 LATIN SMALL LETTER C WITH CEDILLA' where ujis=0x8FABAE;
--#
-- source: t/ctype_ujis_ucs2.test:1080
update t1 set name='U+010B LATIN SMALL LETTER C WITH DOT ABOVE' where ujis=0x8FABAF;
--#
-- source: t/ctype_ujis_ucs2.test:1081
update t1 set name='U+010F LATIN SMALL LETTER D WITH CARON' where ujis=0x8FABB0;
--#
-- source: t/ctype_ujis_ucs2.test:1082
update t1 set name='U+00E9 LATIN SMALL LETTER E WITH ACUTE' where ujis=0x8FABB1;
--#
-- source: t/ctype_ujis_ucs2.test:1083
update t1 set name='U+00E8 LATIN SMALL LETTER E WITH GRAVE' where ujis=0x8FABB2;
--#
-- source: t/ctype_ujis_ucs2.test:1084
update t1 set name='U+00EB LATIN SMALL LETTER E WITH DIAERESIS' where ujis=0x8FABB3;
--#
-- source: t/ctype_ujis_ucs2.test:1085
update t1 set name='U+00EA LATIN SMALL LETTER E WITH CIRCUMFLEX' where ujis=0x8FABB4;
--#
-- source: t/ctype_ujis_ucs2.test:1086
update t1 set name='U+011B LATIN SMALL LETTER E WITH CARON' where ujis=0x8FABB5;
--#
-- source: t/ctype_ujis_ucs2.test:1087
update t1 set name='U+0117 LATIN SMALL LETTER E WITH DOT ABOVE' where ujis=0x8FABB6;
--#
-- source: t/ctype_ujis_ucs2.test:1088
update t1 set name='U+0113 LATIN SMALL LETTER E WITH MACRON' where ujis=0x8FABB7;
--#
-- source: t/ctype_ujis_ucs2.test:1089
update t1 set name='U+0119 LATIN SMALL LETTER E WITH OGONEK' where ujis=0x8FABB8;
--#
-- source: t/ctype_ujis_ucs2.test:1090
update t1 set name='U+01F5 LATIN SMALL LETTER G WITH ACUTE' where ujis=0x8FABB9;
--#
-- source: t/ctype_ujis_ucs2.test:1091
update t1 set name='U+011D LATIN SMALL LETTER G WITH CIRCUMFLEX' where ujis=0x8FABBA;
--#
-- source: t/ctype_ujis_ucs2.test:1092
update t1 set name='U+011F LATIN SMALL LETTER G WITH BREVE' where ujis=0x8FABBB;
--#
-- source: t/ctype_ujis_ucs2.test:1093
update t1 set name='U+0121 LATIN SMALL LETTER G WITH DOT ABOVE' where ujis=0x8FABBD;
--#
-- source: t/ctype_ujis_ucs2.test:1094
update t1 set name='U+0125 LATIN SMALL LETTER H WITH CIRCUMFLEX' where ujis=0x8FABBE;
--#
-- source: t/ctype_ujis_ucs2.test:1095
update t1 set name='U+00ED LATIN SMALL LETTER I WITH ACUTE' where ujis=0x8FABBF;
--#
-- source: t/ctype_ujis_ucs2.test:1096
update t1 set name='U+00EC LATIN SMALL LETTER I WITH GRAVE' where ujis=0x8FABC0;
--#
-- source: t/ctype_ujis_ucs2.test:1097
update t1 set name='U+00EF LATIN SMALL LETTER I WITH DIAERESIS' where ujis=0x8FABC1;
--#
-- source: t/ctype_ujis_ucs2.test:1098
update t1 set name='U+00EE LATIN SMALL LETTER I WITH CIRCUMFLEX' where ujis=0x8FABC2;
--#
-- source: t/ctype_ujis_ucs2.test:1099
update t1 set name='U+01D0 LATIN SMALL LETTER I WITH CARON' where ujis=0x8FABC3;
--#
-- source: t/ctype_ujis_ucs2.test:1100
update t1 set name='U+012B LATIN SMALL LETTER I WITH MACRON' where ujis=0x8FABC5;
--#
-- source: t/ctype_ujis_ucs2.test:1101
update t1 set name='U+012F LATIN SMALL LETTER I WITH OGONEK' where ujis=0x8FABC6;
--#
-- source: t/ctype_ujis_ucs2.test:1102
update t1 set name='U+0129 LATIN SMALL LETTER I WITH TILDE' where ujis=0x8FABC7;
--#
-- source: t/ctype_ujis_ucs2.test:1103
update t1 set name='U+0135 LATIN SMALL LETTER J WITH CIRCUMFLEX' where ujis=0x8FABC8;
--#
-- source: t/ctype_ujis_ucs2.test:1104
update t1 set name='U+0137 LATIN SMALL LETTER K WITH CEDILLA' where ujis=0x8FABC9;
--#
-- source: t/ctype_ujis_ucs2.test:1105
update t1 set name='U+013A LATIN SMALL LETTER L WITH ACUTE' where ujis=0x8FABCA;
--#
-- source: t/ctype_ujis_ucs2.test:1106
update t1 set name='U+013E LATIN SMALL LETTER L WITH CARON' where ujis=0x8FABCB;
--#
-- source: t/ctype_ujis_ucs2.test:1107
update t1 set name='U+013C LATIN SMALL LETTER L WITH CEDILLA' where ujis=0x8FABCC;
--#
-- source: t/ctype_ujis_ucs2.test:1108
update t1 set name='U+0144 LATIN SMALL LETTER N WITH ACUTE' where ujis=0x8FABCD;
--#
-- source: t/ctype_ujis_ucs2.test:1109
update t1 set name='U+0148 LATIN SMALL LETTER N WITH CARON' where ujis=0x8FABCE;
--#
-- source: t/ctype_ujis_ucs2.test:1110
update t1 set name='U+0146 LATIN SMALL LETTER N WITH CEDILLA' where ujis=0x8FABCF;
--#
-- source: t/ctype_ujis_ucs2.test:1111
update t1 set name='U+00F1 LATIN SMALL LETTER N WITH TILDE' where ujis=0x8FABD0;
--#
-- source: t/ctype_ujis_ucs2.test:1112
update t1 set name='U+00F3 LATIN SMALL LETTER O WITH ACUTE' where ujis=0x8FABD1;
--#
-- source: t/ctype_ujis_ucs2.test:1113
update t1 set name='U+00F2 LATIN SMALL LETTER O WITH GRAVE' where ujis=0x8FABD2;
--#
-- source: t/ctype_ujis_ucs2.test:1114
update t1 set name='U+00F6 LATIN SMALL LETTER O WITH DIAERESIS' where ujis=0x8FABD3;
--#
-- source: t/ctype_ujis_ucs2.test:1115
update t1 set name='U+00F4 LATIN SMALL LETTER O WITH CIRCUMFLEX' where ujis=0x8FABD4;
--#
-- source: t/ctype_ujis_ucs2.test:1116
update t1 set name='U+01D2 LATIN SMALL LETTER O WITH CARON' where ujis=0x8FABD5;
--#
-- source: t/ctype_ujis_ucs2.test:1117
update t1 set name='U+0151 LATIN SMALL LETTER O WITH DOUBLE ACUTE' where ujis=0x8FABD6;
--#
-- source: t/ctype_ujis_ucs2.test:1118
update t1 set name='U+014D LATIN SMALL LETTER O WITH MACRON' where ujis=0x8FABD7;
--#
-- source: t/ctype_ujis_ucs2.test:1119
update t1 set name='U+00F5 LATIN SMALL LETTER O WITH TILDE' where ujis=0x8FABD8;
--#
-- source: t/ctype_ujis_ucs2.test:1120
update t1 set name='U+0155 LATIN SMALL LETTER R WITH ACUTE' where ujis=0x8FABD9;
--#
-- source: t/ctype_ujis_ucs2.test:1121
update t1 set name='U+0159 LATIN SMALL LETTER R WITH CARON' where ujis=0x8FABDA;
--#
-- source: t/ctype_ujis_ucs2.test:1122
update t1 set name='U+0157 LATIN SMALL LETTER R WITH CEDILLA' where ujis=0x8FABDB;
--#
-- source: t/ctype_ujis_ucs2.test:1123
update t1 set name='U+015B LATIN SMALL LETTER S WITH ACUTE' where ujis=0x8FABDC;
--#
-- source: t/ctype_ujis_ucs2.test:1124
update t1 set name='U+015D LATIN SMALL LETTER S WITH CIRCUMFLEX' where ujis=0x8FABDD;
--#
-- source: t/ctype_ujis_ucs2.test:1125
update t1 set name='U+0161 LATIN SMALL LETTER S WITH CARON' where ujis=0x8FABDE;
--#
-- source: t/ctype_ujis_ucs2.test:1126
update t1 set name='U+015F LATIN SMALL LETTER S WITH CEDILLA' where ujis=0x8FABDF;
--#
-- source: t/ctype_ujis_ucs2.test:1127
update t1 set name='U+0165 LATIN SMALL LETTER T WITH CARON' where ujis=0x8FABE0;
--#
-- source: t/ctype_ujis_ucs2.test:1128
update t1 set name='U+0163 LATIN SMALL LETTER T WITH CEDILLA' where ujis=0x8FABE1;
--#
-- source: t/ctype_ujis_ucs2.test:1129
update t1 set name='U+00FA LATIN SMALL LETTER U WITH ACUTE' where ujis=0x8FABE2;
--#
-- source: t/ctype_ujis_ucs2.test:1130
update t1 set name='U+00F9 LATIN SMALL LETTER U WITH GRAVE' where ujis=0x8FABE3;
--#
-- source: t/ctype_ujis_ucs2.test:1131
update t1 set name='U+00FC LATIN SMALL LETTER U WITH DIAERESIS' where ujis=0x8FABE4;
--#
-- source: t/ctype_ujis_ucs2.test:1132
update t1 set name='U+00FB LATIN SMALL LETTER U WITH CIRCUMFLEX' where ujis=0x8FABE5;
--#
-- source: t/ctype_ujis_ucs2.test:1133
update t1 set name='U+016D LATIN SMALL LETTER U WITH BREVE' where ujis=0x8FABE6;
--#
-- source: t/ctype_ujis_ucs2.test:1134
update t1 set name='U+01D4 LATIN SMALL LETTER U WITH CARON' where ujis=0x8FABE7;
--#
-- source: t/ctype_ujis_ucs2.test:1135
update t1 set name='U+0171 LATIN SMALL LETTER U WITH DOUBLE ACUTE' where ujis=0x8FABE8;
--#
-- source: t/ctype_ujis_ucs2.test:1136
update t1 set name='U+016B LATIN SMALL LETTER U WITH MACRON' where ujis=0x8FABE9;
--#
-- source: t/ctype_ujis_ucs2.test:1137
update t1 set name='U+0173 LATIN SMALL LETTER U WITH OGONEK' where ujis=0x8FABEA;
--#
-- source: t/ctype_ujis_ucs2.test:1138
update t1 set name='U+016F LATIN SMALL LETTER U WITH RING ABOVE' where ujis=0x8FABEB;
--#
-- source: t/ctype_ujis_ucs2.test:1139
update t1 set name='U+0169 LATIN SMALL LETTER U WITH TILDE' where ujis=0x8FABEC;
--#
-- source: t/ctype_ujis_ucs2.test:1140
update t1 set name='U+01D8 LATIN SMALL LETTER U WITH DIAERESIS AND ACUTE' where ujis=0x8FABED;
--#
-- source: t/ctype_ujis_ucs2.test:1141
update t1 set name='U+01DC LATIN SMALL LETTER U WITH DIAERESIS AND GRAVE' where ujis=0x8FABEE;
--#
-- source: t/ctype_ujis_ucs2.test:1142
update t1 set name='U+01DA LATIN SMALL LETTER U WITH DIAERESIS AND CARON' where ujis=0x8FABEF;
--#
-- source: t/ctype_ujis_ucs2.test:1143
update t1 set name='U+01D6 LATIN SMALL LETTER U WITH DIAERESIS AND MACRON' where ujis=0x8FABF0;
--#
-- source: t/ctype_ujis_ucs2.test:1144
update t1 set name='U+0175 LATIN SMALL LETTER W WITH CIRCUMFLEX' where ujis=0x8FABF1;
--#
-- source: t/ctype_ujis_ucs2.test:1145
update t1 set name='U+00FD LATIN SMALL LETTER Y WITH ACUTE' where ujis=0x8FABF2;
--#
-- source: t/ctype_ujis_ucs2.test:1146
update t1 set name='U+00FF LATIN SMALL LETTER Y WITH DIAERESIS' where ujis=0x8FABF3;
--#
-- source: t/ctype_ujis_ucs2.test:1147
update t1 set name='U+0177 LATIN SMALL LETTER Y WITH CIRCUMFLEX' where ujis=0x8FABF4;
--#
-- source: t/ctype_ujis_ucs2.test:1148
update t1 set name='U+017A LATIN SMALL LETTER Z WITH ACUTE' where ujis=0x8FABF5;
--#
-- source: t/ctype_ujis_ucs2.test:1149
update t1 set name='U+017E LATIN SMALL LETTER Z WITH CARON' where ujis=0x8FABF6;
--#
-- source: t/ctype_ujis_ucs2.test:1150
update t1 set name='U+017C LATIN SMALL LETTER Z WITH DOT ABOVE' where ujis=0x8FABF7;
--#
-- source: t/ctype_ujis_ucs2.test:1153
update t1 set name='<CJK>' where ujis >= 0x8FB0A1 AND ujis <= 0x8FBFFE;
--#
-- source: t/ctype_ujis_ucs2.test:1156
update t1 set name='<CJK>' where ujis >= 0x8FC0A1 AND ujis <= 0x8FCFFE;
--#
-- source: t/ctype_ujis_ucs2.test:1159
update t1 set name='<CJK>' where ujis >= 0x8FD0A1 AND ujis <= 0x8FDFFE;
--#
-- source: t/ctype_ujis_ucs2.test:1162
update t1 set name='<CJK>' where ujis >= 0x8FE0A1 AND ujis <= 0x8FECFE;
--#
-- source: t/ctype_ujis_ucs2.test:1165
update t1 set name='U+9EF8 <CJK>' where ujis=0x8FEDA1;
--#
-- source: t/ctype_ujis_ucs2.test:1166
update t1 set name='U+9EFF <CJK>' where ujis=0x8FEDA2;
--#
-- source: t/ctype_ujis_ucs2.test:1167
update t1 set name='U+9F02 <CJK>' where ujis=0x8FEDA3;
--#
-- source: t/ctype_ujis_ucs2.test:1168
update t1 set name='U+9F03 <CJK>' where ujis=0x8FEDA4;
--#
-- source: t/ctype_ujis_ucs2.test:1169
update t1 set name='U+9F09 <CJK>' where ujis=0x8FEDA5;
--#
-- source: t/ctype_ujis_ucs2.test:1170
update t1 set name='U+9F0F <CJK>' where ujis=0x8FEDA6;
--#
-- source: t/ctype_ujis_ucs2.test:1171
update t1 set name='U+9F10 <CJK>' where ujis=0x8FEDA7;
--#
-- source: t/ctype_ujis_ucs2.test:1172
update t1 set name='U+9F11 <CJK>' where ujis=0x8FEDA8;
--#
-- source: t/ctype_ujis_ucs2.test:1173
update t1 set name='U+9F12 <CJK>' where ujis=0x8FEDA9;
--#
-- source: t/ctype_ujis_ucs2.test:1174
update t1 set name='U+9F14 <CJK>' where ujis=0x8FEDAA;
--#
-- source: t/ctype_ujis_ucs2.test:1175
update t1 set name='U+9F16 <CJK>' where ujis=0x8FEDAB;
--#
-- source: t/ctype_ujis_ucs2.test:1176
update t1 set name='U+9F17 <CJK>' where ujis=0x8FEDAC;
--#
-- source: t/ctype_ujis_ucs2.test:1177
update t1 set name='U+9F19 <CJK>' where ujis=0x8FEDAD;
--#
-- source: t/ctype_ujis_ucs2.test:1178
update t1 set name='U+9F1A <CJK>' where ujis=0x8FEDAE;
--#
-- source: t/ctype_ujis_ucs2.test:1179
update t1 set name='U+9F1B <CJK>' where ujis=0x8FEDAF;
--#
-- source: t/ctype_ujis_ucs2.test:1181
update t1 set name='U+9F1F <CJK>' where ujis=0x8FEDB0;
--#
-- source: t/ctype_ujis_ucs2.test:1182
update t1 set name='U+9F22 <CJK>' where ujis=0x8FEDB1;
--#
-- source: t/ctype_ujis_ucs2.test:1183
update t1 set name='U+9F26 <CJK>' where ujis=0x8FEDB2;
--#
-- source: t/ctype_ujis_ucs2.test:1184
update t1 set name='U+9F2A <CJK>' where ujis=0x8FEDB3;
--#
-- source: t/ctype_ujis_ucs2.test:1185
update t1 set name='U+9F2B <CJK>' where ujis=0x8FEDB4;
--#
-- source: t/ctype_ujis_ucs2.test:1186
update t1 set name='U+9F2F <CJK>' where ujis=0x8FEDB5;
--#
-- source: t/ctype_ujis_ucs2.test:1187
update t1 set name='U+9F31 <CJK>' where ujis=0x8FEDB6;
--#
-- source: t/ctype_ujis_ucs2.test:1188
update t1 set name='U+9F32 <CJK>' where ujis=0x8FEDB7;
--#
-- source: t/ctype_ujis_ucs2.test:1189
update t1 set name='U+9F34 <CJK>' where ujis=0x8FEDB8;
--#
-- source: t/ctype_ujis_ucs2.test:1190
update t1 set name='U+9F37 <CJK>' where ujis=0x8FEDB9;
--#
-- source: t/ctype_ujis_ucs2.test:1191
update t1 set name='U+9F39 <CJK>' where ujis=0x8FEDBA;
--#
-- source: t/ctype_ujis_ucs2.test:1192
update t1 set name='U+9F3A <CJK>' where ujis=0x8FEDBB;
--#
-- source: t/ctype_ujis_ucs2.test:1193
update t1 set name='U+9F3C <CJK>' where ujis=0x8FEDBC;
--#
-- source: t/ctype_ujis_ucs2.test:1194
update t1 set name='U+9F3D <CJK>' where ujis=0x8FEDBD;
--#
-- source: t/ctype_ujis_ucs2.test:1195
update t1 set name='U+9F3F <CJK>' where ujis=0x8FEDBE;
--#
-- source: t/ctype_ujis_ucs2.test:1196
update t1 set name='U+9F41 <CJK>' where ujis=0x8FEDBF;
--#
-- source: t/ctype_ujis_ucs2.test:1198
update t1 set name='U+9F43 <CJK>' where ujis=0x8FEDC0;
--#
-- source: t/ctype_ujis_ucs2.test:1199
update t1 set name='U+9F44 <CJK>' where ujis=0x8FEDC1;
--#
-- source: t/ctype_ujis_ucs2.test:1200
update t1 set name='U+9F45 <CJK>' where ujis=0x8FEDC2;
--#
-- source: t/ctype_ujis_ucs2.test:1201
update t1 set name='U+9F46 <CJK>' where ujis=0x8FEDC3;
--#
-- source: t/ctype_ujis_ucs2.test:1202
update t1 set name='U+9F47 <CJK>' where ujis=0x8FEDC4;
--#
-- source: t/ctype_ujis_ucs2.test:1203
update t1 set name='U+9F53 <CJK>' where ujis=0x8FEDC5;
--#
-- source: t/ctype_ujis_ucs2.test:1204
update t1 set name='U+9F55 <CJK>' where ujis=0x8FEDC6;
--#
-- source: t/ctype_ujis_ucs2.test:1205
update t1 set name='U+9F56 <CJK>' where ujis=0x8FEDC7;
--#
-- source: t/ctype_ujis_ucs2.test:1206
update t1 set name='U+9F57 <CJK>' where ujis=0x8FEDC8;
--#
-- source: t/ctype_ujis_ucs2.test:1207
update t1 set name='U+9F58 <CJK>' where ujis=0x8FEDC9;
--#
-- source: t/ctype_ujis_ucs2.test:1208
update t1 set name='U+9F5A <CJK>' where ujis=0x8FEDCA;
--#
-- source: t/ctype_ujis_ucs2.test:1209
update t1 set name='U+9F5D <CJK>' where ujis=0x8FEDCB;
--#
-- source: t/ctype_ujis_ucs2.test:1210
update t1 set name='U+9F5E <CJK>' where ujis=0x8FEDCC;
--#
-- source: t/ctype_ujis_ucs2.test:1211
update t1 set name='U+9F68 <CJK>' where ujis=0x8FEDCD;
--#
-- source: t/ctype_ujis_ucs2.test:1212
update t1 set name='U+9F69 <CJK>' where ujis=0x8FEDCE;
--#
-- source: t/ctype_ujis_ucs2.test:1213
update t1 set name='U+9F6D <CJK>' where ujis=0x8FEDCF;
--#
-- source: t/ctype_ujis_ucs2.test:1215
update t1 set name='U+9F6E <CJK>' where ujis=0x8FEDD0;
--#
-- source: t/ctype_ujis_ucs2.test:1216
update t1 set name='U+9F6F <CJK>' where ujis=0x8FEDD1;
--#
-- source: t/ctype_ujis_ucs2.test:1217
update t1 set name='U+9F70 <CJK>' where ujis=0x8FEDD2;
--#
-- source: t/ctype_ujis_ucs2.test:1218
update t1 set name='U+9F71 <CJK>' where ujis=0x8FEDD3;
--#
-- source: t/ctype_ujis_ucs2.test:1219
update t1 set name='U+9F73 <CJK>' where ujis=0x8FEDD4;
--#
-- source: t/ctype_ujis_ucs2.test:1220
update t1 set name='U+9F75 <CJK>' where ujis=0x8FEDD5;
--#
-- source: t/ctype_ujis_ucs2.test:1221
update t1 set name='U+9F7A <CJK>' where ujis=0x8FEDD6;
--#
-- source: t/ctype_ujis_ucs2.test:1222
update t1 set name='U+9F7D <CJK>' where ujis=0x8FEDD7;
--#
-- source: t/ctype_ujis_ucs2.test:1223
update t1 set name='U+9F8F <CJK>' where ujis=0x8FEDD8;
--#
-- source: t/ctype_ujis_ucs2.test:1224
update t1 set name='U+9F90 <CJK>' where ujis=0x8FEDD9;
--#
-- source: t/ctype_ujis_ucs2.test:1225
update t1 set name='U+9F91 <CJK>' where ujis=0x8FEDDA;
--#
-- source: t/ctype_ujis_ucs2.test:1226
update t1 set name='U+9F92 <CJK>' where ujis=0x8FEDDB;
--#
-- source: t/ctype_ujis_ucs2.test:1227
update t1 set name='U+9F94 <CJK>' where ujis=0x8FEDDC;
--#
-- source: t/ctype_ujis_ucs2.test:1228
update t1 set name='U+9F96 <CJK>' where ujis=0x8FEDDD;
--#
-- source: t/ctype_ujis_ucs2.test:1229
update t1 set name='U+9F97 <CJK>' where ujis=0x8FEDDE;
--#
-- source: t/ctype_ujis_ucs2.test:1230
update t1 set name='U+9F9E <CJK>' where ujis=0x8FEDDF;
--#
-- source: t/ctype_ujis_ucs2.test:1232
update t1 set name='U+9FA1 <CJK>' where ujis=0x8FEDE0;
--#
-- source: t/ctype_ujis_ucs2.test:1233
update t1 set name='U+9FA2 <CJK>' where ujis=0x8FEDE1;
--#
-- source: t/ctype_ujis_ucs2.test:1234
update t1 set name='U+9FA3 <CJK>' where ujis=0x8FEDE2;
--#
-- source: t/ctype_ujis_ucs2.test:1235
update t1 set name='U+9FA5 <CJK>' where ujis=0x8FEDE3;
--#
-- source: t/ctype_ujis_ucs2.test:1238
update t1 set name='User defined range #2' where ujis >= 0x8FF5A1 and ujis <= 0x8FFEFE;
--#
-- source: t/ctype_ujis_ucs2.test:1241
update t1 set name='UNASSIGNED' where name='';
--#
-- source: t/ctype_ujis_ucs2.test:1243
SET @@session.max_error_count = 0;
--#
-- source: t/ctype_ujis_ucs2.test:1244
update ignore t1 set ucs2=ujis, ujis2=ucs2;
--#
-- source: t/ctype_ujis_ucs2.test:1247
select hex(ujis), hex(ucs2), hex(ujis2), name from t1 where ujis=ujis2 order by ujis;
--#
-- source: t/ctype_ujis_ucs2.test:1249
select hex(ujis), hex(ucs2), hex(ujis2), name from t1 where ujis<>ujis2 order by ujis;
--#
-- source: t/ctype_ujis_ucs2.test:1258
create table t1 (
  ujis varchar(1) character set ujis,
  name varchar(64),
  ucs2 varchar(1) character set ucs2,
  ujis2 varchar(1) character set ujis
);
--#
-- source: t/ctype_ujis_ucs2.test:1264
insert into t1 (ujis,name) values (0x5C,     'U+005C REVERSE SOLIDUS');
--#
-- source: t/ctype_ujis_ucs2.test:1265
insert into t1 (ujis,name) values (0x7E,     'U+007E TILDE');
--#
-- source: t/ctype_ujis_ucs2.test:1266
insert into t1 (ujis,name) values (0xA1B1,   'U+FFE3 FULLWIDTH MACRON');
--#
-- source: t/ctype_ujis_ucs2.test:1267
insert into t1 (ujis,name) values (0xA1BD,   'U+2015 HORIZONTAL BAR');
--#
-- source: t/ctype_ujis_ucs2.test:1268
insert into t1 (ujis,name) values (0xA1C0,   'U+005C REVERSE SOLIDUS');
--#
-- source: t/ctype_ujis_ucs2.test:1269
insert into t1 (ujis,name) values (0xA1C1,   'U+301C WAVE DASH');
--#
-- source: t/ctype_ujis_ucs2.test:1270
insert into t1 (ujis,name) values (0xA1C2,   'U+2016 DOUBLE VERTICAL LINE');
--#
-- source: t/ctype_ujis_ucs2.test:1271
insert into t1 (ujis,name) values (0xA1DD,   'U+2212 MINUS SIGN');
--#
-- source: t/ctype_ujis_ucs2.test:1272
insert into t1 (ujis,name) values (0xA1F1,   'U+00A2 CENT SIGN');
--#
-- source: t/ctype_ujis_ucs2.test:1273
insert into t1 (ujis,name) values (0xA1F2,   'U+00A3 POUND SIGN');
--#
-- source: t/ctype_ujis_ucs2.test:1274
insert into t1 (ujis,name) values (0xA1EF,   'U+FFE5 FULLWIDTH YEN SIGN');
--#
-- source: t/ctype_ujis_ucs2.test:1275
insert into t1 (ujis,name) values (0xA2CC,   'U+00AC NOT SIGN');
--#
-- source: t/ctype_ujis_ucs2.test:1276
insert into t1 (ujis,name) values (0x8FA2B7, 'U+007E TILDE');
--#
-- source: t/ctype_ujis_ucs2.test:1277
insert into t1 (ujis,name) values (0x8FA2C3, 'U+00A6 BROKEN BAR');
--#
-- source: t/ctype_ujis_ucs2.test:1278
update t1 set ucs2=ujis, ujis2=ucs2;
--#
-- source: t/ctype_ujis_ucs2.test:1279
select hex(ujis), hex(ucs2), hex(ujis2), name from t1;
--#
-- source: t/ctype_ujis_ucs2.test:1285
create table t1 (
  ujis char(1) character set ujis,
  ucs2 char(1) character set ucs2,
  name char(64)
);
--#
-- source: t/ctype_ujis_ucs2.test:1290
insert into t1 (ucs2,name) values (0x00A5,'U+00A5 YEN SIGN');
--#
-- source: t/ctype_ujis_ucs2.test:1291
insert into t1 (ucs2,name) values (0x2014,'U+2014 EM DASH');
--#
-- source: t/ctype_ujis_ucs2.test:1292
insert into t1 (ucs2,name) values (0x203E,'U+203E OVERLINE');
--#
-- source: t/ctype_ujis_ucs2.test:1293
insert into t1 (ucs2,name) values (0x2225,'U+2225 PARALLEL TO');
--#
-- source: t/ctype_ujis_ucs2.test:1294
insert into t1 (ucs2,name) values (0xFF0D,'U+FF0D FULLWIDTH HYPHEN-MINUS');
--#
-- source: t/ctype_ujis_ucs2.test:1295
insert into t1 (ucs2,name) values (0xFF3C,'U+FF3C FULLWIDTH REVERSE SOLIDUS');
--#
-- source: t/ctype_ujis_ucs2.test:1296
insert into t1 (ucs2,name) values (0xFF5E,'U+FF5E FULLWIDTH TILDE');
--#
-- source: t/ctype_ujis_ucs2.test:1297
insert into t1 (ucs2,name) values (0xFFE0,'U+FFE0 FULLWIDTH CENT SIGN');
--#
-- source: t/ctype_ujis_ucs2.test:1298
insert into t1 (ucs2,name) values (0xFFE1,'U+FFE1 FULLWIDTH POUND SIGN');
--#
-- source: t/ctype_ujis_ucs2.test:1299
insert into t1 (ucs2,name) values (0xFFE2,'U+FFE2 FULLWIDTH NOT SIGN');
--#
-- source: t/ctype_ujis_ucs2.test:1300
insert into t1 (ucs2,name) values (0xFFE4,'U+FFE4 FULLWIDTH BROKEN BAR');
--#
-- source: t/ctype_ujis_ucs2.test:1301
update ignore t1 set ujis=ucs2;
--#
-- source: t/ctype_ujis_ucs2.test:1302
select hex(ucs2),hex(ujis),name from t1 order by name;
--#
-- source: t/ctype_unicode900.test:15
SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;
--#
-- source: t/ctype_unicode900.test:17
SET @test_character_set= 'utf8mb4';
--#
-- source: t/ctype_unicode900.test:18
SET @test_collation= 'utf8mb4_0900_ai_ci';
--#
-- source: t/ctype_unicode900.test:45
SELECT ASCII('ABC');
--#
-- source: t/ctype_unicode900.test:46
SELECT BIT_LENGTH('a');
--#
-- source: t/ctype_unicode900.test:66
SELECT HEX(WEIGHT_STRING('aA'));
--#
-- source: t/ctype_unicode900.test:81
SELECT 'a' LIKE 'a';
--#
-- source: t/ctype_unicode900.test:82
SELECT 'A' LIKE 'a';
--#
-- source: t/ctype_unicode900.test:87
CREATE TABLE t1 (c VARCHAR(10) CHARACTER SET utf8mb4);
--#
-- source: t/ctype_unicode900.test:91
SELECT HEX(ANY_VALUE(c)), COUNT(c) FROM t1 GROUP BY c COLLATE utf8mb4_0900_ai_ci;
--#
-- source: t/ctype_unicode900.test:94
CREATE TABLE t1 (a VARCHAR(10), b VARCHAR(10)) COLLATE utf8mb4_0900_ai_ci;
--#
-- source: t/ctype_unicode900.test:98
SELECT a = b FROM t1;
--#
-- source: t/ctype_unicode900.test:102
CREATE TABLE t1 (c1 CHAR(10) CHARACTER SET utf8mb4);
--#
-- source: t/ctype_unicode900.test:131
CREATE TABLE t1 (a VARCHAR(1)) COLLATE utf8mb4_da_0900_ai_ci;
--#
-- source: t/ctype_unicode900.test:133
INSERT INTO t1 VALUES('a'), ('b'), ('c'), ('d'), ('e');
--#
-- source: t/ctype_unicode900.test:134
SELECT HEX(a), HEX(WEIGHT_STRING(a)) FROM t1 ORDER BY a;
--#
-- source: t/ctype_unicode900.test:142
CREATE TABLE t1 (a VARCHAR(10), b VARCHAR(10)) COLLATE utf8mb4_da_0900_ai_ci;
--#
-- source: t/ctype_unicode900.test:147
CREATE TABLE t1(a VARCHAR(10), b VARCHAR(10)) COLLATE utf8mb4_hu_0900_ai_ci;
--#
-- source: t/ctype_unicode900.test:152
CREATE TABLE t1(a VARCHAR(10)) COLLATE utf8mb4_et_0900_ai_ci;
--#
-- source: t/ctype_unicode900.test:157
CREATE TABLE t1(a VARCHAR(10), b VARCHAR(10)) COLLATE utf8mb4_et_0900_ai_ci;
--#
-- source: t/ctype_unicode900.test:162
CREATE TABLE t1(a VARCHAR(10), b VARCHAR(10)) COLLATE utf8mb4_cs_0900_ai_ci;
--#
-- source: t/ctype_unicode900.test:168
CREATE TABLE t1(grp int, ch VARCHAR(10)) COLLATE utf8mb4_hr_0900_ai_ci;
--#
-- source: t/ctype_unicode900.test:187
CREATE TABLE t1 (v VARCHAR(20) COLLATE utf8mb4_hu_0900_ai_ci);
--#
-- source: t/ctype_unicode900.test:196
CREATE TABLE t1 (a VARCHAR(10)) COLLATE utf8mb4_ru_0900_ai_ci;
--#
-- source: t/ctype_unicode900.test:222
SELECT HEX(codepoint), codepoint, glyph, description FROM t1 ORDER BY glyph, codepoint;
--#
-- source: t/ctype_unicode900_as_ci.test:7
SET NAMES utf8mb4 COLLATE utf8mb4_0900_as_ci;
--#
-- source: t/ctype_unicode900_as_ci.test:10
SET @test_collation= 'utf8mb4_0900_as_ci';
--#
-- source: t/ctype_unicode900_as_ci.test:35
SELECT HEX(ANY_VALUE(c)), COUNT(c) FROM t1 GROUP BY c COLLATE utf8mb4_0900_as_ci;
--#
-- source: t/ctype_unicode900_as_ci.test:39
CREATE TABLE t1 (c1 CHAR(10) COLLATE utf8mb4_0900_as_ci);
--#
-- source: t/ctype_unicode900_as_ci.test:44
SELECT c1, HEX(WEIGHT_STRING(c1)) FROM t1 ORDER BY c1, HEX(c1) COLLATE utf8mb4_0900_as_ci;
--#
-- source: t/ctype_unicode900_as_cs.test:11
SET NAMES utf8mb4 COLLATE utf8mb4_0900_as_cs;
--#
-- source: t/ctype_unicode900_as_cs.test:14
SET @test_collation= 'utf8mb4_0900_as_cs';
--#
-- source: t/ctype_unicode900_as_cs.test:87
SELECT HEX(ANY_VALUE(c)), COUNT(c) FROM t1 GROUP BY c COLLATE utf8mb4_0900_as_cs;
--#
-- source: t/ctype_unicode900_as_cs.test:90
CREATE TABLE t1 (a VARCHAR(10), b VARCHAR(10)) COLLATE utf8mb4_0900_as_cs;
--#
-- source: t/ctype_unicode900_as_cs.test:98
CREATE TABLE t1 (c1 CHAR(10) COLLATE utf8mb4_0900_as_cs);
--#
-- source: t/ctype_unicode900_as_cs.test:104
SELECT c1, hex(weight_string(c1)) FROM t1 ORDER BY c1 COLLATE utf8mb4_0900_as_cs;
--#
-- source: t/ctype_unicode900_as_cs.test:108
CREATE TABLE t1 (a CHAR(10)) COLLATE utf8mb4_da_0900_as_cs;
--#
-- source: t/ctype_unicode900_as_cs.test:113
CREATE TABLE t1 (a VARCHAR(10), b VARCHAR(10)) COLLATE utf8mb4_da_0900_as_cs;
--#
-- source: t/ctype_unicode900_as_cs.test:130
SELECT a > b FROM t1;
--#
-- source: t/ctype_unicode900_as_cs.test:133
CREATE TABLE t1 (a VARCHAR(10), b VARCHAR(10), c integer) COLLATE utf8mb4_vi_0900_as_cs;
--#
-- source: t/ctype_unicode900_as_cs.test:170
SELECT a, b, c FROM t1 where (a > b) <> c;
--#
-- source: t/ctype_unicode900_as_cs.test:185
CREATE TABLE t1(a CHAR, b CHAR, c INTEGER) COLLATE utf8mb4_vi_0900_as_cs;
--#
-- source: t/ctype_unicode900_as_cs.test:195
CREATE TABLE t1(a CHAR, description VARCHAR(30)) COLLATE utf8mb4_ja_0900_as_cs;
--#
-- source: t/ctype_unicode900_as_cs.test:210
CREATE TABLE t1(a CHAR, description VARCHAR(30)) COLLATE utf8mb4_ja_0900_as_cs_ks;
--#
-- source: t/ctype_unicode900_as_cs.test:229
SELECT STRCMP(@s1 COLLATE utf8mb4_ja_0900_as_cs, @s2 COLLATE utf8mb4_ja_0900_as_cs);
--#
-- source: t/ctype_unicode900_as_cs.test:230
SELECT STRCMP(@s2 COLLATE utf8mb4_ja_0900_as_cs, @s3 COLLATE utf8mb4_ja_0900_as_cs);
--#
-- source: t/ctype_unicode900_as_cs.test:231
SELECT STRCMP(@s3 COLLATE utf8mb4_ja_0900_as_cs, @s4 COLLATE utf8mb4_ja_0900_as_cs);
--#
-- source: t/ctype_unicode900_as_cs.test:232
SELECT STRCMP(@s1 COLLATE utf8mb4_ja_0900_as_cs_ks, @s2 COLLATE utf8mb4_ja_0900_as_cs_ks);
--#
-- source: t/ctype_unicode900_as_cs.test:233
SELECT STRCMP(@s2 COLLATE utf8mb4_ja_0900_as_cs_ks, @s3 COLLATE utf8mb4_ja_0900_as_cs_ks);
--#
-- source: t/ctype_unicode900_as_cs.test:234
SELECT STRCMP(@s3 COLLATE utf8mb4_ja_0900_as_cs_ks, @s4 COLLATE utf8mb4_ja_0900_as_cs_ks);
--#
-- source: t/ctype_unicode900_as_cs.test:241
CREATE TABLE t1(a VARCHAR(20)) COLLATE utf8mb4_ja_0900_as_cs_ks;
--#
-- source: t/ctype_unicode900_as_cs.test:249
CREATE TABLE t1(a VARCHAR(20), KEY a (a)) COLLATE utf8mb4_ja_0900_as_cs_ks
PARTITION BY KEY (a) PARTITIONS 3;
--#
-- source: t/ctype_unicode900_as_cs.test:258
CREATE TABLE t1 (a VARCHAR(10)) COLLATE utf8mb4_ru_0900_as_cs;
--#
-- source: t/ctype_unicode900_as_cs.test:302
CREATE TABLE t1(a VARCHAR(10)) COLLATE utf8mb4_zh_0900_as_cs;
--#
-- source: t/ctype_unicode900_as_cs.test:324
CREATE TABLE t1(a VARCHAR(10), b VARCHAR(10)) COLLATE utf8mb4_zh_0900_as_cs;
--#
-- source: t/ctype_unicode900_casetable.test:9
SET collation_connection=utf8mb4_0900_ai_ci;
--#
-- source: t/ctype_unicode900_casetable.test:14
CREATE TABLE t1 (b CHAR(1)) ENGINE=INNODB;
--#
-- source: t/ctype_unicode900_casetable.test:24
CREATE TABLE t1 (code char(4)) ENGINE=INNODB;
--#
-- source: t/ctype_unicode900_casetable.test:25
INSERT INTO t1 SELECT CONCAT(head, tail) FROM head, tail ORDER BY
head, tail;
--#
-- source: t/ctype_unicode900_casetable.test:28
CREATE TABLE t2 (code CHAR(4)) ENGINE=INNODB;
--#
-- source: t/ctype_unicode900_casetable.test:29
INSERT INTO t2 VALUES
('0000'), ('0001'), ('0002'), ('0003'), ('0004'), ('0005'),
('0006'), ('0007'), ('0008'), ('0009'), ('000A'), ('000B'),
('000C'), ('000D'), ('000E'), ('000F'), ('0010');
--#
-- source: t/ctype_unicode900_casetable.test:34
CREATE TABLE fulltable (code char(1)) CHARACTER SET UTF32 ENGINE=INNODB;
--#
-- source: t/ctype_unicode900_casetable.test:35
INSERT INTO fulltable SELECT UNHEX(CONCAT(t2.code, t1.code)) FROM t1, t2
WHERE (UNHEX(CONCAT(t2.code, t1.code)) <= 0x0000D7FF)
 OR
      ( (UNHEX(CONCAT(t2.code, t1.code)) >= 0x0000E000) AND
        (UNHEX(CONCAT(t2.code, t1.code)) <= 0x0010FFFF)    )
ORDER BY t2.code, t1.code;
--#
-- source: t/ctype_unicode900_casetable.test:62
DROP TABLE fulltable;
--#
-- source: t/ctype_utf16.test:6
SET character_set_connection=utf16;
--#
-- source: t/ctype_utf16.test:7
select hex('a'), hex('a ');
--#
-- source: t/ctype_utf16.test:27
CREATE TABLE t1 (word VARCHAR(64), word2 CHAR(64)) CHARACTER SET utf16;
--#
-- source: t/ctype_utf16.test:63
select hex(l), hex(r) from t1;
--#
-- source: t/ctype_utf16.test:66
create table t1 (f1 char(30));
--#
-- source: t/ctype_utf16.test:67
insert into t1 values ("103000"), ("22720000"), ("3401200"), ("78000");
--#
-- source: t/ctype_utf16.test:68
select lpad(f1, 12, "-o-/") from t1;
--#
-- source: t/ctype_utf16.test:82
CREATE TABLE t1 (a VARCHAR(10) CHARACTER SET utf16);
--#
-- source: t/ctype_utf16.test:93
CREATE TABLE t1 (word varchar(64) NOT NULL, PRIMARY KEY (word))
CHARACTER SET utf16;
--#
-- source: t/ctype_utf16.test:113
SELECT hex(cast(0xAA as char character set utf16));
--#
-- source: t/ctype_utf16.test:119
CREATE TABLE t1 (a char(10) character set utf16);
--#
-- source: t/ctype_utf16.test:120
INSERT INTO t1 VALUES (0x1),(0x11),(0x111),(0x1111),(0x11111);
--#
-- source: t/ctype_utf16.test:124
CREATE TABLE t1 (a varchar(10) character set utf16);
--#
-- source: t/ctype_utf16.test:129
CREATE TABLE t1 (a text character set utf16);
--#
-- source: t/ctype_utf16.test:134
CREATE TABLE t1 (a mediumtext character set utf16);
--#
-- source: t/ctype_utf16.test:139
CREATE TABLE t1 (a longtext character set utf16);
--#
-- source: t/ctype_utf16.test:159
create table t1(a char(1)) default charset utf16;
--#
-- source: t/ctype_utf16.test:179
create table t1 (a enum('x','y','z') character set utf16);
--#
-- source: t/ctype_utf16.test:208
create table t1(a enum('a','b','c')) default character set utf16;
--#
-- source: t/ctype_utf16.test:216
SET collation_connection='utf16_general_ci';
--#
-- source: t/ctype_utf16.test:220
SET collation_connection='utf16_bin';
--#
-- source: t/ctype_utf16.test:277
create table t1 (utext varchar(20) character set utf16);
--#
-- source: t/ctype_utf16.test:319
CREATE TABLE t1 (
  status enum('active','passive') character set utf16 collate utf16_general_ci 
    NOT NULL default 'passive'
);
--#
-- source: t/ctype_utf16.test:342
CREATE TABLE t1 (a varchar(64) character set utf16, b decimal(10,3));
--#
-- source: t/ctype_utf16.test:345
SELECT *, hex(a) FROM t1;
--#
-- source: t/ctype_utf16.test:366
set character_set_connection=utf16;
--#
-- source: t/ctype_utf16.test:387
set collation_connection=utf16_general_ci;
--#
-- source: t/ctype_utf16.test:391
select position('bb' in 'abba');
--#
-- source: t/ctype_utf16.test:396
create table t1 (a varchar(10) character set utf16) engine=heap;
--#
-- source: t/ctype_utf16.test:397
insert into t1 values ('a'),('A'),('b'),('B');
--#
-- source: t/ctype_utf16.test:405
select char_length('abcd'), octet_length('abcd');
--#
-- source: t/ctype_utf16.test:412
select left('abcd',2);
--#
-- source: t/ctype_utf16.test:419
create table t1 (a varchar(10) character set utf16);
--#
-- source: t/ctype_utf16.test:448
create table t1 (s1 varchar(50) character set ucs2);
--#
-- source: t/ctype_utf16.test:449
insert into t1 values (0xdf84);
--#
-- source: t/ctype_utf16.test:450
alter table t1 modify column s1 varchar(50) character set utf16;
--#
-- source: t/ctype_utf16.test:451
select hex(s1) from t1;
--#
-- source: t/ctype_utf16.test:457
create table t1 (s1 varchar(5) character set ucs2, s2 varchar(5) character set utf16);
--#
-- source: t/ctype_utf16.test:458
insert into t1 (s1) values (0xdf84);
--#
-- source: t/ctype_utf16.test:459
update ignore t1 set s2 = s1;
--#
-- source: t/ctype_utf16.test:468
create table t1 (a char(10)) character set utf16;
--#
-- source: t/ctype_utf16.test:469
insert into t1 values ('a   ');
--#
-- source: t/ctype_utf16.test:476
select upper('abcd'), lower('ABCD');
--#
-- source: t/ctype_utf16.test:495
insert into t1 values (123456);
--#
-- source: t/ctype_utf16.test:502
select hex(soundex('a'));
--#
-- source: t/ctype_utf16.test:511
create table t1 (a enum ('a','b','c')) character set utf16;
--#
-- source: t/ctype_utf16.test:512
insert into t1 values ('1');
--#
-- source: t/ctype_utf16.test:528
select 1.1 + '1.2';
--#
-- source: t/ctype_utf16.test:529
select 1.1 + '1.2xxx';
--#
-- source: t/ctype_utf16.test:533
select left('aaa','1');
--#
-- source: t/ctype_utf16.test:539
insert into t1 values ('-1234.1e2');
--#
-- source: t/ctype_utf16.test:540
insert ignore into t1 values ('-1234.1e2xxxx');
--#
-- source: t/ctype_utf16.test:541
insert into t1 values ('-1234.1e2    ');
--#
-- source: t/ctype_utf16.test:549
insert into t1 values ('1 ');
--#
-- source: t/ctype_utf16.test:550
insert ignore into t1 values ('1 x');
--#
-- source: t/ctype_utf16.test:558
create table t1 (a varchar(17000) character set utf16);
--#
-- source: t/ctype_utf16.test:567
create table t1 (a varchar(150) character set utf16 primary key);
--#
-- source: t/ctype_utf16.test:571
create table t1 (a varchar(334) character set utf16 primary key) ROW_FORMAT=COMPACT;
--#
-- source: t/ctype_utf16.test:576
create table t1 (a char(1) character set utf16);
--#
-- source: t/ctype_utf16.test:577
insert into t1 values (0xD800DC00),(0xD800DCFF),(0xDB7FDC00),(0xDB7FDCFF);
--#
-- source: t/ctype_utf16.test:578
insert into t1 values (0x00C0), (0x00FF),(0xE000), (0xFFFF);
--#
-- source: t/ctype_utf16.test:593
SET collation_connection=utf16_general_ci;
--#
-- source: t/ctype_utf16.test:601
CREATE TABLE t1 AS SELECT repeat('a',2) as s1 LIMIT 0;
--#
-- source: t/ctype_utf16.test:603
INSERT INTO t1 VALUES ('ab'),('AE'),('ab'),('AE');
--#
-- source: t/ctype_utf16.test:605
SET max_sort_length=4;
--#
-- source: t/ctype_utf16.test:608
SET max_sort_length=DEFAULT;
--#
-- source: t/ctype_utf16.test:614
CREATE TABLE t1 (
  s1 TINYTEXT CHARACTER SET utf16,
  s2 TEXT CHARACTER SET utf16,
  s3 MEDIUMTEXT CHARACTER SET utf16,
  s4 LONGTEXT CHARACTER SET utf16
);
--#
-- source: t/ctype_utf16.test:621
SET NAMES utf8mb3, @@character_set_results=NULL;
--#
-- source: t/ctype_utf16.test:622
SELECT *, HEX(s1) FROM t1;
--#
-- source: t/ctype_utf16.test:628
CREATE TABLE t2 AS SELECT CONCAT(s1) FROM t1;
--#
-- source: t/ctype_utf16.test:635
SELECT CASE _latin1'a' WHEN _utf16'a' THEN 'A' END;
--#
-- source: t/ctype_utf16.test:636
SELECT CASE _utf16'a' WHEN _latin1'a' THEN 'A' END;
--#
-- source: t/ctype_utf16.test:637
CREATE TABLE t1 (s1 CHAR(5) CHARACTER SET utf16);
--#
-- source: t/ctype_utf16.test:639
SELECT CASE s1 WHEN 'a' THEN 'b' ELSE 'c' END FROM t1;
--#
-- source: t/ctype_utf16.test:654
SET NAMES utf8mb3, @@character_set_connection=utf16;
--#
-- source: t/ctype_utf16.test:655
SELECT id, CHAR_LENGTH(GROUP_CONCAT(body)) AS l
FROM (SELECT 'a' AS id, REPEAT('foo bar', 100) AS body
UNION ALL
SELECT 'a' AS id, REPEAT('bla bla', 100) AS body) t1
GROUP BY id
ORDER BY l DESC;
--#
-- source: t/ctype_utf16.test:686
set collation_connection=utf16_bin;
--#
-- source: t/ctype_utf16_def.test:5
SHOW VARIABLES LIKE 'collation_server';
--#
-- source: t/ctype_utf16_def.test:6
SHOW VARIABLES LIKE 'character_set_server';
--#
-- source: t/ctype_utf16_def.test:7
SHOW VARIABLES LIKE 'ft_stopword_file';
--#
-- source: t/ctype_utf16_myisam.test:32
CREATE TABLE t1 (
   word VARCHAR(64),
   bar INT(11) default 0,
   PRIMARY KEY (word))
   ENGINE=MyISAM
   CHARSET utf16
   COLLATE utf16_general_ci ;
--#
-- source: t/ctype_utf16_myisam.test:57
CREATE TABLE t1 (
   word VARCHAR(64) ,
   PRIMARY KEY (word))
   ENGINE=MyISAM
   CHARSET utf16
   COLLATE utf16_general_ci;
--#
-- source: t/ctype_utf16_myisam.test:79
CREATE TABLE t1 (
   word TEXT,
   bar INT(11) AUTO_INCREMENT,
   PRIMARY KEY (bar))
   ENGINE=MyISAM
   CHARSET utf16
   COLLATE utf16_general_ci ;
--#
-- source: t/ctype_utf16_myisam.test:106
create table t1 (
  a char(10) character set utf16 not null,
  index a (a)
) engine=myisam;
--#
-- source: t/ctype_utf16_myisam.test:131
create table t1 (a varchar(250) character set utf16 primary key) engine=MyISAM;
--#
-- source: t/ctype_utf16_myisam.test:135
create table t1 (a varchar(334) character set utf16 primary key) engine=MyISAM;
--#
-- source: t/ctype_utf16_uca.test:10
set collation_connection=utf16_unicode_ci;
--#
-- source: t/ctype_utf16_uca.test:19
create table t1 (c1 char(10) character set utf16 collate utf16_bin);
--#
-- source: t/ctype_utf16_uca.test:54
CREATE TABLE t1 (c varchar(150) CHARACTER SET utf16 COLLATE utf16_general_ci NOT NULL, INDEX (c));
--#
-- source: t/ctype_utf16_uca.test:55
INSERT INTO t1 VALUES (0x039C03C903B403B11F770308);
--#
-- source: t/ctype_utf16_uca.test:58
INSERT INTO t1 VALUES (0x039C03C903B4);
--#
-- source: t/ctype_utf16_uca.test:65
CREATE TABLE t1 (c varchar(150) CHARACTER SET utf16 COLLATE utf16_unicode_ci NOT NULL, INDEX (c));
--#
-- source: t/ctype_utf16_uca.test:88
SET @test_character_set='utf16';
--#
-- source: t/ctype_utf16_uca.test:89
SET @test_collation='utf16_swedish_ci';
--#
-- source: t/ctype_utf16_uca.test:92
SET collation_connection='utf16_unicode_ci';
--#
-- source: t/ctype_utf16_uca.test:102
CREATE TABLE t1 (id int, a varchar(30) character set utf16);
--#
-- source: t/ctype_utf16_uca.test:103
INSERT INTO t1 VALUES (1, 0x01310069), (2, 0x01310131);
--#
-- source: t/ctype_utf16_uca.test:104
INSERT INTO t1 VALUES (3, 0x00690069), (4, 0x01300049);
--#
-- source: t/ctype_utf16_uca.test:105
INSERT INTO t1 VALUES (5, 0x01300130), (6, 0x00490049);
--#
-- source: t/ctype_utf16_uca.test:108
ALTER TABLE t1 MODIFY a VARCHAR(30) character set utf16 collate utf16_turkish_ci;
--#
-- source: t/ctype_utf16_uca.test:122
SET collation_connection=utf16_czech_ci;
--#
-- source: t/ctype_utf16_uca.test:147
set @@collation_connection=utf16_czech_ci;
--#
-- source: t/ctype_utf16_uca.test:154
SET collation_connection=utf16_german2_ci;
--#
-- source: t/ctype_utf16_uca.test:161
SET collation_connection=utf16_unicode_520_ci;
--#
-- source: t/ctype_utf16_uca_myisam.test:7
CREATE TABLE t (
  c char(20) NOT NULL
) ENGINE=MyISAM DEFAULT CHARACTER SET utf16 COLLATE utf16_unicode_ci;
--#
-- source: t/ctype_utf16_uca_myisam.test:18
CREATE TABLE t1 (
 c1 text character set utf16 collate utf16_polish_ci NOT NULL
) ENGINE=MyISAM;
--#
-- source: t/ctype_utf16le.test:8
SET NAMES utf8mb3, collation_connection=utf16le_general_ci;
--#
-- source: t/ctype_utf16le.test:9
SELECT HEX('a'), HEX('a ');
--#
-- source: t/ctype_utf16le.test:31
CREATE TABLE t1 (word VARCHAR(64), word2 CHAR(64)) CHARACTER SET utf16le;
--#
-- source: t/ctype_utf16le.test:33
SELECT HEX(word) FROM t1 ORDER BY word;
--#
-- source: t/ctype_utf16le.test:34
SELECT HEX(word2) FROM t1 ORDER BY word2;
--#
-- source: t/ctype_utf16le.test:50
CREATE TABLE t1 (a VARCHAR(10), pad INT, b VARCHAR(10)) CHARACTER SET utf16le;
--#
-- source: t/ctype_utf16le.test:57
SELECT a, pad, b, LPAD(a, pad, b), HEX(LPAD(a, pad, b)) FROM t1;
--#
-- source: t/ctype_utf16le.test:65
SELECT HEX(l), HEX(r) FROM t1;
--#
-- source: t/ctype_utf16le.test:68
CREATE TABLE t1 (f1 CHAR(30));
--#
-- source: t/ctype_utf16le.test:69
INSERT INTO t1 VALUES ("103000"), ("22720000"), ("3401200"), ("78000");
--#
-- source: t/ctype_utf16le.test:70
SELECT LPAD(f1, 12, "-o-/") FROM t1;
--#
-- source: t/ctype_utf16le.test:80
CREATE TABLE t1 (a VARCHAR(10) CHARACTER SET utf16le);
--#
-- source: t/ctype_utf16le.test:91
CREATE TABLE t1 (word VARCHAR(64) NOT NULL, PRIMARY KEY (word))
CHARACTER SET utf16le;
--#
-- source: t/ctype_utf16le.test:106
CREATE TABLE t1 (
  a VARCHAR(10) CHARACTER SET utf16le,
  b VARCHAR(10) CHARACTER SET utf16le);
--#
-- source: t/ctype_utf16le.test:109
INSERT INTO t1 VALUES ('abc', 'def');
--#
-- source: t/ctype_utf16le.test:110
SELECT INSERT(a, 10, 2, b) FROM t1;
--#
-- source: t/ctype_utf16le.test:111
SELECT INSERT(a, 1, 2, b) FROM t1;
--#
-- source: t/ctype_utf16le.test:117
SELECT HEX(CAST(0xAA as char CHARACTER SET utf16le));
--#
-- source: t/ctype_utf16le.test:123
CREATE TABLE t1 (a CHAR(10) CHARACTER SET utf16le);
--#
-- source: t/ctype_utf16le.test:133
CREATE TABLE t1 (a TEXT CHARACTER SET utf16le);
--#
-- source: t/ctype_utf16le.test:138
CREATE TABLE t1 (a MEDIUMTEXT CHARACTER SET utf16le);
--#
-- source: t/ctype_utf16le.test:143
CREATE TABLE t1 (a LONGTEXT CHARACTER SET utf16le);
--#
-- source: t/ctype_utf16le.test:154
CREATE TABLE t1(a CHAR(1)) DEFAULT CHARSET utf16le;
--#
-- source: t/ctype_utf16le.test:155
INSERT INTO t1 VALUES ('a'),('b'),('c');
--#
-- source: t/ctype_utf16le.test:156
ALTER TABLE t1 MODIFY a CHAR(5);
--#
-- source: t/ctype_utf16le.test:157
SELECT a, HEX(a) FROM t1;
--#
-- source: t/ctype_utf16le.test:164
SET @ivar= 1234;
--#
-- source: t/ctype_utf16le.test:165
SET @str1 = 'SELECT ?';
--#
-- source: t/ctype_utf16le.test:167
PREPARE stmt1 FROM @str2;
--#
-- source: t/ctype_utf16le.test:168
EXECUTE stmt1 USING @ivar;
--#
-- source: t/ctype_utf16le.test:174
CREATE TABLE t1 (a ENUM('x','y','z') CHARACTER SET utf16le);
--#
-- source: t/ctype_utf16le.test:176
INSERT INTO t1 VALUES ('x');
--#
-- source: t/ctype_utf16le.test:177
INSERT INTO t1 VALUES ('y');
--#
-- source: t/ctype_utf16le.test:178
INSERT INTO t1 VALUES ('z');
--#
-- source: t/ctype_utf16le.test:179
SELECT a, HEX(a) FROM t1 ORDER BY a;
--#
-- source: t/ctype_utf16le.test:182
INSERT INTO t1 VALUES ('D');
--#
-- source: t/ctype_utf16le.test:183
INSERT INTO t1 VALUES ('E ');
--#
-- source: t/ctype_utf16le.test:195
INSERT INTO t1 VALUES ('x,y');
--#
-- source: t/ctype_utf16le.test:203
CREATE TABLE t1(a ENUM('a','b','c')) DEFAULT CHARACTER SET utf16le;
--#
-- source: t/ctype_utf16le.test:205
ALTER TABLE t1 ADD b CHAR(1);
--#
-- source: t/ctype_utf16le.test:210
SET NAMES utf8mb3, collation_connection='utf16le_general_ci';
--#
-- source: t/ctype_utf16le.test:213
SET NAMES utf8mb3, collation_connection='utf16le_bin';
--#
-- source: t/ctype_utf16le.test:221
CREATE TABLE t1 (a VARCHAR(10) CHARACTER SET utf16le, pos INT);
--#
-- source: t/ctype_utf16le.test:234
SELECT HEX(SUBSTR(a, pos)), SUBSTR(a, pos) FROM t1;
--#
-- source: t/ctype_utf16le.test:242
CREATE TABLE t1 (utext VARCHAR(20) CHARACTER SET utf16le);
--#
-- source: t/ctype_utf16le.test:243
INSERT INTO t1 VALUES ("lily");
--#
-- source: t/ctype_utf16le.test:244
INSERT INTO t1 VALUES ("river");
--#
-- source: t/ctype_utf16le.test:245
PREPARE stmt FROM 'SELECT utext FROM t1 where utext like ?';
--#
-- source: t/ctype_utf16le.test:246
SET @param1='%%';
--#
-- source: t/ctype_utf16le.test:247
EXECUTE stmt USING @param1;
--#
-- source: t/ctype_utf16le.test:249
SELECT utext FROM t1 where utext like '%%';
--#
-- source: t/ctype_utf16le.test:256
CREATE TABLE t1 (
  status ENUM('active','passive') CHARACTER SET utf16le COLLATE utf16le_general_ci
    NOT NULL DEFAULT 'passive'
);
--#
-- source: t/ctype_utf16le.test:268
CREATE TABLE t1 (a VARCHAR(64) CHARACTER SET utf16le, b DECIMAL(10,3));
--#
-- source: t/ctype_utf16le.test:270
UPDATE t1 set b=a;
--#
-- source: t/ctype_utf16le.test:271
SELECT *, HEX(a) FROM t1;
--#
-- source: t/ctype_utf16le.test:292
SELECT SOUNDEX(''),SOUNDEX('he'),SOUNDEX('hello all folks'),SOUNDEX('#3556 in bugdb');
--#
-- source: t/ctype_utf16le.test:293
SELECT HEX(SOUNDEX('')),HEX(SOUNDEX('he')),HEX(SOUNDEX('hello all folks')),HEX(SOUNDEX('#3556 in bugdb'));
--#
-- source: t/ctype_utf16le.test:294
SELECT 'mood' sounds like 'mud';
--#
-- source: t/ctype_utf16le.test:305
SELECT data_type, character_octet_length, character_maximum_length
  FROM information_schema.columns where table_name='t1';
--#
-- source: t/ctype_utf16le.test:315
SELECT POSITION('bb' IN 'abba');
--#
-- source: t/ctype_utf16le.test:320
SET NAMES utf8mb3, collation_connection=utf16le_bin;
--#
-- source: t/ctype_utf16le.test:328
SELECT CHAR_LENGTH('abcd'), OCTET_LENGTH('abcd');
--#
-- source: t/ctype_utf16le.test:335
SELECT LEFT('abcd',2);
--#
-- source: t/ctype_utf16le.test:370
CREATE TABLE t1 (s1 VARCHAR(50) CHARACTER SET ucs2);
--#
-- source: t/ctype_utf16le.test:371
INSERT INTO t1 VALUES (0xDF84);
--#
-- source: t/ctype_utf16le.test:372
ALTER TABLE t1 MODIFY column s1 VARCHAR(50) CHARACTER SET utf16le;
--#
-- source: t/ctype_utf16le.test:379
CREATE TABLE t1 (s1 VARCHAR(5) CHARACTER SET ucs2, s2 VARCHAR(5) CHARACTER SET utf16le);
--#
-- source: t/ctype_utf16le.test:380
INSERT INTO t1 (s1) VALUES (0xdf84);
--#
-- source: t/ctype_utf16le.test:381
UPDATE t1 set s2 = s1;
--#
-- source: t/ctype_utf16le.test:382
SELECT HEX(s2) FROM t1;
--#
-- source: t/ctype_utf16le.test:389
CREATE TABLE t1 (a CHAR(10)) CHARACTER SET utf16le;
--#
-- source: t/ctype_utf16le.test:390
INSERT INTO t1 VALUES ('a   ');
--#
-- source: t/ctype_utf16le.test:398
SELECT UPPER('abcd'), LOWER('ABCD');
--#
-- source: t/ctype_utf16le.test:404
CREATE TABLE t1 (a date);
--#
-- source: t/ctype_utf16le.test:405
INSERT INTO t1 VALUES ('2007-09-16');
--#
-- source: t/ctype_utf16le.test:414
INSERT INTO t1 VALUES (123456);
--#
-- source: t/ctype_utf16le.test:422
SELECT SOUNDEX('a'), HEX(SOUNDEX('a'));
--#
-- source: t/ctype_utf16le.test:428
CREATE TABLE t1 (a enum ('a','b','c')) CHARACTER SET utf16le;
--#
-- source: t/ctype_utf16le.test:429
INSERT INTO t1 VALUES ('1');
--#
-- source: t/ctype_utf16le.test:447
SELECT 1.1 + '1.2';
--#
-- source: t/ctype_utf16le.test:448
SELECT 1.1 + '1.2xxx';
--#
-- source: t/ctype_utf16le.test:454
SELECT LEFT('aaa','1');
--#
-- source: t/ctype_utf16le.test:455
CREATE TABLE t1 AS SELECT REPEAT('abcd', 128) AS a;
--#
-- source: t/ctype_utf16le.test:456
SELECT LEFT(a, '2') FROM t1;
--#
-- source: t/ctype_utf16le.test:457
SELECT LEFT(a, ' \t \t 2') FROM t1;
--#
-- source: t/ctype_utf16le.test:458
SELECT LEFT(a, ' \t \t +2') FROM t1;
--#
-- source: t/ctype_utf16le.test:459
SELECT SUBSTR(a, '-2') FROM t1;
--#
-- source: t/ctype_utf16le.test:460
SELECT SUBSTR(a, ' \t \t -2') FROM t1;
--#
-- source: t/ctype_utf16le.test:461
SELECT LEFT(a, '00002') FROM t1;
--#
-- source: t/ctype_utf16le.test:462
SELECT LEFT(a, ' \t \t 00002') FROM t1;
--#
-- source: t/ctype_utf16le.test:463
SELECT LEFT(a, ' \t \t +00002') FROM t1;
--#
-- source: t/ctype_utf16le.test:464
SELECT SUBSTR(a, '-00002') FROM t1;
--#
-- source: t/ctype_utf16le.test:465
SELECT SUBSTR(a, ' \t \t -00002') FROM t1;
--#
-- source: t/ctype_utf16le.test:467
CREATE TABLE t1 AS SELECT REPEAT('abcd', 128) AS a LIMIT 0;
--#
-- source: t/ctype_utf16le.test:468
INSERT INTO t1 VALUES ('255'), ('65535'),('16777215'),('4294967295'),
('1099511627775'),('281474976710655'),('72057594037927935'),
('1844674407370955161'),('18446744073709551614'), ('18446744073709551615');
--#
-- source: t/ctype_utf16le.test:471
SELECT a, CAST(a AS SIGNED), CAST(a AS UNSIGNED) FROM t1;
--#
-- source: t/ctype_utf16le.test:472
UPDATE t1 SET a=CONCAT('-', a);
--#
-- source: t/ctype_utf16le.test:473
SELECT a, CAST(a AS SIGNED) FROM t1;
--#
-- source: t/ctype_utf16le.test:480
CREATE TABLE t1 (a int);
--#
-- source: t/ctype_utf16le.test:481
INSERT INTO t1 VALUES ('-1234.1e2');
--#
-- source: t/ctype_utf16le.test:482
INSERT IGNORE INTO t1 VALUES ('-1234.1e2xxxx');
--#
-- source: t/ctype_utf16le.test:483
INSERT INTO t1 VALUES ('-1234.1e2    ');
--#
-- source: t/ctype_utf16le.test:484
INSERT INTO t1 VALUES ('123');
--#
-- source: t/ctype_utf16le.test:485
INSERT INTO t1 VALUES ('-124');
--#
-- source: t/ctype_utf16le.test:486
INSERT INTO t1 VALUES ('+125');
--#
-- source: t/ctype_utf16le.test:487
INSERT INTO t1 VALUES (' \t \t 123');
--#
-- source: t/ctype_utf16le.test:488
INSERT INTO t1 VALUES (' \t \t -124');
--#
-- source: t/ctype_utf16le.test:489
INSERT INTO t1 VALUES (' \t \t +125');
--#
-- source: t/ctype_utf16le.test:490
INSERT INTO t1 VALUES (' \t \t 000123');
--#
-- source: t/ctype_utf16le.test:491
INSERT INTO t1 VALUES (' \t \t -000124');
--#
-- source: t/ctype_utf16le.test:492
INSERT INTO t1 VALUES (' \t \t +000125');
--#
-- source: t/ctype_utf16le.test:495
CREATE TABLE t1 (a BIGINT UNSIGNED);
--#
-- source: t/ctype_utf16le.test:507
INSERT INTO t1 VALUES ('1 ');
--#
-- source: t/ctype_utf16le.test:508
INSERT IGNORE INTO t1 VALUES ('1 x');
--#
-- source: t/ctype_utf16le.test:517
CREATE TABLE t1 (a VARCHAR(17000) CHARACTER SET utf16le);
--#
-- source: t/ctype_utf16le.test:526
CREATE TABLE t1 (a VARCHAR(150) CHARACTER SET utf16le PRIMARY KEY);
--#
-- source: t/ctype_utf16le.test:530
CREATE TABLE t1 (a VARCHAR(334) CHARACTER SET utf16le PRIMARY KEY) ROW_FORMAT=COMPACT;
--#
-- source: t/ctype_utf16le.test:535
CREATE TABLE t1 (a CHAR(1) CHARACTER SET utf16le);
--#
-- source: t/ctype_utf16le.test:536
INSERT INTO t1 VALUES (0x00D800DC),(0x00D8FFDC),(0x7FDB00DC),(0x7FDBFFDC);
--#
-- source: t/ctype_utf16le.test:537
INSERT INTO t1 VALUES (0xC000), (0xFF00),(0x00E0), (0xFFFF);
--#
-- source: t/ctype_utf16le.test:559
CREATE TABLE t1 AS SELECT REPEAT('a',2) as s1 LIMIT 0;
--#
-- source: t/ctype_utf16le.test:572
CREATE TABLE t1 (
  s1 TINYTEXT CHARACTER SET utf16le,
  s2 TEXT CHARACTER SET utf16le,
  s3 MEDIUMTEXT CHARACTER SET utf16le,
  s4 LONGTEXT CHARACTER SET utf16le
);
--#
-- source: t/ctype_utf16le.test:595
SET NAMES utf8mb3, @@collation_connection=utf16le_bin;
--#
-- source: t/ctype_utf16le.test:596
CREATE TABLE t1 AS SELECT REPEAT(' ', 10) as c LIMIT 0;
--#
-- source: t/ctype_utf16le.test:598
ALTER TABLE t1 ADD PRIMARY KEY(c);
--#
-- source: t/ctype_utf16le.test:600
INSERT INTO t1 VALUES ('abc'),('zyx'),('acb');
--#
-- source: t/ctype_utf16le.test:601
SELECT UPPER(c) FROM t1 ORDER BY 1 DESC;
--#
-- source: t/ctype_utf16le_myisam.test:31
CREATE TABLE t1 (
   word VARCHAR(64),
   bar INT(11) DEFAULT 0,
   PRIMARY KEY (word))
   ENGINE=MyISAM
   CHARSET utf16le
   COLLATE utf16le_general_ci ;
--#
-- source: t/ctype_utf16le_myisam.test:56
CREATE TABLE t1 (
   word VARCHAR(64) ,
   PRIMARY KEY (word))
   ENGINE=MyISAM
   CHARSET utf16le
   COLLATE utf16le_general_ci;
--#
-- source: t/ctype_utf16le_myisam.test:78
CREATE TABLE t1 (
   word TEXT,
   bar INT(11) AUTO_INCREMENT,
   PRIMARY KEY (bar))
   ENGINE=MyISAM
   CHARSET utf16le
   COLLATE utf16le_general_ci ;
--#
-- source: t/ctype_utf16le_myisam.test:105
CREATE TABLE t1 (
  a CHAR(10) CHARACTER SET utf16le NOT NULL,
  INDEX a (a)
) engine=myisam;
--#
-- source: t/ctype_utf16le_myisam.test:113
explain SELECT HEX(a) FROM t1 ORDER BY a;
--#
-- source: t/ctype_utf16le_myisam.test:114
SELECT HEX(a) FROM t1 ORDER BY a;
--#
-- source: t/ctype_utf16le_myisam.test:115
ALTER TABLE t1 DROP INDEX a;
--#
-- source: t/ctype_utf16le_myisam.test:122
CREATE TABLE t1 (a VARCHAR(250) CHARACTER SET utf16le PRIMARY KEY) engine=MyISAM;
--#
-- source: t/ctype_utf16le_myisam.test:126
CREATE TABLE t1 (a VARCHAR(334) CHARACTER SET utf16le PRIMARY KEY) engine=MyISAM;
--#
-- source: t/ctype_utf32.test:6
SET character_set_connection=utf32;
--#
-- source: t/ctype_utf32.test:33
CREATE TABLE t1 (word VARCHAR(64), word2 CHAR(64)) CHARACTER SET utf32;
--#
-- source: t/ctype_utf32.test:43
INSERT INTO t1 VALUES
  (X'000004200000002000000020',X'000004200000002000000020'),
  (X'000020040000002000000020',X'000020040000002000000020');
--#
-- source: t/ctype_utf32.test:97
CREATE TABLE t1 (word varchar(64) NOT NULL, PRIMARY KEY (word))
CHARACTER SET utf32;
--#
-- source: t/ctype_utf32.test:117
SELECT hex(cast(0xAA as char character set utf32));
--#
-- source: t/ctype_utf32.test:123
CREATE TABLE t1 (a char(10) character set utf32);
--#
-- source: t/ctype_utf32.test:128
CREATE TABLE t1 (a varchar(10) character set utf32);
--#
-- source: t/ctype_utf32.test:133
CREATE TABLE t1 (a text character set utf32);
--#
-- source: t/ctype_utf32.test:138
CREATE TABLE t1 (a mediumtext character set utf32);
--#
-- source: t/ctype_utf32.test:143
CREATE TABLE t1 (a longtext character set utf32);
--#
-- source: t/ctype_utf32.test:162
create table t1(a char(1)) default charset utf32;
--#
-- source: t/ctype_utf32.test:182
create table t1 (a enum('x','y','z') character set utf32);
--#
-- source: t/ctype_utf32.test:211
create table t1(a enum('a','b','c')) default character set utf32;
--#
-- source: t/ctype_utf32.test:219
SET collation_connection='utf32_general_ci';
--#
-- source: t/ctype_utf32.test:223
SET collation_connection='utf32_bin';
--#
-- source: t/ctype_utf32.test:282
create table t1 (utext varchar(20) character set utf32);
--#
-- source: t/ctype_utf32.test:323
CREATE TABLE t1 (
  status enum('active','passive') character set utf32 collate utf32_general_ci 
    NOT NULL default 'passive'
);
--#
-- source: t/ctype_utf32.test:361
CREATE TABLE t1 (a varchar(64) character set utf32, b decimal(10,3));
--#
-- source: t/ctype_utf32.test:385
set character_set_connection=utf32;
--#
-- source: t/ctype_utf32.test:406
set collation_connection=utf32_general_ci;
--#
-- source: t/ctype_utf32.test:415
create table t1 (a varchar(10) character set utf32) engine=heap;
--#
-- source: t/ctype_utf32.test:434
create table t1 (a varchar(10) character set utf32);
--#
-- source: t/ctype_utf32.test:452
create table t1 (utf32 varchar(2) character set utf32);
--#
-- source: t/ctype_utf32.test:454
insert into t1 values (0x110000);
--#
-- source: t/ctype_utf32.test:456
insert into t1 values (0x00110000);
--#
-- source: t/ctype_utf32.test:458
insert into t1 values (0x11000000110000);
--#
-- source: t/ctype_utf32.test:460
insert into t1 values (0x10000000110000);
--#
-- source: t/ctype_utf32.test:462
insert into t1 values (0x0010000000110000);
--#
-- source: t/ctype_utf32.test:464
insert into t1 values (0x00800037);
--#
-- source: t/ctype_utf32.test:472
select _utf32'a' collate utf32_general_ci = 0xfffd;
--#
-- source: t/ctype_utf32.test:474
create table t1 (s1 varchar(5) character set utf32);
--#
-- source: t/ctype_utf32.test:475
insert into t1 values (0xfffd);
--#
-- source: t/ctype_utf32.test:476
select case when s1 = 0xfffd then 1 else 0 end from t1;
--#
-- source: t/ctype_utf32.test:477
select hex(s1) from t1 where s1 = 0xfffd;
--#
-- source: t/ctype_utf32.test:483
create table t1 (a char(10)) character set utf32;
--#
-- source: t/ctype_utf32.test:527
create table t1 (a enum ('a','b','c')) character set utf32;
--#
-- source: t/ctype_utf32.test:574
create table t1 (a varchar(17000) character set utf32);
--#
-- source: t/ctype_utf32.test:583
create table t1 (a varchar(150) character set utf32 primary key);
--#
-- source: t/ctype_utf32.test:587
create table t1 (a varchar(334) character set utf32 primary key) ROW_FORMAT=COMPACT;
--#
-- source: t/ctype_utf32.test:593
create table t1 (a varchar(333) character set utf32, key(a))
row_format=dynamic;
--#
-- source: t/ctype_utf32.test:595
insert into t1 values (repeat('a',333)), (repeat('b',333));
--#
-- source: t/ctype_utf32.test:603
SET collation_connection=utf32_general_ci;
--#
-- source: t/ctype_utf32.test:624
create table t1 (s1 varchar(1) character set utf32, s2 text character set utf32);
--#
-- source: t/ctype_utf32.test:625
create index i on t1 (s1);
--#
-- source: t/ctype_utf32.test:627
select hex(s1), hex(s2) from t1;
--#
-- source: t/ctype_utf32.test:648
CREATE TABLE t1 (
  s1 TINYTEXT CHARACTER SET utf32,
  s2 TEXT CHARACTER SET utf32,
  s3 MEDIUMTEXT CHARACTER SET utf32,
  s4 LONGTEXT CHARACTER SET utf32
);
--#
-- source: t/ctype_utf32.test:655
SET NAMES utf8mb4, @@character_set_results=NULL;
--#
-- source: t/ctype_utf32.test:671
CREATE TABLE t1 AS SELECT HEX(0x00) AS my_col;
--#
-- source: t/ctype_utf32.test:678
CREATE TABLE t1 (utf32 CHAR(5) CHARACTER SET utf32, latin1 CHAR(5) CHARACTER SET latin1);
--#
-- source: t/ctype_utf32.test:679
INSERT INTO t1 (utf32) VALUES (0xc581);
--#
-- source: t/ctype_utf32.test:680
UPDATE IGNORE t1 SET latin1 = utf32;
--#
-- source: t/ctype_utf32.test:682
INSERT INTO t1 (utf32) VALUES (0x100cc);
--#
-- source: t/ctype_utf32.test:690
CREATE TABLE t1 AS SELECT format(123,2,'no_NO');
--#
-- source: t/ctype_utf32.test:698
SELECT CASE _latin1'a' WHEN _utf32'a' THEN 'A' END;
--#
-- source: t/ctype_utf32.test:699
SELECT CASE _utf32'a' WHEN _latin1'a' THEN 'A' END;
--#
-- source: t/ctype_utf32.test:700
CREATE TABLE t1 (s1 CHAR(5) CHARACTER SET utf32);
--#
-- source: t/ctype_utf32.test:709
SET NAMES utf8mb3, @@character_set_connection=utf32;
--#
-- source: t/ctype_utf32.test:737
set collation_connection=utf32_bin;
--#
-- source: t/ctype_utf32.test:754
CREATE TABLE  table425 (b1
SET('wgrpqu','Oklahoma','grpquarwkazzjeiwvdmdivjqsxmhjwagewclcfykywlcnemiuaabr
rifnhuufzasunkrcpvasdqkxbwptigbpnesqigwegcnfeuvrgnecpthmhffqbythjwpukqubzpomnt
rddrwhzjtqvbjiklcekxqyoxsolbxthdcprswpjxixmvfwmsyseblwcvumvyvbitxqjxdzdytunqvv
rmpyxrencqhuyrfluezqekmqpwutxnzddrbjycyoyqbzsoxvillooqxuvoxcgohdbytybwcqxdwtqr
ebgjzbycekyjgbpmqadutrqluyxhrdodxqqjwasfkvetfobocgpftrhvxugmmszwpoglvarsfiljrz
imqeplevleqdhepkhcfrahcpjj') NULL ) DEFAULT CHARACTER SET = utf32;
--#
-- source: t/ctype_utf32.test:763
CREATE FUNCTION hello (s SET('wgrpqu','Oklahoma','grpquarwkazzjeiwvdmdivjqsxmh
jwagewclcfykywlcnemiuaabrrifnhuufzasunkrcpvasdqkxbwptigbpnesqigwegcnfeuvrgnecp
thmhffqbythjwpukqubzpomntrddrwhzjtqvbjiklcekxqyoxsolbxthdcprswpjxixmvfwmsysebl
wcvumvyvbitxqjxdzdytunqvvrmpyxrencqhuyrfluezqekmqpwutxnzddrbjycyoyqbzsoxvilloo
qxuvoxcgohdbytybwcqxdwtqrebgjzbycekyjgbpmqadutrqluyxhrdodxqqjwasfkvetfobocgpft
rhvxugmmszwpoglvarsfiljrzimqeplevleqdhepkhcfrahcpjj') CHARACTER SET utf32)
RETURNS CHAR(50) DETERMINISTIC RETURN CONCAT('Hello, ',s,'!');
--#
-- source: t/ctype_utf32.test:782
CREATE TABLE t1 (v VARCHAR(10) CHARACTER SET utf32);
--#
-- source: t/ctype_utf32.test:783
INSERT INTO t1 VALUES(x'D7FF');
--#
-- source: t/ctype_utf32.test:786
INSERT INTO t1 VALUES(x'D800');
--#
-- source: t/ctype_utf32.test:788
INSERT INTO t1 VALUES(x'D83C');
--#
-- source: t/ctype_utf32.test:790
INSERT INTO t1 VALUES(x'DFFF');
--#
-- source: t/ctype_utf32.test:792
INSERT INTO t1 VALUES(x'E000');
--#
-- source: t/ctype_utf32.test:793
INSERT INTO t1 VALUES(x'10FFFF');
--#
-- source: t/ctype_utf32.test:796
INSERT INTO t1 VALUES(x'110000');
--#
-- source: t/ctype_utf32_myisam.test:33
CREATE TABLE t1 (
   word VARCHAR(64),
   bar INT(11) default 0,
   PRIMARY KEY (word))
   ENGINE=MyISAM
   CHARSET utf32
   COLLATE utf32_general_ci ;
--#
-- source: t/ctype_utf32_myisam.test:58
CREATE TABLE t1 (
   word VARCHAR(64) ,
   PRIMARY KEY (word))
   ENGINE=MyISAM
   CHARSET utf32
   COLLATE utf32_general_ci;
--#
-- source: t/ctype_utf32_myisam.test:79
CREATE TABLE t1 (
   word TEXT,
   bar INT(11) AUTO_INCREMENT,
   PRIMARY KEY (bar))
   ENGINE=MyISAM
   CHARSET utf32
   COLLATE utf32_general_ci ;
--#
-- source: t/ctype_utf32_myisam.test:106
CREATE TABLE t1 (
  a varchar(250) NOT NULL default '',
  KEY a (a)
) ENGINE=MyISAM DEFAULT CHARSET=utf32 COLLATE utf32_general_ci;
--#
-- source: t/ctype_utf32_myisam.test:119
create table t1 (
  a char(10) character set utf32 not null,
  index a (a)
) engine=myisam;
--#
-- source: t/ctype_utf32_myisam.test:123
insert into t1 values (repeat(0x0000201f, 10));
--#
-- source: t/ctype_utf32_myisam.test:124
insert into t1 values (repeat(0x00002020, 10));
--#
-- source: t/ctype_utf32_myisam.test:125
insert into t1 values (repeat(0x00002021, 10));
--#
-- source: t/ctype_utf32_myisam.test:136
create table t1 (a varchar(250) character set utf32 primary key) engine=MyISAM;
--#
-- source: t/ctype_utf32_myisam.test:140
create table t1 (a varchar(334) character set utf32 primary key) engine=MyISAM;
--#
-- source: t/ctype_utf32_myisam.test:145
CREATE TABLE t1 (
 b char(250) CHARACTER SET utf32,
 key (b)
) ENGINE=MYISAM;
--#
-- source: t/ctype_utf32_myisam.test:149
INSERT INTO t1 VALUES ('d'),('f');
--#
-- source: t/ctype_utf32_myisam.test:150
SELECT * FROM t1 WHERE b BETWEEN 'a' AND 'z';
--#
-- source: t/ctype_utf32_uca.test:10
set collation_connection=utf32_unicode_ci;
--#
-- source: t/ctype_utf32_uca.test:19
create table t1 (c1 char(10) character set utf32 collate utf32_bin);
--#
-- source: t/ctype_utf32_uca.test:54
CREATE TABLE t1 (c varchar(150) CHARACTER SET utf32 COLLATE utf32_general_ci NOT NULL, INDEX (c));
--#
-- source: t/ctype_utf32_uca.test:65
CREATE TABLE t1 (c varchar(150) CHARACTER SET utf32 COLLATE utf32_unicode_ci NOT NULL, INDEX (c));
--#
-- source: t/ctype_utf32_uca.test:88
SET @test_character_set='utf32';
--#
-- source: t/ctype_utf32_uca.test:89
SET @test_collation='utf32_swedish_ci';
--#
-- source: t/ctype_utf32_uca.test:93
SET collation_connection='utf32_unicode_ci';
--#
-- source: t/ctype_utf32_uca.test:103
CREATE TABLE t1 (id int, a varchar(30) character set utf32);
--#
-- source: t/ctype_utf32_uca.test:109
ALTER TABLE t1 MODIFY a VARCHAR(30) character set utf32 collate utf32_turkish_ci;
--#
-- source: t/ctype_utf32_uca.test:124
SET collation_connection=utf32_czech_ci;
--#
-- source: t/ctype_utf32_uca.test:133
SET collation_connection=utf32_unicode_ci;
--#
-- source: t/ctype_utf32_uca.test:134
CREATE TABLE t1 (a TEXT CHARACTER SET utf32 COLLATE utf32_turkish_ci NOT NULL);
--#
-- source: t/ctype_utf32_uca.test:136
CREATE TABLE t2 (b VARBINARY(5) NOT NULL);
--#
-- source: t/ctype_utf32_uca.test:139
INSERT INTO t2 VALUEs (0x082837),(0x082837);
--#
-- source: t/ctype_utf32_uca.test:142
SELECT * FROM t1,t2 WHERE a LIKE b;
--#
-- source: t/ctype_utf32_uca.test:145
SELECT 1 FROM t1 AS t1_0 NATURAL LEFT OUTER JOIN t2 AS t2_0
RIGHT JOIN t1 AS t1_1 ON t1_0.a LIKE t2_0.b;
--#
-- source: t/ctype_utf32_uca.test:169
set @@collation_connection=utf32_czech_ci;
--#
-- source: t/ctype_utf32_uca.test:176
SET collation_connection=utf32_german2_ci;
--#
-- source: t/ctype_utf32_uca.test:183
SET collation_connection=utf32_unicode_520_ci;
--#
-- source: t/ctype_utf32_uca_myisam.test:7
CREATE TABLE t (
  c char(20) NOT NULL
) ENGINE=MyISAM DEFAULT CHARACTER SET utf32 COLLATE=utf32_unicode_ci;
--#
-- source: t/ctype_utf32_uca_myisam.test:18
CREATE TABLE t1 (
 c1 text character set utf32 collate utf32_polish_ci NOT NULL
) ENGINE=MyISAM;
--#
-- source: t/ctype_utf8.test:24
select locate('HE','hello' COLLATE utf8mb3_bin);
--#
-- source: t/ctype_utf8.test:25
select locate('HE','hello' COLLATE utf8mb3_bin,2);
--#
-- source: t/ctype_utf8.test:26
select locate('LO','hello' COLLATE utf8mb3_bin,2);
--#
-- source: t/ctype_utf8.test:38
select 'A' like 'a' COLLATE utf8mb3_bin;
--#
-- source: t/ctype_utf8.test:67
SELECT 'a' = 'a ' COLLATE utf8mb3_bin;
--#
-- source: t/ctype_utf8.test:68
SELECT 'a\0' < 'a' COLLATE utf8mb3_bin;
--#
-- source: t/ctype_utf8.test:69
SELECT 'a\0' < 'a ' COLLATE utf8mb3_bin;
--#
-- source: t/ctype_utf8.test:70
SELECT 'a\t' < 'a' COLLATE utf8mb3_bin;
--#
-- source: t/ctype_utf8.test:71
SELECT 'a\t' < 'a ' COLLATE utf8mb3_bin;
--#
-- source: t/ctype_utf8.test:73
CREATE TABLE t1 (a char(10) character set utf8mb3 not null);
--#
-- source: t/ctype_utf8.test:87
select insert('txs',2,1,'hi'),insert('is ',4,0,'a'),insert('txxxxt',2,4,'es');
--#
-- source: t/ctype_utf8.test:88
select insert("aa",100,1,"b"),insert("aa",1,3,"b");
--#
-- source: t/ctype_utf8.test:99
create table t1 select date_format("2004-01-19 10:10:10", "%Y-%m-%d");
--#
-- source: t/ctype_utf8.test:108
set LC_TIME_NAMES='fr_FR';
--#
-- source: t/ctype_utf8.test:109
create table t1 (s1 char(20) character set latin1);
--#
-- source: t/ctype_utf8.test:110
insert into t1 values (date_format('2004-02-02','%M'));
--#
-- source: t/ctype_utf8.test:113
create table t1 (s1 char(20) character set koi8r);
--#
-- source: t/ctype_utf8.test:114
set LC_TIME_NAMES='ru_RU';
--#
-- source: t/ctype_utf8.test:116
insert into t1 values (date_format('2004-02-02','%b'));
--#
-- source: t/ctype_utf8.test:117
insert into t1 values (date_format('2004-02-02','%W'));
--#
-- source: t/ctype_utf8.test:118
insert into t1 values (date_format('2004-02-02','%a'));
--#
-- source: t/ctype_utf8.test:119
select hex(s1), s1 from t1;
--#
-- source: t/ctype_utf8.test:121
set LC_TIME_NAMES='en_US';
--#
-- source: t/ctype_utf8.test:129
create table t1 (s1 char(1) character set utf8mb3);
--#
-- source: t/ctype_utf8.test:133
select s1,hex(s1),char_length(s1),octet_length(s1) from t1;
--#
-- source: t/ctype_utf8.test:136
create table t1 (s1 tinytext character set utf8mb3);
--#
-- source: t/ctype_utf8.test:137
insert into t1 select repeat('a',300);
--#
-- source: t/ctype_utf8.test:143
select length(s1),char_length(s1) from t1;
--#
-- source: t/ctype_utf8.test:146
create table t1 (s1 text character set utf8mb3);
--#
-- source: t/ctype_utf8.test:147
insert into t1 select repeat('a',66000);
--#
-- source: t/ctype_utf8.test:158
create table t1 (s1 char(10) character set utf8mb3);
--#
-- source: t/ctype_utf8.test:159
insert ignore into t1 values (0x41FF);
--#
-- source: t/ctype_utf8.test:163
create table t1 (s1 varchar(10) character set utf8mb3);
--#
-- source: t/ctype_utf8.test:178
create table t1 (a text character set utf8mb3, primary key(a(360)));
--#
-- source: t/ctype_utf8.test:185
CREATE TABLE t1 ( a varchar(10) ) CHARACTER SET utf8mb3;
--#
-- source: t/ctype_utf8.test:186
INSERT INTO t1 VALUES ( 'test' );
--#
-- source: t/ctype_utf8.test:187
SELECT a.a, b.a FROM t1 a, t1 b WHERE a.a = b.a;
--#
-- source: t/ctype_utf8.test:188
SELECT a.a, b.a FROM t1 a, t1 b WHERE a.a = 'test' and b.a = 'test';
--#
-- source: t/ctype_utf8.test:189
SELECT a.a, b.a FROM t1 a, t1 b WHERE a.a = b.a and a.a = 'test';
--#
-- source: t/ctype_utf8.test:192
create table t1 (a char(255) character set utf8mb3);
--#
-- source: t/ctype_utf8.test:193
insert into t1 values('b'),('b');
--#
-- source: t/ctype_utf8.test:194
select * from t1 where a = 'b';
--#
-- source: t/ctype_utf8.test:195
select * from t1 where a = 'b' and a = 'b';
--#
-- source: t/ctype_utf8.test:196
select * from t1 where a = 'b' and a != 'b';
--#
-- source: t/ctype_utf8.test:202
set collation_connection=utf8mb3_general_ci;
--#
-- source: t/ctype_utf8.test:240
CREATE TABLE t1 (a enum ('Y', 'N') DEFAULT 'N' COLLATE utf8mb3_unicode_ci);
--#
-- source: t/ctype_utf8.test:241
ALTER TABLE t1 ADD COLUMN b CHAR(20);
--#
-- source: t/ctype_utf8.test:252
create table t2 select ifnull(a,a) from t1;
--#
-- source: t/ctype_utf8.test:262
create table t1 (c varchar(30) character set utf8mb3, unique(c(10)));
--#
-- source: t/ctype_utf8.test:263
insert into t1 values ('1'),('2'),('3'),('x'),('y'),('z');
--#
-- source: t/ctype_utf8.test:264
insert into t1 values ('aaaaaaaaaa');
--#
-- source: t/ctype_utf8.test:266
insert into t1 values ('aaaaaaaaaaa');
--#
-- source: t/ctype_utf8.test:268
insert into t1 values ('aaaaaaaaaaaa');
--#
-- source: t/ctype_utf8.test:269
insert into t1 values (repeat('b',20));
--#
-- source: t/ctype_utf8.test:270
select c c1 from t1 where c='1';
--#
-- source: t/ctype_utf8.test:271
select c c2 from t1 where c='2';
--#
-- source: t/ctype_utf8.test:272
select c c3 from t1 where c='3';
--#
-- source: t/ctype_utf8.test:273
select c cx from t1 where c='x';
--#
-- source: t/ctype_utf8.test:274
select c cy from t1 where c='y';
--#
-- source: t/ctype_utf8.test:275
select c cz from t1 where c='z';
--#
-- source: t/ctype_utf8.test:276
select c ca10 from t1 where c='aaaaaaaaaa';
--#
-- source: t/ctype_utf8.test:277
select c cb20 from t1 where c=repeat('b',20);
--#
-- source: t/ctype_utf8.test:284
create table t1 (c varchar(30) character set utf8mb3, unique(c(10))) engine=innodb;
--#
-- source: t/ctype_utf8.test:305
create table t1 (c char(3) character set utf8mb3, unique (c(2)));
--#
-- source: t/ctype_utf8.test:306
insert into t1 values ('1'),('2'),('3'),('4'),('x'),('y'),('z');
--#
-- source: t/ctype_utf8.test:308
insert into t1 values ('aa');
--#
-- source: t/ctype_utf8.test:310
insert into t1 values ('aaa');
--#
-- source: t/ctype_utf8.test:311
insert into t1 values ('b');
--#
-- source: t/ctype_utf8.test:312
insert into t1 values ('bb');
--#
-- source: t/ctype_utf8.test:314
insert into t1 values ('bbb');
--#
-- source: t/ctype_utf8.test:332
create table t1 (c char(3) character set utf8mb3, unique (c(2))) engine=innodb;
--#
-- source: t/ctype_utf8.test:359
create table t1 (
c char(10) character set utf8mb3,
unique key a using hash (c(1))
) engine=heap;
--#
-- source: t/ctype_utf8.test:364
insert into t1 values ('a'),('b'),('c'),('d'),('e'),('f');
--#
-- source: t/ctype_utf8.test:374
select c as c_all from t1 order by c;
--#
-- source: t/ctype_utf8.test:375
select c as c_a from t1 where c='a';
--#
-- source: t/ctype_utf8.test:383
create table t1 (
c char(10) character set utf8mb3,
unique key a using btree (c(1))
) engine=heap;
--#
-- source: t/ctype_utf8.test:407
create table t1 (
c char(10) character set utf8mb3,
unique key a (c(1))
) engine=innodb;
--#
-- source: t/ctype_utf8.test:430
create table t1 (c varchar(30) character set utf8mb3 COLLATE utf8mb3_bin, unique(c(10)));
--#
-- source: t/ctype_utf8.test:452
create table t1 (c char(3) character set utf8mb3 COLLATE utf8mb3_bin, unique (c(2)));
--#
-- source: t/ctype_utf8.test:480
create table t1 (
c char(10) character set utf8mb3 COLLATE utf8mb3_bin,
unique key a using hash (c(1))
) engine=heap;
--#
-- source: t/ctype_utf8.test:504
create table t1 (
c char(10) character set utf8mb3 COLLATE utf8mb3_bin,
unique key a using btree (c(1))
) engine=heap;
--#
-- source: t/ctype_utf8.test:528
create table t1 (
c char(10) character set utf8mb3 COLLATE utf8mb3_bin,
unique key a (c(1))
) engine=innodb;
--#
-- source: t/ctype_utf8.test:551
create table t1 (
  str varchar(255) character set utf8mb3 not null,
  key str  (str(2))
) engine=myisam;
--#
-- source: t/ctype_utf8.test:555
INSERT INTO t1 VALUES ('str');
--#
-- source: t/ctype_utf8.test:556
INSERT INTO t1 VALUES ('str2');
--#
-- source: t/ctype_utf8.test:557
select * from t1 where str='str';
--#
-- source: t/ctype_utf8.test:563
create table t1 (
  str varchar(255) character set utf8mb3 not null,
  key str  (str(2))
) engine=innodb;
--#
-- source: t/ctype_utf8.test:575
create table t1 (
  str varchar(255) character set utf8mb3 not null,
  key str using btree (str(2))
) engine=heap;
--#
-- source: t/ctype_utf8.test:587
create table t1 (
  str varchar(255) character set utf8mb3 not null,
  key str using hash (str(2))
) engine=heap;
--#
-- source: t/ctype_utf8.test:611
CREATE TABLE t1 (a varchar(32) BINARY) CHARACTER SET utf8mb3;
--#
-- source: t/ctype_utf8.test:613
SELECT a FROM t1 WHERE a LIKE '%te';
--#
-- source: t/ctype_utf8.test:620
CREATE TABLE t1 (
  subject varchar(255) character set utf8mb3 COLLATE utf8mb3_unicode_ci,
  p varchar(15) character set utf8mb3
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/ctype_utf8.test:625
INSERT INTO t1 VALUES ('aaa','bbb');
--#
-- source: t/ctype_utf8.test:626
SELECT length(subject) FROM t1;
--#
-- source: t/ctype_utf8.test:627
SELECT length(subject) FROM t1 ORDER BY 1;
--#
-- source: t/ctype_utf8.test:633
CREATE TABLE t1 (
    id       int unsigned NOT NULL auto_increment,
    list_id  smallint unsigned NOT NULL,
    term     TEXT NOT NULL,
    PRIMARY KEY(id),
    INDEX(list_id, term(4))
) ENGINE=MYISAM CHARSET=utf8mb3;
--#
-- source: t/ctype_utf8.test:640
INSERT INTO t1 SET list_id = 1, term = "letterc";
--#
-- source: t/ctype_utf8.test:641
INSERT INTO t1 SET list_id = 1, term = "letterb";
--#
-- source: t/ctype_utf8.test:642
INSERT INTO t1 SET list_id = 1, term = "lettera";
--#
-- source: t/ctype_utf8.test:643
INSERT INTO t1 SET list_id = 1, term = "letterd";
--#
-- source: t/ctype_utf8.test:644
SELECT id FROM t1 WHERE (list_id = 1) AND (term = "letterc");
--#
-- source: t/ctype_utf8.test:645
SELECT id FROM t1 WHERE (list_id = 1) AND (term = "letterb");
--#
-- source: t/ctype_utf8.test:646
SELECT id FROM t1 WHERE (list_id = 1) AND (term = "lettera");
--#
-- source: t/ctype_utf8.test:647
SELECT id FROM t1 WHERE (list_id = 1) AND (term = "letterd");
--#
-- source: t/ctype_utf8.test:655
CREATE TABLE t1 (
    id int unsigned NOT NULL auto_increment,
    list_id smallint unsigned NOT NULL,
    term text NOT NULL,
    PRIMARY KEY(id),
    INDEX(list_id, term(19))
) ENGINE=MyISAM CHARSET=utf8mb3;
--#
-- source: t/ctype_utf8.test:663
INSERT INTO t1 set list_id = 1, term = "testetest";
--#
-- source: t/ctype_utf8.test:666
SELECT id, term FROM t1 where (list_id = 1) AND (term = "testetest");
--#
-- source: t/ctype_utf8.test:674
create table t1 (
  a int primary key,
  b varchar(6),
  index b3(b(3))
) engine=innodb character set=utf8mb3;
--#
-- source: t/ctype_utf8.test:679
insert into t1 values(1,'foo'),(2,'foobar');
--#
-- source: t/ctype_utf8.test:680
select * from t1 where b like 'foob%';
--#
-- source: t/ctype_utf8.test:681
alter table t1 engine=innodb;
--#
-- source: t/ctype_utf8.test:692
create table t2 select concat(a,_utf8mb3'') as a, concat(b,_utf8mb3'')as b from t1;
--#
-- source: t/ctype_utf8.test:711
create table t1 (id integer, a varchar(100) character set utf8mb3 COLLATE utf8mb3_unicode_ci);
--#
-- source: t/ctype_utf8.test:712
insert into t1 values (1, 'Test');
--#
-- source: t/ctype_utf8.test:713
select * from t1 where soundex(a) = soundex('Test');
--#
-- source: t/ctype_utf8.test:714
select * from t1 where soundex(a) = soundex('TEST');
--#
-- source: t/ctype_utf8.test:715
select * from t1 where soundex(a) = soundex('test');
--#
-- source: t/ctype_utf8.test:727
SET collation_connection='utf8mb3_general_ci';
--#
-- source: t/ctype_utf8.test:731
SET collation_connection='utf8mb3_bin';
--#
-- source: t/ctype_utf8.test:739
CREATE TABLE t1 (
	user varchar(255) NOT NULL default ''
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: t/ctype_utf8.test:742
INSERT INTO t1 VALUES ('one'),('two');
--#
-- source: t/ctype_utf8.test:743
SELECT CHARSET('a');
--#
-- source: t/ctype_utf8.test:744
SELECT user, CONCAT('<', user, '>') AS c FROM t1;
--#
-- source: t/ctype_utf8.test:751
create table t1 (f1 varchar(1) not null) default charset utf8mb3;
--#
-- source: t/ctype_utf8.test:752
insert into t1 values (''), ('');
--#
-- source: t/ctype_utf8.test:753
select concat(concat(_latin1'->',f1),_latin1'<-') from t1;
--#
-- source: t/ctype_utf8.test:765
create table t1 (a varchar(10)) character set utf8mb3;
--#
-- source: t/ctype_utf8.test:766
insert into t1 values ('test');
--#
-- source: t/ctype_utf8.test:767
select ifnull(a,'') from t1;
--#
-- source: t/ctype_utf8.test:769
select repeat(_utf8mb3'+',3) as h union select NULL;
--#
-- source: t/ctype_utf8.test:770
select ifnull(NULL, _utf8mb3'string');
--#
-- source: t/ctype_utf8.test:776
create table t1 (s1 char(5) character set utf8mb3 COLLATE utf8mb3_lithuanian_ci);
--#
-- source: t/ctype_utf8.test:777
insert into t1 values ('I'),('K'),('Y');
--#
-- source: t/ctype_utf8.test:778
select * from t1 where s1 < 'K' and s1 = 'Y';
--#
-- source: t/ctype_utf8.test:779
select * from t1 where 'K' > s1 and s1 = 'Y';
--#
-- source: t/ctype_utf8.test:782
create table t1 (s1 char(5) character set utf8mb3 COLLATE utf8mb3_czech_ci);
--#
-- source: t/ctype_utf8.test:783
insert into t1 values ('c'),('d'),('h'),('ch'),('CH'),('cH'),('Ch'),('i');
--#
-- source: t/ctype_utf8.test:784
select * from t1 where s1 > 'd' and s1 = 'CH';
--#
-- source: t/ctype_utf8.test:785
select * from t1 where 'd' < s1 and s1 = 'CH';
--#
-- source: t/ctype_utf8.test:786
select * from t1 where s1 = 'cH' and s1 <> 'ch';
--#
-- source: t/ctype_utf8.test:787
select * from t1 where 'cH' = s1 and s1 <> 'ch';
--#
-- source: t/ctype_utf8.test:793
create table t1 (a varchar(255)) default character set utf8mb3;
--#
-- source: t/ctype_utf8.test:794
insert into t1 values (1.0);
--#
-- source: t/ctype_utf8.test:801
create table t1 (
 id int not null,
 city varchar(20) not null,
 key (city(7),id)
) character set=utf8mb3;
--#
-- source: t/ctype_utf8.test:806
insert into t1 values (1,'Durban North');
--#
-- source: t/ctype_utf8.test:807
insert into t1 values (2,'Durban');
--#
-- source: t/ctype_utf8.test:808
select * from t1 where city = 'Durban';
--#
-- source: t/ctype_utf8.test:809
select * from t1 where city = 'Durban ';
--#
-- source: t/ctype_utf8.test:816
create table t1 (x set('A', 'B') default 0) character set utf8mb3;
--#
-- source: t/ctype_utf8.test:818
create table t1 (x enum('A', 'B') default 0) character set utf8mb3;
--#
-- source: t/ctype_utf8.test:827
CREATE TABLE t1 (
  `id` int(20) NOT NULL auto_increment,
  `country` varchar(100) NOT NULL default '',
  `shortcode` varchar(100) NOT NULL default '',
  `operator` varchar(100) NOT NULL default '',
  `momid` varchar(30) NOT NULL default '',
  `keyword` varchar(160) NOT NULL default '',
  `content` varchar(160) NOT NULL default '',
  `second_token` varchar(160) default NULL,
  `gateway_id` int(11) NOT NULL default '0',
  `created` datetime NOT NULL default '0000-00-00 00:00:00',
  `msisdn` varchar(15) NOT NULL default '',
  PRIMARY KEY  (`id`),
  UNIQUE KEY `MSCCSPK_20030521130957121` (`momid`),
  KEY `IX_mobile_originated_message_keyword` (`keyword`),
  KEY `IX_mobile_originated_message_created` (`created`),
  KEY `IX_mobile_originated_message_support` (`msisdn`,`momid`,`keyword`,`gateway_id`,`created`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3;
--#
-- source: t/ctype_utf8.test:850
CREATE TABLE t2 (
  `msisdn` varchar(15) NOT NULL default '',
  `operator_id` int(11) NOT NULL default '0',
  `created` datetime NOT NULL default '0000-00-00 00:00:00',
  UNIQUE KEY `PK_user` (`msisdn`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
--#
-- source: t/ctype_utf8.test:857
INSERT INTO t2 VALUES ('1234567890',2,'2005-05-24 13:53:25');
--#
-- source: t/ctype_utf8.test:860
SELECT content, t2.msisdn FROM t1, t2 WHERE t1.msisdn = '1234567890';
--#
-- source: t/ctype_utf8.test:869
create table t1 (a char(20) character set utf8mb3);
--#
-- source: t/ctype_utf8.test:871
alter table t1 modify a char(2) character set utf8mb3;
--#
-- source: t/ctype_utf8.test:872
select char_length(a), length(a), a from t1 order by a;
--#
-- source: t/ctype_utf8.test:886
select 'a\\' like 'a\\';
--#
-- source: t/ctype_utf8.test:887
select 'aa\\' like 'a%\\';
--#
-- source: t/ctype_utf8.test:889
create table t1 (a char(10), key(a)) character set utf8mb3;
--#
-- source: t/ctype_utf8.test:892
select * from t1 where a like concat("abc","%");
--#
-- source: t/ctype_utf8.test:893
select * from t1 where a like "ABC%";
--#
-- source: t/ctype_utf8.test:896
select * from t1 where a like "%a%";
--#
-- source: t/ctype_utf8.test:897
select * from t1 where a like "%abcd%";
--#
-- source: t/ctype_utf8.test:898
select * from t1 where a like "%abc\d%";
--#
-- source: t/ctype_utf8.test:905
CREATE TABLE t1 (
  a varchar(255) NOT NULL default '',
  KEY a (a)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE utf8mb3_general_ci;
--#
-- source: t/ctype_utf8.test:919
create table t1 (a varchar(255)) default charset=utf8mb3;
--#
-- source: t/ctype_utf8.test:920
select * from t1 where find_in_set('-1', a);
--#
-- source: t/ctype_utf8.test:927
insert into t1 values (48),(49),(50);
--#
-- source: t/ctype_utf8.test:929
select distinct char(a) from t1;
--#
-- source: t/ctype_utf8.test:935
CREATE TABLE t1 (t TINYTEXT CHARACTER SET utf8mb3);
--#
-- source: t/ctype_utf8.test:936
INSERT INTO t1 VALUES(REPEAT('a', 100));
--#
-- source: t/ctype_utf8.test:937
CREATE TEMPORARY TABLE t2 SELECT COALESCE(t) AS bug FROM t1;
--#
-- source: t/ctype_utf8.test:938
SELECT LENGTH(bug) FROM t2;
--#
-- source: t/ctype_utf8.test:945
CREATE TABLE t1 (item varchar(255)) default character set utf8mb3;
--#
-- source: t/ctype_utf8.test:946
INSERT INTO t1 VALUES (N'\\');
--#
-- source: t/ctype_utf8.test:947
INSERT INTO t1 VALUES (_utf8mb3'\\');
--#
-- source: t/ctype_utf8.test:948
INSERT INTO t1 VALUES (N'Cote d\'Ivoire');
--#
-- source: t/ctype_utf8.test:949
INSERT INTO t1 VALUES (_utf8mb3'Cote d\'Ivoire');
--#
-- source: t/ctype_utf8.test:950
SELECT item FROM t1 ORDER BY item;
--#
-- source: t/ctype_utf8.test:960
CREATE TABLE t1(a VARCHAR(255), KEY(a)) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3;
--#
-- source: t/ctype_utf8.test:962
INSERT INTO t1 VALUES('uu');
--#
-- source: t/ctype_utf8.test:964
INSERT INTO t1 VALUES('uU');
--#
-- source: t/ctype_utf8.test:968
INSERT INTO t1 VALUES('uuABC');
--#
-- source: t/ctype_utf8.test:970
INSERT INTO t1 VALUES('UuABC');
--#
-- source: t/ctype_utf8.test:974
alter table t1 add b int;
--#
-- source: t/ctype_utf8.test:977
delete from t1 where b=1;
--#
-- source: t/ctype_utf8.test:982
delete from t1 where b=3;
--#
-- source: t/ctype_utf8.test:991
create table t1 (s1 char(5) character set utf8mb3);
--#
-- source: t/ctype_utf8.test:994
create index it1 on t1 (s1);
--#
-- source: t/ctype_utf8.test:996
delete from t1 where s1 = 'Y';
--#
-- source: t/ctype_utf8.test:1001
create table t1 (s1 char(5) character set utf8mb3 COLLATE utf8mb3_unicode_ci);
--#
-- source: t/ctype_utf8.test:1011
create table t1 (s1 char(5) character set utf8mb3 COLLATE utf8mb3_bin);
--#
-- source: t/ctype_utf8.test:1023
create table t1 (a varchar(30) not null primary key)
engine=innodb  default character set utf8mb3 COLLATE utf8mb3_general_ci;
--#
-- source: t/ctype_utf8.test:1032
create table t1 (a varchar(30) not null primary key)
engine=innodb default character set utf8mb3 COLLATE utf8mb3_unicode_ci;
--#
-- source: t/ctype_utf8.test:1041
create table t1 (a varchar(30) not null primary key)
engine=innodb default character set utf8mb3 COLLATE utf8mb3_bin;
--#
-- source: t/ctype_utf8.test:1056
CREATE TABLE t1 (id int PRIMARY KEY,
                 a varchar(16) COLLATE utf8mb3_unicode_ci NOT NULL default '',
                 b int,
                 f varchar(128) default 'XXX',
                 INDEX (a(4))
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
--#
-- source: t/ctype_utf8.test:1062
INSERT INTO t1(id, a, b) VALUES
  (1, 'cccc', 50), (2, 'cccc', 70), (3, 'cccc', 30),
  (4, 'cccc', 30), (5, 'cccc', 20), (6, 'bbbbbb', 40),
  (7, 'dddd', 30), (8, 'aaaa', 10), (9, 'aaaa', 50),
  (10, 'eeeee', 40), (11, 'bbbbbb', 60);
--#
-- source: t/ctype_utf8.test:1069
SELECT id, a, b FROM t1;
--#
-- source: t/ctype_utf8.test:1072
SELECT id, a, b FROM t1 WHERE a BETWEEN 'aaaa' AND 'bbbbbb';
--#
-- source: t/ctype_utf8.test:1075
SELECT id, a FROM t1 WHERE a='bbbbbb';
--#
-- source: t/ctype_utf8.test:1076
SELECT id, a FROM t1 WHERE a='bbbbbb' ORDER BY b;
--#
-- source: t/ctype_utf8.test:1086
CREATE TABLE t1 (
  a CHAR(13) DEFAULT '',
  INDEX(a)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
--#
-- source: t/ctype_utf8.test:1096
CREATE TABLE t2 (
  a CHAR(13) DEFAULT '',
  INDEX(a)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci;
--#
-- source: t/ctype_utf8.test:1101
INSERT INTO t2 VALUES
 ('Kali Kali 2-4'), ('Kali Kali 2-4'),
 ('Kali Kali 2+4'), ('Kali Kali 2+4'),
 ('Kali Kali 2-6'), ('Kali Kali 2-6');
--#
-- source: t/ctype_utf8.test:1105
INSERT INTO t2 SELECT * FROM t2;
--#
-- source: t/ctype_utf8.test:1108
SELECT a FROM t2 WHERE a LIKE 'Kali Kali 2+4';
--#
-- source: t/ctype_utf8.test:1112
EXPLAIN SELECT a FROM t2 WHERE a LIKE 'Kali Kali 2+4';
--#
-- source: t/ctype_utf8.test:1113
EXPLAIN SELECT a FROM t2 WHERE a = 'Kali Kali 2+4';
--#
-- source: t/ctype_utf8.test:1117
CREATE TABLE t1 (
  a char(255) DEFAULT '', 
  KEY(a(10))
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
--#
-- source: t/ctype_utf8.test:1127
CREATE TABLE t1 (
  a char(255) DEFAULT ''
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
--#
-- source: t/ctype_utf8.test:1133
ALTER TABLE t1 ADD KEY (a(10));
--#
-- source: t/ctype_utf8.test:1144
CREATE TABLE t1 (
  id int(11) NOT NULL default '0',
  tid int(11) NOT NULL default '0',
  val text NOT NULL,
  INDEX idx(tid, val(10))
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3;
--#
-- source: t/ctype_utf8.test:1158
SELECT * FROM t1 WHERE tid=72 and val LIKE 'VOLNY ADSL';
--#
-- source: t/ctype_utf8.test:1162
ALTER TABLE t1 DROP KEY idx;
--#
-- source: t/ctype_utf8.test:1163
ALTER TABLE t1 ADD KEY idx (tid,val(11));
--#
-- source: t/ctype_utf8.test:1173
create table t1(a char(200) COLLATE utf8mb3_unicode_ci NOT NULL default '')
  default charset=utf8mb3 collate=utf8mb3_unicode_ci;
--#
-- source: t/ctype_utf8.test:1175
insert into t1 values (unhex('65')), (unhex('C3A9')), (unhex('65'));
--#
-- source: t/ctype_utf8.test:1181
explain select distinct a from t1;
--#
-- source: t/ctype_utf8.test:1182
select distinct a from t1;
--#
-- source: t/ctype_utf8.test:1183
explain select a from t1 group by a;
--#
-- source: t/ctype_utf8.test:1184
select a from t1 group by a;
--#
-- source: t/ctype_utf8.test:1191
create table t1(a char(10)) default charset utf8mb3;
--#
-- source: t/ctype_utf8.test:1192
insert into t1 values ('123'), ('456');
--#
-- source: t/ctype_utf8.test:1198
explain
  select substr(z.a,-1), z.a from t1 as y join t1 as z on y.a=z.a order by 1;
--#
-- source: t/ctype_utf8.test:1200
select substr(z.a,-1), z.a from t1 as y join t1 as z on y.a=z.a order by 1;
--#
-- source: t/ctype_utf8.test:1209
CREATE DATABASE crashtest DEFAULT CHARACTER SET utf8mb3 COLLATE utf8mb3_bin;
--#
-- source: t/ctype_utf8.test:1210
USE crashtest;
--#
-- source: t/ctype_utf8.test:1211
CREATE TABLE crashtest (crash char(10)) DEFAULT CHARSET=utf8mb3;
--#
-- source: t/ctype_utf8.test:1212
INSERT INTO crashtest VALUES ('35'), ('36'), ('37');
--#
-- source: t/ctype_utf8.test:1214
INSERT INTO crashtest VALUES ('-1000');
--#
-- source: t/ctype_utf8.test:1217
ANALYZE TABLE crashtest;
--#
-- source: t/ctype_utf8.test:1222
DROP TABLE crashtest;
--#
-- source: t/ctype_utf8.test:1223
DROP DATABASE crashtest;
--#
-- source: t/ctype_utf8.test:1233
CREATE TABLE t1(id varchar(20) NOT NULL) DEFAULT CHARSET=utf8mb3;
--#
-- source: t/ctype_utf8.test:1234
INSERT INTO t1 VALUES ('xxx'), ('aa'), ('yyy'), ('aa');
--#
-- source: t/ctype_utf8.test:1236
SELECT id FROM t1;
--#
-- source: t/ctype_utf8.test:1238
SELECT DISTINCT id FROM t1;
--#
-- source: t/ctype_utf8.test:1239
SELECT DISTINCT id FROM t1 ORDER BY id;
--#
-- source: t/ctype_utf8.test:1248
create table t1 (
  a varchar(26) not null
) default character set utf8mb3;
--#
-- source: t/ctype_utf8.test:1251
insert into t1 (a) values ('abcdefghijklmnopqrstuvwxyz');
--#
-- source: t/ctype_utf8.test:1254
alter table t1 change a a varchar(20) character set utf8mb3 not null;
--#
-- source: t/ctype_utf8.test:1257
alter table t1 change a a char(15) character set utf8mb3 not null;
--#
-- source: t/ctype_utf8.test:1260
alter table t1 change a a char(10) character set utf8mb3 not null;
--#
-- source: t/ctype_utf8.test:1263
alter table t1 change a a varchar(5) character set utf8mb3 not null;
--#
-- source: t/ctype_utf8.test:1270
create table t1 (
  a varchar(4000) not null
) default character set utf8mb3;
--#
-- source: t/ctype_utf8.test:1273
insert into t1 values (repeat('a',4000));
--#
-- source: t/ctype_utf8.test:1274
alter table t1 change a a varchar(3000) character set utf8mb3 not null;
--#
-- source: t/ctype_utf8.test:1275
select length(a) from t1;
--#
-- source: t/ctype_utf8.test:1294
set sql_mode=traditional;
--#
-- source: t/ctype_utf8.test:1309
select hex(char(195));
--#
-- source: t/ctype_utf8.test:1310
select hex(char(196));
--#
-- source: t/ctype_utf8.test:1311
select hex(char(2557));
--#
-- source: t/ctype_utf8.test:1319
create table t1 (a char(1)) default character set utf8mb3;
--#
-- source: t/ctype_utf8.test:1320
create table t2 (a char(1)) default character set utf8mb3;
--#
-- source: t/ctype_utf8.test:1321
insert into t1 values('a'),('a'),(0xE38182),(0xE38182);
--#
-- source: t/ctype_utf8.test:1322
insert into t1 values('i'),('i'),(0xE38184),(0xE38184);
--#
-- source: t/ctype_utf8.test:1323
select * from t1 union distinct select * from t2;
--#
-- source: t/ctype_utf8.test:1331
create table t1 (a char(10), b varchar(10));
--#
-- source: t/ctype_utf8.test:1332
insert into t1 values ('bar','kostja');
--#
-- source: t/ctype_utf8.test:1333
insert into t1 values ('kostja','bar');
--#
-- source: t/ctype_utf8.test:1334
prepare my_stmt from "select * from t1 where a=?";
--#
-- source: t/ctype_utf8.test:1335
set @a:='bar';
--#
-- source: t/ctype_utf8.test:1336
execute my_stmt using @a;
--#
-- source: t/ctype_utf8.test:1337
set @a:='kostja';
--#
-- source: t/ctype_utf8.test:1339
set @a:=null;
--#
-- source: t/ctype_utf8.test:1349
drop view if exists v1, v2;
--#
-- source: t/ctype_utf8.test:1352
create table t1(col1 varchar(12) character set utf8mb3 COLLATE utf8mb3_unicode_ci);
--#
-- source: t/ctype_utf8.test:1353
insert into t1 values('t1_val');
--#
-- source: t/ctype_utf8.test:1354
create view v1 as select 'v1_val' as col1;
--#
-- source: t/ctype_utf8.test:1355
select coercibility(col1), collation(col1) from v1;
--#
-- source: t/ctype_utf8.test:1356
create view v2 as select col1 from v1 union select col1 from t1;
--#
-- source: t/ctype_utf8.test:1357
select coercibility(col1), collation(col1)from v2;
--#
-- source: t/ctype_utf8.test:1358
drop view v1, v2;
--#
-- source: t/ctype_utf8.test:1359
create view v1 as select 'v1_val' COLLATE utf8mb3_swedish_ci as col1;
--#
-- source: t/ctype_utf8.test:1362
select coercibility(col1), collation(col1) from v2;
--#
-- source: t/ctype_utf8.test:1372
create table t1 (a varchar(10) character set latin1, b int);
--#
-- source: t/ctype_utf8.test:1374
select concat(a, if(b>10, N'x', N'y')) from t1;
--#
-- source: t/ctype_utf8.test:1382
select concat(a, if(b>10, _utf8mb3'x', _utf8mb3'y')) from t1;
--#
-- source: t/ctype_utf8.test:1398
select concat(a, if(b>10, 'x' 'x', 'y' 'y')) from t1;
--#
-- source: t/ctype_utf8.test:1407
CREATE TABLE t1 (
  colA int(11) NOT NULL,
  colB varchar(255) character set utf8mb3 NOT NULL,
   PRIMARY KEY  (colA)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/ctype_utf8.test:1412
INSERT INTO t1 (colA, colB) VALUES (1, 'foo'), (2, 'foo bar');
--#
-- source: t/ctype_utf8.test:1413
CREATE TABLE t2 (
  colA int(11) NOT NULL,
  colB varchar(255) character set utf8mb3 NOT NULL,
   KEY bad  (colA,colB(3))
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/ctype_utf8.test:1418
INSERT INTO t2 (colA, colB) VALUES (1, 'foo'),(2, 'foo bar');
--#
-- source: t/ctype_utf8.test:1419
SELECT * FROM t1 JOIN t2 ON t1.colA=t2.colA AND t1.colB=t2.colB
WHERE t1.colA < 3;
--#
-- source: t/ctype_utf8.test:1434
CREATE TABLE t1 (c VARCHAR(11)) CHARACTER SET utf8mb3;
--#
-- source: t/ctype_utf8.test:1435
CREATE TABLE t2 (b CHAR(1) CHARACTER SET binary, i INT);
--#
-- source: t/ctype_utf8.test:1438
INSERT INTO t2 (b, i) VALUES ('1', 1);
--#
-- source: t/ctype_utf8.test:1440
SELECT c FROM t1 UNION SELECT b FROM t2;
--#
-- source: t/ctype_utf8.test:1441
SELECT c FROM t1 UNION SELECT i FROM t2;
--#
-- source: t/ctype_utf8.test:1443
SELECT b FROM t2 UNION SELECT c FROM t1;
--#
-- source: t/ctype_utf8.test:1444
SELECT i FROM t2 UNION SELECT c FROM t1;
--#
-- source: t/ctype_utf8.test:1478
CREATE TABLE t1 (id int not null primary key, name varchar(10)) character set utf8mb3;
--#
-- source: t/ctype_utf8.test:1482
SELECT * FROM t1 ORDER BY BINARY(name);
--#
-- source: t/ctype_utf8.test:1488
CREATE TABLE t1 (a INT NOT NULL, b INT NOT NULL);
--#
-- source: t/ctype_utf8.test:1489
INSERT INTO t1 VALUES (70000, 1092), (70001, 1085), (70002, 1065);
--#
-- source: t/ctype_utf8.test:1493
SELECT CONVERT(a, CHAR), CONVERT(b, CHAR) FROM t1 GROUP BY b;
--#
-- source: t/ctype_utf8.test:1495
SELECT CONVERT(a, CHAR), CONVERT(b, CHAR) FROM t1;
--#
-- source: t/ctype_utf8.test:1497
ALTER TABLE t1 ADD UNIQUE (b);
--#
-- source: t/ctype_utf8.test:1500
DROP INDEX b ON t1;
--#
-- source: t/ctype_utf8.test:1504
ALTER TABLE t1 ADD INDEX (b);
--#
-- source: t/ctype_utf8.test:1506
SELECT CONVERT(a, CHAR), CONVERT(b, CHAR) from t1 GROUP BY b;
--#
-- source: t/ctype_utf8.test:1533
CREATE TABLE t1 (a VARCHAR(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_mysql500_ci);
--#
-- source: t/ctype_utf8.test:1537
SELECT a, COUNT(*) FROM t1 GROUP BY a;
--#
-- source: t/ctype_utf8.test:1549
SHOW VARIABLES LIKE 'character_set_results%';
--#
-- source: t/ctype_utf8.test:1550
CREATE TABLE t1 (a CHAR CHARACTER SET utf8mb3 COLLATE utf8mb3_bin);
--#
-- source: t/ctype_utf8.test:1553
SELECT _utf8mb3'test';
--#
-- source: t/ctype_utf8.test:1558
CREATE TABLE t1 (
  clipid INT NOT NULL,
  Tape TINYTEXT,
  PRIMARY KEY (clipid),
  KEY tape(Tape(85))
) CHARACTER SET=utf8mb3;
--#
-- source: t/ctype_utf8.test:1564
ALTER TABLE t1 ADD mos TINYINT DEFAULT 0 AFTER clipid;
--#
-- source: t/ctype_utf8.test:1574
CREATE TABLE t1 (
        predicted_order int NOT NULL,
        utf8_encoding VARCHAR(10) NOT NULL
) CHARACTER SET utf8mb3;
--#
-- source: t/ctype_utf8.test:1578
INSERT INTO t1 VALUES (19, x'E0B696'), (30, x'E0B69AE0B798'), (61, x'E0B6AF'), (93, x'E0B799'), (52, x'E0B6A6'), (73, x'E0B6BBE0B78AE2808D'), (3, x'E0B686'), (56, x'E0B6AA'), (55, x'E0B6A9'), (70, x'E0B6B9'), (94, x'E0B79A'), (80, x'E0B785'), (25, x'E0B69AE0B791'), (48, x'E0B6A2'), (13, x'E0B690'), (86, x'E0B793'), (91, x'E0B79F'), (81, x'E0B786'), (79, x'E0B784'), (14, x'E0B691'), (99, x'E0B78A'), (8, x'E0B68B'), (68, x'E0B6B7'), (22, x'E0B69A'), (16, x'E0B693'), (33, x'E0B69AE0B7B3'), (38, x'E0B69AE0B79D'), (21, x'E0B683'), (11, x'E0B68E'), (77, x'E0B782'), (40, x'E0B69AE0B78A'), (101, x'E0B78AE2808DE0B6BB'), (35, x'E0B69AE0B79A'), (1, x'E0B7B4'), (9, x'E0B68C'), (96, x'E0B79C'), (6, x'E0B689'), (95, x'E0B79B'), (88, x'E0B796'), (64, x'E0B6B3'), (26, x'E0B69AE0B792'), (82, x'E0B78F'), (28, x'E0B69AE0B794'), (39, x'E0B69AE0B79E'), (97, x'E0B79D'), (2, x'E0B685'), (75, x'E0B780'), (34, x'E0B69AE0B799'), (69, x'E0B6B8'), (83, x'E0B790'), (18, x'E0B695'), (90, x'E0B7B2'), (17, x'E0B694'), (72, x'E0B6BB'), (66, x'E0B6B5'), (59, x'E0B6AD'), (44, x'E0B69E'), (15, x'E0B692'), (23, x'E0B69AE0B78F'), (65, x'E0B6B4'), (42, x'E0B69C'), (63, x'E0B6B1'), (85, x'E0B792'), (47, x'E0B6A1'), (49, x'E0B6A3'), (92, x'E0B7B3'), (78, x'E0B783'), (36, x'E0B69AE0B79B'), (4, x'E0B687'), (24, x'E0B69AE0B790'), (87, x'E0B794'), (37, x'E0B69AE0B79C'), (32, x'E0B69AE0B79F'), (29, x'E0B69AE0B796'), (43, x'E0B69D'), (62, x'E0B6B0'), (100, x'E0B78AE2808DE0B6BA'), (60, x'E0B6AE'), (45, x'E0B69F'), (12, x'E0B68F'), (46, x'E0B6A0'), (50, x'E0B6A5'), (51, x'E0B6A4'), (5, x'E0B688'), (76, x'E0B781'), (89, x'E0B798'), (74, x'E0B6BD'), (10, x'E0B68D'), (57, x'E0B6AB'), (71, x'E0B6BA'), (58, x'E0B6AC'), (27, x'E0B69AE0B793'), (54, x'E0B6A8'), (84, x'E0B791'), (31, x'E0B69AE0B7B2'), (98, x'E0B79E'), (53, x'E0B6A7'), (41, x'E0B69B'), (67, x'E0B6B6'), (7, x'E0B68A'), (20, x'E0B682');
--#
-- source: t/ctype_utf8.test:1579
SELECT predicted_order, hex(utf8_encoding) FROM t1 ORDER BY utf8_encoding COLLATE utf8mb3_sinhala_ci;
--#
-- source: t/ctype_utf8.test:1584
SET NAMES utf8mb3 COLLATE utf8mb3_sinhala_ci;
--#
-- source: t/ctype_utf8.test:1585
CREATE TABLE t1 (s1 VARCHAR(10) COLLATE utf8mb3_sinhala_ci);
--#
-- source: t/ctype_utf8.test:1587
SELECT s1,hex(s1) FROM t1 ORDER BY s1;
--#
-- source: t/ctype_utf8.test:1600
CREATE TABLE t1 (
  s1 TINYTEXT CHARACTER SET utf8mb3,
  s2 TEXT CHARACTER SET utf8mb3,
  s3 MEDIUMTEXT CHARACTER SET utf8mb3,
  s4 LONGTEXT CHARACTER SET utf8mb3
);
--#
-- source: t/ctype_utf8.test:1724
INSERT INTO t1 VALUES (0), (0), (1), (0), (0);
--#
-- source: t/ctype_utf8.test:1725
SELECT COUNT(*) FROM t1, t1 t2 
GROUP BY INSERT('', t2.a, t1.a, (@@global.max_binlog_size));
--#
-- source: t/ctype_utf8.test:1768
set @@collation_connection=utf8mb3_bin;
--#
-- source: t/ctype_utf8.test:1775
set max_sort_length=5;
--#
-- source: t/ctype_utf8.test:1776
select @@max_sort_length;
--#
-- source: t/ctype_utf8.test:1777
create table t1 (a varchar(128) character set utf8mb3 COLLATE utf8mb3_general_ci);
--#
-- source: t/ctype_utf8.test:1780
alter table t1 modify a varchar(128) character set utf8mb3 COLLATE utf8mb3_bin;
--#
-- source: t/ctype_utf8.test:1783
set max_sort_length=default;
--#
-- source: t/ctype_utf8.test:1804
INSERT INTO t1 VALUES(1),(2),(3);
--#
-- source: t/ctype_utf8.test:1814
CREATE TABLE t1(c1 TINYTEXT CHARACTER SET utf8mb4);
--#
-- source: t/ctype_utf8.test:1815
CREATE TABLE t2(c2 TINYTEXT CHARACTER SET latin1);
--#
-- source: t/ctype_utf8.test:1817
INSERT INTO t1 (c1) VALUES(REPEAT('A', 255));
--#
-- source: t/ctype_utf8.test:1819
INSERT INTO t1 (c1) VALUES(REPEAT('A', 256));
--#
-- source: t/ctype_utf8.test:1821
INSERT INTO t1 (c1) VALUES(REPEAT(X'C385', 127));
--#
-- source: t/ctype_utf8.test:1825
INSERT INTO t1 (c1) VALUES(REPEAT(X'C385', 128));
--#
-- source: t/ctype_utf8.test:1827
INSERT INTO t1 (c1) VALUES(REPEAT(X'C385', 129));
--#
-- source: t/ctype_utf8.test:1830
INSERT INTO t1 (c1) VALUES(CONCAT('a', REPEAT(X'C385', 128)));
--#
-- source: t/ctype_utf8mb4.test:18
set names utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:29
select locate('HE','hello' collate utf8mb4_bin);
--#
-- source: t/ctype_utf8mb4.test:30
select locate('HE','hello' collate utf8mb4_bin,2);
--#
-- source: t/ctype_utf8mb4.test:31
select locate('LO','hello' collate utf8mb4_bin,2);
--#
-- source: t/ctype_utf8mb4.test:43
select 'A' like 'a' collate utf8mb4_bin;
--#
-- source: t/ctype_utf8mb4.test:73
SELECT 'a' = 'a ' collate utf8mb4_bin;
--#
-- source: t/ctype_utf8mb4.test:74
SELECT 'a\0' < 'a' collate utf8mb4_bin;
--#
-- source: t/ctype_utf8mb4.test:75
SELECT 'a\0' < 'a ' collate utf8mb4_bin;
--#
-- source: t/ctype_utf8mb4.test:76
SELECT 'a\t' < 'a' collate utf8mb4_bin;
--#
-- source: t/ctype_utf8mb4.test:77
SELECT 'a\t' < 'a ' collate utf8mb4_bin;
--#
-- source: t/ctype_utf8mb4.test:79
CREATE TABLE t1 (a char(10) character set utf8mb4 not null);
--#
-- source: t/ctype_utf8mb4.test:135
create table t1 (s1 char(1) character set utf8mb4);
--#
-- source: t/ctype_utf8mb4.test:142
create table t1 (s1 tinytext character set utf8mb4);
--#
-- source: t/ctype_utf8mb4.test:152
create table t1 (s1 text character set utf8mb4);
--#
-- source: t/ctype_utf8mb4.test:165
create table t1 (s1 char(10) character set utf8mb4);
--#
-- source: t/ctype_utf8mb4.test:170
create table t1 (s1 varchar(10) character set utf8mb4);
--#
-- source: t/ctype_utf8mb4.test:185
create table t1 (a text character set utf8mb4, primary key(a(371)));
--#
-- source: t/ctype_utf8mb4.test:192
CREATE TABLE t1 ( a varchar(10) ) CHARACTER SET utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:199
create table t1 (a char(255) character set utf8mb4);
--#
-- source: t/ctype_utf8mb4.test:209
set collation_connection=utf8mb4_general_ci;
--#
-- source: t/ctype_utf8mb4.test:217
CREATE TABLE t1 (a enum ('Y', 'N') DEFAULT 'N' COLLATE utf8mb4_unicode_ci);
--#
-- source: t/ctype_utf8mb4.test:239
create table t1 (c varchar(30) character set utf8mb4, unique(c(10)));
--#
-- source: t/ctype_utf8mb4.test:261
create table t1 (c char(3) character set utf8mb4, unique (c(2)));
--#
-- source: t/ctype_utf8mb4.test:288
create table t1 (
c char(10) character set utf8mb4,
unique key a using hash (c(1))
) engine=heap;
--#
-- source: t/ctype_utf8mb4.test:312
create table t1 (
c char(10) character set utf8mb4,
unique key a using btree (c(1))
) engine=heap;
--#
-- source: t/ctype_utf8mb4.test:336
create table t1 (c varchar(30) character set utf8mb4 collate utf8mb4_bin, unique(c(10)));
--#
-- source: t/ctype_utf8mb4.test:358
create table t1 (c char(3) character set utf8mb4 collate utf8mb4_bin, unique (c(2)));
--#
-- source: t/ctype_utf8mb4.test:386
create table t1 (
c char(10) character set utf8mb4 collate utf8mb4_bin,
unique key a using hash (c(1))
) engine=heap;
--#
-- source: t/ctype_utf8mb4.test:410
create table t1 (
c char(10) character set utf8mb4 collate utf8mb4_bin,
unique key a using btree (c(1))
) engine=heap;
--#
-- source: t/ctype_utf8mb4.test:433
create table t1 (
  str varchar(255) character set utf8mb4 not null,
  key str  (str(2))
);
--#
-- source: t/ctype_utf8mb4.test:445
create table t1 (
  str varchar(255) character set utf8mb4 not null,
  key str using btree (str(2))
) engine=heap;
--#
-- source: t/ctype_utf8mb4.test:457
create table t1 (
  str varchar(255) character set utf8mb4 not null,
  key str using hash (str(2))
) engine=heap;
--#
-- source: t/ctype_utf8mb4.test:469
CREATE TABLE t1 (a varchar(32) BINARY) CHARACTER SET utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:477
CREATE TABLE t1 (
    id       int unsigned NOT NULL auto_increment,
    list_id  smallint unsigned NOT NULL,
    term     TEXT NOT NULL,
    PRIMARY KEY(id),
    INDEX(list_id, term(4))
) CHARSET=utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:499
CREATE TABLE t1 (
    id int unsigned NOT NULL auto_increment,
    list_id smallint unsigned NOT NULL,
    term text NOT NULL,
    PRIMARY KEY(id),
    INDEX(list_id, term(19))
) ENGINE=MyISAM CHARSET=utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:522
create table t2 select concat(a,_utf8mb4'') as a, concat(b,_utf8mb4'')as b from t1;
--#
-- source: t/ctype_utf8mb4.test:541
create table t1 (id integer, a varchar(100) character set utf8mb4 collate utf8mb4_unicode_ci);
--#
-- source: t/ctype_utf8mb4.test:557
SET collation_connection='utf8mb4_general_ci';
--#
-- source: t/ctype_utf8mb4.test:561
SET collation_connection='utf8mb4_bin';
--#
-- source: t/ctype_utf8mb4.test:570
CREATE TABLE t1 (
	user varchar(255) NOT NULL default ''
) DEFAULT CHARSET=latin1;
--#
-- source: t/ctype_utf8mb4.test:582
create table t1 (f1 varchar(1) not null) default charset utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:596
create table t1 (a varchar(10)) character set utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:600
select repeat(_utf8mb4'+',3) as h union select NULL;
--#
-- source: t/ctype_utf8mb4.test:601
select ifnull(NULL, _utf8mb4'string');
--#
-- source: t/ctype_utf8mb4.test:607
create table t1 (s1 char(5) character set utf8mb4 collate utf8mb4_lithuanian_ci);
--#
-- source: t/ctype_utf8mb4.test:613
create table t1 (s1 char(5) character set utf8mb4 collate utf8mb4_czech_ci);
--#
-- source: t/ctype_utf8mb4.test:624
create table t1 (a varchar(255)) default character set utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:632
create table t1 (
 id int not null,
 city varchar(20) not null,
 key (city(7),id)
) character set=utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:647
create table t1 (x set('A', 'B') default 0) character set utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:649
create table t1 (x enum('A', 'B') default 0) character set utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:658
CREATE TABLE t1 (
  `id` int(20) NOT NULL auto_increment,
  `country` varchar(100) NOT NULL default '',
  `shortcode` varchar(100) NOT NULL default '',
  `operator` varchar(100) NOT NULL default '',
  `momid` varchar(30) NOT NULL default '',
  `keyword` varchar(160) NOT NULL default '',
  `content` varchar(160) NOT NULL default '',
  `second_token` varchar(160) default NULL,
  `gateway_id` int(11) NOT NULL default '0',
  `created` datetime NOT NULL default '0000-00-00 00:00:00',
  `msisdn` varchar(15) NOT NULL default '',
  PRIMARY KEY  (`id`),
  UNIQUE KEY `MSCCSPK_20030521130957121` (`momid`),
  KEY `IX_mobile_originated_message_keyword` (`keyword`),
  KEY `IX_mobile_originated_message_created` (`created`),
  KEY `IX_mobile_originated_message_support` (`msisdn`,`momid`,`keyword`,`gateway_id`,`created`)
) DEFAULT CHARSET=utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:682
CREATE TABLE t2 (
  `msisdn` varchar(15) NOT NULL default '',
  `operator_id` int(11) NOT NULL default '0',
  `created` datetime NOT NULL default '0000-00-00 00:00:00',
  UNIQUE KEY `PK_user` (`msisdn`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:701
create table t1 (a char(20) character set utf8mb4);
--#
-- source: t/ctype_utf8mb4.test:703
alter table t1 modify a char(2) character set utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:721
create table t1 (a char(10), key(a)) character set utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:738
CREATE TABLE t1 (
  a varchar(255) NOT NULL default '',
  KEY a (a)
) DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_general_ci;
--#
-- source: t/ctype_utf8mb4.test:752
create table t1 (a varchar(255)) default charset=utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:768
CREATE TABLE t1 (t TINYTEXT CHARACTER SET utf8mb4);
--#
-- source: t/ctype_utf8mb4.test:778
CREATE TABLE t1 (item varchar(255)) default character set utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:780
INSERT INTO t1 VALUES (_utf8mb4'\\');
--#
-- source: t/ctype_utf8mb4.test:782
INSERT INTO t1 VALUES (_utf8mb4'Cote d\'Ivoire');
--#
-- source: t/ctype_utf8mb4.test:793
CREATE TABLE t1(a VARCHAR(255), KEY(a)) DEFAULT CHARSET=utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:824
create table t1 (s1 char(5) character set utf8mb4);
--#
-- source: t/ctype_utf8mb4.test:834
create table t1 (s1 char(5) character set utf8mb4 collate utf8mb4_unicode_ci);
--#
-- source: t/ctype_utf8mb4.test:844
create table t1 (s1 char(5) character set utf8mb4 collate utf8mb4_bin);
--#
-- source: t/ctype_utf8mb4.test:858
CREATE TABLE t1 (id int PRIMARY KEY,
                 a varchar(16) collate utf8mb4_unicode_ci NOT NULL default '',
                 b int,
                 f varchar(128) default 'XXX',
                 INDEX (a(4))
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
--#
-- source: t/ctype_utf8mb4.test:887
CREATE TABLE t1 (
  a CHAR(13) DEFAULT '',
  INDEX(a)
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
--#
-- source: t/ctype_utf8mb4.test:897
CREATE TABLE t2 (
  a CHAR(13) DEFAULT '',
  INDEX(a)
) DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci;
--#
-- source: t/ctype_utf8mb4.test:918
CREATE TABLE t1 (
  a char(255) DEFAULT '', 
  KEY(a(10))
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
--#
-- source: t/ctype_utf8mb4.test:928
CREATE TABLE t1 (
  a char(255) DEFAULT ''
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
--#
-- source: t/ctype_utf8mb4.test:945
CREATE TABLE t1 (
  id int(11) NOT NULL default '0',
  tid int(11) NOT NULL default '0',
  val text NOT NULL,
  INDEX idx(tid, val(10))
) DEFAULT CHARSET=utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:974
create table t1(a char(200) collate utf8mb4_unicode_ci NOT NULL default '')
  default charset=utf8mb4 collate=utf8mb4_unicode_ci;
--#
-- source: t/ctype_utf8mb4.test:992
create table t1(a char(10)) default charset utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:1009
SET CHARACTER SET utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:1010
CREATE DATABASE crashtest DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_bin;
--#
-- source: t/ctype_utf8mb4.test:1012
CREATE TABLE crashtest (crash char(10)) DEFAULT CHARSET=utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:1034
CREATE TABLE t1(id varchar(20) NOT NULL) DEFAULT CHARSET=utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:1049
create table t1 (
  a varchar(26) not null
) default character set utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:1055
alter table t1 change a a varchar(20) character set utf8mb4 not null;
--#
-- source: t/ctype_utf8mb4.test:1058
alter table t1 change a a char(15) character set utf8mb4 not null;
--#
-- source: t/ctype_utf8mb4.test:1061
alter table t1 change a a char(10) character set utf8mb4 not null;
--#
-- source: t/ctype_utf8mb4.test:1064
alter table t1 change a a varchar(5) character set utf8mb4 not null;
--#
-- source: t/ctype_utf8mb4.test:1071
create table t1 (
  a varchar(4000) not null
) default character set utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:1075
alter table t1 change a a varchar(3000) character set utf8mb4 not null;
--#
-- source: t/ctype_utf8mb4.test:1121
create table t1 (a char(1)) default character set utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:1122
create table t2 (a char(1)) default character set utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:1154
create table t1(col1 varchar(12) character set utf8mb4 collate utf8mb4_unicode_ci);
--#
-- source: t/ctype_utf8mb4.test:1161
create view v1 as select 'v1_val' collate utf8mb4_swedish_ci as col1;
--#
-- source: t/ctype_utf8mb4.test:1184
select concat(a, if(b>10, _utf8mb4'x', _utf8mb4'y')) from t1;
--#
-- source: t/ctype_utf8mb4.test:1216
CREATE TABLE t1 (c VARCHAR(11)) CHARACTER SET utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:1289
CREATE TABLE t1 (
        predicted_order int NOT NULL,
        utf8mb4_encoding VARCHAR(10) NOT NULL
) CHARACTER SET utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:1294
SELECT predicted_order, hex(utf8mb4_encoding) FROM t1 ORDER BY utf8mb4_encoding COLLATE utf8mb4_sinhala_ci;
--#
-- source: t/ctype_utf8mb4.test:1300
create table t1 (utf8mb4 char(1) character set utf8mb4);
--#
-- source: t/ctype_utf8mb4.test:1302
insert into t1 values (0xF0908080);
--#
-- source: t/ctype_utf8mb4.test:1303
insert into t1 values (0xF0BFBFBF);
--#
-- source: t/ctype_utf8mb4.test:1304
insert ignore into t1 values (0xF08F8080);
--#
-- source: t/ctype_utf8mb4.test:1305
select hex(utf8mb4) from t1;
--#
-- source: t/ctype_utf8mb4.test:1309
insert into t1 values (0xF2808080);
--#
-- source: t/ctype_utf8mb4.test:1310
insert into t1 values (0xF2BFBFBF);
--#
-- source: t/ctype_utf8mb4.test:1316
insert into t1 values (0xF4808080);
--#
-- source: t/ctype_utf8mb4.test:1317
insert into t1 values (0xF48F8080);
--#
-- source: t/ctype_utf8mb4.test:1318
insert ignore into t1 values (0xF4908080);
--#
-- source: t/ctype_utf8mb4.test:1329
create table t1 (a varchar(128) character set utf8mb4 collate utf8mb4_general_ci);
--#
-- source: t/ctype_utf8mb4.test:1332
alter table t1 modify a varchar(128) character set utf8mb4 collate utf8mb4_bin;
--#
-- source: t/ctype_utf8mb4.test:1341
CREATE TABLE t1 (
  clipid INT NOT NULL,
  Tape TINYTEXT,
  PRIMARY KEY (clipid),
  KEY tape(Tape(255))
) CHARACTER SET=utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:1372
CREATE TABLE t1 (
        u_decimal int NOT NULL,
        utf8mb4_encoding VARCHAR(10) NOT NULL
) CHARACTER SET utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:1378
INSERT INTO t1 VALUES (119040, x'f09d8480'),

                      (119070, x'f09d849e'),

                      (119134, x'f09d859e'),

                      (119247, x'f09d878f'),

                      (120607, x'f09d9c9f'),

                      (120735, x'f09d9e9f'),

                      (1114111, x'f48fbfbf'),

                      (917999, x'f3a087af');
--#
-- source: t/ctype_utf8mb4.test:1394
INSERT INTO t1 VALUES (119070, x'f09d849ef09d859ef09d859ef09d8480f09d859ff09d859ff09d859ff09d85a0f09d85a0f09d8480');
--#
-- source: t/ctype_utf8mb4.test:1396
INSERT INTO t1 VALUES (65131, x'efb9abf09d849ef09d859ef09d859ef09d8480f09d859fefb9abefb9abf09d85a0efb9ab');
--#
-- source: t/ctype_utf8mb4.test:1398
INSERT IGNORE INTO t1 VALUES (119070, x'f09d849ef09d859ef09d859ef09d8480f09d859ff09d859ff09d859ff09d85a0f09d85a0f09d8480f09d85a0');
--#
-- source: t/ctype_utf8mb4.test:1403
INSERT IGNORE INTO t1 VALUES (1114111, x'f5808080');
--#
-- source: t/ctype_utf8mb4.test:1405
SELECT character_maximum_length, character_octet_length FROM information_schema.columns WHERE
       table_name= 't1' AND column_name= 'utf8mb4_encoding';
--#
-- source: t/ctype_utf8mb4.test:1411
CREATE TABLE t2 (
        u_decimal int NOT NULL,
        utf8mb3_encoding VARCHAR(10) NOT NULL
) CHARACTER SET utf8mb3;
--#
-- source: t/ctype_utf8mb4.test:1416
INSERT INTO t2 VALUES (42856, x'ea9da8');
--#
-- source: t/ctype_utf8mb4.test:1418
INSERT INTO t2 VALUES (65131, x'efb9ab');
--#
-- source: t/ctype_utf8mb4.test:1420
INSERT IGNORE INTO t2 VALUES (1114111, x'f48fbfbf');
--#
-- source: t/ctype_utf8mb4.test:1422
SELECT character_maximum_length, character_octet_length FROM information_schema.columns WHERE
       table_name= 't2' AND column_name= 'utf8mb3_encoding';
--#
-- source: t/ctype_utf8mb4.test:1426
UPDATE IGNORE t2 SET utf8mb3_encoding= x'f48fbfbd' where u_decimal= 42856;
--#
-- source: t/ctype_utf8mb4.test:1434
SELECT HEX(CONCAT(utf8mb4_encoding, utf8mb3_encoding)) FROM t1,t2;
--#
-- source: t/ctype_utf8mb4.test:1441
SELECT count(*) FROM t1, t2
   WHERE t1.utf8mb4_encoding > t2.utf8mb3_encoding;
--#
-- source: t/ctype_utf8mb4.test:1449
SELECT u_decimal,hex(utf8mb4_encoding),utf8mb4_encoding FROM t1;
--#
-- source: t/ctype_utf8mb4.test:1452
ALTER TABLE t2 CONVERT TO CHARACTER SET utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:1454
SELECT u_decimal,hex(utf8mb3_encoding) FROM t2;
--#
-- source: t/ctype_utf8mb4.test:1457
ALTER TABLE t2 CONVERT TO CHARACTER SET utf8mb3;
--#
-- source: t/ctype_utf8mb4.test:1462
ALTER TABLE t1 MODIFY utf8mb4_encoding VARCHAR(10) CHARACTER SET utf8mb3;
--#
-- source: t/ctype_utf8mb4.test:1464
SELECT u_decimal,hex(utf8mb4_encoding) FROM t1;
--#
-- source: t/ctype_utf8mb4.test:1467
ALTER TABLE t1 MODIFY utf8mb4_encoding VARCHAR(10) CHARACTER SET utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:1472
ALTER TABLE t2 MODIFY utf8mb3_encoding VARCHAR(10) CHARACTER SET utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:1479
CREATE TABLE t3 (
        u_decimal int NOT NULL,
        utf8mb3_encoding VARCHAR(10) NOT NULL
) CHARACTER SET utf8mb3;
--#
-- source: t/ctype_utf8mb4.test:1486
INSERT INTO t3 SELECT * FROM t1;
--#
-- source: t/ctype_utf8mb4.test:1489
DROP TABLE IF EXISTS t4;
--#
-- source: t/ctype_utf8mb4.test:1491
CREATE TABLE t4 (
        u_decimal int NOT NULL,
        utf8mb4_encoding VARCHAR(10) NOT NULL
) CHARACTER SET utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:1497
INSERT INTO t3 SELECT * FROM t2;
--#
-- source: t/ctype_utf8mb4.test:1507
SELECT CHARSET(CONCAT(_utf8mb4'a',_utf8mb3'b'));
--#
-- source: t/ctype_utf8mb4.test:1509
CREATE TABLE t1 (utf8mb4 VARCHAR(10) CHARACTER SET utf8mb4 NOT NULL);
--#
-- source: t/ctype_utf8mb4.test:1510
INSERT INTO t1 VALUES (x'ea9da8'),(x'f48fbfbf');
--#
-- source: t/ctype_utf8mb4.test:1513
CREATE TABLE t2 (utf8mb3 VARCHAR(10) CHARACTER SET utf8mb3 NOT NULL);
--#
-- source: t/ctype_utf8mb4.test:1514
INSERT INTO t2 VALUES (x'ea9da8');
--#
-- source: t/ctype_utf8mb4.test:1516
SELECT HEX(CONCAT(utf8mb4, utf8mb3)) FROM t1,t2 ORDER BY 1;
--#
-- source: t/ctype_utf8mb4.test:1517
SELECT CHARSET(CONCAT(utf8mb4, utf8mb3)) FROM t1, t2 LIMIT 1;
--#
-- source: t/ctype_utf8mb4.test:1519
CREATE TEMPORARY TABLE t3 AS SELECT *, concat(utf8mb4,utf8mb3) FROM t1, t2;
--#
-- source: t/ctype_utf8mb4.test:1523
SELECT * FROM t1, t2 WHERE t1.utf8mb4 > t2.utf8mb3;
--#
-- source: t/ctype_utf8mb4.test:1524
SELECT * FROM t1, t2 WHERE t1.utf8mb4 = t2.utf8mb3;
--#
-- source: t/ctype_utf8mb4.test:1525
SELECT * FROM t1, t2 WHERE t1.utf8mb4 < t2.utf8mb3;
--#
-- source: t/ctype_utf8mb4.test:1534
CREATE TABLE t1 (utf8mb4 VARCHAR(10) CHARACTER SET utf8mb4);
--#
-- source: t/ctype_utf8mb4.test:1535
INSERT INTO t1 VALUES (x'f48fbfbf');
--#
-- source: t/ctype_utf8mb4.test:1548
CREATE TABLE t1 ( 
  subject varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci, 
  p VARCHAR(15) CHARACTER SET utf8mb3 
) DEFAULT CHARSET=latin1;
--#
-- source: t/ctype_utf8mb4.test:1554
ALTER TABLE t1 ADD INDEX (subject);
--#
-- source: t/ctype_utf8mb4.test:1558
ALTER TABLE t1
  DEFAULT CHARACTER SET utf8mb3,
  MODIFY subject varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  MODIFY p varchar(255) CHARACTER SET utf8mb3;
--#
-- source: t/ctype_utf8mb4.test:1565
INSERT INTO t1(subject) VALUES ('abcd');
--#
-- source: t/ctype_utf8mb4.test:1567
INSERT INTO t1(subject) VALUES(x'f0909080');
--#
-- source: t/ctype_utf8mb4.test:1573
CREATE TABLE t1 (a TEXT CHARACTER SET utf8mb4, FULLTEXT INDEX(a));
--#
-- source: t/ctype_utf8mb4.test:1574
INSERT INTO t1 VALUES (0xF0A08080   );
--#
-- source: t/ctype_utf8mb4.test:1581
CREATE TABLE t1 ( 
  subject varchar(255) character set utf8mb4 collate utf8mb4_unicode_ci, 
  p varchar(15) character set utf8mb4 
) DEFAULT CHARSET=latin1;
--#
-- source: t/ctype_utf8mb4.test:1587
INSERT INTO t1(subject) VALUES(0xF0909080);
--#
-- source: t/ctype_utf8mb4.test:1589
INSERT INTO t1(subject) VALUES(0x616263F0909080646566);
--#
-- source: t/ctype_utf8mb4.test:1591
SELECT *  FROM t1 ORDER BY 1;
--#
-- source: t/ctype_utf8mb4.test:1592
SELECT hex(subject), length(subject), char_length(subject), octet_length(subject) FROM t1 ORDER BY 1;
--#
-- source: t/ctype_utf8mb4.test:1593
SELECT subject FROM t1 ORDER BY 1;
--#
-- source: t/ctype_utf8mb4.test:1599
CREATE TABLE t1 (
  s1 TINYTEXT CHARACTER SET utf8mb4,
  s2 TEXT CHARACTER SET utf8mb4,
  s3 MEDIUMTEXT CHARACTER SET utf8mb4,
  s4 LONGTEXT CHARACTER SET utf8mb4
);
--#
-- source: t/ctype_utf8mb4.test:1621
CREATE TABLE t1(f1 LONGTEXT CHARACTER SET utf8mb4);
--#
-- source: t/ctype_utf8mb4.test:1624
SELECT @a:= CAST(f1 AS SIGNED) FROM t1
UNION ALL
SELECT CAST(f1 AS SIGNED) FROM t1;
--#
-- source: t/ctype_utf8mb4.test:1653
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
--#
-- source: t/ctype_utf8mb4.test:1656
SET @test_collation= 'utf8mb4_0900_bin';
--#
-- source: t/ctype_utf8mb4.test:1669
CREATE TABLE t1(a CHAR(10)) COLLATE utf8mb4_0900_bin;
--#
-- source: t/ctype_utf8mb4.test:1670
INSERT INTO t1 VALUES('aaa'), ('aaaa'), ('aaaaa');
--#
-- source: t/ctype_utf8mb4.test:1672
SELECT a FROM t1 WHERE a = 'aaa ';
--#
-- source: t/ctype_utf8mb4.test:1675
CREATE TABLE t1(a CHAR(10)) COLLATE latin1_swedish_ci;
--#
-- source: t/ctype_utf8mb4_innodb.test:9
create table t1 (c varchar(30) character set utf8mb4, unique(c(10))) engine=innodb;
--#
-- source: t/ctype_utf8mb4_innodb.test:33
create table t1 (c char(3) character set utf8mb4, unique (c(2))) engine=innodb;
--#
-- source: t/ctype_utf8mb4_innodb.test:62
create table t1 (
c char(10) character set utf8mb4,
unique key a (c(1))
) engine=innodb;
--#
-- source: t/ctype_utf8mb4_innodb.test:87
create table t1 (
c char(10) character set utf8mb4 collate utf8mb4_bin,
unique key a (c(1))
) engine=innodb;
--#
-- source: t/ctype_utf8mb4_innodb.test:111
create table t1 (
  str varchar(255) character set utf8mb4 not null,
  key str  (str(2))
) engine=innodb;
--#
-- source: t/ctype_utf8mb4_innodb.test:141
CREATE TABLE t1 (
  subject varchar(255) character set utf8mb4 collate utf8mb4_unicode_ci,
  p varchar(15) character set utf8mb4
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/ctype_utf8mb4_innodb.test:156
create table t1 (a varchar(30) not null primary key)
engine=innodb  default character set utf8mb4 collate utf8mb4_general_ci;
--#
-- source: t/ctype_utf8mb4_innodb.test:167
create table t1 (a varchar(30) not null primary key)
engine=innodb default character set utf8mb4 collate utf8mb4_unicode_ci;
--#
-- source: t/ctype_utf8mb4_innodb.test:178
create table t1 (a varchar(30) not null primary key)
engine=innodb default character set utf8mb4 collate utf8mb4_bin;
--#
-- source: t/ctype_utf8mb4_innodb.test:192
create table t1 (
  a int primary key,
  b varchar(6),
  index b3(b(3))
) engine=innodb character set=utf8mb4;
--#
-- source: t/ctype_utf8mb4_innodb.test:211
CREATE TABLE t1 (
  colA int(11) NOT NULL,
  colB varchar(255) character set utf8mb4 NOT NULL,
   PRIMARY KEY  (colA)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/ctype_utf8mb4_innodb.test:219
CREATE TABLE t2 (
  colA int(11) NOT NULL,
  colB varchar(255) character set utf8mb4 NOT NULL,
   KEY bad  (colA,colB(3))
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/ctype_utf8mb4_uca.test:11
CREATE TABLE t1 (c1 CHAR(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin);
--#
-- source: t/ctype_utf8mb4_uca.test:15
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_unicode_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:16
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_icelandic_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:17
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_latvian_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:18
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_romanian_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:19
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_slovenian_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:20
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_polish_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:21
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_estonian_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:22
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_spanish_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:23
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_swedish_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:24
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_turkish_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:25
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_czech_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:26
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_danish_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:27
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_lithuanian_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:28
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_slovak_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:29
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_spanish2_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:30
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_roman_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:31
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_esperanto_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:32
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_hungarian_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:33
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_croatian_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:34
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_german2_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:35
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_unicode_520_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:36
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_vietnamese_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:47
SET collation_connection=utf8mb4_czech_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:61
CREATE TABLE t1 (chr CHAR(4)) CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:62
INSERT INTO t1 VALUES(@A),(@B);
--#
-- source: t/ctype_utf8mb4_uca.test:63
SELECT HEX(chr), HEX(WEIGHT_STRING(chr)) FROM t1 ORDER BY chr;
--#
-- source: t/ctype_utf8mb4_uca.test:64
SELECT STRCMP(@B, @A COLLATE utf8mb4_unicode_ci);
--#
-- source: t/current_authid_in_functions.test:5
DROP USER IF EXISTS cu1@localhost;
--#
-- source: t/current_authid_in_functions.test:6
DROP ROLE IF EXISTS r1, r2, `Role_Mix`, `space role`;
--#
-- source: t/current_authid_in_functions.test:9
CREATE ROLE r1, r2, `Role_Mix`, `space role`, r1@localhost;
--#
-- source: t/current_authid_in_functions.test:10
CREATE USER cu1@localhost IDENTIFIED BY 'p';
--#
-- source: t/current_authid_in_functions.test:11
GRANT r1, `Role_Mix`, `space role`, r1@localhost TO cu1@localhost;
--#
-- source: t/current_authid_in_functions.test:12
GRANT ALL ON test.* TO cu1@localhost;
--#
-- source: t/current_authid_in_functions.test:19
SELECT USER() AS login_user, CURRENT_USER() AS `current_user`;
--#
-- source: t/current_authid_in_functions.test:22
SELECT CURRENT_USER_IN('cu1@localhost') AS should_be_1;
--#
-- source: t/current_authid_in_functions.test:23
SELECT CURRENT_USER_IN('cu1@localhost, someone') AS should_be_1_from_list;
--#
-- source: t/current_authid_in_functions.test:24
SELECT CURRENT_USER_IN('root@localhost') AS should_be_0_not_root;
--#
-- source: t/current_authid_in_functions.test:26
SELECT CURRENT_USER_IN('cu1') AS missing_host_should_be_0;
--#
-- source: t/current_authid_in_functions.test:29
SELECT CURRENT_USER_IN('CU1@localhost') AS should_be_0_case_sensitive_user;
--#
-- source: t/current_authid_in_functions.test:32
SELECT CURRENT_USER_IN('cu1@LOCALHOST') AS host_case_insensitive_should_be_1;
--#
-- source: t/current_authid_in_functions.test:33
SELECT CURRENT_USER_IN('cu1@LoCaLhOsT') AS host_mixed_case_should_be_1;
--#
-- source: t/current_authid_in_functions.test:34
SELECT CURRENT_USER_IN('cu1@127.0.0.1') AS host_specific_no_match_should_be_0;
--#
-- source: t/current_authid_in_functions.test:37
SELECT CURRENT_USER_IN('"cu1@localhost"') AS double_quoted_token_should_be_0;
--#
-- source: t/current_authid_in_functions.test:38
SELECT CURRENT_USER_IN('`cu1`@`LOCALHOST`') AS backticked_with_host_should_be_1;
--#
-- source: t/current_authid_in_functions.test:41
SELECT CURRENT_USER_IN('  cu1@localhost  ,    nobody  ') AS whitespace_csv_should_be_1;
--#
-- source: t/current_authid_in_functions.test:44
SELECT CURRENT_USER_IN(NULL) IS NULL AS null_returns_null;
--#
-- source: t/current_authid_in_functions.test:47
CREATE TABLE tt(n INT);
--#
-- source: t/current_authid_in_functions.test:48
INSERT INTO tt VALUES (1),(2),(3);
--#
-- source: t/current_authid_in_functions.test:49
SELECT COUNT(*) AS cnt_all_rows FROM tt;
--#
-- source: t/current_authid_in_functions.test:50
SELECT COUNT(*) AS cnt_when_user_matches FROM tt WHERE CURRENT_USER_IN('cu1@localhost');
--#
-- source: t/current_authid_in_functions.test:51
SELECT COUNT(*) AS cnt_when_user_not_matching FROM tt WHERE CURRENT_USER_IN('root@localhost');
--#
-- source: t/current_authid_in_functions.test:53
SELECT COUNT(DISTINCT CURRENT_USER_IN('cu1@localhost')) AS distinct_values_should_be_1 FROM tt;
--#
-- source: t/current_authid_in_functions.test:57
SET ROLE r1, `Role_Mix`, r1@localhost;
--#
-- source: t/current_authid_in_functions.test:58
SELECT CURRENT_ROLE_IN('r1') AS r1_active_should_be_1;
--#
-- source: t/current_authid_in_functions.test:59
SELECT CURRENT_ROLE_IN('r2') AS r2_not_active_should_be_0;
--#
-- source: t/current_authid_in_functions.test:60
SELECT CURRENT_ROLE_IN('r2, r1') AS list_with_one_match_should_be_1;
--#
-- source: t/current_authid_in_functions.test:61
SELECT CURRENT_ROLE_IN('"Role_Mix"') AS double_quoted_role_should_be_1;
--#
-- source: t/current_authid_in_functions.test:62
SELECT CURRENT_ROLE_IN('`space role`') AS space_role_not_active_should_be_0;
--#
-- source: t/current_authid_in_functions.test:65
SELECT CURRENT_ROLE_IN('r1@LOCALHOST') AS role_with_host_should_be_1;
--#
-- source: t/current_authid_in_functions.test:66
SELECT CURRENT_ROLE_IN('r1@localhost') AS role_with_host_should_be_1;
--#
-- source: t/current_authid_in_functions.test:69
SET ROLE r1, `space role`;
--#
-- source: t/current_authid_in_functions.test:70
SELECT CURRENT_ROLE_IN('`space role`') AS space_role_now_active_should_be_1;
--#
-- source: t/current_authid_in_functions.test:73
SELECT COUNT(*) AS cnt_when_role_active FROM tt WHERE CURRENT_ROLE_IN('r1');
--#
-- source: t/current_authid_in_functions.test:74
SET ROLE NONE;
--#
-- source: t/current_authid_in_functions.test:75
SELECT CURRENT_ROLE_IN('r1') AS after_set_role_none_should_be_0;
--#
-- source: t/current_authid_in_functions.test:76
SELECT COUNT(*) AS cnt_when_role_inactive FROM tt WHERE CURRENT_ROLE_IN('r1');
--#
-- source: t/current_authid_in_functions.test:77
SELECT COUNT(DISTINCT CURRENT_ROLE_IN('r1')) AS distinct_values_should_be_1_or_0 FROM tt;
--#
-- source: t/current_authid_in_functions.test:82
SELECT CURRENT_USER_IN('root@localhost') AS root_should_be_1;
--#
-- source: t/current_authid_in_functions.test:83
SELECT CURRENT_USER_IN('root@LOCALHOST') AS root_with_host_should_be_1;
--#
-- source: t/current_authid_in_functions.test:85
SELECT CURRENT_USER_IN('root') AS root_missing_host_should_be_0;
--#
-- source: t/current_authid_in_functions.test:86
SELECT CURRENT_USER_IN('ROOT@LOCALHOST') AS root_uppercase_should_be_0_case_sensitive_user;
--#
-- source: t/current_authid_in_functions.test:91
DROP TABLE tt;
--#
-- source: t/current_authid_in_functions.test:92
DROP USER cu1@localhost;
--#
-- source: t/current_authid_in_functions.test:93
DROP ROLE r1, r2, `Role_Mix`, `space role`, r1@localhost;
--#
-- source: t/date_formats.test:5
select str_to_date(concat('15-01-2001',' 2:59:58.999'),
	           concat('%d-%m-%Y',' ','%H:%i:%s.%f'));
--#
-- source: t/date_formats.test:7
select STR_TO_DATE('2004.12.12 22.30.61','%Y.%m.%d %T');
--#
-- source: t/date_formats.test:10
create table t1 (date char(30), format char(30) not null);
--#
-- source: t/date_formats.test:11
insert into t1 values
('2003-01-02 10:11:12', '%Y-%m-%d %H:%i:%S'),
('03-01-02 8:11:2.123456', '%y-%m-%d %H:%i:%S.%#'),
('0003-01-02 8:11:2.123456', '%Y-%m-%d %H:%i:%S.%#'),
('03-01-02 8:11:2.123456',   '%Y-%m-%d %H:%i:%S.%#'),
('2003-01-02 10:11:12 PM', '%Y-%m-%d %h:%i:%S %p'),
('2003-01-02 01:11:12.12345AM', '%Y-%m-%d %h:%i:%S.%f%p'),
('2003-01-02 02:11:12.12345AM', '%Y-%m-%d %h:%i:%S.%f %p'),
('2003-01-02 12:11:12.12345 am', '%Y-%m-%d %h:%i:%S.%f%p'),
('2003-01-02 11:11:12Pm', '%Y-%m-%d %h:%i:%S%p'),
('10:20:10', '%H:%i:%s'),
('10:20:10', '%h:%i:%s.%f'),
('10:20:10', '%T'),
('10:20:10AM', '%h:%i:%s%p'),
('10:20:10AM', '%r'),
('10:20:10.44AM', '%h:%i:%s.%f%p'),
('15-01-2001 12:59:58', '%d-%m-%Y %H:%i:%S'),
('15 September 2001', '%d %M %Y'),
('15 SEPTEMB 2001', '%d %M %Y'),
('15 MAY 2001', '%d %b %Y'),
('15th May 2001', '%D %b %Y'),
('Sunday 15 MAY 2001', '%W %d %b %Y'),
('Sund 15 MAY 2001', '%W %d %b %Y'),
('Tuesday 00 2002', '%W %U %Y'),
('Thursday 53 1998', '%W %u %Y'),
('Sunday 01 2001', '%W %v %x'),
('Tuesday 52 2001', '%W %V %X'),
('060 2004', '%j %Y'),
('4 53 1998', '%w %u %Y'),
('15-01-2001', '%d-%m-%Y %H:%i:%S'),
('15-01-20', '%d-%m-%y'),
('15-2001-1', '%d-%Y-%c');
--#
-- source: t/date_formats.test:44
select date,format,str_to_date(date, format) as str_to_date from t1;
