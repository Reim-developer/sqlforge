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
-- source: suite/json/t/json_conversions.test:1343
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1345
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1347
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1349
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1351
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1353
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1355
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1357
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1359
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1361
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1363
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1365
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1367
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1369
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1371
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1373
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1375
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1377
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1379
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1380
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1381
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1383
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1384
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1385
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1388
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1390
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1392
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1394
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1396
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1398
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1400
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1402
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1404
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1406
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1408
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1410
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1412
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1414
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1416
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1418
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1420
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1422
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1424
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1426
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1428
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1430
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1432
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1433
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1434
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1436
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1437
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1438
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1441
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1443
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1445
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1447
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1449
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1451
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1453
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1455
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1457
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1459
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1461
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1463
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1465
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1467
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1469
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1471
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1473
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1475
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1477
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1479
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1481
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1483
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1485
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1486
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1487
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1489
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1490
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1491
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1494
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1496
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1498
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1500
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1502
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1504
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1506
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1508
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1510
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1512
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1514
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1516
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1518
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1520
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1522
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1524
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1526
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1528
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1530
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1532
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1534
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1536
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1538
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1539
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1540
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1542
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1543
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1544
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1547
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1549
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1551
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1553
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1555
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1557
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1559
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1561
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1563
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1565
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1567
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1569
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1571
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1573
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1575
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1577
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1579
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1581
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1583
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1585
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1587
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1589
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1591
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1592
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1593
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1595
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1596
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1597
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1602
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1603
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1604
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1605
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1606
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1607
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1608
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1609
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1610
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1611
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1612
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1613
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1614
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1616
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1618
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1620
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1622
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1624
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1625
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1627
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1629
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1631
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1633
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1634
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1635
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1637
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1638
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1639
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1642
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1643
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1644
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1645
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1646
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1648
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1649
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1651
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1653
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1655
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1656
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1658
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1660
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1662
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1664
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1666
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1668
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1670
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1672
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1674
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1676
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1678
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1680
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1681
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1682
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1684
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1685
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1686
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1689
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1690
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1691
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1692
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1693
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1695
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1696
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1698
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1700
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1702
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1703
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1705
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1707
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1709
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1711
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1713
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1715
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1717
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1719
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1721
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1723
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1725
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1727
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1728
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1729
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1731
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1732
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1733
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1736
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1737
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1738
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1739
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1740
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1742
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1743
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1745
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1747
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1749
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1750
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1752
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1754
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1756
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1758
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1761
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1763
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1765
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1766
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1768
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1770
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1772
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1774
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1775
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1776
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1778
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1779
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1780
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1783
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1784
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1785
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1786
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1787
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1789
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1790
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1792
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1794
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1796
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1797
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1799
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1801
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1803
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1805
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1807
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1809
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1811
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1812
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1814
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1816
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1818
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1820
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1821
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1822
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1824
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1825
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1826
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1829
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1830
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1831
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1832
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1833
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1835
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1836
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1838
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1840
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1842
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1843
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1845
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1847
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1849
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1851
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1853
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1855
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1857
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1858
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1860
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1862
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1864
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1866
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1867
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1868
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1870
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1871
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1872
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1875
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1876
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1877
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1878
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1879
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1881
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1882
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1884
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1886
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1888
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1889
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1891
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1893
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1895
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1897
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1899
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1901
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1903
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1904
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1906
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1908
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1910
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1912
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1913
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1914
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1916
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1917
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1918
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1921
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1922
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1923
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1924
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1925
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1927
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1928
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1930
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1932
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1934
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1935
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1937
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1939
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1941
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1943
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1945
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1947
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1949
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1950
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1952
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1954
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1956
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1958
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1959
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1960
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1962
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1963
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1964
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1967
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1968
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1969
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1970
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1971
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1973
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1974
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1976
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1978
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1980
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1981
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1983
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1985
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1987
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1989
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1991
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1993
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1995
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1996
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1998
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:2000
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:2002
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:2004
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:2005
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:2006
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:2008
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:2009
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:2010
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:2013
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:2014
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:2015
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:2016
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:2017
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:2019
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:2020
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:2022
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:2024
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:2026
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:2027
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:2029
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:2031
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:2033
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:2035
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:2037
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:2039
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:2041
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:2042
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:2044
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:2046
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:2048
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:2050
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:2051
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:2052
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:2054
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:2055
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:2056
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:2059
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:2060
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:2061
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:2062
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:2063
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:2065
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:2066
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:2068
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:2070
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:2072
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:2073
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:2075
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:2077
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:2079
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:2081
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:2083
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:2085
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:2087
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:2088
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:2090
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:2092
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:2094
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:2096
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:2097
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:2098
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:2100
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:2101
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:2102
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:2105
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:2106
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:2107
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:2108
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:2109
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:2111
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:2112
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:2113
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:2115
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:2117
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:2118
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:2120
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:2122
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:2124
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:2126
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:2128
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:2130
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:2132
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:2134
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:2136
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:2138
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:2140
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:2142
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:2143
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:2144
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:2146
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:2147
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:2148
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:2151
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:2152
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:2153
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:2154
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:2155
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:2157
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:2158
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:2159
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:2161
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:2163
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:2164
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:2166
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:2168
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:2170
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:2172
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:2174
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:2176
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:2178
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:2179
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:2181
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:2183
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:2185
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:2187
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:2188
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:2189
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:2191
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:2192
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:2193
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:2196
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:2197
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:2198
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:2199
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:2200
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:2202
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:2203
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:2204
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:2206
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:2208
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:2209
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:2211
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:2213
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:2215
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:2217
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:2219
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:2221
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:2223
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:2224
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:2226
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:2228
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:2230
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:2232
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:2233
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:2234
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:2236
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:2237
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:2238
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:2241
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:2243
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:2245
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:2247
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:2249
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:2251
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:2253
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:2255
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:2257
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:2259
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:2261
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:2263
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:2265
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:2266
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:2268
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:2269
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:2271
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:2273
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:2275
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:2277
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:2279
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:2281
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:2283
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:2284
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:2285
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:2287
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:2288
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:2289
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:2292
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:2294
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:2296
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:2298
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:2300
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:2302
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:2304
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:2306
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:2308
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:2310
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:2312
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:2314
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:2316
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:2317
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:2319
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:2320
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:2322
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:2324
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:2326
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:2328
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:2330
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:2332
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:2334
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:2335
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:2336
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:2338
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:2339
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:2343
insert into at(c,_smp) select concat('_smp: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:2345
insert into at(c,_smp) select concat('_smp: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:2347
insert into at(c,_smp) select concat('_smp: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:2349
insert into at(c,_smp) select concat('_smp: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:2351
insert into at(c,_smp) select concat('_smp: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:2353
insert into at(c,_smp) select concat('_smp: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:2355
insert into at(c,_smp) select concat('_smp: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:2357
insert into at(c,_smp) select concat('_smp: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:2359
insert into at(c,_smp) select concat('_smp: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:2361
insert into at(c,_smp) select concat('_smp: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:2363
insert into at(c,_smp) select concat('_smp: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:2365
insert into at(c,_smp) select concat('_smp: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:2367
insert into at(c,_smp) select concat('_smp: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:2368
insert into at(c,_smp) select concat('_smp: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:2370
insert into at(c,_smp) select concat('_smp: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:2371
insert into at(c,_smp) select concat('_smp: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:2373
insert into at(c,_smp) select concat('_smp: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:2375
insert into at(c,_smp) select concat('_smp: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:2377
insert into at(c,_smp) select concat('_smp: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:2379
insert into at(c,_smp) select concat('_smp: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:2381
insert into at(c,_smp) select concat('_smp: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:2383
insert into at(c,_smp) select concat('_smp: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:2385
insert into at(c,_smp) select concat('_smp: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:2386
insert into at(c,_smp) select concat('_smp: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:2387
insert into at(c,_smp) select concat('_smp: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:2389
insert into at(c,_smp) select concat('_smp: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:2390
insert into at(c,_smp) select concat('_smp: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:2391
insert into at(c,_smp) select concat('_smp: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:2394
insert into at(c,_tim) select concat('_tim: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:2396
insert into at(c,_tim) select concat('_tim: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:2398
insert into at(c,_tim) select concat('_tim: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:2400
insert into at(c,_tim) select concat('_tim: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:2402
insert into at(c,_tim) select concat('_tim: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:2404
insert into at(c,_tim) select concat('_tim: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:2406
insert into at(c,_tim) select concat('_tim: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:2408
insert into at(c,_tim) select concat('_tim: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:2410
insert into at(c,_tim) select concat('_tim: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:2412
insert into at(c,_tim) select concat('_tim: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:2414
insert into at(c,_tim) select concat('_tim: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:2416
insert into at(c,_tim) select concat('_tim: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:2418
insert into at(c,_tim) select concat('_tim: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:2420
insert into at(c,_tim) select concat('_tim: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:2421
insert into at(c,_tim) select concat('_tim: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:2423
insert into at(c,_tim) select concat('_tim: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:2425
insert into at(c,_tim) select concat('_tim: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:2427
insert into at(c,_tim) select concat('_tim: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:2429
insert into at(c,_tim) select concat('_tim: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:2431
insert into at(c,_tim) select concat('_tim: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:2433
insert into at(c,_tim) select concat('_tim: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:2435
insert into at(c,_tim) select concat('_tim: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:2437
insert into at(c,_tim) select concat('_tim: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:2438
insert into at(c,_tim) select concat('_tim: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:2439
insert into at(c,_tim) select concat('_tim: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:2441
insert into at(c,_tim) select concat('_tim: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:2442
insert into at(c,_tim) select concat('_tim: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:2443
insert into at(c,_tim) select concat('_tim: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:2446
insert into at(c,_yea) select concat('_yea: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:2448
insert into at(c,_yea) select concat('_yea: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:2449
insert into at(c,_yea) select concat('_yea: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:2450
insert into at(c,_yea) select concat('_yea: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:2451
insert into at(c,_yea) select concat('_yea: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:2453
insert into at(c,_yea) select concat('_yea: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:2455
insert into at(c,_yea) select concat('_yea: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:2457
insert into at(c,_yea) select concat('_yea: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:2459
insert into at(c,_yea) select concat('_yea: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:2461
insert into at(c,_yea) select concat('_yea: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:2462
insert into at(c,_yea) select concat('_yea: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:2464
insert into at(c,_yea) select concat('_yea: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:2466
insert into at(c,_yea) select concat('_yea: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:2468
insert into at(c,_yea) select concat('_yea: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:2470
insert into at(c,_yea) select concat('_yea: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:2472
insert into at(c,_yea) select concat('_yea: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:2474
insert into at(c,_yea) select concat('_yea: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:2476
insert into at(c,_yea) select concat('_yea: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:2477
insert into at(c,_yea) select concat('_yea: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:2479
insert into at(c,_yea) select concat('_yea: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:2481
insert into at(c,_yea) select concat('_yea: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:2483
insert into at(c,_yea) select concat('_yea: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:2485
insert into at(c,_yea) select concat('_yea: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:2486
insert into at(c,_yea) select concat('_yea: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:2487
insert into at(c,_yea) select concat('_yea: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:2489
insert into at(c,_yea) select concat('_yea: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:2490
insert into at(c,_yea) select concat('_yea: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:2491
insert into at(c,_yea) select concat('_yea: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:2493
insert into at(c,_jsn) select concat('_jsn: ',c), json_extract(j, '$') from t;
--#
-- source: suite/json/t/json_conversions.test:2495
insert into at(c,_chr) select concat('_chr: ',c), json_extract(j, '$') from t;
--#
-- source: suite/json/t/json_conversions.test:2497
insert into at(c,_vch) select concat('_vch: ',c), json_extract(j, '$') from t;
--#
-- source: suite/json/t/json_conversions.test:2499
insert into at(c,_bin) select concat('_bin: ',c), json_extract(j, '$') from t;
--#
-- source: suite/json/t/json_conversions.test:2501
insert into at(c,_vbn) select concat('_vbn: ',c), json_extract(j, '$') from t;
--#
-- source: suite/json/t/json_conversions.test:2503
insert into at(c,_tbl) select concat('_tbl: ',c), json_extract(j, '$') from t;
--#
-- source: suite/json/t/json_conversions.test:2505
insert into at(c,_ttx) select concat('_ttx: ',c), json_extract(j, '$') from t;
--#
-- source: suite/json/t/json_conversions.test:2507
insert into at(c,_blb) select concat('_blb: ',c), json_extract(j, '$') from t;
--#
-- source: suite/json/t/json_conversions.test:2509
insert into at(c,_txt) select concat('_txt: ',c), json_extract(j, '$') from t;
--#
-- source: suite/json/t/json_conversions.test:2511
insert into at(c,_mbb) select concat('_mbb: ',c), json_extract(j, '$') from t;
--#
-- source: suite/json/t/json_conversions.test:2513
insert into at(c,_mtx) select concat('_mtx: ',c), json_extract(j, '$') from t;
--#
-- source: suite/json/t/json_conversions.test:2515
insert into at(c,_lbb) select concat('_lbb: ',c), json_extract(j, '$') from t;
--#
-- source: suite/json/t/json_conversions.test:2517
insert into at(c,_ltx) select concat('_ltx: ',c), json_extract(j, '$') from t;
--#
-- source: suite/json/t/json_conversions.test:2528
insert into at(c,_enu) select concat('_enu: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:2530
insert into at(c,_enu) select concat('_enu: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:2532
insert into at(c,_enu) select concat('_enu: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:2534
insert into at(c,_enu) select concat('_enu: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:2536
insert into at(c,_enu) select concat('_enu: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:2538
insert into at(c,_enu) select concat('_enu: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:2540
insert into at(c,_enu) select concat('_enu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:2542
insert into at(c,_enu) select concat('_enu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:2544
insert into at(c,_enu) select concat('_enu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:2546
insert into at(c,_enu) select concat('_enu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:2548
insert into at(c,_enu) select concat('_enu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:2550
insert into at(c,_enu) select concat('_enu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:2552
insert into at(c,_enu) select concat('_enu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:2554
insert into at(c,_enu) select concat('_enu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:2556
insert into at(c,_enu) select concat('_enu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:2558
insert into at(c,_enu) select concat('_enu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:2560
insert into at(c,_enu) select concat('_enu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:2562
insert into at(c,_enu) select concat('_enu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:2564
insert into at(c,_enu) select concat('_enu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:2565
insert into at(c,_enu) select concat('_enu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:2566
insert into at(c,_enu) select concat('_enu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:2568
insert into at(c,_enu) select concat('_enu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:2569
insert into at(c,_enu) select concat('_enu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:2570
insert into at(c,_enu) select concat('_enu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:2573
insert into at(c,_set) select concat('_set: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:2575
insert into at(c,_set) select concat('_set: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:2577
insert into at(c,_set) select concat('_set: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:2579
insert into at(c,_set) select concat('_set: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:2581
insert into at(c,_set) select concat('_set: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:2583
insert into at(c,_set) select concat('_set: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:2585
insert into at(c,_set) select concat('_set: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:2587
insert into at(c,_set) select concat('_set: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:2589
insert into at(c,_set) select concat('_set: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:2591
insert into at(c,_set) select concat('_set: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:2593
insert into at(c,_set) select concat('_set: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:2595
insert into at(c,_set) select concat('_set: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:2597
insert into at(c,_set) select concat('_set: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:2599
insert into at(c,_set) select concat('_set: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:2601
insert into at(c,_set) select concat('_set: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:2603
insert into at(c,_set) select concat('_set: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:2605
insert into at(c,_set) select concat('_set: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:2607
insert into at(c,_set) select concat('_set: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:2609
insert into at(c,_set) select concat('_set: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:2611
insert into at(c,_set) select concat('_set: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:2613
insert into at(c,_set) select concat('_set: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:2615
insert into at(c,_set) select concat('_set: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:2617
insert into at(c,_set) select concat('_set: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:2618
insert into at(c,_set) select concat('_set: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:2619
insert into at(c,_set) select concat('_set: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:2621
insert into at(c,_set) select concat('_set: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:2622
insert into at(c,_set) select concat('_set: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:2623
insert into at(c,_set) select concat('_set: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:2626
insert into at(c,_geo) select concat('_geo: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:2628
insert into at(c,_geo) select concat('_geo: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:2630
insert into at(c,_geo) select concat('_geo: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:2632
insert into at(c,_geo) select concat('_geo: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:2634
insert into at(c,_geo) select concat('_geo: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:2636
insert into at(c,_geo) select concat('_geo: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:2638
insert into at(c,_geo) select concat('_geo: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:2640
insert into at(c,_geo) select concat('_geo: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:2642
insert into at(c,_geo) select concat('_geo: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:2644
insert into at(c,_geo) select concat('_geo: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:2646
insert into at(c,_geo) select concat('_geo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:2648
insert into at(c,_geo) select concat('_geo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:2650
insert into at(c,_geo) select concat('_geo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:2652
insert into at(c,_geo) select concat('_geo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:2654
insert into at(c,_geo) select concat('_geo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:2656
insert into at(c,_geo) select concat('_geo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:2658
insert into at(c,_geo) select concat('_geo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:2660
insert into at(c,_geo) select concat('_geo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:2662
insert into at(c,_geo) select concat('_geo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:2664
insert into at(c,_geo) select concat('_geo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:2666
insert into at(c,_geo) select concat('_geo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:2668
insert into at(c,_geo) select concat('_geo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:2670
insert into at(c,_geo) select concat('_geo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:2671
insert into at(c,_geo) select concat('_geo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:2672
insert into at(c,_geo) select concat('_geo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:2674
insert into at(c,_geo) select concat('_geo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:2675
insert into at(c,_geo) select concat('_geo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:2676
insert into at(c,_geo) select concat('_geo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:2679
insert into at(c,_pnt) select concat('_pnt: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:2681
insert into at(c,_pnt) select concat('_pnt: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:2683
insert into at(c,_pnt) select concat('_pnt: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:2685
insert into at(c,_pnt) select concat('_pnt: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:2687
insert into at(c,_pnt) select concat('_pnt: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:2689
insert into at(c,_pnt) select concat('_pnt: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:2691
insert into at(c,_pnt) select concat('_pnt: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:2693
insert into at(c,_pnt) select concat('_pnt: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:2695
insert into at(c,_pnt) select concat('_pnt: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:2697
insert into at(c,_pnt) select concat('_pnt: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:2699
insert into at(c,_pnt) select concat('_pnt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:2701
insert into at(c,_pnt) select concat('_pnt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:2703
insert into at(c,_pnt) select concat('_pnt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:2705
insert into at(c,_pnt) select concat('_pnt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:2707
insert into at(c,_pnt) select concat('_pnt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:2709
insert into at(c,_pnt) select concat('_pnt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:2711
insert into at(c,_pnt) select concat('_pnt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:2713
insert into at(c,_pnt) select concat('_pnt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:2715
insert into at(c,_pnt) select concat('_pnt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:2717
insert into at(c,_pnt) select concat('_pnt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:2719
insert into at(c,_pnt) select concat('_pnt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:2721
insert into at(c,_pnt) select concat('_pnt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:2723
insert into at(c,_pnt) select concat('_pnt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:2724
insert into at(c,_pnt) select concat('_pnt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:2725
insert into at(c,_pnt) select concat('_pnt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:2727
insert into at(c,_pnt) select concat('_pnt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:2728
insert into at(c,_pnt) select concat('_pnt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:2729
insert into at(c,_pnt) select concat('_pnt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:2732
insert into at(c,_lst) select concat('_lst: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:2734
insert into at(c,_lst) select concat('_lst: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:2736
insert into at(c,_lst) select concat('_lst: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:2738
insert into at(c,_lst) select concat('_lst: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:2740
insert into at(c,_lst) select concat('_lst: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:2742
insert into at(c,_lst) select concat('_lst: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:2744
insert into at(c,_lst) select concat('_lst: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:2746
insert into at(c,_lst) select concat('_lst: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:2748
insert into at(c,_lst) select concat('_lst: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:2750
insert into at(c,_lst) select concat('_lst: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:2752
insert into at(c,_lst) select concat('_lst: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:2754
insert into at(c,_lst) select concat('_lst: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:2756
insert into at(c,_lst) select concat('_lst: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:2758
insert into at(c,_lst) select concat('_lst: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:2760
insert into at(c,_lst) select concat('_lst: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:2762
insert into at(c,_lst) select concat('_lst: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:2764
insert into at(c,_lst) select concat('_lst: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:2766
insert into at(c,_lst) select concat('_lst: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:2768
insert into at(c,_lst) select concat('_lst: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:2770
insert into at(c,_lst) select concat('_lst: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:2772
insert into at(c,_lst) select concat('_lst: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:2774
insert into at(c,_lst) select concat('_lst: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:2776
insert into at(c,_lst) select concat('_lst: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:2777
insert into at(c,_lst) select concat('_lst: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:2778
insert into at(c,_lst) select concat('_lst: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:2780
insert into at(c,_lst) select concat('_lst: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:2781
insert into at(c,_lst) select concat('_lst: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:2782
insert into at(c,_lst) select concat('_lst: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:2785
insert into at(c,_pol) select concat('_pol: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:2787
insert into at(c,_pol) select concat('_pol: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:2789
insert into at(c,_pol) select concat('_pol: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:2791
insert into at(c,_pol) select concat('_pol: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:2793
insert into at(c,_pol) select concat('_pol: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:2795
insert into at(c,_pol) select concat('_pol: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:2797
insert into at(c,_pol) select concat('_pol: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:2799
insert into at(c,_pol) select concat('_pol: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:2801
insert into at(c,_pol) select concat('_pol: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:2803
insert into at(c,_pol) select concat('_pol: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:2805
insert into at(c,_pol) select concat('_pol: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:2807
insert into at(c,_pol) select concat('_pol: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:2809
insert into at(c,_pol) select concat('_pol: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:2811
insert into at(c,_pol) select concat('_pol: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:2813
insert into at(c,_pol) select concat('_pol: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:2815
insert into at(c,_pol) select concat('_pol: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:2817
insert into at(c,_pol) select concat('_pol: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:2819
insert into at(c,_pol) select concat('_pol: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:2821
insert into at(c,_pol) select concat('_pol: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:2823
insert into at(c,_pol) select concat('_pol: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:2825
insert into at(c,_pol) select concat('_pol: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:2827
insert into at(c,_pol) select concat('_pol: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:2829
insert into at(c,_pol) select concat('_pol: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:2830
insert into at(c,_pol) select concat('_pol: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:2831
insert into at(c,_pol) select concat('_pol: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:2833
insert into at(c,_pol) select concat('_pol: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:2834
insert into at(c,_pol) select concat('_pol: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:2835
insert into at(c,_pol) select concat('_pol: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:2838
insert into at(c,_mpt) select concat('_mpt: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:2840
insert into at(c,_mpt) select concat('_mpt: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:2842
insert into at(c,_mpt) select concat('_mpt: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:2844
insert into at(c,_mpt) select concat('_mpt: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:2846
insert into at(c,_mpt) select concat('_mpt: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:2848
insert into at(c,_mpt) select concat('_mpt: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:2850
insert into at(c,_mpt) select concat('_mpt: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:2852
insert into at(c,_mpt) select concat('_mpt: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:2854
insert into at(c,_mpt) select concat('_mpt: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:2856
insert into at(c,_mpt) select concat('_mpt: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:2858
insert into at(c,_mpt) select concat('_mpt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:2860
insert into at(c,_mpt) select concat('_mpt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:2862
insert into at(c,_mpt) select concat('_mpt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:2864
insert into at(c,_mpt) select concat('_mpt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:2866
insert into at(c,_mpt) select concat('_mpt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:2868
insert into at(c,_mpt) select concat('_mpt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:2870
insert into at(c,_mpt) select concat('_mpt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:2872
insert into at(c,_mpt) select concat('_mpt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:2874
insert into at(c,_mpt) select concat('_mpt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:2876
insert into at(c,_mpt) select concat('_mpt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:2878
insert into at(c,_mpt) select concat('_mpt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:2880
insert into at(c,_mpt) select concat('_mpt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:2882
insert into at(c,_mpt) select concat('_mpt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:2883
insert into at(c,_mpt) select concat('_mpt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:2884
insert into at(c,_mpt) select concat('_mpt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:2886
insert into at(c,_mpt) select concat('_mpt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:2887
insert into at(c,_mpt) select concat('_mpt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:2888
insert into at(c,_mpt) select concat('_mpt: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:2891
insert into at(c,_mls) select concat('_mls: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:2893
insert into at(c,_mls) select concat('_mls: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:2895
insert into at(c,_mls) select concat('_mls: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:2897
insert into at(c,_mls) select concat('_mls: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:2899
insert into at(c,_mls) select concat('_mls: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:2901
insert into at(c,_mls) select concat('_mls: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:2903
insert into at(c,_mls) select concat('_mls: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:2905
insert into at(c,_mls) select concat('_mls: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:2907
insert into at(c,_mls) select concat('_mls: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:2909
insert into at(c,_mls) select concat('_mls: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:2911
insert into at(c,_mls) select concat('_mls: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:2913
insert into at(c,_mls) select concat('_mls: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:2915
insert into at(c,_mls) select concat('_mls: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:2917
insert into at(c,_mls) select concat('_mls: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:2919
insert into at(c,_mls) select concat('_mls: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:2921
insert into at(c,_mls) select concat('_mls: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:2923
insert into at(c,_mls) select concat('_mls: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:2925
insert into at(c,_mls) select concat('_mls: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:2927
insert into at(c,_mls) select concat('_mls: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:2929
insert into at(c,_mls) select concat('_mls: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:2931
insert into at(c,_mls) select concat('_mls: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:2933
insert into at(c,_mls) select concat('_mls: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:2935
insert into at(c,_mls) select concat('_mls: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:2936
insert into at(c,_mls) select concat('_mls: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:2937
insert into at(c,_mls) select concat('_mls: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:2939
insert into at(c,_mls) select concat('_mls: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:2940
insert into at(c,_mls) select concat('_mls: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:2941
insert into at(c,_mls) select concat('_mls: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:2944
insert into at(c,_mpy) select concat('_mpy: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:2946
insert into at(c,_mpy) select concat('_mpy: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:2948
insert into at(c,_mpy) select concat('_mpy: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:2950
insert into at(c,_mpy) select concat('_mpy: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:2952
insert into at(c,_mpy) select concat('_mpy: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:2954
insert into at(c,_mpy) select concat('_mpy: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:2956
insert into at(c,_mpy) select concat('_mpy: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:2958
insert into at(c,_mpy) select concat('_mpy: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:2960
insert into at(c,_mpy) select concat('_mpy: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:2962
insert into at(c,_mpy) select concat('_mpy: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:2964
insert into at(c,_mpy) select concat('_mpy: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:2966
insert into at(c,_mpy) select concat('_mpy: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:2968
insert into at(c,_mpy) select concat('_mpy: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:2970
insert into at(c,_mpy) select concat('_mpy: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:2972
insert into at(c,_mpy) select concat('_mpy: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:2974
insert into at(c,_mpy) select concat('_mpy: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:2976
insert into at(c,_mpy) select concat('_mpy: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:2978
insert into at(c,_mpy) select concat('_mpy: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:2980
insert into at(c,_mpy) select concat('_mpy: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:2982
insert into at(c,_mpy) select concat('_mpy: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:2984
insert into at(c,_mpy) select concat('_mpy: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:2986
insert into at(c,_mpy) select concat('_mpy: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:2988
insert into at(c,_mpy) select concat('_mpy: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:2989
insert into at(c,_mpy) select concat('_mpy: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:2990
insert into at(c,_mpy) select concat('_mpy: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:2992
insert into at(c,_mpy) select concat('_mpy: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:2993
insert into at(c,_mpy) select concat('_mpy: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:2994
insert into at(c,_mpy) select concat('_mpy: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:2997
insert into at(c,_gco) select concat('_gco: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:2999
insert into at(c,_gco) select concat('_gco: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:3001
insert into at(c,_gco) select concat('_gco: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:3003
insert into at(c,_gco) select concat('_gco: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:3005
insert into at(c,_gco) select concat('_gco: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:3007
insert into at(c,_gco) select concat('_gco: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:3009
insert into at(c,_gco) select concat('_gco: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:3011
insert into at(c,_gco) select concat('_gco: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:3013
insert into at(c,_gco) select concat('_gco: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:3015
insert into at(c,_gco) select concat('_gco: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:3017
insert into at(c,_gco) select concat('_gco: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:3019
insert into at(c,_gco) select concat('_gco: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:3021
insert into at(c,_gco) select concat('_gco: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:3023
insert into at(c,_gco) select concat('_gco: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:3025
insert into at(c,_gco) select concat('_gco: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:3027
insert into at(c,_gco) select concat('_gco: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:3029
insert into at(c,_gco) select concat('_gco: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:3031
insert into at(c,_gco) select concat('_gco: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:3033
insert into at(c,_gco) select concat('_gco: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:3035
insert into at(c,_gco) select concat('_gco: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:3037
insert into at(c,_gco) select concat('_gco: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:3039
insert into at(c,_gco) select concat('_gco: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:3041
insert into at(c,_gco) select concat('_gco: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:3042
insert into at(c,_gco) select concat('_gco: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:3043
insert into at(c,_gco) select concat('_gco: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:3045
insert into at(c,_gco) select concat('_gco: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:3046
insert into at(c,_gco) select concat('_gco: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:3047
insert into at(c,_gco) select concat('_gco: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:3049
insert into at(c,_tin) select concat('_tin: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:3054
insert into at(c,_bit) select concat('_bit: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:3055
insert into at(c,_bit) select concat('_bit: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:3056
insert into at(c,_bit) select concat('_bit: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:3057
insert into at(c,_bit) select concat('_bit: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:3058
insert into at(c,_bit) select concat('_bit: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:3059
insert into at(c,_bit) select concat('_bit: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:3060
insert into at(c,_bit) select concat('_bit: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:3061
insert into at(c,_bit) select concat('_bit: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:3062
insert into at(c,_bit) select concat('_bit: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:3063
insert into at(c,_bit) select concat('_bit: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:3064
insert into at(c,_bit) select concat('_bit: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:3065
insert into at(c,_bit) select concat('_bit: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:3066
insert into at(c,_bit) select concat('_bit: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:3068
insert into at(c,_bit) select concat('_bit: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:3070
insert into at(c,_bit) select concat('_bit: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:3072
insert into at(c,_bit) select concat('_bit: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:3074
insert into at(c,_bit) select concat('_bit: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:3076
insert into at(c,_bit) select concat('_bit: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:3077
insert into at(c,_bit) select concat('_bit: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:3079
insert into at(c,_bit) select concat('_bit: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:3081
insert into at(c,_bit) select concat('_bit: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:3083
insert into at(c,_bit) select concat('_bit: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:3085
insert into at(c,_bit) select concat('_bit: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:3086
insert into at(c,_bit) select concat('_bit: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:3087
insert into at(c,_bit) select concat('_bit: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:3089
insert into at(c,_bit) select concat('_bit: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:3090
insert into at(c,_bit) select concat('_bit: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:3091
insert into at(c,_bit) select concat('_bit: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:3094
insert into at(c,_tin) select concat('_tin: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:3096
insert into at(c,_tin) select concat('_tin: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:3097
insert into at(c,_tin) select concat('_tin: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:3098
insert into at(c,_tin) select concat('_tin: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:3100
insert into at(c,_tin) select concat('_tin: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:3101
insert into at(c,_tin) select concat('_tin: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:3103
insert into at(c,_tin) select concat('_tin: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:3105
insert into at(c,_tin) select concat('_tin: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:3107
insert into at(c,_tin) select concat('_tin: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:3108
insert into at(c,_tin) select concat('_tin: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:3110
insert into at(c,_tin) select concat('_tin: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:3112
insert into at(c,_tin) select concat('_tin: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:3114
insert into at(c,_tin) select concat('_tin: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:3116
insert into at(c,_tin) select concat('_tin: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:3118
insert into at(c,_tin) select concat('_tin: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:3120
insert into at(c,_tin) select concat('_tin: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:3122
insert into at(c,_tin) select concat('_tin: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:3124
insert into at(c,_tin) select concat('_tin: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:3126
insert into at(c,_tin) select concat('_tin: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:3128
insert into at(c,_tin) select concat('_tin: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:3130
insert into at(c,_tin) select concat('_tin: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:3132
insert into at(c,_tin) select concat('_tin: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:3133
insert into at(c,_tin) select concat('_tin: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:3134
insert into at(c,_tin) select concat('_tin: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:3136
insert into at(c,_tin) select concat('_tin: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:3137
insert into at(c,_tin) select concat('_tin: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:3138
insert into at(c,_tin) select concat('_tin: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:3141
insert into at(c,_boo) select concat('_boo: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:3142
insert into at(c,_boo) select concat('_boo: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:3143
insert into at(c,_boo) select concat('_boo: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:3144
insert into at(c,_boo) select concat('_boo: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:3145
insert into at(c,_boo) select concat('_boo: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:3147
insert into at(c,_boo) select concat('_boo: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:3148
insert into at(c,_boo) select concat('_boo: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:3150
insert into at(c,_boo) select concat('_boo: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:3152
insert into at(c,_boo) select concat('_boo: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:3154
insert into at(c,_boo) select concat('_boo: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:3155
insert into at(c,_boo) select concat('_boo: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:3157
insert into at(c,_boo) select concat('_boo: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:3159
insert into at(c,_boo) select concat('_boo: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:3161
insert into at(c,_boo) select concat('_boo: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:3163
insert into at(c,_boo) select concat('_boo: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:3165
insert into at(c,_boo) select concat('_boo: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:3167
insert into at(c,_boo) select concat('_boo: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:3169
insert into at(c,_boo) select concat('_boo: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:3171
insert into at(c,_boo) select concat('_boo: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:3173
insert into at(c,_boo) select concat('_boo: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:3175
insert into at(c,_boo) select concat('_boo: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:3177
insert into at(c,_boo) select concat('_boo: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:3179
insert into at(c,_boo) select concat('_boo: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:3180
insert into at(c,_boo) select concat('_boo: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:3181
insert into at(c,_boo) select concat('_boo: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:3183
insert into at(c,_boo) select concat('_boo: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:3184
insert into at(c,_boo) select concat('_boo: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:3185
insert into at(c,_boo) select concat('_boo: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:3188
insert into at(c,_sms) select concat('_sms: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:3189
insert into at(c,_sms) select concat('_sms: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:3190
insert into at(c,_sms) select concat('_sms: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:3191
insert into at(c,_sms) select concat('_sms: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:3192
insert into at(c,_sms) select concat('_sms: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:3194
insert into at(c,_sms) select concat('_sms: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:3195
insert into at(c,_sms) select concat('_sms: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:3197
insert into at(c,_sms) select concat('_sms: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:3199
insert into at(c,_sms) select concat('_sms: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:3201
insert into at(c,_sms) select concat('_sms: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:3202
insert into at(c,_sms) select concat('_sms: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:3204
insert into at(c,_sms) select concat('_sms: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:3206
insert into at(c,_sms) select concat('_sms: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:3208
insert into at(c,_sms) select concat('_sms: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:3210
insert into at(c,_sms) select concat('_sms: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:3213
insert into at(c,_sms) select concat('_sms: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:3215
insert into at(c,_sms) select concat('_sms: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:3217
insert into at(c,_sms) select concat('_sms: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:3218
insert into at(c,_sms) select concat('_sms: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:3220
insert into at(c,_sms) select concat('_sms: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:3222
insert into at(c,_sms) select concat('_sms: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:3224
insert into at(c,_sms) select concat('_sms: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:3226
insert into at(c,_sms) select concat('_sms: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:3227
insert into at(c,_sms) select concat('_sms: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:3228
insert into at(c,_sms) select concat('_sms: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:3230
insert into at(c,_sms) select concat('_sms: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:3231
insert into at(c,_sms) select concat('_sms: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:3232
insert into at(c,_sms) select concat('_sms: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:3235
insert into at(c,_smu) select concat('_smu: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:3236
insert into at(c,_smu) select concat('_smu: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:3237
insert into at(c,_smu) select concat('_smu: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:3238
insert into at(c,_smu) select concat('_smu: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:3239
insert into at(c,_smu) select concat('_smu: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:3241
insert into at(c,_smu) select concat('_smu: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:3242
insert into at(c,_smu) select concat('_smu: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:3244
insert into at(c,_smu) select concat('_smu: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:3246
insert into at(c,_smu) select concat('_smu: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:3248
insert into at(c,_smu) select concat('_smu: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:3249
insert into at(c,_smu) select concat('_smu: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:3251
insert into at(c,_smu) select concat('_smu: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:3253
insert into at(c,_smu) select concat('_smu: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:3255
insert into at(c,_smu) select concat('_smu: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:3257
insert into at(c,_smu) select concat('_smu: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:3259
insert into at(c,_smu) select concat('_smu: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:3261
insert into at(c,_smu) select concat('_smu: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:3263
insert into at(c,_smu) select concat('_smu: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:3264
insert into at(c,_smu) select concat('_smu: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:3266
insert into at(c,_smu) select concat('_smu: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:3268
insert into at(c,_smu) select concat('_smu: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:3270
insert into at(c,_smu) select concat('_smu: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:3272
insert into at(c,_smu) select concat('_smu: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:3273
insert into at(c,_smu) select concat('_smu: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:3274
insert into at(c,_smu) select concat('_smu: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:3276
insert into at(c,_smu) select concat('_smu: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:3277
insert into at(c,_smu) select concat('_smu: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:3278
insert into at(c,_smu) select concat('_smu: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:3281
insert into at(c,_mes) select concat('_mes: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:3282
insert into at(c,_mes) select concat('_mes: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:3283
insert into at(c,_mes) select concat('_mes: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:3284
insert into at(c,_mes) select concat('_mes: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:3285
insert into at(c,_mes) select concat('_mes: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:3287
insert into at(c,_mes) select concat('_mes: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:3288
insert into at(c,_mes) select concat('_mes: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:3290
insert into at(c,_mes) select concat('_mes: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:3292
insert into at(c,_mes) select concat('_mes: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:3294
insert into at(c,_mes) select concat('_mes: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:3295
insert into at(c,_mes) select concat('_mes: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:3297
insert into at(c,_mes) select concat('_mes: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:3299
insert into at(c,_mes) select concat('_mes: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:3301
insert into at(c,_mes) select concat('_mes: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:3303
insert into at(c,_mes) select concat('_mes: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:3305
insert into at(c,_mes) select concat('_mes: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:3307
insert into at(c,_mes) select concat('_mes: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:3309
insert into at(c,_mes) select concat('_mes: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:3310
insert into at(c,_mes) select concat('_mes: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:3312
insert into at(c,_mes) select concat('_mes: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:3314
insert into at(c,_mes) select concat('_mes: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:3316
insert into at(c,_mes) select concat('_mes: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:3318
insert into at(c,_mes) select concat('_mes: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:3319
insert into at(c,_mes) select concat('_mes: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:3320
insert into at(c,_mes) select concat('_mes: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:3322
insert into at(c,_mes) select concat('_mes: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:3323
insert into at(c,_mes) select concat('_mes: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:3324
insert into at(c,_mes) select concat('_mes: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:3327
insert into at(c,_meu) select concat('_meu: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:3328
insert into at(c,_meu) select concat('_meu: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:3329
insert into at(c,_meu) select concat('_meu: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:3330
insert into at(c,_meu) select concat('_meu: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:3331
insert into at(c,_meu) select concat('_meu: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:3333
insert into at(c,_meu) select concat('_meu: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:3334
insert into at(c,_meu) select concat('_meu: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:3336
insert into at(c,_meu) select concat('_meu: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:3338
insert into at(c,_meu) select concat('_meu: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:3340
insert into at(c,_meu) select concat('_meu: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:3341
insert into at(c,_meu) select concat('_meu: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:3343
insert into at(c,_meu) select concat('_meu: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:3345
insert into at(c,_meu) select concat('_meu: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:3347
insert into at(c,_meu) select concat('_meu: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:3349
insert into at(c,_meu) select concat('_meu: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:3351
insert into at(c,_meu) select concat('_meu: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:3353
insert into at(c,_meu) select concat('_meu: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:3355
insert into at(c,_meu) select concat('_meu: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:3356
insert into at(c,_meu) select concat('_meu: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:3358
insert into at(c,_meu) select concat('_meu: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:3360
insert into at(c,_meu) select concat('_meu: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:3362
insert into at(c,_meu) select concat('_meu: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:3364
insert into at(c,_meu) select concat('_meu: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:3365
insert into at(c,_meu) select concat('_meu: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:3366
insert into at(c,_meu) select concat('_meu: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:3368
insert into at(c,_meu) select concat('_meu: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:3369
insert into at(c,_meu) select concat('_meu: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:3370
insert into at(c,_meu) select concat('_meu: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:3373
insert into at(c,_ins) select concat('_ins: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:3374
insert into at(c,_ins) select concat('_ins: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:3375
insert into at(c,_ins) select concat('_ins: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:3376
insert into at(c,_ins) select concat('_ins: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:3377
insert into at(c,_ins) select concat('_ins: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:3379
insert into at(c,_ins) select concat('_ins: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:3380
insert into at(c,_ins) select concat('_ins: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:3382
insert into at(c,_ins) select concat('_ins: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:3384
insert into at(c,_ins) select concat('_ins: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:3386
insert into at(c,_ins) select concat('_ins: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:3387
insert into at(c,_ins) select concat('_ins: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:3389
insert into at(c,_ins) select concat('_ins: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:3391
insert into at(c,_ins) select concat('_ins: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:3393
insert into at(c,_ins) select concat('_ins: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:3395
insert into at(c,_ins) select concat('_ins: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:3397
insert into at(c,_ins) select concat('_ins: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:3399
insert into at(c,_ins) select concat('_ins: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:3401
insert into at(c,_ins) select concat('_ins: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:3402
insert into at(c,_ins) select concat('_ins: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:3404
insert into at(c,_ins) select concat('_ins: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:3406
insert into at(c,_ins) select concat('_ins: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:3408
insert into at(c,_ins) select concat('_ins: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:3410
insert into at(c,_ins) select concat('_ins: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:3411
insert into at(c,_ins) select concat('_ins: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:3412
insert into at(c,_ins) select concat('_ins: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:3414
insert into at(c,_ins) select concat('_ins: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:3415
insert into at(c,_ins) select concat('_ins: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:3416
insert into at(c,_ins) select concat('_ins: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:3419
insert into at(c,_inu) select concat('_inu: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:3420
insert into at(c,_inu) select concat('_inu: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:3421
insert into at(c,_inu) select concat('_inu: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:3422
insert into at(c,_inu) select concat('_inu: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:3423
insert into at(c,_inu) select concat('_inu: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:3425
insert into at(c,_inu) select concat('_inu: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:3426
insert into at(c,_inu) select concat('_inu: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:3428
insert into at(c,_inu) select concat('_inu: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:3430
insert into at(c,_inu) select concat('_inu: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:3432
insert into at(c,_inu) select concat('_inu: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:3433
insert into at(c,_inu) select concat('_inu: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:3435
insert into at(c,_inu) select concat('_inu: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:3437
insert into at(c,_inu) select concat('_inu: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:3439
insert into at(c,_inu) select concat('_inu: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:3441
insert into at(c,_inu) select concat('_inu: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:3443
insert into at(c,_inu) select concat('_inu: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:3445
insert into at(c,_inu) select concat('_inu: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:3447
insert into at(c,_inu) select concat('_inu: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:3448
insert into at(c,_inu) select concat('_inu: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:3450
insert into at(c,_inu) select concat('_inu: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:3452
insert into at(c,_inu) select concat('_inu: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:3454
insert into at(c,_inu) select concat('_inu: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:3456
insert into at(c,_inu) select concat('_inu: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:3457
insert into at(c,_inu) select concat('_inu: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:3458
insert into at(c,_inu) select concat('_inu: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:3460
insert into at(c,_inu) select concat('_inu: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:3461
insert into at(c,_inu) select concat('_inu: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:3462
insert into at(c,_inu) select concat('_inu: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:3465
insert into at(c,_bis) select concat('_bis: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:3466
insert into at(c,_bis) select concat('_bis: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:3467
insert into at(c,_bis) select concat('_bis: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:3468
insert into at(c,_bis) select concat('_bis: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:3469
insert into at(c,_bis) select concat('_bis: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:3471
insert into at(c,_bis) select concat('_bis: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:3472
insert into at(c,_bis) select concat('_bis: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:3474
insert into at(c,_bis) select concat('_bis: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:3476
insert into at(c,_bis) select concat('_bis: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:3478
insert into at(c,_bis) select concat('_bis: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:3479
insert into at(c,_bis) select concat('_bis: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:3481
insert into at(c,_bis) select concat('_bis: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:3483
insert into at(c,_bis) select concat('_bis: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:3485
insert into at(c,_bis) select concat('_bis: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:3487
insert into at(c,_bis) select concat('_bis: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:3489
insert into at(c,_bis) select concat('_bis: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:3491
insert into at(c,_bis) select concat('_bis: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:3493
insert into at(c,_bis) select concat('_bis: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:3494
insert into at(c,_bis) select concat('_bis: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:3496
insert into at(c,_bis) select concat('_bis: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:3498
insert into at(c,_bis) select concat('_bis: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:3500
insert into at(c,_bis) select concat('_bis: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:3502
insert into at(c,_bis) select concat('_bis: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:3503
insert into at(c,_bis) select concat('_bis: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:3504
insert into at(c,_bis) select concat('_bis: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:3506
insert into at(c,_bis) select concat('_bis: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:3507
insert into at(c,_bis) select concat('_bis: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:3508
insert into at(c,_bis) select concat('_bis: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:3511
insert into at(c,_biu) select concat('_biu: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:3512
insert into at(c,_biu) select concat('_biu: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:3513
insert into at(c,_biu) select concat('_biu: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:3514
insert into at(c,_biu) select concat('_biu: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:3515
insert into at(c,_biu) select concat('_biu: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:3517
insert into at(c,_biu) select concat('_biu: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:3518
insert into at(c,_biu) select concat('_biu: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:3520
insert into at(c,_biu) select concat('_biu: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:3522
insert into at(c,_biu) select concat('_biu: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:3524
insert into at(c,_biu) select concat('_biu: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:3525
insert into at(c,_biu) select concat('_biu: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:3527
insert into at(c,_biu) select concat('_biu: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:3529
insert into at(c,_biu) select concat('_biu: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:3531
insert into at(c,_biu) select concat('_biu: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:3533
insert into at(c,_biu) select concat('_biu: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:3535
insert into at(c,_biu) select concat('_biu: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:3537
insert into at(c,_biu) select concat('_biu: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:3539
insert into at(c,_biu) select concat('_biu: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:3540
insert into at(c,_biu) select concat('_biu: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:3542
insert into at(c,_biu) select concat('_biu: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:3544
insert into at(c,_biu) select concat('_biu: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:3546
insert into at(c,_biu) select concat('_biu: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:3548
insert into at(c,_biu) select concat('_biu: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:3549
insert into at(c,_biu) select concat('_biu: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:3550
insert into at(c,_biu) select concat('_biu: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:3552
insert into at(c,_biu) select concat('_biu: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:3553
insert into at(c,_biu) select concat('_biu: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:3554
insert into at(c,_biu) select concat('_biu: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:3557
insert into at(c,_dec) select concat('_dec: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:3558
insert into at(c,_dec) select concat('_dec: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:3559
insert into at(c,_dec) select concat('_dec: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:3560
insert into at(c,_dec) select concat('_dec: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:3561
insert into at(c,_dec) select concat('_dec: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:3563
insert into at(c,_dec) select concat('_dec: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:3564
insert into at(c,_dec) select concat('_dec: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:3565
insert into at(c,_dec) select concat('_dec: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:3567
insert into at(c,_dec) select concat('_dec: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:3569
insert into at(c,_dec) select concat('_dec: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:3570
insert into at(c,_dec) select concat('_dec: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:3572
insert into at(c,_dec) select concat('_dec: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:3574
insert into at(c,_dec) select concat('_dec: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:3576
insert into at(c,_dec) select concat('_dec: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:3578
insert into at(c,_dec) select concat('_dec: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:3580
insert into at(c,_dec) select concat('_dec: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:3582
insert into at(c,_dec) select concat('_dec: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:3584
insert into at(c,_dec) select concat('_dec: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:3586
insert into at(c,_dec) select concat('_dec: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:3588
insert into at(c,_dec) select concat('_dec: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:3590
insert into at(c,_dec) select concat('_dec: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:3592
insert into at(c,_dec) select concat('_dec: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:3594
insert into at(c,_dec) select concat('_dec: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:3595
insert into at(c,_dec) select concat('_dec: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:3596
insert into at(c,_dec) select concat('_dec: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:3598
insert into at(c,_dec) select concat('_dec: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:3599
insert into at(c,_dec) select concat('_dec: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:3600
insert into at(c,_dec) select concat('_dec: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:3603
insert into at(c,_flo) select concat('_flo: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:3604
insert into at(c,_flo) select concat('_flo: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:3605
insert into at(c,_flo) select concat('_flo: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:3606
insert into at(c,_flo) select concat('_flo: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:3607
insert into at(c,_flo) select concat('_flo: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:3609
insert into at(c,_flo) select concat('_flo: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:3610
insert into at(c,_flo) select concat('_flo: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:3611
insert into at(c,_flo) select concat('_flo: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:3613
insert into at(c,_flo) select concat('_flo: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:3615
insert into at(c,_flo) select concat('_flo: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:3616
insert into at(c,_flo) select concat('_flo: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:3618
insert into at(c,_flo) select concat('_flo: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:3620
insert into at(c,_flo) select concat('_flo: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:3622
insert into at(c,_flo) select concat('_flo: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:3624
insert into at(c,_flo) select concat('_flo: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:3626
insert into at(c,_flo) select concat('_flo: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:3628
insert into at(c,_flo) select concat('_flo: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:3630
insert into at(c,_flo) select concat('_flo: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:3631
insert into at(c,_flo) select concat('_flo: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:3633
insert into at(c,_flo) select concat('_flo: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:3635
insert into at(c,_flo) select concat('_flo: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:3637
insert into at(c,_flo) select concat('_flo: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:3639
insert into at(c,_flo) select concat('_flo: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:3640
insert into at(c,_flo) select concat('_flo: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:3641
insert into at(c,_flo) select concat('_flo: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:3643
insert into at(c,_flo) select concat('_flo: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:3644
insert into at(c,_flo) select concat('_flo: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:3645
insert into at(c,_flo) select concat('_flo: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:3648
insert into at(c,_dou) select concat('_dou: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:3649
insert into at(c,_dou) select concat('_dou: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:3650
insert into at(c,_dou) select concat('_dou: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:3651
insert into at(c,_dou) select concat('_dou: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:3652
insert into at(c,_dou) select concat('_dou: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:3654
insert into at(c,_dou) select concat('_dou: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:3655
insert into at(c,_dou) select concat('_dou: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:3656
insert into at(c,_dou) select concat('_dou: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:3658
insert into at(c,_dou) select concat('_dou: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:3660
insert into at(c,_dou) select concat('_dou: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:3661
insert into at(c,_dou) select concat('_dou: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:3663
insert into at(c,_dou) select concat('_dou: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:3665
insert into at(c,_dou) select concat('_dou: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:3667
insert into at(c,_dou) select concat('_dou: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:3669
insert into at(c,_dou) select concat('_dou: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:3671
insert into at(c,_dou) select concat('_dou: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:3673
insert into at(c,_dou) select concat('_dou: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:3675
insert into at(c,_dou) select concat('_dou: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:3676
insert into at(c,_dou) select concat('_dou: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:3678
insert into at(c,_dou) select concat('_dou: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:3680
insert into at(c,_dou) select concat('_dou: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:3682
insert into at(c,_dou) select concat('_dou: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:3684
insert into at(c,_dou) select concat('_dou: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:3685
insert into at(c,_dou) select concat('_dou: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:3686
insert into at(c,_dou) select concat('_dou: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:3688
insert into at(c,_dou) select concat('_dou: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:3689
insert into at(c,_dou) select concat('_dou: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:3690
insert into at(c,_dou) select concat('_dou: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:3693
insert into at(c,_dat) select concat('_dat: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:3695
insert into at(c,_dat) select concat('_dat: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:3697
insert into at(c,_dat) select concat('_dat: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:3699
insert into at(c,_dat) select concat('_dat: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:3701
insert into at(c,_dat) select concat('_dat: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:3703
insert into at(c,_dat) select concat('_dat: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:3705
insert into at(c,_dat) select concat('_dat: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:3707
insert into at(c,_dat) select concat('_dat: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:3709
insert into at(c,_dat) select concat('_dat: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:3711
insert into at(c,_dat) select concat('_dat: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:3713
insert into at(c,_dat) select concat('_dat: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:3715
insert into at(c,_dat) select concat('_dat: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:3717
insert into at(c,_dat) select concat('_dat: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:3718
insert into at(c,_dat) select concat('_dat: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:3720
insert into at(c,_dat) select concat('_dat: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:3721
insert into at(c,_dat) select concat('_dat: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:3723
insert into at(c,_dat) select concat('_dat: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:3725
insert into at(c,_dat) select concat('_dat: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:3727
insert into at(c,_dat) select concat('_dat: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:3729
insert into at(c,_dat) select concat('_dat: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:3731
insert into at(c,_dat) select concat('_dat: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:3733
insert into at(c,_dat) select concat('_dat: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:3735
insert into at(c,_dat) select concat('_dat: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:3736
insert into at(c,_dat) select concat('_dat: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:3737
insert into at(c,_dat) select concat('_dat: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:3739
insert into at(c,_dat) select concat('_dat: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:3740
insert into at(c,_dat) select concat('_dat: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:3741
insert into at(c,_dat) select concat('_dat: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:3744
insert into at(c,_dtt) select concat('_dtt: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:3746
insert into at(c,_dtt) select concat('_dtt: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:3748
insert into at(c,_dtt) select concat('_dtt: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:3750
insert into at(c,_dtt) select concat('_dtt: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:3752
insert into at(c,_dtt) select concat('_dtt: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:3754
insert into at(c,_dtt) select concat('_dtt: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:3756
insert into at(c,_dtt) select concat('_dtt: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:3758
insert into at(c,_dtt) select concat('_dtt: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:3760
insert into at(c,_dtt) select concat('_dtt: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:3762
insert into at(c,_dtt) select concat('_dtt: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:3764
insert into at(c,_dtt) select concat('_dtt: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:3766
insert into at(c,_dtt) select concat('_dtt: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:3768
insert into at(c,_dtt) select concat('_dtt: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:3769
insert into at(c,_dtt) select concat('_dtt: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:3771
insert into at(c,_dtt) select concat('_dtt: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:3772
insert into at(c,_dtt) select concat('_dtt: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:3774
insert into at(c,_dtt) select concat('_dtt: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:3776
insert into at(c,_dtt) select concat('_dtt: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:3778
insert into at(c,_dtt) select concat('_dtt: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:3780
insert into at(c,_dtt) select concat('_dtt: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:3782
insert into at(c,_dtt) select concat('_dtt: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:3784
insert into at(c,_dtt) select concat('_dtt: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:3786
insert into at(c,_dtt) select concat('_dtt: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:3787
insert into at(c,_dtt) select concat('_dtt: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:3788
insert into at(c,_dtt) select concat('_dtt: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:3790
insert into at(c,_dtt) select concat('_dtt: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:3791
insert into at(c,_dtt) select concat('_dtt: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:3795
insert into at(c,_smp) select concat('_smp: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:3797
insert into at(c,_smp) select concat('_smp: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:3799
insert into at(c,_smp) select concat('_smp: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:3801
insert into at(c,_smp) select concat('_smp: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:3803
insert into at(c,_smp) select concat('_smp: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:3805
insert into at(c,_smp) select concat('_smp: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:3807
insert into at(c,_smp) select concat('_smp: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:3809
insert into at(c,_smp) select concat('_smp: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:3811
insert into at(c,_smp) select concat('_smp: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:3813
insert into at(c,_smp) select concat('_smp: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:3815
insert into at(c,_smp) select concat('_smp: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:3817
insert into at(c,_smp) select concat('_smp: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:3819
insert into at(c,_smp) select concat('_smp: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:3820
insert into at(c,_smp) select concat('_smp: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:3822
insert into at(c,_smp) select concat('_smp: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:3823
insert into at(c,_smp) select concat('_smp: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:3825
insert into at(c,_smp) select concat('_smp: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:3827
insert into at(c,_smp) select concat('_smp: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:3829
insert into at(c,_smp) select concat('_smp: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:3831
insert into at(c,_smp) select concat('_smp: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:3833
insert into at(c,_smp) select concat('_smp: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:3835
insert into at(c,_smp) select concat('_smp: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:3837
insert into at(c,_smp) select concat('_smp: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:3838
insert into at(c,_smp) select concat('_smp: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:3839
insert into at(c,_smp) select concat('_smp: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:3841
insert into at(c,_smp) select concat('_smp: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:3842
insert into at(c,_smp) select concat('_smp: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:3843
insert into at(c,_smp) select concat('_smp: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:3846
insert into at(c,_tim) select concat('_tim: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:3848
insert into at(c,_tim) select concat('_tim: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:3850
insert into at(c,_tim) select concat('_tim: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:3852
insert into at(c,_tim) select concat('_tim: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:3854
insert into at(c,_tim) select concat('_tim: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:3856
insert into at(c,_tim) select concat('_tim: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:3858
insert into at(c,_tim) select concat('_tim: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:3860
insert into at(c,_tim) select concat('_tim: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:3862
insert into at(c,_tim) select concat('_tim: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:3864
insert into at(c,_tim) select concat('_tim: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:3866
insert into at(c,_tim) select concat('_tim: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:3868
insert into at(c,_tim) select concat('_tim: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:3870
insert into at(c,_tim) select concat('_tim: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:3872
insert into at(c,_tim) select concat('_tim: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:3873
insert into at(c,_tim) select concat('_tim: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:3875
insert into at(c,_tim) select concat('_tim: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:3877
insert into at(c,_tim) select concat('_tim: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:3879
insert into at(c,_tim) select concat('_tim: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:3881
insert into at(c,_tim) select concat('_tim: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:3883
insert into at(c,_tim) select concat('_tim: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:3885
insert into at(c,_tim) select concat('_tim: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:3887
insert into at(c,_tim) select concat('_tim: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:3889
insert into at(c,_tim) select concat('_tim: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:3890
insert into at(c,_tim) select concat('_tim: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:3891
insert into at(c,_tim) select concat('_tim: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:3893
insert into at(c,_tim) select concat('_tim: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:3894
insert into at(c,_tim) select concat('_tim: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:3895
insert into at(c,_tim) select concat('_tim: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:3898
insert into at(c,_yea) select concat('_yea: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:3900
insert into at(c,_yea) select concat('_yea: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:3901
insert into at(c,_yea) select concat('_yea: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:3902
insert into at(c,_yea) select concat('_yea: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:3903
insert into at(c,_yea) select concat('_yea: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:3905
insert into at(c,_yea) select concat('_yea: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:3907
insert into at(c,_yea) select concat('_yea: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:3909
insert into at(c,_yea) select concat('_yea: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:3911
insert into at(c,_yea) select concat('_yea: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:3913
insert into at(c,_yea) select concat('_yea: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:3914
insert into at(c,_yea) select concat('_yea: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:3916
insert into at(c,_yea) select concat('_yea: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:3918
insert into at(c,_yea) select concat('_yea: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:3920
insert into at(c,_yea) select concat('_yea: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:3922
insert into at(c,_yea) select concat('_yea: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:3924
insert into at(c,_yea) select concat('_yea: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:3926
insert into at(c,_yea) select concat('_yea: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:3928
insert into at(c,_yea) select concat('_yea: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:3929
insert into at(c,_yea) select concat('_yea: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:3931
insert into at(c,_yea) select concat('_yea: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:3933
insert into at(c,_yea) select concat('_yea: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:3935
insert into at(c,_yea) select concat('_yea: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:3937
insert into at(c,_yea) select concat('_yea: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:3938
insert into at(c,_yea) select concat('_yea: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:3939
insert into at(c,_yea) select concat('_yea: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:3941
insert into at(c,_yea) select concat('_yea: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:3942
insert into at(c,_yea) select concat('_yea: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:3943
insert into at(c,_yea) select concat('_yea: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:3945
insert into at(c,_jsn) select concat('_jsn: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:3946
insert into at(c,_jsn) select concat('_jsn: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:3947
insert into at(c,_jsn) select concat('_jsn: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:3948
insert into at(c,_jsn) select concat('_jsn: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:3949
insert into at(c,_jsn) select concat('_jsn: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:3950
insert into at(c,_jsn) select concat('_jsn: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:3951
insert into at(c,_jsn) select concat('_jsn: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:3952
insert into at(c,_jsn) select concat('_jsn: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:3953
insert into at(c,_jsn) select concat('_jsn: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:3954
insert into at(c,_jsn) select concat('_jsn: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:3955
insert into at(c,_jsn) select concat('_jsn: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:3956
insert into at(c,_jsn) select concat('_jsn: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:3957
insert into at(c,_jsn) select concat('_jsn: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:3958
insert into at(c,_jsn) select concat('_jsn: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:3959
insert into at(c,_jsn) select concat('_jsn: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:3960
insert into at(c,_jsn) select concat('_jsn: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:3961
insert into at(c,_jsn) select concat('_jsn: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:3962
insert into at(c,_jsn) select concat('_jsn: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:3963
insert into at(c,_jsn) select concat('_jsn: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:3964
insert into at(c,_jsn) select concat('_jsn: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:3965
insert into at(c,_jsn) select concat('_jsn: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:3966
insert into at(c,_jsn) select concat('_jsn: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:3967
insert into at(c,_jsn) select concat('_jsn: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:3968
insert into at(c,_jsn) select concat('_jsn: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:3969
insert into at(c,_jsn) select concat('_jsn: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:3970
insert into at(c,_jsn) select concat('_jsn: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:3971
insert into at(c,_jsn) select concat('_jsn: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:3972
insert into at(c,_jsn) select concat('_jsn: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:3974
insert into at(c,_chr) select concat('_chr: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:3975
insert into at(c,_chr) select concat('_chr: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:3976
insert into at(c,_chr) select concat('_chr: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:3977
insert into at(c,_chr) select concat('_chr: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:3978
insert into at(c,_chr) select concat('_chr: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:3979
insert into at(c,_chr) select concat('_chr: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:3980
insert into at(c,_chr) select concat('_chr: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:3981
insert into at(c,_chr) select concat('_chr: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:3982
insert into at(c,_chr) select concat('_chr: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:3983
insert into at(c,_chr) select concat('_chr: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:3984
insert into at(c,_chr) select concat('_chr: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:3985
insert into at(c,_chr) select concat('_chr: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:3986
insert into at(c,_chr) select concat('_chr: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:3987
insert into at(c,_chr) select concat('_chr: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:3988
insert into at(c,_chr) select concat('_chr: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:3989
insert into at(c,_chr) select concat('_chr: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:3990
insert into at(c,_chr) select concat('_chr: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:3991
insert into at(c,_chr) select concat('_chr: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:3992
insert into at(c,_chr) select concat('_chr: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:3993
insert into at(c,_chr) select concat('_chr: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:3994
insert into at(c,_chr) select concat('_chr: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:3995
insert into at(c,_chr) select concat('_chr: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:3996
insert into at(c,_chr) select concat('_chr: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:3997
insert into at(c,_chr) select concat('_chr: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:3998
insert into at(c,_chr) select concat('_chr: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:3999
insert into at(c,_chr) select concat('_chr: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:4000
insert into at(c,_chr) select concat('_chr: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:4001
insert into at(c,_chr) select concat('_chr: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:4003
insert into at(c,_vch) select concat('_vch: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:4004
insert into at(c,_vch) select concat('_vch: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:4005
insert into at(c,_vch) select concat('_vch: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:4006
insert into at(c,_vch) select concat('_vch: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:4007
insert into at(c,_vch) select concat('_vch: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:4008
insert into at(c,_vch) select concat('_vch: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:4009
insert into at(c,_vch) select concat('_vch: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:4010
insert into at(c,_vch) select concat('_vch: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:4011
insert into at(c,_vch) select concat('_vch: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:4012
insert into at(c,_vch) select concat('_vch: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:4013
insert into at(c,_vch) select concat('_vch: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:4014
insert into at(c,_vch) select concat('_vch: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:4015
insert into at(c,_vch) select concat('_vch: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:4016
insert into at(c,_vch) select concat('_vch: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:4017
insert into at(c,_vch) select concat('_vch: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:4018
insert into at(c,_vch) select concat('_vch: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:4019
insert into at(c,_vch) select concat('_vch: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:4020
insert into at(c,_vch) select concat('_vch: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:4021
insert into at(c,_vch) select concat('_vch: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:4022
insert into at(c,_vch) select concat('_vch: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:4023
insert into at(c,_vch) select concat('_vch: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:4024
insert into at(c,_vch) select concat('_vch: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:4025
insert into at(c,_vch) select concat('_vch: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:4026
insert into at(c,_vch) select concat('_vch: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:4027
insert into at(c,_vch) select concat('_vch: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:4028
insert into at(c,_vch) select concat('_vch: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:4029
insert into at(c,_vch) select concat('_vch: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:4030
insert into at(c,_vch) select concat('_vch: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:4032
insert into at(c,_bin) select concat('_bin: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:4033
insert into at(c,_bin) select concat('_bin: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:4034
insert into at(c,_bin) select concat('_bin: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:4035
insert into at(c,_bin) select concat('_bin: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:4036
insert into at(c,_bin) select concat('_bin: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:4037
insert into at(c,_bin) select concat('_bin: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:4038
insert into at(c,_bin) select concat('_bin: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:4039
insert into at(c,_bin) select concat('_bin: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:4040
insert into at(c,_bin) select concat('_bin: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:4041
insert into at(c,_bin) select concat('_bin: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:4042
insert into at(c,_bin) select concat('_bin: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:4043
insert into at(c,_bin) select concat('_bin: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:4044
insert into at(c,_bin) select concat('_bin: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:4045
insert into at(c,_bin) select concat('_bin: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:4046
insert into at(c,_bin) select concat('_bin: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:4047
insert into at(c,_bin) select concat('_bin: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:4048
insert into at(c,_bin) select concat('_bin: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:4049
insert into at(c,_bin) select concat('_bin: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:4050
insert into at(c,_bin) select concat('_bin: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:4051
insert into at(c,_bin) select concat('_bin: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:4052
insert into at(c,_bin) select concat('_bin: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:4053
insert into at(c,_bin) select concat('_bin: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:4054
insert into at(c,_bin) select concat('_bin: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:4055
insert into at(c,_bin) select concat('_bin: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:4056
insert into at(c,_bin) select concat('_bin: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:4057
insert into at(c,_bin) select concat('_bin: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:4058
insert into at(c,_bin) select concat('_bin: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:4059
insert into at(c,_bin) select concat('_bin: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:4061
insert into at(c,_vbn) select concat('_vbn: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:4062
insert into at(c,_vbn) select concat('_vbn: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:4063
insert into at(c,_vbn) select concat('_vbn: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:4064
insert into at(c,_vbn) select concat('_vbn: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:4065
insert into at(c,_vbn) select concat('_vbn: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:4066
insert into at(c,_vbn) select concat('_vbn: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:4067
insert into at(c,_vbn) select concat('_vbn: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:4068
insert into at(c,_vbn) select concat('_vbn: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:4069
insert into at(c,_vbn) select concat('_vbn: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:4070
insert into at(c,_vbn) select concat('_vbn: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:4071
insert into at(c,_vbn) select concat('_vbn: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:4072
insert into at(c,_vbn) select concat('_vbn: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:4073
insert into at(c,_vbn) select concat('_vbn: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:4074
insert into at(c,_vbn) select concat('_vbn: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:4075
insert into at(c,_vbn) select concat('_vbn: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:4076
insert into at(c,_vbn) select concat('_vbn: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:4077
insert into at(c,_vbn) select concat('_vbn: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:4078
insert into at(c,_vbn) select concat('_vbn: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:4079
insert into at(c,_vbn) select concat('_vbn: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:4080
insert into at(c,_vbn) select concat('_vbn: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:4081
insert into at(c,_vbn) select concat('_vbn: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:4082
insert into at(c,_vbn) select concat('_vbn: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:4083
insert into at(c,_vbn) select concat('_vbn: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:4084
insert into at(c,_vbn) select concat('_vbn: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:4085
insert into at(c,_vbn) select concat('_vbn: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:4086
insert into at(c,_vbn) select concat('_vbn: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:4087
insert into at(c,_vbn) select concat('_vbn: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:4088
insert into at(c,_vbn) select concat('_vbn: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:4090
insert into at(c,_tbl) select concat('_tbl: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:4091
insert into at(c,_tbl) select concat('_tbl: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:4092
insert into at(c,_tbl) select concat('_tbl: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:4093
insert into at(c,_tbl) select concat('_tbl: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:4094
insert into at(c,_tbl) select concat('_tbl: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:4095
insert into at(c,_tbl) select concat('_tbl: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:4096
insert into at(c,_tbl) select concat('_tbl: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:4097
insert into at(c,_tbl) select concat('_tbl: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:4098
insert into at(c,_tbl) select concat('_tbl: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:4099
insert into at(c,_tbl) select concat('_tbl: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:4100
insert into at(c,_tbl) select concat('_tbl: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:4101
insert into at(c,_tbl) select concat('_tbl: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:4102
insert into at(c,_tbl) select concat('_tbl: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:4103
insert into at(c,_tbl) select concat('_tbl: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:4104
insert into at(c,_tbl) select concat('_tbl: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:4105
insert into at(c,_tbl) select concat('_tbl: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:4106
insert into at(c,_tbl) select concat('_tbl: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:4107
insert into at(c,_tbl) select concat('_tbl: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:4108
insert into at(c,_tbl) select concat('_tbl: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:4109
insert into at(c,_tbl) select concat('_tbl: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:4110
insert into at(c,_tbl) select concat('_tbl: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:4111
insert into at(c,_tbl) select concat('_tbl: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:4112
insert into at(c,_tbl) select concat('_tbl: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:4113
insert into at(c,_tbl) select concat('_tbl: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:4114
insert into at(c,_tbl) select concat('_tbl: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:4115
insert into at(c,_tbl) select concat('_tbl: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:4116
insert into at(c,_tbl) select concat('_tbl: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:4117
insert into at(c,_tbl) select concat('_tbl: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:4119
insert into at(c,_ttx) select concat('_ttx: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:4120
insert into at(c,_ttx) select concat('_ttx: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:4121
insert into at(c,_ttx) select concat('_ttx: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:4122
insert into at(c,_ttx) select concat('_ttx: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:4123
insert into at(c,_ttx) select concat('_ttx: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:4124
insert into at(c,_ttx) select concat('_ttx: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:4125
insert into at(c,_ttx) select concat('_ttx: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:4126
insert into at(c,_ttx) select concat('_ttx: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:4127
insert into at(c,_ttx) select concat('_ttx: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:4128
insert into at(c,_ttx) select concat('_ttx: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:4129
insert into at(c,_ttx) select concat('_ttx: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:4130
insert into at(c,_ttx) select concat('_ttx: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:4131
insert into at(c,_ttx) select concat('_ttx: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:4132
insert into at(c,_ttx) select concat('_ttx: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:4133
insert into at(c,_ttx) select concat('_ttx: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:4134
insert into at(c,_ttx) select concat('_ttx: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:4135
insert into at(c,_ttx) select concat('_ttx: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:4136
insert into at(c,_ttx) select concat('_ttx: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:4137
insert into at(c,_ttx) select concat('_ttx: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:4138
insert into at(c,_ttx) select concat('_ttx: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:4139
insert into at(c,_ttx) select concat('_ttx: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:4140
insert into at(c,_ttx) select concat('_ttx: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:4141
insert into at(c,_ttx) select concat('_ttx: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:4142
insert into at(c,_ttx) select concat('_ttx: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:4143
insert into at(c,_ttx) select concat('_ttx: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:4144
insert into at(c,_ttx) select concat('_ttx: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:4145
insert into at(c,_ttx) select concat('_ttx: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:4146
insert into at(c,_ttx) select concat('_ttx: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:4148
insert into at(c,_blb) select concat('_blb: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:4149
insert into at(c,_blb) select concat('_blb: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:4150
insert into at(c,_blb) select concat('_blb: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:4151
insert into at(c,_blb) select concat('_blb: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:4152
insert into at(c,_blb) select concat('_blb: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:4153
insert into at(c,_blb) select concat('_blb: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:4154
insert into at(c,_blb) select concat('_blb: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:4155
insert into at(c,_blb) select concat('_blb: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:4156
insert into at(c,_blb) select concat('_blb: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:4157
insert into at(c,_blb) select concat('_blb: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:4158
insert into at(c,_blb) select concat('_blb: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:4159
insert into at(c,_blb) select concat('_blb: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:4160
insert into at(c,_blb) select concat('_blb: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:4161
insert into at(c,_blb) select concat('_blb: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:4162
insert into at(c,_blb) select concat('_blb: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:4163
insert into at(c,_blb) select concat('_blb: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:4164
insert into at(c,_blb) select concat('_blb: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:4165
insert into at(c,_blb) select concat('_blb: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:4166
insert into at(c,_blb) select concat('_blb: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:4167
insert into at(c,_blb) select concat('_blb: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:4168
insert into at(c,_blb) select concat('_blb: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:4169
insert into at(c,_blb) select concat('_blb: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:4170
insert into at(c,_blb) select concat('_blb: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:4171
insert into at(c,_blb) select concat('_blb: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:4172
insert into at(c,_blb) select concat('_blb: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:4173
insert into at(c,_blb) select concat('_blb: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:4174
insert into at(c,_blb) select concat('_blb: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:4175
insert into at(c,_blb) select concat('_blb: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:4177
insert into at(c,_txt) select concat('_txt: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:4178
insert into at(c,_txt) select concat('_txt: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:4179
insert into at(c,_txt) select concat('_txt: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:4180
insert into at(c,_txt) select concat('_txt: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:4181
insert into at(c,_txt) select concat('_txt: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:4182
insert into at(c,_txt) select concat('_txt: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:4183
insert into at(c,_txt) select concat('_txt: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:4184
insert into at(c,_txt) select concat('_txt: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:4185
insert into at(c,_txt) select concat('_txt: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:4186
insert into at(c,_txt) select concat('_txt: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:4187
insert into at(c,_txt) select concat('_txt: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:4188
insert into at(c,_txt) select concat('_txt: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:4189
insert into at(c,_txt) select concat('_txt: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:4190
insert into at(c,_txt) select concat('_txt: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:4191
insert into at(c,_txt) select concat('_txt: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:4192
insert into at(c,_txt) select concat('_txt: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:4193
insert into at(c,_txt) select concat('_txt: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:4194
insert into at(c,_txt) select concat('_txt: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:4195
insert into at(c,_txt) select concat('_txt: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:4196
insert into at(c,_txt) select concat('_txt: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:4197
insert into at(c,_txt) select concat('_txt: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:4198
insert into at(c,_txt) select concat('_txt: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:4199
insert into at(c,_txt) select concat('_txt: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:4200
insert into at(c,_txt) select concat('_txt: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:4201
insert into at(c,_txt) select concat('_txt: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:4202
insert into at(c,_txt) select concat('_txt: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:4203
insert into at(c,_txt) select concat('_txt: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:4204
insert into at(c,_txt) select concat('_txt: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:4206
insert into at(c,_mbb) select concat('_mbb: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:4207
insert into at(c,_mbb) select concat('_mbb: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:4208
insert into at(c,_mbb) select concat('_mbb: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:4209
insert into at(c,_mbb) select concat('_mbb: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:4210
insert into at(c,_mbb) select concat('_mbb: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:4211
insert into at(c,_mbb) select concat('_mbb: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:4212
insert into at(c,_mbb) select concat('_mbb: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:4213
insert into at(c,_mbb) select concat('_mbb: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:4214
insert into at(c,_mbb) select concat('_mbb: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:4215
insert into at(c,_mbb) select concat('_mbb: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:4216
insert into at(c,_mbb) select concat('_mbb: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:4217
insert into at(c,_mbb) select concat('_mbb: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:4218
insert into at(c,_mbb) select concat('_mbb: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:4219
insert into at(c,_mbb) select concat('_mbb: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:4220
insert into at(c,_mbb) select concat('_mbb: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:4221
insert into at(c,_mbb) select concat('_mbb: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:4222
insert into at(c,_mbb) select concat('_mbb: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:4223
insert into at(c,_mbb) select concat('_mbb: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:4224
insert into at(c,_mbb) select concat('_mbb: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:4225
insert into at(c,_mbb) select concat('_mbb: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:4226
insert into at(c,_mbb) select concat('_mbb: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:4227
insert into at(c,_mbb) select concat('_mbb: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:4228
insert into at(c,_mbb) select concat('_mbb: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:4229
insert into at(c,_mbb) select concat('_mbb: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:4230
insert into at(c,_mbb) select concat('_mbb: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:4231
insert into at(c,_mbb) select concat('_mbb: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:4232
insert into at(c,_mbb) select concat('_mbb: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:4233
insert into at(c,_mbb) select concat('_mbb: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:4235
insert into at(c,_mtx) select concat('_mtx: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:4236
insert into at(c,_mtx) select concat('_mtx: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:4237
insert into at(c,_mtx) select concat('_mtx: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:4238
insert into at(c,_mtx) select concat('_mtx: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:4239
insert into at(c,_mtx) select concat('_mtx: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:4240
insert into at(c,_mtx) select concat('_mtx: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:4241
insert into at(c,_mtx) select concat('_mtx: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:4242
insert into at(c,_mtx) select concat('_mtx: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:4243
insert into at(c,_mtx) select concat('_mtx: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:4244
insert into at(c,_mtx) select concat('_mtx: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:4245
insert into at(c,_mtx) select concat('_mtx: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:4246
insert into at(c,_mtx) select concat('_mtx: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:4247
insert into at(c,_mtx) select concat('_mtx: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:4248
insert into at(c,_mtx) select concat('_mtx: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:4249
insert into at(c,_mtx) select concat('_mtx: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:4250
insert into at(c,_mtx) select concat('_mtx: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:4251
insert into at(c,_mtx) select concat('_mtx: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:4252
insert into at(c,_mtx) select concat('_mtx: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:4253
insert into at(c,_mtx) select concat('_mtx: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:4254
insert into at(c,_mtx) select concat('_mtx: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:4255
insert into at(c,_mtx) select concat('_mtx: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:4256
insert into at(c,_mtx) select concat('_mtx: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:4257
insert into at(c,_mtx) select concat('_mtx: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:4258
insert into at(c,_mtx) select concat('_mtx: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:4259
insert into at(c,_mtx) select concat('_mtx: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:4260
insert into at(c,_mtx) select concat('_mtx: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:4261
insert into at(c,_mtx) select concat('_mtx: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:4262
insert into at(c,_mtx) select concat('_mtx: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:4264
insert into at(c,_lbb) select concat('_lbb: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:4265
insert into at(c,_lbb) select concat('_lbb: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:4266
insert into at(c,_lbb) select concat('_lbb: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:4267
insert into at(c,_lbb) select concat('_lbb: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:4268
insert into at(c,_lbb) select concat('_lbb: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:4269
insert into at(c,_lbb) select concat('_lbb: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:4270
insert into at(c,_lbb) select concat('_lbb: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:4271
insert into at(c,_lbb) select concat('_lbb: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:4272
insert into at(c,_lbb) select concat('_lbb: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:4273
insert into at(c,_lbb) select concat('_lbb: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:4274
insert into at(c,_lbb) select concat('_lbb: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:4275
insert into at(c,_lbb) select concat('_lbb: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:4276
insert into at(c,_lbb) select concat('_lbb: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:4277
insert into at(c,_lbb) select concat('_lbb: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:4278
insert into at(c,_lbb) select concat('_lbb: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:4279
insert into at(c,_lbb) select concat('_lbb: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:4280
insert into at(c,_lbb) select concat('_lbb: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:4281
insert into at(c,_lbb) select concat('_lbb: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:4282
insert into at(c,_lbb) select concat('_lbb: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:4283
insert into at(c,_lbb) select concat('_lbb: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:4284
insert into at(c,_lbb) select concat('_lbb: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:4285
insert into at(c,_lbb) select concat('_lbb: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:4286
insert into at(c,_lbb) select concat('_lbb: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:4287
insert into at(c,_lbb) select concat('_lbb: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:4288
insert into at(c,_lbb) select concat('_lbb: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:4289
insert into at(c,_lbb) select concat('_lbb: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:4290
insert into at(c,_lbb) select concat('_lbb: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:4291
insert into at(c,_lbb) select concat('_lbb: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:4293
insert into at(c,_ltx) select concat('_ltx: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:4294
insert into at(c,_ltx) select concat('_ltx: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:4295
insert into at(c,_ltx) select concat('_ltx: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:4296
insert into at(c,_ltx) select concat('_ltx: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:4297
insert into at(c,_ltx) select concat('_ltx: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:4298
insert into at(c,_ltx) select concat('_ltx: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:4299
insert into at(c,_ltx) select concat('_ltx: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:4300
insert into at(c,_ltx) select concat('_ltx: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:4301
insert into at(c,_ltx) select concat('_ltx: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:4302
insert into at(c,_ltx) select concat('_ltx: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:4303
insert into at(c,_ltx) select concat('_ltx: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:4304
insert into at(c,_ltx) select concat('_ltx: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:4305
insert into at(c,_ltx) select concat('_ltx: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:4306
insert into at(c,_ltx) select concat('_ltx: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:4307
insert into at(c,_ltx) select concat('_ltx: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:4308
insert into at(c,_ltx) select concat('_ltx: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:4309
insert into at(c,_ltx) select concat('_ltx: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:4310
insert into at(c,_ltx) select concat('_ltx: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:4311
insert into at(c,_ltx) select concat('_ltx: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:4312
insert into at(c,_ltx) select concat('_ltx: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:4313
insert into at(c,_ltx) select concat('_ltx: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:4314
insert into at(c,_ltx) select concat('_ltx: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:4315
insert into at(c,_ltx) select concat('_ltx: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:4316
insert into at(c,_ltx) select concat('_ltx: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:4317
insert into at(c,_ltx) select concat('_ltx: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:4318
insert into at(c,_ltx) select concat('_ltx: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:4319
insert into at(c,_ltx) select concat('_ltx: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:4320
insert into at(c,_ltx) select concat('_ltx: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:4331
insert into at(c,_enu) select concat('_enu: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:4333
insert into at(c,_enu) select concat('_enu: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:4335
insert into at(c,_enu) select concat('_enu: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:4337
insert into at(c,_enu) select concat('_enu: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:4339
insert into at(c,_enu) select concat('_enu: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:4341
insert into at(c,_enu) select concat('_enu: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:4343
insert into at(c,_enu) select concat('_enu: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:4345
insert into at(c,_enu) select concat('_enu: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:4347
insert into at(c,_enu) select concat('_enu: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:4349
insert into at(c,_enu) select concat('_enu: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:4351
insert into at(c,_enu) select concat('_enu: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:4353
insert into at(c,_enu) select concat('_enu: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:4355
insert into at(c,_enu) select concat('_enu: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:4357
insert into at(c,_enu) select concat('_enu: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:4359
insert into at(c,_enu) select concat('_enu: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:4361
insert into at(c,_enu) select concat('_enu: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:4363
insert into at(c,_enu) select concat('_enu: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:4365
insert into at(c,_enu) select concat('_enu: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:4367
insert into at(c,_enu) select concat('_enu: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:4368
insert into at(c,_enu) select concat('_enu: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:4369
insert into at(c,_enu) select concat('_enu: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:4371
insert into at(c,_enu) select concat('_enu: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:4372
insert into at(c,_enu) select concat('_enu: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:4373
insert into at(c,_enu) select concat('_enu: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:4376
insert into at(c,_set) select concat('_set: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:4378
insert into at(c,_set) select concat('_set: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:4380
insert into at(c,_set) select concat('_set: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:4382
insert into at(c,_set) select concat('_set: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:4384
insert into at(c,_set) select concat('_set: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:4386
insert into at(c,_set) select concat('_set: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:4388
insert into at(c,_set) select concat('_set: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:4390
insert into at(c,_set) select concat('_set: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:4392
insert into at(c,_set) select concat('_set: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:4394
insert into at(c,_set) select concat('_set: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:4396
insert into at(c,_set) select concat('_set: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:4398
insert into at(c,_set) select concat('_set: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:4400
insert into at(c,_set) select concat('_set: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:4402
insert into at(c,_set) select concat('_set: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:4404
insert into at(c,_set) select concat('_set: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:4406
insert into at(c,_set) select concat('_set: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:4408
insert into at(c,_set) select concat('_set: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:4410
insert into at(c,_set) select concat('_set: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:4412
insert into at(c,_set) select concat('_set: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:4414
insert into at(c,_set) select concat('_set: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:4416
insert into at(c,_set) select concat('_set: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:4418
insert into at(c,_set) select concat('_set: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:4420
insert into at(c,_set) select concat('_set: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:4421
insert into at(c,_set) select concat('_set: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:4422
insert into at(c,_set) select concat('_set: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:4424
insert into at(c,_set) select concat('_set: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:4425
insert into at(c,_set) select concat('_set: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:4426
insert into at(c,_set) select concat('_set: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:4429
insert into at(c,_geo) select concat('_geo: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:4431
insert into at(c,_geo) select concat('_geo: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:4433
insert into at(c,_geo) select concat('_geo: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:4435
insert into at(c,_geo) select concat('_geo: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:4437
insert into at(c,_geo) select concat('_geo: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:4439
insert into at(c,_geo) select concat('_geo: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:4441
insert into at(c,_geo) select concat('_geo: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:4443
insert into at(c,_geo) select concat('_geo: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:4445
insert into at(c,_geo) select concat('_geo: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:4447
insert into at(c,_geo) select concat('_geo: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:4449
insert into at(c,_geo) select concat('_geo: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:4451
insert into at(c,_geo) select concat('_geo: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:4453
insert into at(c,_geo) select concat('_geo: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:4455
insert into at(c,_geo) select concat('_geo: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:4457
insert into at(c,_geo) select concat('_geo: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:4459
insert into at(c,_geo) select concat('_geo: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:4461
insert into at(c,_geo) select concat('_geo: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:4463
insert into at(c,_geo) select concat('_geo: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:4465
insert into at(c,_geo) select concat('_geo: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:4467
insert into at(c,_geo) select concat('_geo: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:4469
insert into at(c,_geo) select concat('_geo: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:4471
insert into at(c,_geo) select concat('_geo: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:4473
insert into at(c,_geo) select concat('_geo: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:4474
insert into at(c,_geo) select concat('_geo: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:4475
insert into at(c,_geo) select concat('_geo: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:4477
insert into at(c,_geo) select concat('_geo: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:4478
insert into at(c,_geo) select concat('_geo: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:4479
insert into at(c,_geo) select concat('_geo: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:4482
insert into at(c,_pnt) select concat('_pnt: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:4484
insert into at(c,_pnt) select concat('_pnt: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:4486
insert into at(c,_pnt) select concat('_pnt: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:4488
insert into at(c,_pnt) select concat('_pnt: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:4490
insert into at(c,_pnt) select concat('_pnt: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:4492
insert into at(c,_pnt) select concat('_pnt: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:4494
insert into at(c,_pnt) select concat('_pnt: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:4496
insert into at(c,_pnt) select concat('_pnt: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:4498
insert into at(c,_pnt) select concat('_pnt: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:4500
insert into at(c,_pnt) select concat('_pnt: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:4502
insert into at(c,_pnt) select concat('_pnt: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:4504
insert into at(c,_pnt) select concat('_pnt: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:4506
insert into at(c,_pnt) select concat('_pnt: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:4508
insert into at(c,_pnt) select concat('_pnt: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:4510
insert into at(c,_pnt) select concat('_pnt: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:4512
insert into at(c,_pnt) select concat('_pnt: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:4514
insert into at(c,_pnt) select concat('_pnt: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:4516
insert into at(c,_pnt) select concat('_pnt: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:4518
insert into at(c,_pnt) select concat('_pnt: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:4520
insert into at(c,_pnt) select concat('_pnt: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:4522
insert into at(c,_pnt) select concat('_pnt: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:4524
insert into at(c,_pnt) select concat('_pnt: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:4526
insert into at(c,_pnt) select concat('_pnt: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:4527
insert into at(c,_pnt) select concat('_pnt: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:4528
insert into at(c,_pnt) select concat('_pnt: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:4530
insert into at(c,_pnt) select concat('_pnt: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:4531
insert into at(c,_pnt) select concat('_pnt: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:4532
insert into at(c,_pnt) select concat('_pnt: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:4535
insert into at(c,_lst) select concat('_lst: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:4537
insert into at(c,_lst) select concat('_lst: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:4539
insert into at(c,_lst) select concat('_lst: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:4541
insert into at(c,_lst) select concat('_lst: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:4543
insert into at(c,_lst) select concat('_lst: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:4545
insert into at(c,_lst) select concat('_lst: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:4547
insert into at(c,_lst) select concat('_lst: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:4549
insert into at(c,_lst) select concat('_lst: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:4551
insert into at(c,_lst) select concat('_lst: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:4553
insert into at(c,_lst) select concat('_lst: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:4555
insert into at(c,_lst) select concat('_lst: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:4557
insert into at(c,_lst) select concat('_lst: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:4559
insert into at(c,_lst) select concat('_lst: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:4561
insert into at(c,_lst) select concat('_lst: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:4563
insert into at(c,_lst) select concat('_lst: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:4565
insert into at(c,_lst) select concat('_lst: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:4567
insert into at(c,_lst) select concat('_lst: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:4569
insert into at(c,_lst) select concat('_lst: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:4571
insert into at(c,_lst) select concat('_lst: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:4573
insert into at(c,_lst) select concat('_lst: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:4575
insert into at(c,_lst) select concat('_lst: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:4577
insert into at(c,_lst) select concat('_lst: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:4579
insert into at(c,_lst) select concat('_lst: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:4580
insert into at(c,_lst) select concat('_lst: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:4581
insert into at(c,_lst) select concat('_lst: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:4583
insert into at(c,_lst) select concat('_lst: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:4584
insert into at(c,_lst) select concat('_lst: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:4585
insert into at(c,_lst) select concat('_lst: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:4588
insert into at(c,_pol) select concat('_pol: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:4590
insert into at(c,_pol) select concat('_pol: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:4592
insert into at(c,_pol) select concat('_pol: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:4594
insert into at(c,_pol) select concat('_pol: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:4596
insert into at(c,_pol) select concat('_pol: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:4598
insert into at(c,_pol) select concat('_pol: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:4600
insert into at(c,_pol) select concat('_pol: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:4602
insert into at(c,_pol) select concat('_pol: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:4604
insert into at(c,_pol) select concat('_pol: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:4606
insert into at(c,_pol) select concat('_pol: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:4608
insert into at(c,_pol) select concat('_pol: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:4610
insert into at(c,_pol) select concat('_pol: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:4612
insert into at(c,_pol) select concat('_pol: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
