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
-- source: suite/json/t/json_conversions.test:4614
insert into at(c,_pol) select concat('_pol: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:4616
insert into at(c,_pol) select concat('_pol: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:4618
insert into at(c,_pol) select concat('_pol: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:4620
insert into at(c,_pol) select concat('_pol: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:4622
insert into at(c,_pol) select concat('_pol: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:4624
insert into at(c,_pol) select concat('_pol: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:4626
insert into at(c,_pol) select concat('_pol: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:4628
insert into at(c,_pol) select concat('_pol: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:4630
insert into at(c,_pol) select concat('_pol: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:4632
insert into at(c,_pol) select concat('_pol: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:4633
insert into at(c,_pol) select concat('_pol: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:4634
insert into at(c,_pol) select concat('_pol: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:4636
insert into at(c,_pol) select concat('_pol: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:4637
insert into at(c,_pol) select concat('_pol: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:4638
insert into at(c,_pol) select concat('_pol: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:4641
insert into at(c,_mpt) select concat('_mpt: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:4643
insert into at(c,_mpt) select concat('_mpt: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:4645
insert into at(c,_mpt) select concat('_mpt: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:4647
insert into at(c,_mpt) select concat('_mpt: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:4649
insert into at(c,_mpt) select concat('_mpt: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:4651
insert into at(c,_mpt) select concat('_mpt: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:4653
insert into at(c,_mpt) select concat('_mpt: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:4655
insert into at(c,_mpt) select concat('_mpt: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:4657
insert into at(c,_mpt) select concat('_mpt: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:4659
insert into at(c,_mpt) select concat('_mpt: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:4661
insert into at(c,_mpt) select concat('_mpt: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:4663
insert into at(c,_mpt) select concat('_mpt: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:4665
insert into at(c,_mpt) select concat('_mpt: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:4667
insert into at(c,_mpt) select concat('_mpt: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:4669
insert into at(c,_mpt) select concat('_mpt: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:4671
insert into at(c,_mpt) select concat('_mpt: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:4673
insert into at(c,_mpt) select concat('_mpt: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:4675
insert into at(c,_mpt) select concat('_mpt: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:4677
insert into at(c,_mpt) select concat('_mpt: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:4679
insert into at(c,_mpt) select concat('_mpt: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:4681
insert into at(c,_mpt) select concat('_mpt: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:4683
insert into at(c,_mpt) select concat('_mpt: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:4685
insert into at(c,_mpt) select concat('_mpt: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:4686
insert into at(c,_mpt) select concat('_mpt: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:4687
insert into at(c,_mpt) select concat('_mpt: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:4689
insert into at(c,_mpt) select concat('_mpt: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:4690
insert into at(c,_mpt) select concat('_mpt: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:4691
insert into at(c,_mpt) select concat('_mpt: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:4694
insert into at(c,_mls) select concat('_mls: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:4696
insert into at(c,_mls) select concat('_mls: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:4698
insert into at(c,_mls) select concat('_mls: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:4700
insert into at(c,_mls) select concat('_mls: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:4702
insert into at(c,_mls) select concat('_mls: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:4704
insert into at(c,_mls) select concat('_mls: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:4706
insert into at(c,_mls) select concat('_mls: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:4708
insert into at(c,_mls) select concat('_mls: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:4710
insert into at(c,_mls) select concat('_mls: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:4712
insert into at(c,_mls) select concat('_mls: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:4714
insert into at(c,_mls) select concat('_mls: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:4716
insert into at(c,_mls) select concat('_mls: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:4718
insert into at(c,_mls) select concat('_mls: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:4720
insert into at(c,_mls) select concat('_mls: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:4722
insert into at(c,_mls) select concat('_mls: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:4724
insert into at(c,_mls) select concat('_mls: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:4726
insert into at(c,_mls) select concat('_mls: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:4728
insert into at(c,_mls) select concat('_mls: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:4730
insert into at(c,_mls) select concat('_mls: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:4732
insert into at(c,_mls) select concat('_mls: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:4734
insert into at(c,_mls) select concat('_mls: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:4736
insert into at(c,_mls) select concat('_mls: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:4738
insert into at(c,_mls) select concat('_mls: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:4739
insert into at(c,_mls) select concat('_mls: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:4740
insert into at(c,_mls) select concat('_mls: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:4742
insert into at(c,_mls) select concat('_mls: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:4743
insert into at(c,_mls) select concat('_mls: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:4744
insert into at(c,_mls) select concat('_mls: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:4747
insert into at(c,_mpy) select concat('_mpy: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:4749
insert into at(c,_mpy) select concat('_mpy: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:4751
insert into at(c,_mpy) select concat('_mpy: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:4753
insert into at(c,_mpy) select concat('_mpy: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:4755
insert into at(c,_mpy) select concat('_mpy: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:4757
insert into at(c,_mpy) select concat('_mpy: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:4759
insert into at(c,_mpy) select concat('_mpy: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:4761
insert into at(c,_mpy) select concat('_mpy: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:4763
insert into at(c,_mpy) select concat('_mpy: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:4765
insert into at(c,_mpy) select concat('_mpy: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:4767
insert into at(c,_mpy) select concat('_mpy: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:4769
insert into at(c,_mpy) select concat('_mpy: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:4771
insert into at(c,_mpy) select concat('_mpy: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:4773
insert into at(c,_mpy) select concat('_mpy: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:4775
insert into at(c,_mpy) select concat('_mpy: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:4777
insert into at(c,_mpy) select concat('_mpy: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:4779
insert into at(c,_mpy) select concat('_mpy: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:4781
insert into at(c,_mpy) select concat('_mpy: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:4783
insert into at(c,_mpy) select concat('_mpy: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:4785
insert into at(c,_mpy) select concat('_mpy: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:4787
insert into at(c,_mpy) select concat('_mpy: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:4789
insert into at(c,_mpy) select concat('_mpy: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:4791
insert into at(c,_mpy) select concat('_mpy: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:4792
insert into at(c,_mpy) select concat('_mpy: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:4793
insert into at(c,_mpy) select concat('_mpy: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:4795
insert into at(c,_mpy) select concat('_mpy: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:4796
insert into at(c,_mpy) select concat('_mpy: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:4797
insert into at(c,_mpy) select concat('_mpy: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:4800
insert into at(c,_gco) select concat('_gco: ',c), (select j from t where c='null') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:4802
insert into at(c,_gco) select concat('_gco: ',c), (select j from t where c='bool') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:4804
insert into at(c,_gco) select concat('_gco: ',c), (select j from t where c='uint') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:4806
insert into at(c,_gco) select concat('_gco: ',c), (select j from t where c='int') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:4808
insert into at(c,_gco) select concat('_gco: ',c), (select j from t where c='double') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:4810
insert into at(c,_gco) select concat('_gco: ',c), (select j from t where c='stringany') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:4812
insert into at(c,_gco) select concat('_gco: ',c), (select j from t where c='stringint') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:4814
insert into at(c,_gco) select concat('_gco: ',c), (select j from t where c='stringdecimal') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:4816
insert into at(c,_gco) select concat('_gco: ',c), (select j from t where c='object') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:4818
insert into at(c,_gco) select concat('_gco: ',c), (select j from t where c='array') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:4820
insert into at(c,_gco) select concat('_gco: ',c), (select j from t where c='opaque_mysql_type_decimal') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:4822
insert into at(c,_gco) select concat('_gco: ',c), (select j from t where c='opaque_mysql_type_set') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:4824
insert into at(c,_gco) select concat('_gco: ',c), (select j from t where c='opaque_mysql_type_enum') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:4826
insert into at(c,_gco) select concat('_gco: ',c), (select j from t where c='opaque_mysql_type_date') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:4828
insert into at(c,_gco) select concat('_gco: ',c), (select j from t where c='opaque_mysql_type_time') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:4830
insert into at(c,_gco) select concat('_gco: ',c), (select j from t where c='opaque_mysql_type_datetime') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:4832
insert into at(c,_gco) select concat('_gco: ',c), (select j from t where c='opaque_mysql_type_geom') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:4834
insert into at(c,_gco) select concat('_gco: ',c), (select j from t where c='opaque_mysql_type_bit') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:4836
insert into at(c,_gco) select concat('_gco: ',c), (select j from t where c='opaque_mysql_type_year') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:4838
insert into at(c,_gco) select concat('_gco: ',c), (select j from t where c='opaque_mysql_type_blob') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:4840
insert into at(c,_gco) select concat('_gco: ',c), (select j from t where c='opaque_mysql_type_longblob') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:4842
insert into at(c,_gco) select concat('_gco: ',c), (select j from t where c='opaque_mysql_type_mediumblob') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:4844
insert into at(c,_gco) select concat('_gco: ',c), (select j from t where c='opaque_mysql_type_tinyblob') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:4845
insert into at(c,_gco) select concat('_gco: ',c), (select j from t where c='opaque_mysql_type_varbinary') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:4846
insert into at(c,_gco) select concat('_gco: ',c), (select j from t where c='opaque_mysql_type_binary') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:4848
insert into at(c,_gco) select concat('_gco: ',c), (select j from t where c='opaque_mysql_type_varchar') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:4849
insert into at(c,_gco) select concat('_gco: ',c), (select j from t where c='opaque_mysql_type_string') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:4850
insert into at(c,_gco) select concat('_gco: ',c), (select j from t where c='opaque_mysql_type_var_string') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:4856
select c, _bit from at
where c like '_bit%';
--#
-- source: suite/json/t/json_conversions.test:4858
select c, _tin from at
where c like '_tin%';
--#
-- source: suite/json/t/json_conversions.test:4860
select c, _boo from at
where c like '_boo%';
--#
-- source: suite/json/t/json_conversions.test:4862
select c, _sms from at
where c like '_sms%';
--#
-- source: suite/json/t/json_conversions.test:4864
select c, _smu from at
where c like '_smu%';
--#
-- source: suite/json/t/json_conversions.test:4866
select c, _mes from at
where c like '_mes%';
--#
-- source: suite/json/t/json_conversions.test:4868
select c, _meu from at
where c like '_meu%';
--#
-- source: suite/json/t/json_conversions.test:4870
select c, _ins from at
where c like '_ins%';
--#
-- source: suite/json/t/json_conversions.test:4872
select c, _inu from at
where c like '_inu%';
--#
-- source: suite/json/t/json_conversions.test:4874
select c, _bis from at
where c like '_bis%';
--#
-- source: suite/json/t/json_conversions.test:4876
select c, _biu from at
where c like '_biu%';
--#
-- source: suite/json/t/json_conversions.test:4878
select c, _dec from at
where c like '_dec%';
--#
-- source: suite/json/t/json_conversions.test:4880
select c, _flo from at
where c like '_flo%';
--#
-- source: suite/json/t/json_conversions.test:4882
select c, _dou from at
where c like '_dou%';
--#
-- source: suite/json/t/json_conversions.test:4885
select c, _dat from at
where c like '_dat%';
--#
-- source: suite/json/t/json_conversions.test:4888
select c, _dtt from at
where c like '_dtt%';
--#
-- source: suite/json/t/json_conversions.test:4891
select c, _smp from at
where c like '_smp%';
--#
-- source: suite/json/t/json_conversions.test:4894
select c, _tim from at
where c like '_tim%';
--#
-- source: suite/json/t/json_conversions.test:4896
select c, _yea from at
where c like '_yea%';
--#
-- source: suite/json/t/json_conversions.test:4898
select c, _jsn from at
where c like '_jsn%';
--#
-- source: suite/json/t/json_conversions.test:4900
select c, _chr from at
where c like '_chr%';
--#
-- source: suite/json/t/json_conversions.test:4902
select c, _vch from at
where c like '_vch%';
--#
-- source: suite/json/t/json_conversions.test:4904
select c, replace(_bin, '\0', '') from at
where c like '_bin%';
--#
-- source: suite/json/t/json_conversions.test:4906
select c, _vbn from at
where c like '_vbn%';
--#
-- source: suite/json/t/json_conversions.test:4908
select c, _tbl from at
where c like '_tbl%';
--#
-- source: suite/json/t/json_conversions.test:4910
select c, _ttx from at
where c like '_ttx%';
--#
-- source: suite/json/t/json_conversions.test:4912
select c, _blb from at
where c like '_blb%';
--#
-- source: suite/json/t/json_conversions.test:4914
select c, _txt from at
where c like '_txt%';
--#
-- source: suite/json/t/json_conversions.test:4916
select c, _mbb from at
where c like '_mbb%';
--#
-- source: suite/json/t/json_conversions.test:4918
select c, _mtx from at
where c like '_mtx%';
--#
-- source: suite/json/t/json_conversions.test:4920
select c, _lbb from at
where c like '_lbb%';
--#
-- source: suite/json/t/json_conversions.test:4922
select c, _ltx from at
where c like '_ltx%';
--#
-- source: suite/json/t/json_conversions.test:4924
select c, _enu from at
where c like '_enu%';
--#
-- source: suite/json/t/json_conversions.test:4926
select c, _set from at
where c like '_set%';
--#
-- source: suite/json/t/json_conversions.test:4928
select c, _geo from at
where c like '_geo%';
--#
-- source: suite/json/t/json_conversions.test:4930
select c, _pnt from at
where c like '_pnt%';
--#
-- source: suite/json/t/json_conversions.test:4932
select c, _lst from at
where c like '_lst%';
--#
-- source: suite/json/t/json_conversions.test:4934
select c, _pol from at
where c like '_pol%';
--#
-- source: suite/json/t/json_conversions.test:4936
select c, _mpt from at
where c like '_mpt%';
--#
-- source: suite/json/t/json_conversions.test:4938
select c, _mls from at
where c like '_mls%';
--#
-- source: suite/json/t/json_conversions.test:4940
select c, _mpy from at
where c like '_mpy%';
--#
-- source: suite/json/t/json_conversions.test:4942
select c, _gco from at
where c like '_gco%';
--#
-- source: suite/json/t/json_conversions.test:4964
select concat('From JSON col ',c, ' as BINARY(35)'), replace(cast(j as BINARY(35)), '\0', '') from t;
--#
-- source: suite/json/t/json_conversions.test:4966
select concat('From JSON col ',c, ' as CHAR(35))'), cast(j as CHAR(35)) from t;
--#
-- source: suite/json/t/json_conversions.test:4968
select concat('From JSON col ',c, ' as DATE'), cast(j as DATE) from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:4969
select concat('From JSON col ',c, ' as DATE'), cast(j as DATE) from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:4970
select concat('From JSON col ',c, ' as DATE'), cast(j as DATE) from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:4971
select concat('From JSON col ',c, ' as DATE'), cast(j as DATE) from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:4972
select concat('From JSON col ',c, ' as DATE'), cast(j as DATE) from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:4973
select concat('From JSON col ',c, ' as DATE'), cast(j as DATE) from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:4974
select concat('From JSON col ',c, ' as DATE'), cast(j as DATE) from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:4975
select concat('From JSON col ',c, ' as DATE'), cast(j as DATE) from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:4976
select concat('From JSON col ',c, ' as DATE'), cast(j as DATE) from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:4977
select concat('From JSON col ',c, ' as DATE'), cast(j as DATE) from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:4978
select concat('From JSON col ',c, ' as DATE'), cast(j as DATE) from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:4979
select concat('From JSON col ',c, ' as DATE'), cast(j as DATE) from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:4980
select concat('From JSON col ',c, ' as DATE'), cast(j as DATE) from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:4981
select concat('From JSON col ',c, ' as DATE'), cast(j as DATE) from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:4983
select concat('From JSON col ',c, ' as DATE'), cast(j as DATE) from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:4984
select concat('From JSON col ',c, ' as DATE'), cast(j as DATE) from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:4985
select concat('From JSON col ',c, ' as DATE'), cast(j as DATE) from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:4986
select concat('From JSON col ',c, ' as DATE'), cast(j as DATE) from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:4987
select concat('From JSON col ',c, ' as DATE'), cast(j as DATE) from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:4988
select concat('From JSON col ',c, ' as DATE'), cast(j as DATE) from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:4989
select concat('From JSON col ',c, ' as DATE'), cast(j as DATE) from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:4990
select concat('From JSON col ',c, ' as DATE'), cast(j as DATE) from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:4991
select concat('From JSON col ',c, ' as DATE'), cast(j as DATE) from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:4992
select concat('From JSON col ',c, ' as DATE'), cast(j as DATE) from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:4993
select concat('From JSON col ',c, ' as DATE'), cast(j as DATE) from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:4994
select concat('From JSON col ',c, ' as DATE'), cast(j as DATE) from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:4995
select concat('From JSON col ',c, ' as DATE'), cast(j as DATE) from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:4996
select concat('From JSON col ',c, ' as DATE'), cast(j as DATE) from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:4998
select concat('From JSON col ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:4999
select concat('From JSON col ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:5000
select concat('From JSON col ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:5001
select concat('From JSON col ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:5002
select concat('From JSON col ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:5003
select concat('From JSON col ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:5004
select concat('From JSON col ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:5005
select concat('From JSON col ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:5006
select concat('From JSON col ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:5007
select concat('From JSON col ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:5008
select concat('From JSON col ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:5009
select concat('From JSON col ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:5010
select concat('From JSON col ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:5011
select concat('From JSON col ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:5013
select concat('From JSON col ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:5014
select concat('From JSON col ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:5015
select concat('From JSON col ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:5016
select concat('From JSON col ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:5017
select concat('From JSON col ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:5018
select concat('From JSON col ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:5019
select concat('From JSON col ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:5020
select concat('From JSON col ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:5021
select concat('From JSON col ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:5022
select concat('From JSON col ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:5023
select concat('From JSON col ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:5024
select concat('From JSON col ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:5025
select concat('From JSON col ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:5026
select concat('From JSON col ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:5028
select concat('From JSON col ',c, ' as TIME'), cast(j as TIME) from t;
--#
-- source: suite/json/t/json_conversions.test:5030
select concat('From JSON col ',c, ' as DECIMAL(5,2)'), cast(j as DECIMAL(5,2)) from t;
--#
-- source: suite/json/t/json_conversions.test:5032
select concat('From JSON col ',c, ' as UNSIGNED'), cast(j as UNSIGNED) from t;
--#
-- source: suite/json/t/json_conversions.test:5034
select concat('From JSON col ',c, ' as SIGNED'), cast(j as SIGNED) from t;
--#
-- source: suite/json/t/json_conversions.test:5040
select concat('From JSON func ',c, ' as BINARY(35)'), replace(cast(json_extract(j, '$') as BINARY(35)), '\0', '') from t;
--#
-- source: suite/json/t/json_conversions.test:5042
select concat('From JSON func ',c, ' as CHAR(35))'), cast(json_extract(j, '$') as CHAR(35)) from t;
--#
-- source: suite/json/t/json_conversions.test:5044
select concat('From JSON func ',c, ' as DATE'), cast(json_extract(j, '$') as DATE) from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:5045
select concat('From JSON func ',c, ' as DATE'), cast(json_extract(j, '$') as DATE) from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:5046
select concat('From JSON func ',c, ' as DATE'), cast(json_extract(j, '$') as DATE) from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:5047
select concat('From JSON func ',c, ' as DATE'), cast(json_extract(j, '$') as DATE) from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:5048
select concat('From JSON func ',c, ' as DATE'), cast(json_extract(j, '$') as DATE) from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:5049
select concat('From JSON func ',c, ' as DATE'), cast(json_extract(j, '$') as DATE) from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:5050
select concat('From JSON func ',c, ' as DATE'), cast(json_extract(j, '$') as DATE) from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:5051
select concat('From JSON func ',c, ' as DATE'), cast(json_extract(j, '$') as DATE) from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:5052
select concat('From JSON func ',c, ' as DATE'), cast(json_extract(j, '$') as DATE) from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:5053
select concat('From JSON func ',c, ' as DATE'), cast(json_extract(j, '$') as DATE) from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:5054
select concat('From JSON func ',c, ' as DATE'), cast(json_extract(j, '$') as DATE) from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:5055
select concat('From JSON func ',c, ' as DATE'), cast(json_extract(j, '$') as DATE) from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:5056
select concat('From JSON func ',c, ' as DATE'), cast(json_extract(j, '$') as DATE) from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:5057
select concat('From JSON func ',c, ' as DATE'), cast(json_extract(j, '$') as DATE) from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:5059
select concat('From JSON func ',c, ' as DATE'), cast(json_extract(j, '$') as DATE) from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:5060
select concat('From JSON func ',c, ' as DATE'), cast(json_extract(j, '$') as DATE) from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:5061
select concat('From JSON func ',c, ' as DATE'), cast(json_extract(j, '$') as DATE) from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:5062
select concat('From JSON func ',c, ' as DATE'), cast(json_extract(j, '$') as DATE) from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:5063
select concat('From JSON func ',c, ' as DATE'), cast(json_extract(j, '$') as DATE) from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:5064
select concat('From JSON func ',c, ' as DATE'), cast(json_extract(j, '$') as DATE) from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:5065
select concat('From JSON func ',c, ' as DATE'), cast(json_extract(j, '$') as DATE) from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:5066
select concat('From JSON func ',c, ' as DATE'), cast(json_extract(j, '$') as DATE) from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:5067
select concat('From JSON func ',c, ' as DATE'), cast(json_extract(j, '$') as DATE) from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:5068
select concat('From JSON func ',c, ' as DATE'), cast(json_extract(j, '$') as DATE) from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:5069
select concat('From JSON func ',c, ' as DATE'), cast(json_extract(j, '$') as DATE) from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:5070
select concat('From JSON func ',c, ' as DATE'), cast(json_extract(j, '$') as DATE) from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:5071
select concat('From JSON func ',c, ' as DATE'), cast(json_extract(j, '$') as DATE) from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:5072
select concat('From JSON func ',c, ' as DATE'), cast(json_extract(j, '$') as DATE) from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:5075
select concat('From JSON func ',c, ' as DATETIME'), cast(json_extract(j, '$') as DATETIME) from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:5076
select concat('From JSON func ',c, ' as DATETIME'), cast(json_extract(j, '$') as DATETIME) from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:5077
select concat('From JSON func ',c, ' as DATETIME'), cast(json_extract(j, '$') as DATETIME) from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:5078
select concat('From JSON func ',c, ' as DATETIME'), cast(json_extract(j, '$') as DATETIME) from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:5079
select concat('From JSON func ',c, ' as DATETIME'), cast(json_extract(j, '$') as DATETIME) from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:5080
select concat('From JSON func ',c, ' as DATETIME'), cast(json_extract(j, '$') as DATETIME) from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:5081
select concat('From JSON func ',c, ' as DATETIME'), cast(json_extract(j, '$') as DATETIME) from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:5082
select concat('From JSON func ',c, ' as DATETIME'), cast(json_extract(j, '$') as DATETIME) from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:5083
select concat('From JSON func ',c, ' as DATETIME'), cast(json_extract(j, '$') as DATETIME) from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:5084
select concat('From JSON func ',c, ' as DATETIME'), cast(json_extract(j, '$') as DATETIME) from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:5085
select concat('From JSON func ',c, ' as DATETIME'), cast(json_extract(j, '$') as DATETIME) from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:5086
select concat('From JSON func ',c, ' as DATETIME'), cast(json_extract(j, '$') as DATETIME) from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:5087
select concat('From JSON func ',c, ' as DATETIME'), cast(json_extract(j, '$') as DATETIME) from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:5088
select concat('From JSON func ',c, ' as DATETIME'), cast(json_extract(j, '$') as DATETIME) from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:5090
select concat('From JSON func ',c, ' as DATETIME'), cast(json_extract(j, '$') as DATETIME) from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:5091
select concat('From JSON func ',c, ' as DATETIME'), cast(json_extract(j, '$') as DATETIME) from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:5092
select concat('From JSON func ',c, ' as DATETIME'), cast(json_extract(j, '$') as DATETIME) from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:5093
select concat('From JSON func ',c, ' as DATETIME'), cast(json_extract(j, '$') as DATETIME) from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:5094
select concat('From JSON func ',c, ' as DATETIME'), cast(json_extract(j, '$') as DATETIME) from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:5095
select concat('From JSON func ',c, ' as DATETIME'), cast(json_extract(j, '$') as DATETIME) from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:5096
select concat('From JSON func ',c, ' as DATETIME'), cast(json_extract(j, '$') as DATETIME) from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:5097
select concat('From JSON func ',c, ' as DATETIME'), cast(json_extract(j, '$') as DATETIME) from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:5098
select concat('From JSON func ',c, ' as DATETIME'), cast(json_extract(j, '$') as DATETIME) from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:5099
select concat('From JSON func ',c, ' as DATETIME'), cast(json_extract(j, '$') as DATETIME) from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:5100
select concat('From JSON func ',c, ' as DATETIME'), cast(json_extract(j, '$') as DATETIME) from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:5101
select concat('From JSON func ',c, ' as DATETIME'), cast(json_extract(j, '$') as DATETIME) from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:5102
select concat('From JSON func ',c, ' as DATETIME'), cast(json_extract(j, '$') as DATETIME) from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:5103
select concat('From JSON func ',c, ' as DATETIME'), cast(json_extract(j, '$') as DATETIME) from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:5105
select concat('From JSON func ',c, ' as TIME'), cast(json_extract(j, '$') as TIME) from t;
--#
-- source: suite/json/t/json_conversions.test:5107
select concat('From JSON func ',c, ' as DECIMAL(5,2)'), cast(json_extract(j, '$') as DECIMAL(5,2)) from t;
--#
-- source: suite/json/t/json_conversions.test:5109
select concat('From JSON func ',c, ' as UNSIGNED'), cast(json_extract(j, '$') as UNSIGNED) from t;
--#
-- source: suite/json/t/json_conversions.test:5111
select concat('From JSON func ',c, ' as SIGNED'), cast(json_extract(j, '$') as SIGNED) from t;
--#
-- source: suite/json/t/json_conversions.test:5117
select concat('From JSON subselect ',c, ' as BINARY(35)'), replace(cast((select j from t where c='null') as BINARY(35)), '\0', '') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:5118
select concat('From JSON subselect ',c, ' as BINARY(35)'), replace(cast((select j from t where c='bool') as BINARY(35)), '\0', '') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:5119
select concat('From JSON subselect ',c, ' as BINARY(35)'), replace(cast((select j from t where c='uint') as BINARY(35)), '\0', '') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:5120
select concat('From JSON subselect ',c, ' as BINARY(35)'), replace(cast((select j from t where c='int') as BINARY(35)), '\0', '') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:5121
select concat('From JSON subselect ',c, ' as BINARY(35)'), replace(cast((select j from t where c='double') as BINARY(35)), '\0', '') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:5122
select concat('From JSON subselect ',c, ' as BINARY(35)'), replace(cast((select j from t where c='stringany') as BINARY(35)), '\0', '') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:5123
select concat('From JSON subselect ',c, ' as BINARY(35)'), replace(cast((select j from t where c='stringint') as BINARY(35)), '\0', '') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:5124
select concat('From JSON subselect ',c, ' as BINARY(35)'), replace(cast((select j from t where c='stringdecimal') as BINARY(35)), '\0', '') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:5125
select concat('From JSON subselect ',c, ' as BINARY(35)'), replace(cast((select j from t where c='object') as BINARY(35)), '\0', '') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:5126
select concat('From JSON subselect ',c, ' as BINARY(35)'), replace(cast((select j from t where c='array') as BINARY(35)), '\0', '') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:5127
select concat('From JSON subselect ',c, ' as BINARY(35)'), replace(cast((select j from t where c='opaque_mysql_type_decimal') as BINARY(35)), '\0', '') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:5128
select concat('From JSON subselect ',c, ' as BINARY(35)'), replace(cast((select j from t where c='opaque_mysql_type_set') as BINARY(35)), '\0', '') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:5129
select concat('From JSON subselect ',c, ' as BINARY(35)'), replace(cast((select j from t where c='opaque_mysql_type_enum') as BINARY(35)), '\0', '') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:5130
select concat('From JSON subselect ',c, ' as BINARY(35)'), replace(cast((select j from t where c='opaque_mysql_type_date') as BINARY(35)), '\0', '') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:5131
select concat('From JSON subselect ',c, ' as BINARY(35)'), replace(cast((select j from t where c='opaque_mysql_type_time') as BINARY(35)), '\0', '') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:5132
select concat('From JSON subselect ',c, ' as BINARY(35)'), replace(cast((select j from t where c='opaque_mysql_type_datetime') as BINARY(35)), '\0', '') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:5133
select concat('From JSON subselect ',c, ' as BINARY(35)'), replace(cast((select j from t where c='opaque_mysql_type_geom') as BINARY(35)), '\0', '') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:5134
select concat('From JSON subselect ',c, ' as BINARY(35)'), replace(cast((select j from t where c='opaque_mysql_type_bit') as BINARY(35)), '\0', '') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:5135
select concat('From JSON subselect ',c, ' as BINARY(35)'), replace(cast((select j from t where c='opaque_mysql_type_year') as BINARY(35)), '\0', '') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:5136
select concat('From JSON subselect ',c, ' as BINARY(35)'), replace(cast((select j from t where c='opaque_mysql_type_blob') as BINARY(35)), '\0', '') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:5137
select concat('From JSON subselect ',c, ' as BINARY(35)'), replace(cast((select j from t where c='opaque_mysql_type_longblob') as BINARY(35)), '\0', '') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:5138
select concat('From JSON subselect ',c, ' as BINARY(35)'), replace(cast((select j from t where c='opaque_mysql_type_mediumblob') as BINARY(35)), '\0', '') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:5139
select concat('From JSON subselect ',c, ' as BINARY(35)'), replace(cast((select j from t where c='opaque_mysql_type_tinyblob') as BINARY(35)), '\0', '') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:5140
select concat('From JSON subselect ',c, ' as BINARY(35)'), replace(cast((select j from t where c='opaque_mysql_type_varbinary') as BINARY(35)), '\0', '') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:5141
select concat('From JSON subselect ',c, ' as BINARY(35)'), replace(cast((select j from t where c='opaque_mysql_type_binary') as BINARY(35)), '\0', '') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:5142
select concat('From JSON subselect ',c, ' as BINARY(35)'), replace(cast((select j from t where c='opaque_mysql_type_varchar') as BINARY(35)), '\0', '') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:5143
select concat('From JSON subselect ',c, ' as BINARY(35)'), replace(cast((select j from t where c='opaque_mysql_type_string') as BINARY(35)), '\0', '') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:5144
select concat('From JSON subselect ',c, ' as BINARY(35)'), replace(cast((select j from t where c='opaque_mysql_type_var_string') as BINARY(35)), '\0', '') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:5146
select concat('From JSON subselect ',c, ' as CHAR(35))'), cast((select j from t where c='null') as CHAR(35)) from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:5147
select concat('From JSON subselect ',c, ' as CHAR(35))'), cast((select j from t where c='bool') as CHAR(35)) from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:5148
select concat('From JSON subselect ',c, ' as CHAR(35))'), cast((select j from t where c='uint') as CHAR(35)) from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:5149
select concat('From JSON subselect ',c, ' as CHAR(35))'), cast((select j from t where c='int') as CHAR(35)) from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:5150
select concat('From JSON subselect ',c, ' as CHAR(35))'), cast((select j from t where c='double') as CHAR(35)) from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:5151
select concat('From JSON subselect ',c, ' as CHAR(35))'), cast((select j from t where c='stringany') as CHAR(35)) from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:5152
select concat('From JSON subselect ',c, ' as CHAR(35))'), cast((select j from t where c='stringint') as CHAR(35)) from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:5153
select concat('From JSON subselect ',c, ' as CHAR(35))'), cast((select j from t where c='stringdecimal') as CHAR(35)) from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:5154
select concat('From JSON subselect ',c, ' as CHAR(35))'), cast((select j from t where c='object') as CHAR(35)) from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:5155
select concat('From JSON subselect ',c, ' as CHAR(35))'), cast((select j from t where c='array') as CHAR(35)) from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:5156
select concat('From JSON subselect ',c, ' as CHAR(35))'), cast((select j from t where c='opaque_mysql_type_decimal') as CHAR(35)) from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:5157
select concat('From JSON subselect ',c, ' as CHAR(35))'), cast((select j from t where c='opaque_mysql_type_set') as CHAR(35)) from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:5158
select concat('From JSON subselect ',c, ' as CHAR(35))'), cast((select j from t where c='opaque_mysql_type_enum') as CHAR(35)) from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:5159
select concat('From JSON subselect ',c, ' as CHAR(35))'), cast((select j from t where c='opaque_mysql_type_date') as CHAR(35)) from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:5160
select concat('From JSON subselect ',c, ' as CHAR(35))'), cast((select j from t where c='opaque_mysql_type_time') as CHAR(35)) from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:5161
select concat('From JSON subselect ',c, ' as CHAR(35))'), cast((select j from t where c='opaque_mysql_type_datetime') as CHAR(35)) from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:5162
select concat('From JSON subselect ',c, ' as CHAR(35))'), cast((select j from t where c='opaque_mysql_type_geom') as CHAR(35)) from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:5163
select concat('From JSON subselect ',c, ' as CHAR(35))'), cast((select j from t where c='opaque_mysql_type_bit') as CHAR(35)) from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:5164
select concat('From JSON subselect ',c, ' as CHAR(35))'), cast((select j from t where c='opaque_mysql_type_year') as CHAR(35)) from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:5165
select concat('From JSON subselect ',c, ' as CHAR(35))'), cast(j as CHAR(35)) from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:5166
select concat('From JSON subselect ',c, ' as CHAR(35))'), cast((select j from t where c='opaque_mysql_type_blob') as CHAR(35)) from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:5167
select concat('From JSON subselect ',c, ' as CHAR(35))'), cast(j as CHAR(35)) from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:5168
select concat('From JSON subselect ',c, ' as CHAR(35))'), cast((select j from t where c='opaque_mysql_type_mediumblob') as CHAR(35)) from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:5169
select concat('From JSON subselect ',c, ' as CHAR(35))'), cast(j as CHAR(35)) from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:5170
select concat('From JSON subselect ',c, ' as CHAR(35))'), cast((select j from t where c='opaque_mysql_type_varbinary') as CHAR(35)) from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:5171
select concat('From JSON subselect ',c, ' as CHAR(35))'), cast(j as CHAR(35)) from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:5172
select concat('From JSON subselect ',c, ' as CHAR(35))'), cast((select j from t where c='opaque_mysql_type_varchar') as CHAR(35)) from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:5173
select concat('From JSON subselect ',c, ' as CHAR(35))'), cast(j as CHAR(35)) from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:5174
select concat('From JSON subselect ',c, ' as CHAR(35))'), cast((select j from t where c='opaque_mysql_type_var_string') as CHAR(35)) from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:5176
select concat('From JSON subselect ',c, ' as DATE'), cast((select j from t where c='null') as DATE) from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:5177
select concat('From JSON subselect ',c, ' as DATE'), cast(j as DATE) from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:5178
select concat('From JSON subselect ',c, ' as DATE'), cast((select j from t where c='uint') as DATE) from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:5179
select concat('From JSON subselect ',c, ' as DATE'), cast(j as DATE) from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:5180
select concat('From JSON subselect ',c, ' as DATE'), cast((select j from t where c='double') as DATE) from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:5181
select concat('From JSON subselect ',c, ' as DATE'), cast(j as DATE) from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:5182
select concat('From JSON subselect ',c, ' as DATE'), cast((select j from t where c='stringint') as DATE) from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:5183
select concat('From JSON subselect ',c, ' as DATE'), cast(j as DATE) from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:5184
select concat('From JSON subselect ',c, ' as DATE'), cast((select j from t where c='object') as DATE) from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:5185
select concat('From JSON subselect ',c, ' as DATE'), cast(j as DATE) from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:5186
select concat('From JSON subselect ',c, ' as DATE'), cast((select j from t where c='opaque_mysql_type_decimal') as DATE) from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:5187
select concat('From JSON subselect ',c, ' as DATE'), cast(j as DATE) from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:5188
select concat('From JSON subselect ',c, ' as DATE'), cast((select j from t where c='opaque_mysql_type_enum') as DATE) from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:5189
select concat('From JSON subselect ',c, ' as DATE'), cast(j as DATE) from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:5191
select concat('From JSON subselect ',c, ' as DATE'), cast((select j from t where c='opaque_mysql_type_time') as DATE) from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:5192
select concat('From JSON subselect ',c, ' as DATE'), cast(j as DATE) from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:5193
select concat('From JSON subselect ',c, ' as DATE'), cast((select j from t where c='opaque_mysql_type_geom') as DATE) from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:5194
select concat('From JSON subselect ',c, ' as DATE'), cast(j as DATE) from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:5195
select concat('From JSON subselect ',c, ' as DATE'), cast((select j from t where c='opaque_mysql_type_year') as DATE) from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:5196
select concat('From JSON subselect ',c, ' as DATE'), cast((select j from t where c='opaque_mysql_type_blob') as DATE) from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:5197
select concat('From JSON subselect ',c, ' as DATE'), cast((select j from t where c='opaque_mysql_type_longblob') as DATE) from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:5198
select concat('From JSON subselect ',c, ' as DATE'), cast((select j from t where c='opaque_mysql_type_mediumblob') as DATE) from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:5199
select concat('From JSON subselect ',c, ' as DATE'), cast((select j from t where c='opaque_mysql_type_tinyblob') as DATE) from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:5200
select concat('From JSON subselect ',c, ' as DATE'), cast((select j from t where c='opaque_mysql_type_varbinary') as DATE) from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:5201
select concat('From JSON subselect ',c, ' as DATE'), cast((select j from t where c='opaque_mysql_type_binary') as DATE) from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:5202
select concat('From JSON subselect ',c, ' as DATE'), cast((select j from t where c='opaque_mysql_type_varchar') as DATE) from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:5203
select concat('From JSON subselect ',c, ' as DATE'), cast((select j from t where c='opaque_mysql_type_string') as DATE) from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:5204
select concat('From JSON subselect ',c, ' as DATE'), cast((select j from t where c='opaque_mysql_type_var_string') as DATE) from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:5207
select concat('From JSON subselect ',c, ' as DATETIME'), cast((select j from t where c='null') as DATETIME) from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:5208
select concat('From JSON subselect ',c, ' as DATETIME'), cast((select j from t where c='bool') as DATETIME) from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:5209
select concat('From JSON subselect ',c, ' as DATETIME'), cast((select j from t where c='uint') as DATETIME) from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:5210
select concat('From JSON subselect ',c, ' as DATETIME'), cast((select j from t where c='int') as DATETIME) from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:5211
select concat('From JSON subselect ',c, ' as DATETIME'), cast((select j from t where c='double') as DATETIME) from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:5212
select concat('From JSON subselect ',c, ' as DATETIME'), cast((select j from t where c='stringany') as DATETIME) from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:5213
select concat('From JSON subselect ',c, ' as DATETIME'), cast((select j from t where c='stringint') as DATETIME) from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:5214
select concat('From JSON subselect ',c, ' as DATETIME'), cast((select j from t where c='stringdecimal') as DATETIME) from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:5215
select concat('From JSON subselect ',c, ' as DATETIME'), cast((select j from t where c='object') as DATETIME) from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:5216
select concat('From JSON subselect ',c, ' as DATETIME'), cast((select j from t where c='array') as DATETIME) from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:5217
select concat('From JSON subselect ',c, ' as DATETIME'), cast((select j from t where c='opaque_mysql_type_decimal') as DATETIME) from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:5218
select concat('From JSON subselect ',c, ' as DATETIME'), cast((select j from t where c='opaque_mysql_type_set') as DATETIME) from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:5219
select concat('From JSON subselect ',c, ' as DATETIME'), cast((select j from t where c='opaque_mysql_type_enum') as DATETIME) from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:5220
select concat('From JSON subselect ',c, ' as DATETIME'), cast((select j from t where c='opaque_mysql_type_date') as DATETIME) from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:5222
select concat('From JSON subselect ',c, ' as DATETIME'), cast((select j from t where c='opaque_mysql_type_time') as DATETIME) from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:5223
select concat('From JSON subselect ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:5224
select concat('From JSON subselect ',c, ' as DATETIME'), cast((select j from t where c='opaque_mysql_type_geom') as DATETIME) from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:5225
select concat('From JSON subselect ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:5226
select concat('From JSON subselect ',c, ' as DATETIME'), cast((select j from t where c='opaque_mysql_type_year') as DATETIME) from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:5227
select concat('From JSON subselect ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:5228
select concat('From JSON subselect ',c, ' as DATETIME'), cast((select j from t where c='opaque_mysql_type_blob') as DATETIME) from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:5229
select concat('From JSON subselect ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:5230
select concat('From JSON subselect ',c, ' as DATETIME'), cast((select j from t where c='opaque_mysql_type_mediumblob') as DATETIME) from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:5231
select concat('From JSON subselect ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:5232
select concat('From JSON subselect ',c, ' as DATETIME'), cast((select j from t where c='opaque_mysql_type_varbinary') as DATETIME) from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:5233
select concat('From JSON subselect ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:5234
select concat('From JSON subselect ',c, ' as DATETIME'), cast((select j from t where c='opaque_mysql_type_varchar') as DATETIME) from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:5235
select concat('From JSON subselect ',c, ' as DATETIME'), cast(j as DATETIME) from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:5236
select concat('From JSON subselect ',c, ' as DATETIME'), cast((select j from t where c='opaque_mysql_type_var_string') as DATETIME) from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:5238
select concat('From JSON subselect ',c, ' as TIME'), cast((select j from t where c='null') as TIME) from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:5239
select concat('From JSON subselect ',c, ' as TIME'), cast(j as TIME) from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:5240
select concat('From JSON subselect ',c, ' as TIME'), cast((select j from t where c='uint') as TIME) from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:5241
select concat('From JSON subselect ',c, ' as TIME'), cast(j as TIME) from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:5242
select concat('From JSON subselect ',c, ' as TIME'), cast((select j from t where c='double') as TIME) from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:5243
select concat('From JSON subselect ',c, ' as TIME'), cast(j as TIME) from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:5244
select concat('From JSON subselect ',c, ' as TIME'), cast((select j from t where c='stringint') as TIME) from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:5245
select concat('From JSON subselect ',c, ' as TIME'), cast(j as TIME) from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:5246
select concat('From JSON subselect ',c, ' as TIME'), cast((select j from t where c='object') as TIME) from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:5247
select concat('From JSON subselect ',c, ' as TIME'), cast(j as TIME) from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:5248
select concat('From JSON subselect ',c, ' as TIME'), cast((select j from t where c='opaque_mysql_type_decimal') as TIME) from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:5249
select concat('From JSON subselect ',c, ' as TIME'), cast(j as TIME) from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:5250
select concat('From JSON subselect ',c, ' as TIME'), cast((select j from t where c='opaque_mysql_type_enum') as TIME) from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:5251
select concat('From JSON subselect ',c, ' as TIME'), cast(j as TIME) from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:5252
select concat('From JSON subselect ',c, ' as TIME'), cast((select j from t where c='opaque_mysql_type_time') as TIME) from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:5253
select concat('From JSON subselect ',c, ' as TIME'), cast(j as TIME) from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:5254
select concat('From JSON subselect ',c, ' as TIME'), cast((select j from t where c='opaque_mysql_type_geom') as TIME) from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:5255
select concat('From JSON subselect ',c, ' as TIME'), cast(j as TIME) from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:5256
select concat('From JSON subselect ',c, ' as TIME'), cast((select j from t where c='opaque_mysql_type_year') as TIME) from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:5257
select concat('From JSON subselect ',c, ' as TIME'), cast(j as TIME) from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:5258
select concat('From JSON subselect ',c, ' as TIME'), cast((select j from t where c='opaque_mysql_type_blob') as TIME) from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:5259
select concat('From JSON subselect ',c, ' as TIME'), cast(j as TIME) from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:5260
select concat('From JSON subselect ',c, ' as TIME'), cast((select j from t where c='opaque_mysql_type_mediumblob') as TIME) from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:5261
select concat('From JSON subselect ',c, ' as TIME'), cast(j as TIME) from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:5262
select concat('From JSON subselect ',c, ' as TIME'), cast((select j from t where c='opaque_mysql_type_varbinary') as TIME) from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:5263
select concat('From JSON subselect ',c, ' as TIME'), cast(j as TIME) from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:5264
select concat('From JSON subselect ',c, ' as TIME'), cast((select j from t where c='opaque_mysql_type_varchar') as TIME) from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:5265
select concat('From JSON subselect ',c, ' as TIME'), cast(j as TIME) from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:5266
select concat('From JSON subselect ',c, ' as TIME'), cast((select j from t where c='opaque_mysql_type_var_string') as TIME) from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:5268
select concat('From JSON subselect ',c, ' as DECIMAL(5,2)'), cast((select j from t where c='null') as DECIMAL(5,2)) from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:5269
select concat('From JSON subselect ',c, ' as DECIMAL(5,2)'), cast(j as DECIMAL(5,2)) from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:5270
select concat('From JSON subselect ',c, ' as DECIMAL(5,2)'), cast((select j from t where c='uint') as DECIMAL(5,2)) from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:5271
select concat('From JSON subselect ',c, ' as DECIMAL(5,2)'), cast(j as DECIMAL(5,2)) from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:5272
select concat('From JSON subselect ',c, ' as DECIMAL(5,2)'), cast((select j from t where c='double') as DECIMAL(5,2)) from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:5273
select concat('From JSON subselect ',c, ' as DECIMAL(5,2)'), cast(j as DECIMAL(5,2)) from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:5274
select concat('From JSON subselect ',c, ' as DECIMAL(5,2)'), cast((select j from t where c='stringint') as DECIMAL(5,2)) from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:5275
select concat('From JSON subselect ',c, ' as DECIMAL(5,2)'), cast(j as DECIMAL(5,2)) from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:5276
select concat('From JSON subselect ',c, ' as DECIMAL(5,2)'), cast((select j from t where c='object') as DECIMAL(5,2)) from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:5277
select concat('From JSON subselect ',c, ' as DECIMAL(5,2)'), cast(j as DECIMAL(5,2)) from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:5278
select concat('From JSON subselect ',c, ' as DECIMAL(5,2)'), cast((select j from t where c='opaque_mysql_type_decimal') as DECIMAL(5,2)) from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:5279
select concat('From JSON subselect ',c, ' as DECIMAL(5,2)'), cast(j as DECIMAL(5,2)) from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:5280
select concat('From JSON subselect ',c, ' as DECIMAL(5,2)'), cast((select j from t where c='opaque_mysql_type_enum') as DECIMAL(5,2)) from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:5281
select concat('From JSON subselect ',c, ' as DECIMAL(5,2)'), cast(j as DECIMAL(5,2)) from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:5282
select concat('From JSON subselect ',c, ' as DECIMAL(5,2)'), cast((select j from t where c='opaque_mysql_type_time') as DECIMAL(5,2)) from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:5283
select concat('From JSON subselect ',c, ' as DECIMAL(5,2)'), cast(j as DECIMAL(5,2)) from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:5284
select concat('From JSON subselect ',c, ' as DECIMAL(5,2)'), cast((select j from t where c='opaque_mysql_type_geom') as DECIMAL(5,2)) from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:5285
select concat('From JSON subselect ',c, ' as DECIMAL(5,2)'), cast(j as DECIMAL(5,2)) from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:5286
select concat('From JSON subselect ',c, ' as DECIMAL(5,2)'), cast((select j from t where c='opaque_mysql_type_year') as DECIMAL(5,2)) from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:5287
select concat('From JSON subselect ',c, ' as DECIMAL(5,2)'), cast(j as DECIMAL(5,2)) from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:5288
select concat('From JSON subselect ',c, ' as DECIMAL(5,2)'), cast((select j from t where c='opaque_mysql_type_blob') as DECIMAL(5,2)) from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:5289
select concat('From JSON subselect ',c, ' as DECIMAL(5,2)'), cast(j as DECIMAL(5,2)) from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:5290
select concat('From JSON subselect ',c, ' as DECIMAL(5,2)'), cast((select j from t where c='opaque_mysql_type_mediumblob') as DECIMAL(5,2)) from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:5291
select concat('From JSON subselect ',c, ' as DECIMAL(5,2)'), cast(j as DECIMAL(5,2)) from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:5292
select concat('From JSON subselect ',c, ' as DECIMAL(5,2)'), cast((select j from t where c='opaque_mysql_type_varbinary') as DECIMAL(5,2)) from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:5293
select concat('From JSON subselect ',c, ' as DECIMAL(5,2)'), cast(j as DECIMAL(5,2)) from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:5294
select concat('From JSON subselect ',c, ' as DECIMAL(5,2)'), cast((select j from t where c='opaque_mysql_type_varchar') as DECIMAL(5,2)) from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:5295
select concat('From JSON subselect ',c, ' as DECIMAL(5,2)'), cast(j as DECIMAL(5,2)) from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:5296
select concat('From JSON subselect ',c, ' as DECIMAL(5,2)'), cast((select j from t where c='opaque_mysql_type_var_string') as DECIMAL(5,2)) from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:5298
select concat('From JSON subselect ',c, ' as UNSIGNED'), cast((select j from t where c='null') as UNSIGNED) from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:5299
select concat('From JSON subselect ',c, ' as UNSIGNED'), cast(j as UNSIGNED) from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:5300
select concat('From JSON subselect ',c, ' as UNSIGNED'), cast((select j from t where c='uint') as UNSIGNED) from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:5301
select concat('From JSON subselect ',c, ' as UNSIGNED'), cast(j as UNSIGNED) from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:5302
select concat('From JSON subselect ',c, ' as UNSIGNED'), cast((select j from t where c='double') as UNSIGNED) from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:5303
select concat('From JSON subselect ',c, ' as UNSIGNED'), cast(j as UNSIGNED) from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:5304
select concat('From JSON subselect ',c, ' as UNSIGNED'), cast((select j from t where c='stringint') as UNSIGNED) from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:5305
select concat('From JSON subselect ',c, ' as UNSIGNED'), cast(j as UNSIGNED) from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:5306
select concat('From JSON subselect ',c, ' as UNSIGNED'), cast((select j from t where c='object') as UNSIGNED) from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:5307
select concat('From JSON subselect ',c, ' as UNSIGNED'), cast(j as UNSIGNED) from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:5308
select concat('From JSON subselect ',c, ' as UNSIGNED'), cast((select j from t where c='opaque_mysql_type_decimal') as UNSIGNED) from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:5309
select concat('From JSON subselect ',c, ' as UNSIGNED'), cast(j as UNSIGNED) from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:5310
select concat('From JSON subselect ',c, ' as UNSIGNED'), cast((select j from t where c='opaque_mysql_type_enum') as UNSIGNED) from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:5311
select concat('From JSON subselect ',c, ' as UNSIGNED'), cast(j as UNSIGNED) from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:5312
select concat('From JSON subselect ',c, ' as UNSIGNED'), cast((select j from t where c='opaque_mysql_type_time') as UNSIGNED) from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:5313
select concat('From JSON subselect ',c, ' as UNSIGNED'), cast(j as UNSIGNED) from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:5314
select concat('From JSON subselect ',c, ' as UNSIGNED'), cast((select j from t where c='opaque_mysql_type_geom') as UNSIGNED) from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:5315
select concat('From JSON subselect ',c, ' as UNSIGNED'), cast(j as UNSIGNED) from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:5316
select concat('From JSON subselect ',c, ' as UNSIGNED'), cast((select j from t where c='opaque_mysql_type_year') as UNSIGNED) from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:5317
select concat('From JSON subselect ',c, ' as UNSIGNED'), cast(j as UNSIGNED) from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:5318
select concat('From JSON subselect ',c, ' as UNSIGNED'), cast((select j from t where c='opaque_mysql_type_blob') as UNSIGNED) from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:5319
select concat('From JSON subselect ',c, ' as UNSIGNED'), cast(j as UNSIGNED) from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:5320
select concat('From JSON subselect ',c, ' as UNSIGNED'), cast((select j from t where c='opaque_mysql_type_mediumblob') as UNSIGNED) from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:5321
select concat('From JSON subselect ',c, ' as UNSIGNED'), cast(j as UNSIGNED) from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:5322
select concat('From JSON subselect ',c, ' as UNSIGNED'), cast((select j from t where c='opaque_mysql_type_varbinary') as UNSIGNED) from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:5323
select concat('From JSON subselect ',c, ' as UNSIGNED'), cast(j as UNSIGNED) from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:5324
select concat('From JSON subselect ',c, ' as UNSIGNED'), cast((select j from t where c='opaque_mysql_type_varchar') as UNSIGNED) from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:5325
select concat('From JSON subselect ',c, ' as UNSIGNED'), cast(j as UNSIGNED) from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:5326
select concat('From JSON subselect ',c, ' as UNSIGNED'), cast((select j from t where c='opaque_mysql_type_var_string') as UNSIGNED) from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:5328
select concat('From JSON subselect ',c, ' as SIGNED'), cast((select j from t where c='null') as SIGNED) from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:5329
select concat('From JSON subselect ',c, ' as SIGNED'), cast(j as SIGNED) from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:5330
select concat('From JSON subselect ',c, ' as SIGNED'), cast((select j from t where c='uint') as SIGNED) from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:5331
select concat('From JSON subselect ',c, ' as SIGNED'), cast(j as SIGNED) from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:5332
select concat('From JSON subselect ',c, ' as SIGNED'), cast((select j from t where c='double') as SIGNED) from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:5333
select concat('From JSON subselect ',c, ' as SIGNED'), cast(j as SIGNED) from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:5334
select concat('From JSON subselect ',c, ' as SIGNED'), cast((select j from t where c='stringint') as SIGNED) from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:5335
select concat('From JSON subselect ',c, ' as SIGNED'), cast(j as SIGNED) from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:5336
select concat('From JSON subselect ',c, ' as SIGNED'), cast((select j from t where c='object') as SIGNED) from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:5337
select concat('From JSON subselect ',c, ' as SIGNED'), cast(j as SIGNED) from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:5338
select concat('From JSON subselect ',c, ' as SIGNED'), cast((select j from t where c='opaque_mysql_type_decimal') as SIGNED) from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:5339
select concat('From JSON subselect ',c, ' as SIGNED'), cast(j as SIGNED) from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:5340
select concat('From JSON subselect ',c, ' as SIGNED'), cast((select j from t where c='opaque_mysql_type_enum') as SIGNED) from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:5341
select concat('From JSON subselect ',c, ' as SIGNED'), cast(j as SIGNED) from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:5342
select concat('From JSON subselect ',c, ' as SIGNED'), cast((select j from t where c='opaque_mysql_type_time') as SIGNED) from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:5343
select concat('From JSON subselect ',c, ' as SIGNED'), cast(j as SIGNED) from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:5344
select concat('From JSON subselect ',c, ' as SIGNED'), cast((select j from t where c='opaque_mysql_type_geom') as SIGNED) from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:5345
select concat('From JSON subselect ',c, ' as SIGNED'), cast(j as SIGNED) from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:5346
select concat('From JSON subselect ',c, ' as SIGNED'), cast((select j from t where c='opaque_mysql_type_year') as SIGNED) from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:5347
select concat('From JSON subselect ',c, ' as SIGNED'), cast(j as SIGNED) from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:5348
select concat('From JSON subselect ',c, ' as SIGNED'), cast((select j from t where c='opaque_mysql_type_blob') as SIGNED) from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:5349
select concat('From JSON subselect ',c, ' as SIGNED'), cast(j as SIGNED) from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:5350
select concat('From JSON subselect ',c, ' as SIGNED'), cast((select j from t where c='opaque_mysql_type_mediumblob') as SIGNED) from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:5351
select concat('From JSON subselect ',c, ' as SIGNED'), cast(j as SIGNED) from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:5352
select concat('From JSON subselect ',c, ' as SIGNED'), cast((select j from t where c='opaque_mysql_type_varbinary') as SIGNED) from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:5353
select concat('From JSON subselect ',c, ' as SIGNED'), cast(j as SIGNED) from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:5354
select concat('From JSON subselect ',c, ' as SIGNED'), cast((select j from t where c='opaque_mysql_type_varchar') as SIGNED) from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:5355
select concat('From JSON subselect ',c, ' as SIGNED'), cast(j as SIGNED) from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:5356
select concat('From JSON subselect ',c, ' as SIGNED'), cast((select j from t where c='opaque_mysql_type_var_string') as SIGNED) from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:5364
create table t_bit select DISTINCT(_bit) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5365
create table t_tin select DISTINCT(_tin) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5366
create table t_boo select DISTINCT(_boo) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5367
create table t_sms select DISTINCT(_sms) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5368
create table t_smu select DISTINCT(_smu) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5369
create table t_mes select DISTINCT(_mes) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5370
create table t_meu select DISTINCT(_meu) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5371
create table t_ins select DISTINCT(_ins) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5372
create table t_inu select DISTINCT(_inu) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5373
create table t_bis select DISTINCT(_bis) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5374
create table t_biu select DISTINCT(_biu) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5375
create table t_dec select DISTINCT(_dec) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5376
create table t_flo select DISTINCT(_flo) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5377
create table t_dou select DISTINCT(_dou) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5378
create table t_dat select DISTINCT(_dat) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5379
create table t_dtt select DISTINCT(_dtt) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5380
create table t_smp select DISTINCT(_smp) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5381
create table t_tim select DISTINCT(_tim) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5382
create table t_yea select DISTINCT(_yea) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5383
create table t_chr select DISTINCT(_chr) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5384
create table t_vch select DISTINCT(_vch) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5385
create table t_bin select DISTINCT(_bin) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5386
create table t_vbn select DISTINCT(_vbn) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5387
create table t_tbl select DISTINCT(_tbl) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5388
create table t_ttx select DISTINCT(_ttx) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5389
create table t_blb select DISTINCT(_blb) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5390
create table t_txt select DISTINCT(_txt) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5391
create table t_mbb select DISTINCT(_mbb) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5392
create table t_mtx select DISTINCT(_mtx) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5393
create table t_lbb select DISTINCT(_lbb) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5394
create table t_ltx select DISTINCT(_ltx) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5395
create table t_enu select DISTINCT(_enu) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5396
create table t_set select DISTINCT(_set) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5397
create table t_geo select DISTINCT(_geo) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5398
create table t_pnt select DISTINCT(_pnt) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5399
create table t_lst select DISTINCT(_lst) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5400
create table t_pol select DISTINCT(_pol) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5401
create table t_mpt select DISTINCT(_mpt) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5402
create table t_mls select DISTINCT(_mls) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5403
create table t_mpy select DISTINCT(_mpy) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5404
create table t_gco select DISTINCT(_gco) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5406
CREATE TABLE jj (col JSON);
--#
-- source: suite/json/t/json_conversions.test:5407
INSERT INTO jj
SELECT CAST(_bit AS JSON) FROM t_bit UNION
SELECT CAST(_tin AS JSON) FROM t_tin UNION
SELECT CAST(_boo AS JSON) FROM t_boo UNION
SELECT CAST(_sms AS JSON) FROM t_sms UNION
SELECT CAST(_smu AS JSON) FROM t_smu UNION
SELECT CAST(_mes AS JSON) FROM t_mes UNION
SELECT CAST(_meu AS JSON) FROM t_meu UNION
SELECT CAST(_ins AS JSON) FROM t_ins UNION
SELECT CAST(_inu AS JSON) FROM t_inu UNION
SELECT CAST(_bis AS JSON) FROM t_bis UNION
SELECT CAST(_biu AS JSON) FROM t_biu UNION
SELECT CAST(_dec AS JSON) FROM t_dec UNION
SELECT CAST(_dou AS JSON) FROM t_dou UNION
SELECT CAST(_dat AS JSON) FROM t_dat UNION
SELECT CAST(_dtt AS JSON) FROM t_dtt UNION
SELECT CAST(_smp AS JSON) FROM t_smp UNION
SELECT CAST(_tim AS JSON) FROM t_tim UNION
SELECT CAST(_yea AS JSON) FROM t_yea UNION
SELECT CAST(_chr AS JSON) FROM t_chr UNION
SELECT CAST(_vch AS JSON) FROM t_vch UNION
SELECT CAST(_bin AS JSON) FROM t_bin UNION
SELECT CAST(_vbn AS JSON) FROM t_vbn UNION
SELECT CAST(_tbl AS JSON) FROM t_tbl UNION
SELECT CAST(_ttx AS JSON) FROM t_ttx UNION
SELECT CAST(_blb AS JSON) FROM t_blb UNION
SELECT CAST(_txt AS JSON) FROM t_txt UNION
SELECT CAST(_mbb AS JSON) FROM t_mbb UNION
SELECT CAST(_mtx AS JSON) FROM t_mtx UNION
SELECT CAST(_lbb AS JSON) FROM t_lbb UNION
SELECT CAST(_ltx AS JSON) FROM t_ltx UNION
SELECT CAST(_enu AS JSON) FROM t_enu UNION
SELECT CAST(_set AS JSON) FROM t_set UNION
SELECT CAST(_geo AS JSON) FROM t_geo UNION
SELECT CAST(_pnt AS JSON) FROM t_pnt UNION
SELECT CAST(_lst AS JSON) FROM t_lst UNION
SELECT CAST(_pol AS JSON) FROM t_pol UNION
SELECT CAST(_mpt AS JSON) FROM t_mpt UNION
SELECT CAST(_mls AS JSON) FROM t_mls UNION
SELECT CAST(_mpy AS JSON) FROM t_mpy UNION
SELECT CAST(_gco AS JSON) FROM t_gco UNION
SELECT CAST(_bit AS JSON) FROM t_bit UNION
SELECT CAST(_tin AS JSON) FROM t_tin UNION
SELECT CAST(_boo AS JSON) FROM t_boo UNION
SELECT CAST(_sms AS JSON) FROM t_sms UNION
SELECT CAST(_smu AS JSON) FROM t_smu UNION
SELECT CAST(_mes AS JSON) FROM t_mes UNION
SELECT CAST(_meu AS JSON) FROM t_meu UNION
SELECT CAST(_ins AS JSON) FROM t_ins UNION
SELECT CAST(_inu AS JSON) FROM t_inu UNION
SELECT CAST(_bis AS JSON) FROM t_bis UNION
SELECT CAST(_biu AS JSON) FROM t_biu UNION
SELECT CAST(_dec AS JSON) FROM t_dec UNION
SELECT CAST(_dou AS JSON) FROM t_dou UNION
SELECT CAST(_dat AS JSON) FROM t_dat UNION
SELECT CAST(_dtt AS JSON) FROM t_dtt UNION
SELECT CAST(_smp AS JSON) FROM t_smp UNION
SELECT CAST(_tim AS JSON) FROM t_tim UNION
SELECT CAST(_yea AS JSON) FROM t_yea UNION
SELECT CAST(_chr AS JSON) FROM t_chr UNION
SELECT CAST(_vch AS JSON) FROM t_vch UNION
SELECT CAST(_bin AS JSON) FROM t_bin UNION
SELECT CAST(_vbn AS JSON) FROM t_vbn UNION
SELECT CAST(_tbl AS JSON) FROM t_tbl UNION
SELECT CAST(_ttx AS JSON) FROM t_ttx UNION
SELECT CAST(_blb AS JSON) FROM t_blb UNION
SELECT CAST(_txt AS JSON) FROM t_txt UNION
SELECT CAST(_mbb AS JSON) FROM t_mbb UNION
SELECT CAST(_mtx AS JSON) FROM t_mtx UNION
SELECT CAST(_lbb AS JSON) FROM t_lbb UNION
SELECT CAST(_ltx AS JSON) FROM t_ltx UNION
SELECT CAST(_enu AS JSON) FROM t_enu UNION
SELECT CAST(_set AS JSON) FROM t_set UNION
SELECT CAST(_geo AS JSON) FROM t_geo UNION
SELECT CAST(_pnt AS JSON) FROM t_pnt UNION
SELECT CAST(_lst AS JSON) FROM t_lst UNION
SELECT CAST(_pol AS JSON) FROM t_pol UNION
SELECT CAST(_mpt AS JSON) FROM t_mpt UNION
SELECT CAST(_mls AS JSON) FROM t_mls UNION
SELECT CAST(_mpy AS JSON) FROM t_mpy UNION
SELECT CAST(_gco AS JSON) FROM t_gco UNION
SELECT _jsn FROM at;
--#
-- source: suite/json/t/json_conversions.test:5532
drop table t_bit;
--#
-- source: suite/json/t/json_conversions.test:5533
drop table t_tin;
--#
-- source: suite/json/t/json_conversions.test:5534
drop table t_boo;
--#
-- source: suite/json/t/json_conversions.test:5535
drop table t_sms;
--#
-- source: suite/json/t/json_conversions.test:5536
drop table t_smu;
--#
-- source: suite/json/t/json_conversions.test:5537
drop table t_mes;
--#
-- source: suite/json/t/json_conversions.test:5538
drop table t_meu;
--#
-- source: suite/json/t/json_conversions.test:5539
drop table t_ins;
--#
-- source: suite/json/t/json_conversions.test:5540
drop table t_inu;
--#
-- source: suite/json/t/json_conversions.test:5541
drop table t_bis;
--#
-- source: suite/json/t/json_conversions.test:5542
drop table t_biu;
--#
-- source: suite/json/t/json_conversions.test:5543
drop table t_dec;
--#
-- source: suite/json/t/json_conversions.test:5544
drop table t_flo;
--#
-- source: suite/json/t/json_conversions.test:5545
drop table t_dou;
--#
-- source: suite/json/t/json_conversions.test:5546
drop table t_dat;
--#
-- source: suite/json/t/json_conversions.test:5547
drop table t_dtt;
--#
-- source: suite/json/t/json_conversions.test:5548
drop table t_smp;
--#
-- source: suite/json/t/json_conversions.test:5549
drop table t_tim;
--#
-- source: suite/json/t/json_conversions.test:5550
drop table t_yea;
--#
-- source: suite/json/t/json_conversions.test:5551
drop table t_chr;
--#
-- source: suite/json/t/json_conversions.test:5552
drop table t_vch;
--#
-- source: suite/json/t/json_conversions.test:5553
drop table t_bin;
--#
-- source: suite/json/t/json_conversions.test:5554
drop table t_vbn;
--#
-- source: suite/json/t/json_conversions.test:5555
drop table t_tbl;
--#
-- source: suite/json/t/json_conversions.test:5556
drop table t_ttx;
--#
-- source: suite/json/t/json_conversions.test:5557
drop table t_blb;
--#
-- source: suite/json/t/json_conversions.test:5558
drop table t_txt;
--#
-- source: suite/json/t/json_conversions.test:5559
drop table t_mbb;
--#
-- source: suite/json/t/json_conversions.test:5560
drop table t_mtx;
--#
-- source: suite/json/t/json_conversions.test:5561
drop table t_lbb;
--#
-- source: suite/json/t/json_conversions.test:5562
drop table t_ltx;
--#
-- source: suite/json/t/json_conversions.test:5563
drop table t_enu;
--#
-- source: suite/json/t/json_conversions.test:5564
drop table t_set;
--#
-- source: suite/json/t/json_conversions.test:5565
drop table t_geo;
--#
-- source: suite/json/t/json_conversions.test:5566
drop table t_pnt;
--#
-- source: suite/json/t/json_conversions.test:5567
drop table t_lst;
--#
-- source: suite/json/t/json_conversions.test:5568
drop table t_pol;
--#
-- source: suite/json/t/json_conversions.test:5569
drop table t_mpt;
--#
-- source: suite/json/t/json_conversions.test:5570
drop table t_mls;
--#
-- source: suite/json/t/json_conversions.test:5571
drop table t_mpy;
--#
-- source: suite/json/t/json_conversions.test:5572
drop table t_gco;
--#
-- source: suite/json/t/json_conversions.test:5573
drop table jj;
--#
-- source: suite/json/t/json_conversions.test:5575
drop table at;
--#
-- source: suite/json/t/json_conversions.test:5585
CREATE TABLE t (
  `a` DOUBLE,
  `b` DATETIME
) engine=innodb;
--#
-- source: suite/json/t/json_conversions.test:5614
SELECT MONTHNAME(CAST('"5480-11-13"' AS JSON));
--#
-- source: suite/json/t/json_conversions.test:5616
SELECT MONTHNAME(CAST('"5480-11-13 14:08:10.287786"' AS JSON));
--#
-- source: suite/json/t/json_conversions.test:5618
SELECT MONTHNAME(CAST('"14:08:10.287786"' AS JSON));
--#
-- source: suite/json/t/json_conversions.test:5624
CREATE TABLE t (d DATE, dt DATETIME);
--#
-- source: suite/json/t/json_conversions.test:5626
INSERT IGNORE INTO t VALUES('0000-00-00', '0000-00-00 00:00:00');
--#
-- source: suite/json/t/json_conversions.test:5628
SELECT DATEDIFF(
         JSON_REPLACE('{"a":[3],"a":"\'{a:[0,0],a:3}\'","a":false,"c":[0,4]}',
                      '$', d),
         CURRENT_DATE) AS col
FROM t;
--#
-- source: suite/json/t/json_conversions.test:5634
SELECT DATEDIFF(
         JSON_REPLACE('{"a":[3],"a":"\'{a:[0,0],a:3}\'","a":false,"c":[0,4]}',
                      '$', dt),
         CURRENT_TIMESTAMP) AS col
FROM t;
--#
-- source: suite/json/t/json_group_concat_innodb.test:11
create table t(j json, c varchar(20)) charset utf8mb4;
--#
-- source: suite/json/t/json_group_concat_innodb.test:13
insert into t values (cast('[1,2,3]' as json), '[a,b,c]');
--#
-- source: suite/json/t/json_group_concat_innodb.test:14
insert into t values (cast(7 as json), '7'),  (cast(2 as json), '2');
--#
-- source: suite/json/t/json_group_concat_innodb.test:17
select group_concat(j), group_concat(distinct j), group_concat(c) from t;
--#
-- source: suite/json/t/json_group_concat_innodb.test:18
select group_concat(j order by j), group_concat(distinct j order by j), group_concat(c order by c) from t;
--#
-- source: suite/json/t/json_group_concat_innodb.test:19
insert into t values (NULL, NULL);
--#
-- source: suite/json/t/json_group_concat_innodb.test:27
SELECT GROUP_CONCAT(j ORDER BY j) AS c1,
       GROUP_CONCAT(DISTINCT j ORDER BY j) AS c2,
       GROUP_CONCAT(c ORDER BY c) AS c3
FROM t;
--#
-- source: suite/json/t/json_innodb.test:9
CREATE TABLE D_21104470 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int_nokey json NOT NULL,
  col_int_key int(11) NOT NULL,
  col_date_key date NOT NULL,
  col_date_nokey json NOT NULL,
  col_time_key time NOT NULL,
  col_time_nokey json NOT NULL,
  col_datetime_key datetime NOT NULL,
  col_datetime_nokey json NOT NULL,
  col_varchar_key varchar(1) NOT NULL,
  col_varchar_nokey json NOT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key),
  KEY col_date_key (col_date_key),
  KEY col_time_key (col_time_key),
  KEY col_datetime_key (col_datetime_key),
  KEY col_varchar_key (col_varchar_key),
  KEY col_int_key_2 (col_int_key,col_date_key,col_time_key,col_datetime_key,col_varchar_key)
) AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;
--#
-- source: suite/json/t/json_innodb.test:29
INSERT INTO D_21104470
VALUES
(1,'{"int1": "6"}',3,
  '2007-06-18','{"date": "2007-06-18"}',
  '00:00:00','{"time": null}',
  '2002-08-20 22:48:00','{"datetime": "2002-08-20 22:48:00.035785"}',
  'd','{"varc": "d"}'),
(2,'{"int1": "2"}',8,
  '2002-10-13','{"date": "2002-10-13"}',
  '00:00:00','{"time": "00:00:00"}',
  '1900-01-01 00:00:00','{"datetime": "1900-01-01 00:00:00"}',
  's','{"varc": "s"}'),
(3,'{"int1": "4"}',1,
  '1900-01-01','{"date": "1900-01-01"}',
  '15:57:25','{"time": "15:57:25.019666"}',
  '2005-08-15 00:00:00','{"datetime": "2005-08-15 00:00:00"}',
  'r','{"varc": "r"}'),
(4,'{"int1": "8"}',8,
  '1900-02-03','{"date": null}',
  '07:05:51','{"time": "07:05:51.006712"}',
  '1900-01-01 00:00:00','{"datetime": "1900-01-01 00:00:00"}',
  'm','{"varc": "m"}'),
(5,'{"int1": "4"}',8,
  '2006-03-09','{"date": "2006-03-09"}',
  '19:22:21','{"time": "19:22:21.057406"}',
  '2008-05-16 08:09:06','{"datetime": "2008-05-16 08:09:06.002924"}',
  'b','{"varc": "b"}'),
(6,'{"int1": "4"}',5,
  '2001-06-05','{"date": "2001-06-05"}',
  '03:53:16','{"time": "03:53:16.001370"}',
  '2001-01-20 12:47:23','{"datetime": "2001-01-20 12:47:23.022022"}',
  'x','{"varc": "x"}'),
(7,'{"int1": "7"}',7,
  '2006-05-28','{"date": "2006-05-28"}',
  '09:16:38','{"time": "09:16:38.034570"}',
  '2008-07-02 00:00:00','{"datetime": "2008-07-02 00:00:00"}',
  'g','{"varc": "g"}'),
(8,'{"int1": "4"}',5,
  '2001-04-19','{"date": "2001-04-19"}',
  '15:37:26','{"time": "15:37:26.028315"}',
  '1900-01-01 00:00:00','{"datetime": "1900-01-01 00:00:00"}',
  'p','{"varc": "p"}'),
(9,'{"int1": "1"}',1,
  '1900-01-01','{"date": "1900-01-01"}',
  '00:00:00','{"time": "00:00:00"}',
  '2002-12-08 11:34:58','{"datetime": "2002-12-08 11:34:58.001571"}',
  'q','{"varc": "q"}'),
(10,'{"int1": "9"}',6,
  '2004-08-20','{"date": "2004-08-20"}',
  '05:03:03','{"time": "05:03:03.047452"}',
  '1900-01-01 00:00:00','{"datetime": "1900-01-01 00:00:00"}',
  'w','{"varc": "w"}');
--#
-- source: suite/json/t/json_innodb.test:82
CREATE TABLE DD_21104470 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int_nokey json NOT NULL,
  col_int_key int(11) NOT NULL,
  col_date_key date NOT NULL,
  col_date_nokey json NOT NULL,
  col_time_key time NOT NULL,
  col_time_nokey json NOT NULL,
  col_datetime_key datetime NOT NULL,
  col_datetime_nokey json NOT NULL,
  col_varchar_key varchar(1) NOT NULL,
  col_varchar_nokey json NOT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key),
  KEY col_date_key (col_date_key),
  KEY col_time_key (col_time_key),
  KEY col_datetime_key (col_datetime_key),
  KEY col_varchar_key (col_varchar_key),
  KEY col_int_key_2 (col_int_key,col_date_key,col_time_key,col_datetime_key,col_varchar_key)
) AUTO_INCREMENT=20 DEFAULT CHARSET=latin1;
--#
-- source: suite/json/t/json_innodb.test:102
INSERT INTO DD_21104470
VALUES
(10,'{"int1": "6"}',3,
  '2002-12-16','{"date": "2002-12-16"}',
  '17:54:20','{"time": "17:54:20.050299"}',
  '2007-04-06 06:20:37','{"datetime": "2007-04-06 06:20:37.035492"}',
  'i','{"varc": "i"}'),
(11,'{"int1": "1"}',1,
  '2005-08-08','{"date": "2005-08-08"}',
  '08:53:47','{"time": "08:53:47.064602"}',
  '2008-03-07 00:00:00','{"datetime": "2008-03-07 00:00:00"}',
  'x','{"varc": "x"}'),
(12,'{"int1": "5"}',2,
  '2004-11-16','{"date": "2004-11-16"}',
  '01:40:28','{"time": "01:40:28.015719"}',
  '2002-01-25 10:15:08','{"datetime": "2002-01-25 10:15:08.014682"}',
  'l','{"varc": "l"}'),
(13,'{"int1": "6"}',7,
  '1900-02-04','{"date": null}',
  '16:37:21','{"time": "16:37:21.055310"}',
  '2001-02-26 23:35:13','{"datetime": "2001-02-26 23:35:13.014897"}',
  'q','{"varc": "q"}'),
(14,'{"int1": "2"}',6,
  '2006-05-14','{"date": "2006-05-14"}',
  '01:00:33','{"time": "01:00:33.038177"}',
  '2001-06-23 13:47:43','{"datetime": "2001-06-23 13:47:43.001775"}',
  'n','{"varc": "n"}'),
(15,'{"int1": "4"}',1,
  '2005-01-19','{"date": "2005-01-19"}',
  '03:06:43','{"time": "03:06:43.059217"}',
  '2007-01-17 05:06:55','{"datetime": "2007-01-17 05:06:55.064405"}',
  'r','{"varc": "r"}'),
(16,'{"int1": "231"}',156,
  '1900-01-01','{"date": "1900-01-01"}',
  '00:00:00','{"time": null}',
  '2001-10-23 00:00:00','{"datetime": "2001-10-23 00:00:00"}',
  'c','{"varc": "c"}'),
(17,'{"int1": "4"}',8,
  '2004-06-25','{"date": "2004-06-25"}',
  '16:13:44','{"time": "16:13:44.008978"}',
  '2003-11-24 04:13:27','{"datetime": "2003-11-24 04:13:27.046820"}',
  'h','{"varc": "h"}'),
(18,'{"int1": "3"}',7,
  '2009-12-22','{"date": "2009-12-22"}',
  '14:09:13','{"time": "14:09:13.028533"}',
  '2007-09-19 14:33:09','{"datetime": "2007-09-19 14:33:09.017132"}',
  'k','{"varc": "k"}'),
(19,'{"int1": "3"}',2,
  '2004-06-25','{"date": "2004-06-25"}',
  '10:09:51','{"time": "10:09:51.017335"}',
  '1900-01-01 00:00:00','{"datetime": "1900-01-01 00:00:00"}',
  't','{"varc": "t"}');
--#
-- source: suite/json/t/json_innodb.test:175
DROP TABLE D_21104470;
--#
-- source: suite/json/t/json_innodb.test:176
DROP TABLE DD_21104470;
--#
-- source: suite/json/t/json_innodb.test:177
DROP TABLE insert_select_21104470;
--#
-- source: suite/json/t/json_innodb.test:188
SELECT 1 FROM t GROUP BY ST_ASGEOJSON(POINT(1, 1)) WITH ROLLUP;
--#
-- source: suite/json/t/json_innodb.test:190
SELECT JSON_EXTRACT('{"a":1}', '$.a') AS je, COUNT(DISTINCT a)
FROM t GROUP BY je WITH ROLLUP;
--#
-- source: suite/json/t/json_innodb.test:192
SELECT JSON_EXTRACT(NULL, '$.a') AS je, COUNT(DISTINCT a)
FROM t GROUP BY je WITH ROLLUP;
--#
-- source: suite/json/t/json_innodb.test:194
SELECT JSON_EXTRACT('{"a":1}', '$.a') AS je, a, COUNT(DISTINCT a)
FROM t GROUP BY je, a WITH ROLLUP;
--#
-- source: suite/json/t/json_innodb.test:196
SELECT JSON_EXTRACT('{"a":1}', '$.a') AS je, a, COUNT(DISTINCT a)
FROM t GROUP BY a, je WITH ROLLUP;
--#
-- source: suite/json/t/json_innodb.test:206
CREATE TABLE D (
col_varchar_10_latin1 varchar(10) CHARACTER SET latin1,
col_varchar_255_latin1_key varchar(255) CHARACTER SET latin1,
col_int_key int,
pk integer auto_increment,
col_varchar_255_utf8_key varchar(255) CHARACTER SET utf8mb3,
col_int int,
col_varchar_10_utf8 varchar(10) CHARACTER SET utf8mb3,
col_varchar_255_latin1 varchar(255) CHARACTER SET latin1,
col_varchar_255_utf8 varchar(255) CHARACTER SET utf8mb3,
col_varchar_10_latin1_key varchar(10) CHARACTER SET latin1,
col_varchar_10_utf8_key varchar(10) CHARACTER SET utf8mb3,
 
key (col_varchar_255_latin1_key),
key (col_int_key),
primary key (pk),
key (col_varchar_255_utf8_key),
key (col_varchar_10_latin1_key),
key (col_varchar_10_utf8_key)
);
--#
-- source: suite/json/t/json_innodb.test:227
INSERT INTO D VALUES 
('have', 'say', NULL, NULL, 'who', NULL, 'JBIYP', 'he''s', 'VWJOC', 'your', 'VDMAE') ,  
('YQAHN', 'GIKYQ', 3, NULL, 'no', 1933049856,'got', 'icz', 'RMHUR', 'MPCRS', 'so') ,
('had', 'PASVH', 2144141312, NULL, 'look', 808058880, 'czstj', 'z', 'MRRVF', 'UHWEV', 'that') ,  
('BSXXI', 'DLIRG', NULL, NULL, 'zstjzfsu', 1562116096, 'is', 'WKDGV', 'stj', 'tjzf', 'with') ,  
('JFSGY', 'c', 98828288, NULL, 'n', 269418496, 'LDJWY', 'jzfsu', 'QPXVX', 'zfsunwdg', 'we');
--#
-- source: suite/json/t/json_innodb.test:240
SELECT SUM(col_int), col_int FROM D AS table1 WHERE table1.pk = table1.pk;
--#
-- source: suite/json/t/json_innodb.test:242
CREATE OR REPLACE VIEW view1 AS SELECT SUM(col_int), col_int FROM D AS table1
WHERE table1.pk = table1.pk;
--#
-- source: suite/json/t/json_innodb.test:244
SELECT * FROM view1;
--#
-- source: suite/json/t/json_innodb.test:259
INSERT INTO t VALUES(1),(2);
--#
-- source: suite/json/t/json_innodb.test:261
WITH
  cte1 AS (SELECT STD(a) AS a1 FROM t ),
  cte2 AS (SELECT (JSON_INSERT('$.KEY3', NULL, NULL)) AS a2 FROM t)
  SELECT cte1.a1 FROM cte1,cte2 WHERE cte1.a1 LIKE cte2.a2;
--#
-- source: suite/json/t/json_innodb.test:271
SELECT JSON_ARRAY(_utf8mb4'abc') = JSON_ARRAY(_binary'abc');
--#
-- source: suite/json/t/json_innodb.test:272
CREATE TABLE t(j JSON);
--#
-- source: suite/json/t/json_innodb.test:273
INSERT INTO t VALUES (JSON_ARRAY('aaa'));
--#
-- source: suite/json/t/json_innodb.test:275
UPDATE t SET j = JSON_REPLACE(j, '$[0]', REPEAT(CHAR(97), 3));
--#
-- source: suite/json/t/json_innodb.test:276
SELECT j, JSON_TYPE(j->'$[0]') FROM t;
--#
-- source: suite/json/t/json_innodb.test:285
CREATE TABLE t0(a int, b GEOMETRY NOT NULL DEFAULT '');
--#
-- source: suite/json/t/json_innodb.test:287
CREATE TABLE t0(a int, b BLOB NOT NULL DEFAULT '');
--#
-- source: suite/json/t/json_innodb.test:289
CREATE TABLE t0(a int, b BLOB NOT NULL DEFAULT "a");
--#
-- source: suite/json/t/json_innodb.test:291
CREATE TABLE t0(a int, b JSON NOT NULL DEFAULT '');
--#
-- source: suite/json/t/json_innodb.test:293
CREATE TABLE t1(a int, b JSON NOT NULL DEFAULT 'null');
--#
-- source: suite/json/t/json_innodb.test:295
CREATE TABLE t1(b1 BLOB, b2 BLOB DEFAULT NULL,
                g1 GEOMETRY, g2 GEOMETRY DEFAULT NULL,
                j1 JSON, j2 JSON DEFAULT NULL);
--#
-- source: suite/json/t/json_innodb.test:307
INSERT INTO t0(a) VALUES (1),(2);
--#
-- source: suite/json/t/json_innodb.test:309
SELECT * from t0;
--#
-- source: suite/json/t/json_no_table.test:10
SELECT CAST(0.0e0 AS JSON) = -0.0e0;
--#
-- source: suite/json/t/json_no_table.test:11
SELECT CAST(CAST(0 AS DECIMAL) AS JSON) = CAST(-0.0e0 AS DECIMAL);
--#
-- source: suite/json/t/json_no_table.test:12
SELECT CAST(0.0e0 AS JSON) = CAST(-0.0e0 AS DECIMAL);
--#
-- source: suite/json/t/json_no_table.test:13
SELECT CAST(CAST(0 AS DECIMAL) AS JSON) = -0.0e0;
--#
-- source: suite/json/t/json_no_table.test:14
SELECT CAST(CAST(0 AS SIGNED) AS JSON) = -0.0e0;
--#
-- source: suite/json/t/json_no_table.test:15
SELECT CAST(CAST(0 AS SIGNED) AS JSON) = CAST(-0.0e0 AS DECIMAL);
--#
-- source: suite/json/t/json_no_table.test:16
SELECT CAST(CAST(0 AS UNSIGNED) AS JSON) = -0.0e0;
--#
-- source: suite/json/t/json_no_table.test:17
SELECT CAST(CAST(0 AS UNSIGNED) AS JSON) = CAST(-0.0e0 AS DECIMAL);
--#
-- source: suite/json/t/json_no_table.test:22
select cast('"abc"' as json);
--#
-- source: suite/json/t/json_no_table.test:24
select cast('abc' as json);
--#
-- source: suite/json/t/json_no_table.test:28
select JSON_VALID('123');
--#
-- source: suite/json/t/json_no_table.test:29
select JSON_VALID('-123');
--#
-- source: suite/json/t/json_no_table.test:30
select JSON_VALID('5000000000');
--#
-- source: suite/json/t/json_no_table.test:31
select JSON_VALID('-5000000000');
--#
-- source: suite/json/t/json_no_table.test:32
select JSON_VALID('1.23');
--#
-- source: suite/json/t/json_no_table.test:33
select JSON_VALID('"123"');
--#
-- source: suite/json/t/json_no_table.test:34
select JSON_VALID('true');
--#
-- source: suite/json/t/json_no_table.test:35
select JSON_VALID('false');
--#
-- source: suite/json/t/json_no_table.test:36
select JSON_VALID('null');
--#
-- source: suite/json/t/json_no_table.test:37
select JSON_VALID('{"address": "Trondheim"}');
--#
-- source: suite/json/t/json_no_table.test:41
select JSON_VALID('12 3');
--#
-- source: suite/json/t/json_no_table.test:53
select JSON_VALID(cast('[123]' as JSON ));
--#
-- source: suite/json/t/json_no_table.test:57
select JSON_VALID(cast(NULL as JSON ));
--#
-- source: suite/json/t/json_no_table.test:61
select JSON_VALID( NULL );
--#
-- source: suite/json/t/json_no_table.test:65
select JSON_VALID( UPPER('"abc"') );
--#
-- source: suite/json/t/json_no_table.test:77
select JSON_VALID( CAST('2015-01-15' AS DATE) );
--#
-- source: suite/json/t/json_no_table.test:83
select JSON_VALID( CAST(CURDATE() as JSON) );
--#
-- source: suite/json/t/json_no_table.test:87
select JSON_VALID( UPPER(NULL) );
--#
-- source: suite/json/t/json_no_table.test:88
select JSON_VALID( UPPER(CAST(NULL as CHAR)) );
--#
-- source: suite/json/t/json_no_table.test:92
SELECT JSON_VALID( '{ "firstName" : "Fred", "lastName" : "Flintstone" }' );
--#
-- source: suite/json/t/json_no_table.test:95
SELECT JSON_VALID( '3' );
--#
-- source: suite/json/t/json_no_table.test:98
SELECT JSON_VALID( null );
--#
-- source: suite/json/t/json_no_table.test:106
select json_contains_path();
--#
-- source: suite/json/t/json_no_table.test:108
select json_contains_path('{ "a": true }' );
--#
-- source: suite/json/t/json_no_table.test:110
select json_contains_path('{ "a": true }', 'all' );
--#
-- source: suite/json/t/json_no_table.test:112
select json_contains_path('{ "a": tru }', 'all', '$' );
--#
-- source: suite/json/t/json_no_table.test:114
select json_contains_path('{ "a": true }', 'all', '$[' );
--#
-- source: suite/json/t/json_no_table.test:116
select json_contains_path('{ "a": true }', 'all', '$a.***[3]' );
--#
-- source: suite/json/t/json_no_table.test:118
select json_contains_path('{ "a": true }', 'foo', '$.a' );
--#
-- source: suite/json/t/json_no_table.test:120
select json_contains_path('{}', 'all', cast('$' as binary));
--#
-- source: suite/json/t/json_no_table.test:122
select json_contains_path(null, 'all', '$.a' );
--#
-- source: suite/json/t/json_no_table.test:123
select json_contains_path('{ "a": true }', null, '$.a' );
--#
-- source: suite/json/t/json_no_table.test:124
select json_contains_path('{ "a": true }', 'all', null );
--#
-- source: suite/json/t/json_no_table.test:127
select json_contains_path('{ "a": true }', 'all', '$' );
--#
-- source: suite/json/t/json_no_table.test:130
select json_contains_path('{ "a": true }', 'all', '$.a' );
--#
-- source: suite/json/t/json_no_table.test:131
select json_contains_path('{ "a": true }', 'one', '$.a' );
--#
-- source: suite/json/t/json_no_table.test:134
select json_contains_path('{ "a": true }', 'all', '$.b' );
--#
-- source: suite/json/t/json_no_table.test:135
select json_contains_path('{ "a": true }', 'one', '$.b' );
--#
-- source: suite/json/t/json_no_table.test:138
select json_contains_path('{ "a": true }', 'all', '$.a', '$.b' );
--#
-- source: suite/json/t/json_no_table.test:139
select json_contains_path('{ "a": true }', 'all', '$.b', '$.a' );
--#
-- source: suite/json/t/json_no_table.test:140
select json_contains_path('{ "a": true }', 'ALL', '$.a', '$.b' );
--#
-- source: suite/json/t/json_no_table.test:141
select json_contains_path('{ "a": true }', 'aLl', '$.a', '$.b' );
--#
-- source: suite/json/t/json_no_table.test:144
select json_contains_path('{ "a": true }', 'one', '$.a', '$.b' );
--#
-- source: suite/json/t/json_no_table.test:145
select json_contains_path('{ "a": true }', 'one', '$.b', '$.a' );
--#
-- source: suite/json/t/json_no_table.test:146
select json_contains_path('{ "a": true }', 'ONE', '$.a', '$.b' );
--#
-- source: suite/json/t/json_no_table.test:147
select json_contains_path('{ "a": true }', 'oNe', '$.a', '$.b' );
--#
-- source: suite/json/t/json_no_table.test:150
select json_contains_path('{ "a": true, "b": [ 1, 2, { "c": [ 4, 5, { "d": [ 6, 7, 8, 9, 10 ]} ] } ] }', 'all', '$**[4]' );
--#
-- source: suite/json/t/json_no_table.test:151
select json_contains_path('{ "a": true, "b": [ 1, 2, { "c": [ 4, 5, { "d": [ 6, 7, 8, 9, 10 ]} ] } ] }', 'all', '$**[4]', '$**[5]' );
--#
-- source: suite/json/t/json_no_table.test:152
select json_contains_path('{ "a": true, "b": [ 1, 2, { "c": [ 4, 5, { "d": [ 6, 7, 8, 9, 10 ]} ] } ] }', 'all', '$**.c[2]' );
--#
-- source: suite/json/t/json_no_table.test:153
select json_contains_path('{ "a": true, "b": [ 1, 2, { "c": [ 4, 5, { "d": [ 6, 7, 8, 9, 10 ]} ] } ] }', 'all', '$**.c[3]' );
--#
-- source: suite/json/t/json_no_table.test:154
select json_contains_path('{"a":1, "b":2}', 'one', '$.*');
--#
-- source: suite/json/t/json_no_table.test:155
select json_contains_path('[1,2,3]', 'one', '$.*');
--#
-- source: suite/json/t/json_no_table.test:156
select json_contains_path('{}', 'one', '$[*]');
--#
-- source: suite/json/t/json_no_table.test:159
SELECT JSON_CONTAINS_PATH('[1, [[{"x": [{"a":{"b":{"c":42}}}]}]]]',
                          'one', '$**.a.*');
--#
-- source: suite/json/t/json_no_table.test:161
SELECT JSON_CONTAINS_PATH('[1, [[{"x": [{"a":{"b":{"c":42}}}]}]]]',
                          'all', '$**.a.*');
--#
-- source: suite/json/t/json_no_table.test:163
SELECT JSON_CONTAINS_PATH('[1,2,3]', 'one', '$**[*]');
--#
-- source: suite/json/t/json_no_table.test:164
SELECT JSON_CONTAINS_PATH('[1,2,3]', 'all', '$**[*]');
--#
-- source: suite/json/t/json_no_table.test:167
select json_contains_path('{ "a": true, "b": [ 1, 2 ] }', 'all', '$**[1]', '$.b[0]', '$.c' );
--#
-- source: suite/json/t/json_no_table.test:168
select json_contains_path('{ "a": true, "b": [ 1, 2 ] }', 'all', '$.c', '$**[1]', '$.b[0]' );
--#
-- source: suite/json/t/json_no_table.test:169
select json_contains_path('{ "a": true, "b": [ 1, 2 ] }', 'all', '$.b[0]', '$.c', '$**[1]' );
--#
-- source: suite/json/t/json_no_table.test:170
select json_contains_path('{ "a": true, "b": [ 1, 2 ] }', 'one', '$**[1]', '$.b[0]', '$.c' );
--#
-- source: suite/json/t/json_no_table.test:171
select json_contains_path('{ "a": true, "b": [ 1, 2 ] }', 'one', '$.c', '$**[1]', '$.b[0]' );
--#
-- source: suite/json/t/json_no_table.test:172
select json_contains_path('{ "a": true, "b": [ 1, 2 ] }', 'one', '$.b[0]', '$.c', '$**[1]' );
--#
-- source: suite/json/t/json_no_table.test:176
SELECT JSON_CONTAINS_PATH
(
  '{ "a" : 123, "b" : [ 123, 456 ] }',
  'all',
  '$.a.c',
  '$.b[1]'
);
--#
-- source: suite/json/t/json_no_table.test:185
SELECT JSON_CONTAINS_PATH
(
  '{ "a" : 123, "b" : [ 123, 456 ] }',
  'one',
  '$.a.c',
  '$.b[1]'
);
--#
-- source: suite/json/t/json_no_table.test:194
SELECT JSON_CONTAINS_PATH
(
  '{ "a" : 123, "b" : [ 123, 456 ] }',
  'all',
  '$.c'
);
--#
-- source: suite/json/t/json_no_table.test:202
SELECT JSON_CONTAINS_PATH
(
  '{ "a" : 123, "b" : [ 123, { "c" : { "d" : true } } ] }',
  'all',
  '$.b[1].c.d'
);
--#
-- source: suite/json/t/json_no_table.test:209
select json_length( null );
--#
-- source: suite/json/t/json_no_table.test:210
select json_length( '1' );
--#
-- source: suite/json/t/json_no_table.test:214
select json_length( 'abc' );
--#
-- source: suite/json/t/json_no_table.test:215
select json_length( '"abc"' );
--#
-- source: suite/json/t/json_no_table.test:216
select json_length( 'true' );
--#
-- source: suite/json/t/json_no_table.test:217
select json_length( 'false' );
--#
-- source: suite/json/t/json_no_table.test:218
select json_length( 'null' );
--#
-- source: suite/json/t/json_no_table.test:220
select json_length( '{}' );
--#
-- source: suite/json/t/json_no_table.test:221
select json_length( '{ "a" : 100, "b" : 200 }' );
--#
-- source: suite/json/t/json_no_table.test:222
select json_length( '{ "a" : 100, "b" : [ 300, 400, 500 ] }' );
--#
-- source: suite/json/t/json_no_table.test:223
select json_length( '[]' );
--#
-- source: suite/json/t/json_no_table.test:224
select json_length( '[ null, "foo", true, 1.1 ]' );
--#
-- source: suite/json/t/json_no_table.test:225
select json_length( '[ null, "foo", true, { "a" : "b", "c" : "d" } ]' );
--#
-- source: suite/json/t/json_no_table.test:226
select json_length( '"foo"' );
--#
-- source: suite/json/t/json_no_table.test:227
select json_length( '1.2' );
--#
-- source: suite/json/t/json_no_table.test:234
select json_length( 'true', 'c$' );
--#
-- source: suite/json/t/json_no_table.test:238
select json_length( '{ "foo" : [ true, false ] }', '$.foo[bar]' );
--#
-- source: suite/json/t/json_no_table.test:243
select json_length( '[ 1, [ 2, 3, 4 ], 5 ]', '$[0]' );
--#
-- source: suite/json/t/json_no_table.test:245
select json_length( '[ 1, [ 2, 3, 4 ], 5 ]', '$[1]' );
--#
-- source: suite/json/t/json_no_table.test:247
select json_length( '[ 1, [ 2, 3, 4 ], 5 ]', '$[2]' );
--#
-- source: suite/json/t/json_no_table.test:249
select json_length( '[ 1, [ 2, 3, 4 ], 5 ]', '$[2][0]' );
--#
-- source: suite/json/t/json_no_table.test:250
select json_length( '[ 1, [ 2, 3, 4 ], {"a": 1} ]', '$[2][0]' );
--#
-- source: suite/json/t/json_no_table.test:253
select json_length('{"a":1,"b":2}', '$.*');
--#
-- source: suite/json/t/json_no_table.test:254
select json_length('{"foo":[{"bar":1},{"bar":2}]}', '$.foo**.bar');
--#
-- source: suite/json/t/json_no_table.test:257
select json_length( '[ 1, [ 2, 3, 4 ], 5 ]', '$[2][1]' );
--#
-- source: suite/json/t/json_no_table.test:259
select json_length( '[ 1, { "a": true, "b": false, "c": null }, 5 ]', '$[1]' );
--#
-- source: suite/json/t/json_no_table.test:263
SELECT JSON_LENGTH
(
  '{}'
);
--#
-- source: suite/json/t/json_no_table.test:269
SELECT JSON_LENGTH
(
  '3'
);
--#
-- source: suite/json/t/json_no_table.test:275
SELECT JSON_LENGTH
(
  '{ "a" : 123, "b" : [ 123, 456, 789 ] }'
);
--#
-- source: suite/json/t/json_no_table.test:281
SELECT JSON_LENGTH
(
  '{ "a" : 123, "b" : [ 123, 456, 789 ] }',
  '$.b'
);
--#
-- source: suite/json/t/json_no_table.test:288
SELECT JSON_LENGTH
(
  '{ "a" : 123, "b" : [ 123, 456, 789 ] }',
  '$.c'
);
--#
-- source: suite/json/t/json_no_table.test:297
select json_depth(null);
--#
-- source: suite/json/t/json_no_table.test:298
select json_depth(cast(null as json));
--#
-- source: suite/json/t/json_no_table.test:300
select json_depth(cast('[]' as json)),
       json_depth(cast('{}' as json)),
       json_depth(cast('null' as json)),
       json_depth(json_quote('foo'));
--#
-- source: suite/json/t/json_no_table.test:304
select json_depth(cast('[[2], 3, [[[4]]]]' as json));
--#
-- source: suite/json/t/json_no_table.test:305
select json_depth(cast('{"a": {"a1": [3]}, "b": {"b1": {"c": {"d": [5]}}}}' as json));
--#
-- source: suite/json/t/json_no_table.test:309
SELECT JSON_DEPTH
(
  '{}'
);
--#
-- source: suite/json/t/json_no_table.test:315
SELECT JSON_DEPTH
(
  '[]'
);
--#
-- source: suite/json/t/json_no_table.test:321
SELECT JSON_DEPTH( '"abc"' );
--#
-- source: suite/json/t/json_no_table.test:324
SELECT JSON_DEPTH( CAST( '"abc"' AS JSON ) );
--#
-- source: suite/json/t/json_no_table.test:327
SELECT JSON_DEPTH( 1 );
--#
-- source: suite/json/t/json_no_table.test:330
SELECT JSON_DEPTH( 'abc' );
--#
-- source: suite/json/t/json_no_table.test:333
SELECT JSON_DEPTH( CAST( 1 AS JSON ) );
--#
-- source: suite/json/t/json_no_table.test:336
SELECT JSON_DEPTH
(
  '{ "a" : true, "b" : false, "c" : null }'
);
--#
-- source: suite/json/t/json_no_table.test:342
SELECT JSON_DEPTH
(
  '[ "a", true, "b" , false, "c" , null ]'
);
--#
-- source: suite/json/t/json_no_table.test:348
SELECT JSON_DEPTH
(
  '{ "a" : true, "b" : {}, "c" : null }'
);
--#
-- source: suite/json/t/json_no_table.test:354
SELECT JSON_DEPTH
(
  '[ "a", true, "b" , {}, "c" , null ]'
);
--#
-- source: suite/json/t/json_no_table.test:360
SELECT JSON_DEPTH
(
  '{ "a" : true, "b" : { "e" : false }, "c" : null }'
);
--#
-- source: suite/json/t/json_no_table.test:366
SELECT JSON_DEPTH
(
  '[ "a", true, "b" , { "e" : false }, "c" , null ]'
);
--#
-- source: suite/json/t/json_no_table.test:372
SELECT JSON_DEPTH
(
  '[ "a", true, "b" , { "e" : false }, "c" , null'
);
--#
-- source: suite/json/t/json_no_table.test:382
select json_remove( null, '$[1]' );
--#
-- source: suite/json/t/json_no_table.test:383
select json_remove( null, '$[1]' ) is null;
--#
-- source: suite/json/t/json_no_table.test:384
select json_remove( '[ 1, { "a": true, "b": false, "c": null }, 5 ]', null );
--#
-- source: suite/json/t/json_no_table.test:385
select json_remove( '[ 1, { "a": true, "b": false, "c": null }, 5 ]', null ) is null;
--#
-- source: suite/json/t/json_no_table.test:386
select json_remove( '[ 1, { "a": true, "b": false, "c": null }, 5 ]', '$[1]', null );
--#
-- source: suite/json/t/json_no_table.test:387
select json_remove( '[ 1, { "a": true, "b": false, "c": null }, 5 ]', '$[1]', null ) is null;
--#
-- source: suite/json/t/json_no_table.test:394
select json_remove();
--#
-- source: suite/json/t/json_no_table.test:398
select json_remove( '[ 1, { "a": true, "b": false, "c": null }, 5 ]' );
--#
-- source: suite/json/t/json_no_table.test:402
select json_remove( '$[1]' );
--#
-- source: suite/json/t/json_no_table.test:408
select json_remove( '[ 1, { "a": true, "b": false, "c": null }, 5 ', '$[1]', '$[2]' );
--#
-- source: suite/json/t/json_no_table.test:412
select json_remove( '[ 1, { "a": true, "b": false, "c": null }, 5 ]', '$[1', '$[2]' );
--#
-- source: suite/json/t/json_no_table.test:416
select json_remove( '[ 1, { "a": true, "b": false, "c": null }, 5 ]', '$[1]', '$[2' );
--#
-- source: suite/json/t/json_no_table.test:420
select json_remove( '[ 1, 2, 3 ]', '$' );
--#
-- source: suite/json/t/json_no_table.test:424
select json_remove( '[ 1, 2, 3 ]', '$', '$[2]' );
--#
-- source: suite/json/t/json_no_table.test:428
select json_remove( '[ 1, 2, 3 ]', '$[1]', '$' );
--#
-- source: suite/json/t/json_no_table.test:432
select json_remove( '[ 1, 2, 3 ]', '$[*]' );
--#
-- source: suite/json/t/json_no_table.test:434
select json_remove( '[ 1, 2, 3 ]', '$**[2]' );
--#
-- source: suite/json/t/json_no_table.test:436
select json_remove( '[ 1, 2, 3 ]', '$[2]', '$[*]' );
--#
-- source: suite/json/t/json_no_table.test:438
select json_remove( '[ 1, 2, 3 ]', '$[2]', '$**[2]' );
--#
-- source: suite/json/t/json_no_table.test:442
select json_remove( '[ 1, 2, 3 ]', '$[0]' );
--#
-- source: suite/json/t/json_no_table.test:443
select json_remove( '[ 1, 2, 3 ]', '$[1]' );
--#
-- source: suite/json/t/json_no_table.test:444
select json_remove( '[ 1, 2, 3 ]', '$[2]' );
--#
-- source: suite/json/t/json_no_table.test:445
select json_remove( '[ 1, 2, 3 ]', '$[3]' );
--#
-- source: suite/json/t/json_no_table.test:446
select json_remove( '[ 1, { "a": true, "b": false, "c": null }, 5 ]', '$[1]' );
--#
-- source: suite/json/t/json_no_table.test:450
select json_remove( '[ { "a": { "a": true } } ]', '$**.a' );
--#
-- source: suite/json/t/json_no_table.test:453
select json_remove( '[ { "a": true }, { "b": false }, { "c": null }, { "a": null } ]', '$[0].a', '$[2].c' );
--#
-- source: suite/json/t/json_no_table.test:457
select json_remove( '[ { "a": true }, { "b": [ { "c": { "a": true } }  ] }, { "c": null }, { "a": null } ]', '$**.a' );
--#
-- source: suite/json/t/json_no_table.test:460
select json_remove( '{"id": 123, "name": "systemQA", "array": [1, 2, 3]}', '$[0]' );
--#
-- source: suite/json/t/json_no_table.test:464
SELECT JSON_REMOVE
(
  '{"a" : "foo", "b" : [true, {"c" : 123}]}',
  '$.b[ 1 ]'
);
--#
-- source: suite/json/t/json_no_table.test:471
SELECT JSON_REMOVE
(
  '{ "a" : "foo", "b" : [ true, { "c" : 123, "c" : 456 } ] }',
  '$.b[ 1 ].c'
);
--#
-- source: suite/json/t/json_no_table.test:478
SELECT JSON_REMOVE
(
  '{ "a" : "foo", "b" : [ true, { "c" : 123 } ] }',
  '$.b[ 1 ].c'
);
--#
-- source: suite/json/t/json_no_table.test:485
SELECT JSON_REMOVE
(
  '{ "a" : "foo", "b" : [ true, { "c" : 123, "d" : 456 } ] }',
  '$.b[ 1 ].e'
);
--#
-- source: suite/json/t/json_no_table.test:491
SELECT JSON_REMOVE('123', '$.a');
--#
-- source: suite/json/t/json_no_table.test:500
SELECT JSON_MERGE_PRESERVE();
--#
-- source: suite/json/t/json_no_table.test:504
SELECT JSON_MERGE_PRESERVE('[ 1, 2, 3 ]');
--#
-- source: suite/json/t/json_no_table.test:507
SELECT JSON_MERGE_PRESERVE(NULL, NULL);
--#
-- source: suite/json/t/json_no_table.test:508
SELECT JSON_MERGE_PRESERVE(NULL, '[ 1, 2, 3 ]');
--#
-- source: suite/json/t/json_no_table.test:509
SELECT JSON_MERGE_PRESERVE('[ 1, 2, 3 ]', NULL);
--#
-- source: suite/json/t/json_no_table.test:510
SELECT JSON_MERGE_PRESERVE(NULL, '[ 1, 2, 3 ]', '[ 4, 5, 6 ]');
--#
-- source: suite/json/t/json_no_table.test:511
SELECT JSON_MERGE_PRESERVE('[ 1, 2, 3 ]', NULL, '[ 4, 5, 6 ]');
--#
-- source: suite/json/t/json_no_table.test:512
SELECT JSON_MERGE_PRESERVE('[ 1, 2, 3 ]', '[ 4, 5, 6 ]', NULL);
--#
-- source: suite/json/t/json_no_table.test:515
SELECT JSON_MERGE_PRESERVE('[1, 2]', '[3, 4');
--#
-- source: suite/json/t/json_no_table.test:517
SELECT JSON_MERGE_PRESERVE('[1, 2', '[3, 4]');
--#
-- source: suite/json/t/json_no_table.test:520
SELECT JSON_MERGE_PRESERVE('1', '2');
--#
-- source: suite/json/t/json_no_table.test:521
SELECT JSON_MERGE_PRESERVE('1', '[2, 3]');
--#
-- source: suite/json/t/json_no_table.test:522
SELECT JSON_MERGE_PRESERVE('[1, 2]', '3');
--#
-- source: suite/json/t/json_no_table.test:523
SELECT JSON_MERGE_PRESERVE('1', '{ "a": 2 }');
--#
-- source: suite/json/t/json_no_table.test:524
SELECT JSON_MERGE_PRESERVE('{ "a": 2 }', '1');
--#
-- source: suite/json/t/json_no_table.test:525
SELECT JSON_MERGE_PRESERVE('[1, 2]', '[3, 4]');
--#
-- source: suite/json/t/json_no_table.test:526
SELECT JSON_MERGE_PRESERVE('{ "a": 2 }', '{ "b": 3}');
--#
-- source: suite/json/t/json_no_table.test:527
SELECT JSON_MERGE_PRESERVE('[1, 2]', '{ "a": 2 }');
--#
-- source: suite/json/t/json_no_table.test:528
SELECT JSON_MERGE_PRESERVE('{ "a": 2 }', '[1, 2]');
--#
-- source: suite/json/t/json_no_table.test:530
SELECT JSON_MERGE_PRESERVE('{"a": 1, "b": 2 }',
                           '{"b": 3, "d": 4 }');
--#
-- source: suite/json/t/json_no_table.test:532
SELECT JSON_MERGE_PRESERVE('{"a": 1, "b": 2 }',
                           '{"b": [3, 4], "d": 4 }');
--#
-- source: suite/json/t/json_no_table.test:534
SELECT JSON_MERGE_PRESERVE('{"a": 1, "b": [2, 3] }', '{"b": 4, "d": 4 }');
--#
-- source: suite/json/t/json_no_table.test:535
SELECT JSON_MERGE_PRESERVE('{"a": 1, "b": 2 }',
                           '{"b": {"e": 7, "f": 8}, "d": 4 }');
--#
-- source: suite/json/t/json_no_table.test:537
SELECT JSON_MERGE_PRESERVE('{"b": {"e": 7, "f": 8}, "d": 4 }',
                           '{"a": 1, "b": 2 }');
--#
-- source: suite/json/t/json_no_table.test:539
SELECT JSON_MERGE_PRESERVE('{"a": 1, "b": [2, 9] }',
                           '{"b": [10, 11], "d": 4 }');
--#
-- source: suite/json/t/json_no_table.test:541
SELECT JSON_MERGE_PRESERVE('{"a": 1, "b": [2, 9] }',
                           '{"b": {"e": 7, "f": 8}, "d": 4 }');
--#
-- source: suite/json/t/json_no_table.test:543
SELECT JSON_MERGE_PRESERVE('{"b": {"e": 7, "f": 8}, "d": 4 }',
                           '{"a": 1, "b": [2, 9] }');
--#
-- source: suite/json/t/json_no_table.test:545
SELECT JSON_MERGE_PRESERVE('{"b": {"e": 7, "f": 8}, "d": 4 }',
                           '{ "a": 1, "b": {"e": 20, "g": 21 } }');
--#
-- source: suite/json/t/json_no_table.test:548
SELECT JSON_MERGE_PRESERVE('1', '2', '3');
--#
-- source: suite/json/t/json_no_table.test:549
SELECT JSON_MERGE_PRESERVE('[1, 2 ]', '3', '[4, 5]');
--#
-- source: suite/json/t/json_no_table.test:550
SELECT JSON_MERGE_PRESERVE
(
  '{ "a": true, "b": { "c": 3, "d": 4 }, "e": [ 1, 2 ] }',
  '{ "d": false, "b": { "g": 3, "d": 5 }, "f": [ 1, 2 ] }',
  '{ "m": true, "b": { "h": 8, "d": 4 }, "e": [ 3, 4 ] }'
);
--#
-- source: suite/json/t/json_no_table.test:559
SELECT JSON_MERGE_PRESERVE
(
  '{ "a" : "foo", "b" : [ true, { "c" : 123 } ] }',
  '[ 5, 6]'
);
--#
-- source: suite/json/t/json_no_table.test:566
SELECT JSON_MERGE_PRESERVE
(
  '{ "a" : "foo", "b" : [ true, { "c" : 123 } ] }',
  '{ "b": [ false, 34 ] }'
);
--#
-- source: suite/json/t/json_no_table.test:573
SELECT JSON_MERGE_PRESERVE
(
  '{ "a" : "foo", "b" : [ true, { "c" : 123 } ] }',
  '{ "b": "bar" }'
);
--#
-- source: suite/json/t/json_no_table.test:580
SELECT JSON_MERGE_PRESERVE
(
  '{ "a" : { "b" : 1 } }',
  '{ "a" : { "c" : 1 } }'
);
--#
-- source: suite/json/t/json_no_table.test:592
select json_type('abc');
--#
-- source: suite/json/t/json_no_table.test:595
select json_type('{"a": 2}');
--#
-- source: suite/json/t/json_no_table.test:596
select json_type('[1,2]');
--#
-- source: suite/json/t/json_no_table.test:597
select json_type('"scalar string"');
--#
-- source: suite/json/t/json_no_table.test:598
select json_type('true');
--#
-- source: suite/json/t/json_no_table.test:599
select json_type('false');
--#
-- source: suite/json/t/json_no_table.test:600
select json_type('null');
--#
-- source: suite/json/t/json_no_table.test:601
select json_type('1');
--#
-- source: suite/json/t/json_no_table.test:602
select json_type('-0');
--#
-- source: suite/json/t/json_no_table.test:603
select json_type('-0.0');
--#
-- source: suite/json/t/json_no_table.test:605
select json_type(-1);
--#
-- source: suite/json/t/json_no_table.test:607
select json_type(CAST(1 AS UNSIGNED));
--#
-- source: suite/json/t/json_no_table.test:608
select json_type('32767');
--#
-- source: suite/json/t/json_no_table.test:610
select json_type(PI());
--#
-- source: suite/json/t/json_no_table.test:611
select json_type('3.14');
--#
-- source: suite/json/t/json_no_table.test:619
select json_type(cast(cast('2014-11-25 18:00' as datetime) as json));
--#
-- source: suite/json/t/json_no_table.test:620
select json_type(cast(cast('2014-11-25' as date) as json));
--#
-- source: suite/json/t/json_no_table.test:621
select json_type(cast(cast('18:00:59' as time) as json));
--#
-- source: suite/json/t/json_no_table.test:625
select json_type(cast(127 as json));
--#
-- source: suite/json/t/json_no_table.test:626
select json_type(cast(255 as json));
--#
-- source: suite/json/t/json_no_table.test:627
select json_type(cast(32767 as json));
--#
-- source: suite/json/t/json_no_table.test:628
select json_type(cast(65535 as json));
--#
-- source: suite/json/t/json_no_table.test:629
select json_type(cast(8388607 as json));
--#
-- source: suite/json/t/json_no_table.test:630
select json_type(cast(16777215 as json));
--#
-- source: suite/json/t/json_no_table.test:631
select json_type(cast(2147483647 as json));
--#
-- source: suite/json/t/json_no_table.test:632
select json_type(cast(4294967295 as json));
--#
-- source: suite/json/t/json_no_table.test:633
select json_type(cast(9223372036854775807 as json));
--#
-- source: suite/json/t/json_no_table.test:634
select json_type(cast(18446744073709551615 as json));
--#
-- source: suite/json/t/json_no_table.test:635
select json_type(cast(true as json));
--#
-- source: suite/json/t/json_no_table.test:636
select json_type(cast(b'10101' as json));
--#
-- source: suite/json/t/json_no_table.test:638
select json_type(cast(cast(3.14 as decimal(5,2)) as json));
--#
-- source: suite/json/t/json_no_table.test:639
select json_type(cast(3.14 as json));
--#
-- source: suite/json/t/json_no_table.test:640
select json_type(cast(3.14E30 as json));
--#
-- source: suite/json/t/json_no_table.test:648
select json_type(cast(cast('10101abcde' as binary) as json));
--#
-- source: suite/json/t/json_no_table.test:653
select json_type(cast(ST_GeomFromText('POINT(1 1)') as json));
--#
-- source: suite/json/t/json_no_table.test:654
select json_type(cast(ST_GeomFromText('LINESTRING(0 0,1 1,2 2)') as json));
--#
-- source: suite/json/t/json_no_table.test:655
select json_type(cast(ST_GeomFromText('POLYGON((0 0,10 0,10 10,0 10,0 0),
                                     (5 5,7 5,7 7,5 7, 5 5))') as json));
--#
-- source: suite/json/t/json_no_table.test:657
select json_type(cast(null as json));
--#
-- source: suite/json/t/json_no_table.test:658
select json_type(cast(null as json)) is null;
--#
-- source: suite/json/t/json_no_table.test:659
select json_type(null) is null;
--#
-- source: suite/json/t/json_no_table.test:664
select cast(cast('2014-11-25 18:00' as datetime) as json);
--#
-- source: suite/json/t/json_no_table.test:665
select cast(cast('2014-11-25' as date) as json);
--#
-- source: suite/json/t/json_no_table.test:666
select cast(cast('18:00:59' as time) as json);
--#
-- source: suite/json/t/json_no_table.test:670
select cast(127 as json);
--#
-- source: suite/json/t/json_no_table.test:671
select cast(255 as json);
--#
-- source: suite/json/t/json_no_table.test:672
select cast(32767 as json);
--#
-- source: suite/json/t/json_no_table.test:673
select cast(65535 as json);
--#
-- source: suite/json/t/json_no_table.test:674
select cast(8388607 as json);
--#
-- source: suite/json/t/json_no_table.test:675
select cast(16777215 as json);
--#
-- source: suite/json/t/json_no_table.test:676
select cast(2147483647 as json);
--#
-- source: suite/json/t/json_no_table.test:677
select cast(4294967295 as json);
--#
-- source: suite/json/t/json_no_table.test:678
select cast(9223372036854775807 as json);
--#
-- source: suite/json/t/json_no_table.test:679
select cast(18446744073709551615 as json);
--#
-- source: suite/json/t/json_no_table.test:680
select cast(true as json);
--#
-- source: suite/json/t/json_no_table.test:681
select cast(b'10101' as json);
--#
-- source: suite/json/t/json_no_table.test:683
select cast(cast(3.14 as decimal(5,2)) as json);
--#
-- source: suite/json/t/json_no_table.test:684
select cast(3.14 as json);
--#
-- source: suite/json/t/json_no_table.test:685
select cast(3.14e0 as json);
--#
-- source: suite/json/t/json_no_table.test:693
select cast(cast('10101abcde' as binary) as json);
--#
-- source: suite/json/t/json_no_table.test:698
select cast(ST_GeomFromText('POINT(1 1)') as json);
--#
-- source: suite/json/t/json_no_table.test:699
select cast(ST_GeomFromText('LINESTRING(0 0,1 1,2 2)') as json);
--#
-- source: suite/json/t/json_no_table.test:700
select cast(ST_GeomFromText('POLYGON((0 0,10 0,10 10,0 10,0 0),
                                     (5 5,7 5,7 7,5 7, 5 5))') as json);
--#
-- source: suite/json/t/json_no_table.test:702
select cast(null as json);
--#
-- source: suite/json/t/json_no_table.test:703
select cast(null as json) is null;
--#
-- source: suite/json/t/json_no_table.test:709
select json_keys(NULL);
--#
-- source: suite/json/t/json_no_table.test:710
select json_keys(NULL, '$.b');
--#
-- source: suite/json/t/json_no_table.test:711
select json_keys(NULL, NULL);
--#
-- source: suite/json/t/json_no_table.test:712
select json_keys('{"a": 1, "b": {"e": "foo", "b": 3}}', '$.a');
--#
-- source: suite/json/t/json_no_table.test:713
select json_keys('{"a": 1, "b": {"e": "foo", "b": 3}}', NULL);
--#
-- source: suite/json/t/json_no_table.test:716
select json_keys('{"a": 1, "b": {"e": "foo", "b": 3}}');
--#
-- source: suite/json/t/json_no_table.test:717
select json_keys('{"a": 1, "b": {"e": "foo", "b": 3}}', '$.b');
--#
-- source: suite/json/t/json_no_table.test:720
select json_keys('{"a": 1, "b": {"e": "foo", "b": 3}}', '$.*.b');
--#
-- source: suite/json/t/json_no_table.test:724
SELECT JSON_KEYS('{ "a" : "foo", "b" : [ true, { "c" : "123" } ] }');
--#
-- source: suite/json/t/json_no_table.test:727
SELECT JSON_KEYS('{ "a" : "foo", "b" : [ true, { "c" : {} } ] }',
                '$.b[1].c');
--#
-- source: suite/json/t/json_no_table.test:731
SELECT JSON_KEYS('{ "a" : "foo", "b" : [ true, { "c" : {} } ] }',
                '$.a.b[2]');
--#
-- source: suite/json/t/json_no_table.test:735
SELECT JSON_KEYS('{"a":1}', '1010');
--#
-- source: suite/json/t/json_no_table.test:737
SELECT JSON_KEYS('{"a":1}', '1010') IS NULL;
--#
-- source: suite/json/t/json_no_table.test:741
SELECT JSON_KEYS
(
  '{ "a" : "foo", "b" : [ true, { "c" : "123" } ] }'
);
--#
-- source: suite/json/t/json_no_table.test:747
SELECT JSON_KEYS
(
  '{ "a" : "foo", "b" : [ true, { "c" : {} } ] }',
  '$.b[1].c'
);
--#
-- source: suite/json/t/json_no_table.test:754
SELECT JSON_KEYS
(
  '{ "a" : "foo", "b" : [ true, { "c" : {} } ] }',
  '$.a.b[2]'
);
--#
-- source: suite/json/t/json_no_table.test:761
SELECT JSON_KEYS();
--#
-- source: suite/json/t/json_no_table.test:763
SELECT JSON_KEYS('{}', '$', '$');
--#
-- source: suite/json/t/json_no_table.test:769
select cast(json_keys('{"a": 1}') as char);
--#
-- source: suite/json/t/json_no_table.test:770
select cast(cast(1 as json) as char);
--#
-- source: suite/json/t/json_no_table.test:771
select cast(json_keys(NULL) as char);
--#
-- source: suite/json/t/json_no_table.test:779
select json_extract( '{ "one potato" : 1 }', '$."one potato"' );
--#
-- source: suite/json/t/json_no_table.test:781
select json_extract( '{ "a.b" : 1 }', '$."a.b"' );
--#
-- source: suite/json/t/json_no_table.test:784
select json_extract( '{ "\\"a\\"": 1}', '$."a"' );
--#
-- source: suite/json/t/json_no_table.test:786
select json_extract( '{ "\\"a\\"": 1}', '$."\\"a\\""' );
--#
-- source: suite/json/t/json_no_table.test:788
select json_extract( '{ "a": 1}', '$."a"' );
--#
-- source: suite/json/t/json_no_table.test:790
select json_extract( '{ "a": 1}', '$.a' );
--#
-- source: suite/json/t/json_no_table.test:795
select json_extract( '{ "a": [ [ 3, 2 ], [ { "c" : "d" }, 1 ] ], "b": { "c" : 6 }, "one potato": 7, "b.c" : 8 }', '$.a[0]' );
--#
-- source: suite/json/t/json_no_table.test:797
select json_extract( '{ "a": [ [ 3, 2 ], [ { "c" : "d" }, 1 ] ], "b": { "c" : 6 }, "one potato": 7, "b.c" : 8 }', '$.a[0][1]' );
--#
-- source: suite/json/t/json_no_table.test:799
select json_extract( '{ "a": [ [ 3, 2 ], [ { "c" : "d" }, 1 ] ], "b": { "c" : 6 }, "one potato": 7, "b.c" : 8 }', '$.a[1]' );
--#
-- source: suite/json/t/json_no_table.test:801
select json_extract( '{ "a": [ [ 3, 2 ], [ { "c" : "d" }, 1 ] ], "b": { "c" : 6 }, "one potato": 7, "b.c" : 8 }', '$.a[1][0]' );
--#
-- source: suite/json/t/json_no_table.test:803
select json_extract( '{ "a": [ [ 3, 2 ], [ { "c" : "d" }, 1 ] ], "b": { "c" : 6 }, "one potato": 7, "b.c" : 8 }', '$.a[1][0].c' );
--#
-- source: suite/json/t/json_no_table.test:805
select json_extract( '{ "a": [ [ 3, 2 ], [ { "c" : "d" }, 1 ] ], "b": { "c" : 6 }, "one potato": 7, "b.c" : 8 }', '$."one potato"' );
--#
-- source: suite/json/t/json_no_table.test:807
select json_extract( '{ "a": [ [ 3, 2 ], [ { "c" : "d" }, 1 ] ], "b": { "c" : 6 }, "one potato": 7, "b.c" : 8 }', '$.b.c' );
--#
-- source: suite/json/t/json_no_table.test:809
select json_extract( '{ "a": [ [ 3, 2 ], [ { "c" : "d" }, 1 ] ], "b": { "c" : 6 }, "one potato": 7, "b.c" : 8 }', '$."b.c"' );
--#
-- source: suite/json/t/json_no_table.test:818
select json_extract(NULL);
--#
-- source: suite/json/t/json_no_table.test:820
select json_extract('$.b');
--#
-- source: suite/json/t/json_no_table.test:822
select json_extract('{"a": 1, "b": {"e": "foo", "b": 3}}');
--#
-- source: suite/json/t/json_no_table.test:826
select json_extract('$.a', '{"a": 1, "b": {"e": "foo", "b": 3}}');
--#
-- source: suite/json/t/json_no_table.test:829
select json_extract(NULL, '$.b');
--#
-- source: suite/json/t/json_no_table.test:830
select json_extract(NULL, NULL);
--#
-- source: suite/json/t/json_no_table.test:833
select json_extract('{"a": 1, "b": {"e": "foo", "b": 3}}', '$.a');
--#
-- source: suite/json/t/json_no_table.test:834
select json_extract('{"a": 1, "b": {"e": "foo", "b": 3}}', '$.*');
--#
-- source: suite/json/t/json_no_table.test:835
select json_extract('{"a": 1, "b": {"e": "foo", "b": 3}}', '$.a', '$.b.e');
--#
-- source: suite/json/t/json_no_table.test:836
select json_extract('{"a": 1, "b": [1,2,3]}', '$.b[2]');
--#
-- source: suite/json/t/json_no_table.test:838
select json_extract('{"a": 1, "b": {"e": "foo", "b": 3}}', '$.a', NULL);
--#
-- source: suite/json/t/json_no_table.test:842
SELECT JSON_EXTRACT('{ "a" : "foo", "b" : [ true, { "c" : "123" } ] }',
                   '$.b[ 1 ].c');
--#
-- source: suite/json/t/json_no_table.test:846
SELECT JSON_EXTRACT('{ "a" : "foo", "b" : [ true, { "c" : 123 } ] }',
                   '$.b[ 1 ].c');
--#
-- source: suite/json/t/json_no_table.test:851
SELECT JSON_EXTRACT('{ "a" : [ }',
                   '$.b[ 1 ].c');
--#
-- source: suite/json/t/json_no_table.test:856
SELECT JSON_EXTRACT('{ "a" : "foo", "b" : [ true, { "c" : 123 } ] }',
                   '$.b[ 1 ].');
--#
-- source: suite/json/t/json_no_table.test:861
SELECT JSON_EXTRACT('{ "a" : "foo", "b" : [ true, { "c" : 123 } ] }',
                   '$.b[ 1 ].c[ 0 ]');
--#
-- source: suite/json/t/json_no_table.test:864
SELECT JSON_EXTRACT('{ "a" : "foo", "b" : [ true, { "c" : {"not array": 4} } ] }',
                   '$.b[ 1 ].c[ 0 ]');
--#
-- source: suite/json/t/json_no_table.test:868
SELECT JSON_EXTRACT('{ "a" : "foo", "b" : [ true, { "c" : 123 } ] }',
                   '$.b[ 1 ].c[ 1 ]');
--#
-- source: suite/json/t/json_no_table.test:872
SELECT JSON_EXTRACT('{ "a" : "foo", "b" : [ true, { "c" : 123, "c" : 456 } ] }',
                   '$.b[ 1 ].c');
--#
-- source: suite/json/t/json_no_table.test:876
SELECT JSON_EXTRACT('{ "a" : "foo", "b" : [ true, { "c" : 123, "c" : 456 } ] }',
                   '$.a', '$.b[0]');
--#
-- source: suite/json/t/json_no_table.test:880
SELECT JSON_EXTRACT('{ "a" : "foo", "b" : [ true, { "c" : 123, "c" : 456 } ] }',
                   '$.d', '$.b[0]');
--#
-- source: suite/json/t/json_no_table.test:886
select json_extract( '[1]', '$[0][0]' );
--#
-- source: suite/json/t/json_no_table.test:887
select json_extract( '[1]', '$**[0]' );
--#
-- source: suite/json/t/json_no_table.test:888
select json_extract( '[1]', '$[last][last]' );
--#
-- source: suite/json/t/json_no_table.test:889
select json_extract( '[1]', '$**[last]' );
--#
-- source: suite/json/t/json_no_table.test:892
select json_extract( '{ "a": 1 }', '$**[0]' );
--#
-- source: suite/json/t/json_no_table.test:893
select json_extract( '{ "a": 1 }', '$[0]', '$.a[0]' );
--#
-- source: suite/json/t/json_no_table.test:894
select json_extract( '{ "a": 1 }', '$[0]', '$[0].a[0]' );
--#
-- source: suite/json/t/json_no_table.test:895
select json_extract( '{ "a": 1 }', '$**[last]' );
--#
-- source: suite/json/t/json_no_table.test:896
select json_extract( '{ "a": 1 }', '$[last]', '$.a[last]' );
--#
-- source: suite/json/t/json_no_table.test:899
select json_extract( '{ "a": 1 }', '$**.a' );
--#
-- source: suite/json/t/json_no_table.test:900
select json_extract( '{ "a": 1 }', '$[0].a' );
--#
-- source: suite/json/t/json_no_table.test:901
select json_extract( '{ "a": 1 }', '$[last].a' );
--#
-- source: suite/json/t/json_no_table.test:906
select json_extract( '{ "a": 1 }', '$[0][0].a' );
--#
-- source: suite/json/t/json_no_table.test:907
select json_extract( '{ "a": 1 }', '$[0][0][0].a' );
--#
-- source: suite/json/t/json_no_table.test:909
select json_extract( '{ "a": 1 }', '$[last][last].a' );
--#
-- source: suite/json/t/json_no_table.test:910
select json_extract( '{ "a": 1 }', '$[last][last][last].a' );
--#
-- source: suite/json/t/json_no_table.test:913
SELECT JSON_EXTRACT('[1, [[{"x": [{"a":{"b":{"c":42}}}]}]]]', '$**.a.*');
--#
-- source: suite/json/t/json_no_table.test:914
SELECT JSON_EXTRACT('[1, [[{"x": [{"a":{"b":{"c":42}}}]}]]]',
                    '$[1][0][0].x[0].a.*');
--#
-- source: suite/json/t/json_no_table.test:917
SELECT JSON_EXTRACT('[[0,1],[2,3],[4,[5,6]]]', '$**[0]');
--#
-- source: suite/json/t/json_no_table.test:918
SELECT JSON_EXTRACT('[[0,1],[2,3],[4,[5,6]]]', '$**[1]');
--#
-- source: suite/json/t/json_no_table.test:919
SELECT JSON_EXTRACT('[[0,1],[2,3],[4,[5,6]]]', '$**[2]');
--#
-- source: suite/json/t/json_no_table.test:920
SELECT JSON_EXTRACT('[[0,1],[2,3],[4,[5,6]]]', '$**[3]');
--#
-- source: suite/json/t/json_no_table.test:921
SELECT JSON_EXTRACT('[[0,1],[2,3],[4,[5,6]]]', '$**[*]');
--#
-- source: suite/json/t/json_no_table.test:922
SELECT JSON_EXTRACT('[1,2,[3,4,[5,6,{"a":7}]]]', '$**[*]**[0]');
--#
-- source: suite/json/t/json_no_table.test:926
SELECT JSON_EXTRACT
(
  '{ "a" : "foo", "b" : [ true, { "c" : "123" } ] }',
  '$.b[ 1 ].c'
);
--#
-- source: suite/json/t/json_no_table.test:933
SELECT JSON_EXTRACT
(
  '{ "a" : "foo", "b" : [ true, { "c" : 123 } ] }',
  '$.b[ 1 ].c'
);
--#
-- source: suite/json/t/json_no_table.test:940
SELECT JSON_EXTRACT
(
  '{ "a" : [ }',
  '$.b[ 1 ].c'
);
--#
-- source: suite/json/t/json_no_table.test:947
SELECT JSON_EXTRACT
(
  '{ "a" : "foo", "b" : [ true, { "c" : 123 } ] }',
  '$.b[ 1 ].'
);
--#
-- source: suite/json/t/json_no_table.test:954
SELECT JSON_EXTRACT
(
  '{ "a" : "foo", "b" : [ true, { "c" : 123 } ] }',
  '$.b[ 1 ].c[ 0 ]'
);
--#
-- source: suite/json/t/json_no_table.test:961
SELECT JSON_EXTRACT
(
  '{ "a" : "foo", "b" : [ true, { "c" : 123 } ] }',
  '$.b[ 1 ].c[ 1 ]'
);
--#
-- source: suite/json/t/json_no_table.test:968
SELECT JSON_EXTRACT
(
  '{ "a" : "foo", "b" : [ true, { "c" : 123, "c" : 456 } ] }',
  '$.b[ 1 ].c'
);
--#
-- source: suite/json/t/json_no_table.test:975
SELECT JSON_EXTRACT
(
  '{ "a" : "foo", "b" : [ true, { "c" : 123, "c" : 456 } ] }',
  '$.a', '$.b[0]'
);
--#
-- source: suite/json/t/json_no_table.test:982
SELECT JSON_EXTRACT
(
  '{ "a" : "foo", "b" : [ true, { "c" : 123, "c" : 456 } ] }',
  '$.d', '$.b[0]'
);
--#
-- source: suite/json/t/json_no_table.test:989
select json_extract( '[ { "a": 1 }, { "a": 2 } ]', '$[*].b' ) jdoc;
--#
-- source: suite/json/t/json_no_table.test:992
select json_extract( '[ { "a": 1 }, { "a": 2 } ]', '$[0].b' ) jdoc;
--#
-- source: suite/json/t/json_no_table.test:995
select json_extract( '[ { "a": 1 }, { "a": 2 } ]', '$[0].a' ) jdoc;
--#
-- source: suite/json/t/json_no_table.test:998
select json_extract( '[ { "a": 1 }, { "a": 2 } ]', '$[*].a' ) jdoc;
--#
-- source: suite/json/t/json_no_table.test:1001
select json_extract( '[ { "a": 1 }, { "b": 2 } ]', '$[*].a' ) jdoc;
--#
-- source: suite/json/t/json_no_table.test:1004
select json_extract( '[ { "a": [3,4] }, { "b": 2 } ]', '$[0].a' ) jdoc;
--#
-- source: suite/json/t/json_no_table.test:1007
select json_extract( '[ { "a": [3,4] }, { "b": 2 } ]', '$[*].a' ) jdoc;
--#
-- source: suite/json/t/json_no_table.test:1010
select json_extract( '[ { "a": [3,4] }, { "b": 2 } ]', '$[0].a', '$[1].a' ) jdoc;
--#
-- source: suite/json/t/json_no_table.test:1017
select json_array_append(NULL, '$.b', cast(1 as json));
--#
-- source: suite/json/t/json_no_table.test:1018
select json_array_append('[1,2,3]', NULL, cast(1 as json));
--#
-- source: suite/json/t/json_no_table.test:1019
select json_array_append('[1,2,3]', '$', NULL);
--#
-- source: suite/json/t/json_no_table.test:1023
select json_array_append(NULL);
--#
-- source: suite/json/t/json_no_table.test:1025
select json_array_append(NULL, NULL);
--#
-- source: suite/json/t/json_no_table.test:1027
select json_array_append(NULL, NULL, NULL, NULL);
--#
-- source: suite/json/t/json_no_table.test:1030
SELECT JSON_ARRAY_APPEND(cast('1' as json), '$', 3);
--#
-- source: suite/json/t/json_no_table.test:1031
SELECT JSON_ARRAY_APPEND(cast('{"a": 3}' as json), '$', 3);
--#
-- source: suite/json/t/json_no_table.test:1032
SELECT JSON_ARRAY_APPEND('1', '$[0]', 3);
--#
-- source: suite/json/t/json_no_table.test:1035
select json_array_append(cast('{"a": {"b": [3]}}' as json), '$**[0]', 6);
--#
-- source: suite/json/t/json_no_table.test:1037
SELECT JSON_ARRAY_APPEND('1', '$[0 to 1]', 3);
--#
-- source: suite/json/t/json_no_table.test:1043
SELECT JSON_ARRAY_APPEND('{"a": "foo", "b": "bar", "c": "wibble"}',
                  '$.b', cast(4 as json),
                  '$.c', cast('"grape"' as json));
--#
-- source: suite/json/t/json_no_table.test:1049
SELECT JSON_ARRAY_APPEND('{"a" : "foo","b": [1, 2, 3], "c": ["apple", "pear"]}',
                 '$.b', cast(4 as json),
                 '$.c', cast('"grape"' as json));
--#
-- source: suite/json/t/json_no_table.test:1054
SELECT JSON_ARRAY_APPEND('{"a" : "foo","b": [1, 2, 3], "c": ["apple", "pear"]}',
                 '$.b', 4,
                 '$.c', 'grape');
--#
-- source: suite/json/t/json_no_table.test:1060
select json_array_append( '[[], [], []]', '$[*]', 3, '$[*]', 4);
--#
-- source: suite/json/t/json_no_table.test:1062
select json_array_append( '[[], "not array", []]', '$[*]', 3, '$[*]', 4);
--#
-- source: suite/json/t/json_no_table.test:1066
SELECT JSON_ARRAY_APPEND
(
   '{ "a" : "foo", "b" : "bar", "c" : "wibble" }',
   '$.b', 4,
   '$.c', "grape"
);
--#
-- source: suite/json/t/json_no_table.test:1074
SELECT JSON_ARRAY_APPEND
(
   '{ "a" : "foo", "b" : [ 1, 2, 3 ], "c" : [ "apple", "pear" ] }',
   '$.b', 4,
   '$.c', "grape"
);
--#
-- source: suite/json/t/json_no_table.test:1085
select json_array_append('{"a":1}', '$[0]', 100);
--#
-- source: suite/json/t/json_no_table.test:1086
select json_array_append('3', '$[0]', 100);
--#
-- source: suite/json/t/json_no_table.test:1087
select json_array_append('3', '$[0][0][0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:1094
select json_insert(NULL, '$.b', cast(1 as json));
--#
-- source: suite/json/t/json_no_table.test:1095
select json_insert('[1,2,3]', NULL, cast(1 as json));
--#
-- source: suite/json/t/json_no_table.test:1096
select json_insert('[1,2,3]', '$[3]', NULL);
--#
-- source: suite/json/t/json_no_table.test:1100
select json_insert(NULL);
--#
-- source: suite/json/t/json_no_table.test:1102
select json_insert(NULL, NULL);
--#
-- source: suite/json/t/json_no_table.test:1104
select json_insert(NULL, NULL, NULL, NULL);
--#
-- source: suite/json/t/json_no_table.test:1108
select json_insert('[1,2,3]', '$[0]', 4);
--#
-- source: suite/json/t/json_no_table.test:1109
select json_insert('[1,2,3]', '$[1]', 4);
--#
-- source: suite/json/t/json_no_table.test:1110
select json_insert('[1,2,3]', '$[2]', 4);
--#
-- source: suite/json/t/json_no_table.test:1111
select json_insert('[1,2,3]', '$[3]', 4);
--#
-- source: suite/json/t/json_no_table.test:1112
select json_insert('[1,2,3]', '$[10]', 4);
--#
-- source: suite/json/t/json_no_table.test:1113
select json_insert('[1,2,3]', '$[last]', 4);
--#
-- source: suite/json/t/json_no_table.test:1114
select json_insert('[1,2,3]', '$[last-1]', 4);
--#
-- source: suite/json/t/json_no_table.test:1115
select json_insert('[1,2,3]', '$[last-2]', 4);
--#
-- source: suite/json/t/json_no_table.test:1116
select json_insert('[1,2,3]', '$[last-3]', 4);
--#
-- source: suite/json/t/json_no_table.test:1117
select json_insert('[1,2,3]', '$[last-10]', 4);
--#
-- source: suite/json/t/json_no_table.test:1119
select json_insert('[]', '$[0]', 1);
--#
-- source: suite/json/t/json_no_table.test:1120
select json_insert('[]', '$[1]', 1);
--#
-- source: suite/json/t/json_no_table.test:1121
select json_insert('[]', '$[last]', 1);
--#
-- source: suite/json/t/json_no_table.test:1122
select json_insert('[]', '$[last-1]', 1);
--#
-- source: suite/json/t/json_no_table.test:1124
select json_insert('{"c":4}', '$.c', 4);
--#
-- source: suite/json/t/json_no_table.test:1125
select json_insert('{"c":4}', '$.a', 4);
--#
-- source: suite/json/t/json_no_table.test:1127
select json_insert('1', '$', 4);
--#
-- source: suite/json/t/json_no_table.test:1128
select json_insert('1', '$[0]', 4);
--#
-- source: suite/json/t/json_no_table.test:1129
select json_insert('1', '$[1]', 4);
--#
-- source: suite/json/t/json_no_table.test:1130
select json_insert('1', '$[10]', '4', '$[11]', 5);
--#
-- source: suite/json/t/json_no_table.test:1131
select json_insert('1', '$[last]', 4);
--#
-- source: suite/json/t/json_no_table.test:1132
select json_insert('1', '$[last-1]', 4);
--#
-- source: suite/json/t/json_no_table.test:1133
select json_insert('1', '$[last-10]', '4', '$[last-11]', 5);
--#
-- source: suite/json/t/json_no_table.test:1135
select json_insert('[1,2,3]', '$[2][0]', 4);
--#
-- source: suite/json/t/json_no_table.test:1136
select json_insert('[1,2,3]', '$[2][1]', 4);
--#
-- source: suite/json/t/json_no_table.test:1137
select json_insert('[1,2,3]', '$[2][2]', 4);
--#
-- source: suite/json/t/json_no_table.test:1138
select json_insert('[1,2,3]', '$[2][last]', 4);
--#
-- source: suite/json/t/json_no_table.test:1139
select json_insert('[1,2,3]', '$[2][last-1]', 4);
--#
-- source: suite/json/t/json_no_table.test:1140
select json_insert('[1,2,3]', '$[2][last-2]', 4);
--#
-- source: suite/json/t/json_no_table.test:1142
select json_insert('{"a": 3}', '$.a[0]', 4);
--#
-- source: suite/json/t/json_no_table.test:1143
select json_insert('{"a": 3}', '$.a[1]', 4, '$.a[2]', '5');
--#
-- source: suite/json/t/json_no_table.test:1144
select json_insert('{"a": 3}', '$.a[last]', 4);
--#
-- source: suite/json/t/json_no_table.test:1145
select json_insert('{"a": 3}', '$.a[last-1]', 4, '$.a[last-2]', '5');
--#
-- source: suite/json/t/json_no_table.test:1149
select json_insert(cast('{"a": [1], "b": 2}' as json), '$.*[1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1151
select json_insert(cast('{"a": 1, "b": 2}' as json), '$.*[1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1154
select json_insert(cast('{"a": {"b": 3}}' as json),   '$.a.*[1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1156
select json_insert(cast('{"a": {"b": [3]}}' as json), '$.a.*[1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1158
select json_insert(cast('{"a": {"b": 3}}' as json),   '$**[1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1160
select json_insert(cast('{"a": {"b": [3]}}' as json), '$**[1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1163
select json_insert(cast('[1]' as json), '$[*][1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1165
select json_insert(cast('[1]' as json), '$**[1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1167
select json_insert(cast('[1, [2], 3]' as json), '$[*][1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1169
select json_insert(cast('[1, [2], 3]' as json), '$**[1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1172
select json_insert(cast('[[1]]' as json), '$[*][1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1174
select json_insert(cast('[[1]]' as json), '$**[1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1177
select json_insert(cast('[1, [2], 3]' as json), '$[1 to 2]', 6);
--#
-- source: suite/json/t/json_no_table.test:1180
select json_insert(cast('{"a": 3}' as json), '$[1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1186
SELECT JSON_INSERT('{ "a" : "foo", "b" : [ 1, 2, 3 ] }', '$.a', true);
--#
-- source: suite/json/t/json_no_table.test:1189
SELECT JSON_INSERT('{ "a" : "foo", "b" : [ 1, 2, 3 ] }', '$.c', 123);
--#
-- source: suite/json/t/json_no_table.test:1192
SELECT JSON_INSERT('{ "a" : "foo", "b" : [ 1, 2, 3 ] }', '$.c', '123');
--#
-- source: suite/json/t/json_no_table.test:1195
SELECT JSON_INSERT('{ "a" : "foo", "b" : [ 1, 2, 3 ] }', '$.a[1]', true);
--#
-- source: suite/json/t/json_no_table.test:1198
SELECT JSON_INSERT('{ "a" : "foo"}', '$.b', true, '$.b', false);
--#
-- source: suite/json/t/json_no_table.test:1202
SELECT JSON_INSERT
(
  '{ "a" : "foo", "b" : [ 1, 2, 3 ] }',
  '$.a',
  true
);
--#
-- source: suite/json/t/json_no_table.test:1210
SELECT JSON_INSERT
(
  '{ "a" : "foo", "b" : [ 1, 2, 3 ] }',
  '$.c',
  123
);
--#
-- source: suite/json/t/json_no_table.test:1218
SELECT JSON_INSERT
(
  '{ "a" : "foo", "b" : [ 1, 2, 3 ] }',
  '$.c',
  '123'
);
--#
-- source: suite/json/t/json_no_table.test:1226
SELECT JSON_INSERT
(
  '{ "a" : "foo", "b" : [ 1, 2, 3 ] }',
  '$.a[1]',
  true
);
--#
-- source: suite/json/t/json_no_table.test:1234
SELECT JSON_INSERT
(
   '{ "a" : "foo"}',
   '$.b', true,
   '$.b', false
);
--#
-- source: suite/json/t/json_no_table.test:1246
select json_array_insert(NULL, '$.b[1]', 1);
--#
-- source: suite/json/t/json_no_table.test:1247
select json_array_insert('[1,2,3]', NULL, 1);
--#
-- source: suite/json/t/json_no_table.test:1248
select json_array_insert('[1,2,3]', '$[3]', NULL);
--#
-- source: suite/json/t/json_no_table.test:1252
select json_array_insert(NULL);
--#
-- source: suite/json/t/json_no_table.test:1254
select json_array_insert(NULL, NULL);
--#
-- source: suite/json/t/json_no_table.test:1256
select json_array_insert(NULL, NULL, NULL, NULL);
--#
-- source: suite/json/t/json_no_table.test:1260
select json_array_insert('true', '$', 1);
--#
-- source: suite/json/t/json_no_table.test:1262
select json_array_insert('true', '$.a', 1);
--#
-- source: suite/json/t/json_no_table.test:1264
select json_array_insert('true', '$.a[1].b', 1);
--#
-- source: suite/json/t/json_no_table.test:1267
select json_array_insert( 'true', '$[0]', false );
--#
-- source: suite/json/t/json_no_table.test:1268
select json_array_insert( 'true', '$[1]', false );
--#
-- source: suite/json/t/json_no_table.test:1269
select json_array_insert( '{ "a": true }', '$.a[0]', false );
--#
-- source: suite/json/t/json_no_table.test:1270
select json_array_insert( '{ "a": true }', '$.a[1]', false );
--#
-- source: suite/json/t/json_no_table.test:1273
select json_array_insert( '[]', '$[0]', false );
--#
-- source: suite/json/t/json_no_table.test:1274
select json_array_insert( '[]', '$[1]', false );
--#
-- source: suite/json/t/json_no_table.test:1275
select json_array_insert( '[]', '$[last]', false );
--#
-- source: suite/json/t/json_no_table.test:1276
select json_array_insert( '[]', '$[last-1]', false );
--#
-- source: suite/json/t/json_no_table.test:1277
select json_array_insert( '[true]', '$[0]', false );
--#
-- source: suite/json/t/json_no_table.test:1278
select json_array_insert( '[true]', '$[1]', false );
--#
-- source: suite/json/t/json_no_table.test:1279
select json_array_insert( '[true]', '$[2]', false );
--#
-- source: suite/json/t/json_no_table.test:1280
select json_array_insert( '{ "a": [] }', '$.a[0]', false );
--#
-- source: suite/json/t/json_no_table.test:1281
select json_array_insert( '{ "a": [] }', '$.a[1]', false );
--#
-- source: suite/json/t/json_no_table.test:1282
select json_array_insert( '{ "a": [true] }', '$.a[0]', false );
--#
-- source: suite/json/t/json_no_table.test:1283
select json_array_insert( '{ "a": [true] }', '$.a[1]', false );
--#
-- source: suite/json/t/json_no_table.test:1284
select json_array_insert( '{ "a": [true] }', '$.a[2]', false );
--#
-- source: suite/json/t/json_no_table.test:1285
select json_array_insert( '{ "a": [true] }', '$.a[last]', false );
--#
-- source: suite/json/t/json_no_table.test:1286
select json_array_insert( '{ "a": [true] }', '$.a[last-1]', false );
--#
-- source: suite/json/t/json_no_table.test:1289
select json_array_insert( '[1, 2, 3, 4]', '$[0]', false );
--#
-- source: suite/json/t/json_no_table.test:1290
select json_array_insert( '[1, 2, 3, 4]', '$[1]', false );
--#
-- source: suite/json/t/json_no_table.test:1291
select json_array_insert( '[1, 2, 3, 4]', '$[2]', false );
--#
-- source: suite/json/t/json_no_table.test:1292
select json_array_insert( '[1, 2, 3, 4]', '$[3]', false );
--#
-- source: suite/json/t/json_no_table.test:1293
select json_array_insert( '[1, 2, 3, 4]', '$[4]', false );
--#
-- source: suite/json/t/json_no_table.test:1294
select json_array_insert( '[1, 2, 3, 4]', '$[5]', false );
--#
-- source: suite/json/t/json_no_table.test:1295
select json_array_insert( '[1, 2, 3, 4]', '$[last]', false );
--#
-- source: suite/json/t/json_no_table.test:1296
select json_array_insert( '[1, 2, 3, 4]', '$[last-1]', false );
--#
-- source: suite/json/t/json_no_table.test:1297
select json_array_insert( '[1, 2, 3, 4]', '$[last-2]', false );
--#
-- source: suite/json/t/json_no_table.test:1298
select json_array_insert( '[1, 2, 3, 4]', '$[last-3]', false );
--#
-- source: suite/json/t/json_no_table.test:1299
select json_array_insert( '[1, 2, 3, 4]', '$[last-4]', false );
--#
-- source: suite/json/t/json_no_table.test:1301
select json_array_insert( '{ "a": [1, 2, 3, 4] }', '$.a[0]', false );
--#
-- source: suite/json/t/json_no_table.test:1302
select json_array_insert( '{ "a": [1, 2, 3, 4] }', '$.a[1]', false );
--#
-- source: suite/json/t/json_no_table.test:1303
select json_array_insert( '{ "a": [1, 2, 3, 4] }', '$.a[2]', false );
--#
-- source: suite/json/t/json_no_table.test:1304
select json_array_insert( '{ "a": [1, 2, 3, 4] }', '$.a[3]', false );
--#
-- source: suite/json/t/json_no_table.test:1305
select json_array_insert( '{ "a": [1, 2, 3, 4] }', '$.a[4]', false );
--#
-- source: suite/json/t/json_no_table.test:1306
select json_array_insert( '{ "a": [1, 2, 3, 4] }', '$.a[5]', false );
--#
-- source: suite/json/t/json_no_table.test:1307
select json_array_insert( '{ "a": [1, 2, 3, 4] }', '$.a[last]', false );
--#
-- source: suite/json/t/json_no_table.test:1308
select json_array_insert( '{ "a": [1, 2, 3, 4] }', '$.a[last-1]', false );
--#
-- source: suite/json/t/json_no_table.test:1309
select json_array_insert( '{ "a": [1, 2, 3, 4] }', '$.a[last-4]', false );
--#
-- source: suite/json/t/json_no_table.test:1312
select json_array_insert( '{ "a": [1, 2, 3, 4] }', '$.b[0]', false );
--#
-- source: suite/json/t/json_no_table.test:1313
select json_array_insert( '{ "a": [1, 2, 3, 4] }', '$.b[1]', false );
--#
-- source: suite/json/t/json_no_table.test:1316
select json_array_insert( '"a"', '$[0]', true );
--#
-- source: suite/json/t/json_no_table.test:1317
select json_array_insert( '[ "a" ]', '$[0][0]', true );
--#
-- source: suite/json/t/json_no_table.test:1318
select json_array_insert( '"a"', '$[1]', true );
--#
-- source: suite/json/t/json_no_table.test:1321
select json_insert('[]', '$.a.*[1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1323
select json_insert('[]', '$**[1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1325
select json_insert('[]', '$[*][1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1327
select json_insert('[]', '$[1 to 2]', 6);
--#
-- source: suite/json/t/json_no_table.test:1330
select json_array_insert( '[ 1, 2, 3 ]', '$[1]', true, '$[1]', false );
--#
-- source: suite/json/t/json_no_table.test:1331
select json_array_insert( '[ 1, 2, 3 ]', '$[1]',
       cast( '[ "a", "b", "c", "d" ]' as json ), '$[1][2]', false );
--#
-- source: suite/json/t/json_no_table.test:1336
SELECT JSON_ARRAY_INSERT(JSON_EXTRACT('[1', '$'), '$[0]', 1);
--#
-- source: suite/json/t/json_no_table.test:1340
select json_array_insert( '[ 1, 2, 3 ]', '$[1]', json_extract( '[', '$' ) );
--#
-- source: suite/json/t/json_no_table.test:1347
select json_set(NULL, '$.b', cast(1 as json));
--#
-- source: suite/json/t/json_no_table.test:1348
select json_set('[1,2,3]', NULL, cast(1 as json));
--#
-- source: suite/json/t/json_no_table.test:1349
select json_set('[1,2,3]', '$[3]', NULL);
--#
-- source: suite/json/t/json_no_table.test:1353
select json_set(NULL);
--#
-- source: suite/json/t/json_no_table.test:1355
select json_set(NULL, NULL);
--#
-- source: suite/json/t/json_no_table.test:1357
select json_set(NULL, NULL, NULL, NULL);
--#
-- source: suite/json/t/json_no_table.test:1359
SELECT JSON_SET('[', '$[0]', 0);
--#
-- source: suite/json/t/json_no_table.test:1363
SELECT JSON_SET('{}', '$.name', JSON_EXTRACT('', '$'));
--#
-- source: suite/json/t/json_no_table.test:1367
select json_set('[1,2,3]', '$[2]', 4);
--#
-- source: suite/json/t/json_no_table.test:1368
select json_set('[1,2,3]', '$[3]', 4);
--#
-- source: suite/json/t/json_no_table.test:1369
select json_set('[1,2,3]', '$[10]', 4);
--#
-- source: suite/json/t/json_no_table.test:1371
select json_set('[]', '$[0]', 1);
--#
-- source: suite/json/t/json_no_table.test:1372
select json_set('[]', '$[1]', 1);
--#
-- source: suite/json/t/json_no_table.test:1373
select json_set('[]', '$[last]', 1);
--#
-- source: suite/json/t/json_no_table.test:1374
select json_set('[]', '$[last-1]', 1);
--#
-- source: suite/json/t/json_no_table.test:1376
select json_set('{"c":4}', '$.c', 5);
--#
-- source: suite/json/t/json_no_table.test:1377
select json_set('{"c":4}', '$.a', 5);
--#
-- source: suite/json/t/json_no_table.test:1379
select json_set('1', '$', 4);
--#
-- source: suite/json/t/json_no_table.test:1380
select json_set('1', '$[0]', 4);
--#
-- source: suite/json/t/json_no_table.test:1381
select json_set('1', '$[1]', 4);
--#
-- source: suite/json/t/json_no_table.test:1382
select json_set('1', '$[10]', '4', '$[11]', 5);
--#
-- source: suite/json/t/json_no_table.test:1383
select json_set('1', '$[last]', 4);
--#
-- source: suite/json/t/json_no_table.test:1384
select json_set('1', '$[last-1]', 4);
--#
-- source: suite/json/t/json_no_table.test:1385
select json_set('1', '$[last-10]', '4', '$[last-11]', 5);
--#
-- source: suite/json/t/json_no_table.test:1387
select json_set('[1,2,3]', '$[2][0]', 4);
--#
-- source: suite/json/t/json_no_table.test:1388
select json_set('[1,2,3]', '$[2][2]', 4);
--#
-- source: suite/json/t/json_no_table.test:1389
select json_set('[1,2,3]', '$[2][last]', 4);
--#
-- source: suite/json/t/json_no_table.test:1390
select json_set('[1,2,3]', '$[2][last-2]', 4);
--#
-- source: suite/json/t/json_no_table.test:1392
select json_set('{"a": 3}', '$.a[0]', 4);
--#
-- source: suite/json/t/json_no_table.test:1393
select json_set('{"a": 3}', '$.a[1]', 4, '$.a[2]', '5');
--#
-- source: suite/json/t/json_no_table.test:1394
select json_set('{"a": 3}', '$.a[last]', 4);
--#
-- source: suite/json/t/json_no_table.test:1395
select json_set('{"a": 3}', '$.a[last-1]', 4, '$.a[last-2]', '5');
--#
-- source: suite/json/t/json_no_table.test:1399
select json_set(cast('{"a": {"b": [3]}}' as json), '$**[1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1401
SELECT JSON_SET('[1,2,3]', '$[*]', 4);
--#
-- source: suite/json/t/json_no_table.test:1403
SELECT JSON_SET('[1,2,3]', '$[1 to 2]', 4);
--#
-- source: suite/json/t/json_no_table.test:1409
SELECT JSON_SET('{ "a" : "foo", "b" : [ 1, 2, 3 ] }',
                '$.a',
                JSON_OBJECT());
--#
-- source: suite/json/t/json_no_table.test:1427
SELECT JSON_SET('{ "a" : "foo"}', '$.a',
                JSON_OBJECT( 'b', false ), '$.a.c', true);
--#
-- source: suite/json/t/json_no_table.test:1431
select json_set('{ "a" : "foo", "b" : [ 1, 2, 3 ] }',
               '$.a',
               cast('{}' as json));
--#
-- source: suite/json/t/json_no_table.test:1436
select json_set('{ "a" : "foo", "b" : [ 1, 2, 3 ] }',
               '$.c',
               cast('[true, false]' as json));
--#
-- source: suite/json/t/json_no_table.test:1441
select json_set('1', '$[3]', 2);
--#
-- source: suite/json/t/json_no_table.test:1444
select json_set('{ "a" : "foo"}', '$.a',
               cast('{"b": false}' as json), '$.a.c', true);
--#
-- source: suite/json/t/json_no_table.test:1449
SELECT JSON_SET
(
  '{ "a" : "foo", "b" : [ 1, 2, 3 ] }',
  '$.a',
  JSON_OBJECT()
);
--#
-- source: suite/json/t/json_no_table.test:1457
SELECT JSON_SET
(
  '{ "a" : "foo", "b" : [ 1, 2, 3 ] }',
  '$.c',
  JSON_ARRAY( true, false )
);
--#
-- source: suite/json/t/json_no_table.test:1465
SELECT JSON_SET
(
  '{ "a" : "foo", "b" : [ 1, 2, 3 ] }',
  '$.c',
  JSON_ARRAY( CAST( 'true' AS JSON ), CAST( 'false' AS JSON ) )
);
--#
-- source: suite/json/t/json_no_table.test:1473
SELECT JSON_SET
(
  '1',
  '$[3]',
  2
);
--#
-- source: suite/json/t/json_no_table.test:1481
SELECT JSON_SET
(
   '{ "a" : "foo"}',
   '$.a', JSON_OBJECT( 'b', false ),
   '$.a.c', true
);
--#
-- source: suite/json/t/json_no_table.test:1493
select json_replace(NULL, '$.b', cast(1 as json));
--#
-- source: suite/json/t/json_no_table.test:1494
select json_replace('[1,2,3]', NULL, cast(1 as json));
--#
-- source: suite/json/t/json_no_table.test:1495
select json_replace('[1,2,3]', '$[2]', NULL);
--#
-- source: suite/json/t/json_no_table.test:1499
select json_replace(NULL);
--#
-- source: suite/json/t/json_no_table.test:1501
select json_replace(NULL, NULL);
--#
-- source: suite/json/t/json_no_table.test:1503
select json_replace(NULL, NULL, NULL, NULL);
--#
-- source: suite/json/t/json_no_table.test:1507
select json_replace('[1,2,3]', '$[2]', 4);
--#
-- source: suite/json/t/json_no_table.test:1508
select json_replace('[1,2,3]', '$[3]', 4);
--#
-- source: suite/json/t/json_no_table.test:1509
select json_replace('[1,2,3]', '$[10]', 4);
--#
-- source: suite/json/t/json_no_table.test:1510
select json_replace('[1,2,3]', '$[last]', 4);
--#
-- source: suite/json/t/json_no_table.test:1511
select json_replace('[1,2,3]', '$[last-1]', 4);
--#
-- source: suite/json/t/json_no_table.test:1512
select json_replace('[1,2,3]', '$[last-10]', 4);
--#
-- source: suite/json/t/json_no_table.test:1514
select json_replace('{"c":4}', '$.c', 5);
--#
-- source: suite/json/t/json_no_table.test:1515
select json_replace('{"c":4}', '$.a', 5);
--#
-- source: suite/json/t/json_no_table.test:1517
select json_replace('1', '$', 4);
--#
-- source: suite/json/t/json_no_table.test:1518
select json_replace('1', '$[0]', 4);
--#
-- source: suite/json/t/json_no_table.test:1519
select json_replace('1', '$[1]', 4);
--#
-- source: suite/json/t/json_no_table.test:1520
select json_replace('1', '$[10]', '4', '$[11]', 5);
--#
-- source: suite/json/t/json_no_table.test:1522
select json_replace('[1,2,3]', '$[2][0]', 4);
--#
-- source: suite/json/t/json_no_table.test:1523
select json_replace('[1,2,3]', '$[2][2]', 4);
--#
-- source: suite/json/t/json_no_table.test:1525
select json_replace('{"a": 3}', '$.a[0]', 4);
--#
-- source: suite/json/t/json_no_table.test:1526
select json_replace('{"a": 3}', '$.a[1]', 4, '$.a[2]', '5');
--#
-- source: suite/json/t/json_no_table.test:1530
SELECT JSON_REPLACE('[1,2,3]', '$**.a', 4);
--#
-- source: suite/json/t/json_no_table.test:1532
SELECT JSON_REPLACE('[1,2,3]', '$[*]', 4);
--#
-- source: suite/json/t/json_no_table.test:1534
SELECT JSON_REPLACE('[1,2,3]', '$[1 to 2]', 4);
--#
-- source: suite/json/t/json_no_table.test:1539
SELECT JSON_REPLACE('{ "a" : "foo", "b" : [ 1, 2, 3 ] }',
                   '$.c',
                   true);
--#
-- source: suite/json/t/json_no_table.test:1544
SELECT JSON_REPLACE('{ "a" : "foo", "b" : [ 1, 2, 3 ] }',
                   '$.a[0]',
                   true);
--#
-- source: suite/json/t/json_no_table.test:1549
SELECT JSON_REPLACE('{ "a" : "foo", "b" : [ 1, 2, 3 ] }',
                   '$.b[5]',
                   true);
--#
-- source: suite/json/t/json_no_table.test:1558
select json_array(NULL, '$.b', cast(1 as json));
--#
-- source: suite/json/t/json_no_table.test:1559
select json_array('[1,2,3]', NULL, cast(1 as json));
--#
-- source: suite/json/t/json_no_table.test:1560
select json_array('[1,2,3]', '$[3]', NULL);
--#
-- source: suite/json/t/json_no_table.test:1564
select json_array();
--#
-- source: suite/json/t/json_no_table.test:1565
select json_array(3.14);
--#
-- source: suite/json/t/json_no_table.test:1566
select json_array('[1,2,3]');
--#
-- source: suite/json/t/json_no_table.test:1567
select json_array(cast('[1,2,3]' as json));
--#
-- source: suite/json/t/json_no_table.test:1568
select json_array(1,2,3);
--#
-- source: suite/json/t/json_no_table.test:1569
select json_array(b'0', b'1', b'10');
--#
-- source: suite/json/t/json_no_table.test:1572
SELECT JSON_ARRAY();
--#
-- source: suite/json/t/json_no_table.test:1580
select json_object( 'a' );
--#
-- source: suite/json/t/json_no_table.test:1582
select json_object( 'a', 1, 'b' );
--#
-- source: suite/json/t/json_no_table.test:1586
select json_object( null, 1 );
--#
-- source: suite/json/t/json_no_table.test:1589
select json_object();
--#
-- source: suite/json/t/json_no_table.test:1590
select json_object( 'a', null );
--#
-- source: suite/json/t/json_no_table.test:1591
select json_object( 'a', 1 );
--#
-- source: suite/json/t/json_no_table.test:1592
select json_object( 'a', 1, 'b', 'foo' );
--#
-- source: suite/json/t/json_no_table.test:1593
select json_object( 'a', 1, 'b', 'foo', 'c', cast( '{ "d": "wibble" }' as json ) );
--#
-- source: suite/json/t/json_no_table.test:1594
select json_object( 'a', true, 'b', false, 'c', cast( 'null' as json) );
--#
-- source: suite/json/t/json_no_table.test:1595
select json_valid( json_object( '"a"', 1 ) );
--#
-- source: suite/json/t/json_no_table.test:1598
select json_object( REPEAT('a', 64 * 1024), 1 );
--#
-- source: suite/json/t/json_no_table.test:1601
select json_object(json_array(), json_array());
--#
-- source: suite/json/t/json_no_table.test:1602
select json_object( cast(json_array() as char), json_array());
--#
-- source: suite/json/t/json_no_table.test:1604
select json_object( 1, json_array());
--#
-- source: suite/json/t/json_no_table.test:1605
select json_object( cast(1 as char), json_array());
--#
-- source: suite/json/t/json_no_table.test:1608
SELECT JSON_OBJECT('a', 1, 'b', 2, 'a', 3);
--#
-- source: suite/json/t/json_no_table.test:1611
SELECT JSON_OBJECT();
--#
-- source: suite/json/t/json_no_table.test:1619
select json_search();
--#
-- source: suite/json/t/json_no_table.test:1621
select json_search( '{ "a": true }' );
--#
-- source: suite/json/t/json_no_table.test:1623
select json_search( '{ "a": true }', 'one' );
--#
-- source: suite/json/t/json_no_table.test:1626
select json_search( null, 'one', 'foo' );
--#
-- source: suite/json/t/json_no_table.test:1627
select json_search( '{ "a": "foo" }', null, 'foo' );
--#
-- source: suite/json/t/json_no_table.test:1630
select json_search( '{ "a": "foo" }', 'one', 'foo', null, null );
--#
-- source: suite/json/t/json_no_table.test:1631
select json_search( '{ "a": "foo" }', 'one', 'foo', null, '$.a', null );
--#
-- source: suite/json/t/json_no_table.test:1635
select json_search( '{ "a": "foo" }', 'twof', 'foo' );
--#
-- source: suite/json/t/json_no_table.test:1637
select json_search( '{ "a": "foo" }', 'two', 'foo' );
--#
-- source: suite/json/t/json_no_table.test:1641
select json_search( '{ "a": "foo" }', 'one', 'foo', 'ab' );
--#
-- source: suite/json/t/json_no_table.test:1645
select json_search( '{ "a": "foo" }', 'one', 'foo', null, '$a' );
--#
-- source: suite/json/t/json_no_table.test:1647
select json_search( '{ "a": "foo" }', 'all', 'foo', null, '$.a', '$b' );
--#
-- source: suite/json/t/json_no_table.test:1650
select json_search(a, b, c);
--#
-- source: suite/json/t/json_no_table.test:1653
select json_search( '{ "a": "foobar" }', 'one', 'foo%' );
--#
-- source: suite/json/t/json_no_table.test:1654
select json_search( '{ "a": "foobar", "b": "focus", "c": [ "arm", "foot", "shoulder" ] }', 'one', 'foo%' );
--#
-- source: suite/json/t/json_no_table.test:1655
select json_search( '{ "a": "foobar", "b": "focus", "c": [ "arm", "foot", "shoulder" ] }', 'all', 'foo%' );
--#
-- source: suite/json/t/json_no_table.test:1656
select json_search( '{ "a": "foobar", "b": "focus", "c": [ "arm", "foot", "shoulder" ] }', 'all', 'f__us' );
--#
-- source: suite/json/t/json_no_table.test:1658
select json_search( '{ "a": [ "foolish", "folly", "foolhardy"  ], "b" : "fool" }', 'all', 'foo%', null, '$.a' );
--#
-- source: suite/json/t/json_no_table.test:1659
select json_search( '{ "a": [ "foolish", "folly", "foolhardy"  ], "b" : "fool" }', 'all', 'foo%', null, '$.a', '$.b' );
--#
-- source: suite/json/t/json_no_table.test:1660
select json_search( '{ "a": [ "foolish", "folly", "foolhardy"  ], "b" : "fool" }', 'one', 'foo%', null, '$.a', '$.b' );
--#
-- source: suite/json/t/json_no_table.test:1662
select json_search( '{ "a": [ "foolish", "folly", "foolhardy"  ], "b" : "fool" }', 'ALL', 'foo%', null, '$.a' );
--#
-- source: suite/json/t/json_no_table.test:1663
select json_search( '{ "a": [ "foolish", "folly", "foolhardy"  ], "b" : "fool" }', 'aLl', 'foo%', null, '$.a', '$.b' );
--#
-- source: suite/json/t/json_no_table.test:1664
select json_search( '{ "a": [ "foolish", "folly", "foolhardy"  ], "b" : "fool" }', 'ONE', 'foo%', null, '$.a', '$.b' );
--#
-- source: suite/json/t/json_no_table.test:1667
select json_search
(
  '[ { "a": { "b": { "c": "fool" } } }, { "b": { "c": "shoulder" } }, { "c": { "c": "food"} } ]',
  'all',
  'foo%',
  null,
  '$**.c'
);
--#
-- source: suite/json/t/json_no_table.test:1676
select json_search
(
  '[ { "a": { "b": { "c": "showtime" } } }, { "b": { "c": "shoulder" } }, { "c": { "c": "shoe"} } ]',
  'all',
  'sho%',
  null,
  '$**.c'
);
--#
-- source: suite/json/t/json_no_table.test:1685
select json_search
(
  '[ { "a": { "b": { "c": "showtime" } } }, { "b": { "c": "shoulder" } }, { "c": { "c": "shoe"} } ]',
  'all',
  'sho%e',
  null,
  '$**.c'
);
--#
-- source: suite/json/t/json_no_table.test:1694
select json_search
(
  '[ { "a": { "b": { "c": "showtime" } } }, { "b": { "c": "shoulder" } }, { "c": { "c": "shoe"} } ]',
  'all',
  'sho%',
  null,
  '$[*].c'
);
--#
-- source: suite/json/t/json_no_table.test:1703
select json_search
(
  '[ { "a": { "b": { "c": "showtime" } } }, [ { "b": { "c": "shout" } }, { "c": { "c": "shoe"} } ] ]',
  'all',
  'sho%',
  null,
  '$[1]**.c'
);
--#
-- source: suite/json/t/json_no_table.test:1713
select json_search( '[ "footbar", "foo%bar" ]', 'all', 'foo%bar' );
--#
-- source: suite/json/t/json_no_table.test:1714
select json_search( '[ "footbar", "foo%bar" ]', 'all', 'foo\%bar' );
--#
-- source: suite/json/t/json_no_table.test:1715
select json_search( '[ "footbar", "foo%bar" ]', 'all', 'foo|%bar', '|' );
--#
-- source: suite/json/t/json_no_table.test:1716
select json_search( '[ "footbar", "foo%bar" ]', 'all', 'foo|%bar', '|', '$[0]' );
--#
-- source: suite/json/t/json_no_table.test:1717
select json_search( '[ "footbar", "foo%bar" ]', 'all', 'foo|%bar', '|', '$[0]', '$[1]' );
--#
-- source: suite/json/t/json_no_table.test:1718
select json_search( '[ "footbar", "foo%bar" ]', 'all', 'foo|%bar', '|', '$[0]', '$[1]', '$[2]' );
--#
-- source: suite/json/t/json_no_table.test:1720
select json_search( '[ "footbar", "foo%bar" ]', 'all', 'foo\%bar', null );
--#
-- source: suite/json/t/json_no_table.test:1721
select json_search( '[ "footbar", "foo%bar" ]', 'all', 'foo\%bar', null, '$[0]' );
--#
-- source: suite/json/t/json_no_table.test:1722
select json_search( '[ "footbar", "foo%bar" ]', 'all', 'foo\%bar', null, '$[1]' );
--#
-- source: suite/json/t/json_no_table.test:1724
select json_search( '[ "footbar", "foo%bar" ]', 'all', 'foo|%bar', '|', '$[1]' );
--#
-- source: suite/json/t/json_no_table.test:1727
select json_search( '[ "abc", "ABC" ]', 'all', 'aBc' );
--#
-- source: suite/json/t/json_no_table.test:1728
select json_search( '[ "abc", "ABC" ]', 'all', 'abc' );
--#
-- source: suite/json/t/json_no_table.test:1729
select json_search( '[ "abc", "ABC" ]', 'all', 'ABC' );
--#
-- source: suite/json/t/json_no_table.test:1732
select json_search( '[ 10, "10", 1.0, "1.0" ]', 'all', '1%' );
--#
-- source: suite/json/t/json_no_table.test:1736
SELECT JSON_SEARCH
(
  '{ "a" : 123, "b" : [ 123, 456 ] }',
  'one',
  '123'
);
--#
-- source: suite/json/t/json_no_table.test:1744
SELECT JSON_SEARCH
(
  '{ "a" : "123", "b" : [ 123, "789", "123", "456", "123" ] }',
  'one',
  '123',
  null,
  '$.b'
);
--#
-- source: suite/json/t/json_no_table.test:1754
SELECT JSON_SEARCH
(
  '{ "a" : "123", "b" : { "key" : "123" } }',
  'one',
  '123'
);
--#
-- source: suite/json/t/json_no_table.test:1762
SELECT JSON_SEARCH
(
  '{ "a" : "1243", "b" : { "key" : "1234" } }',
  'one',
  '123%'
);
--#
-- source: suite/json/t/json_no_table.test:1770
SELECT JSON_SEARCH
(
  '{ "a" : "1243", "b" : { "key" : "1234", "c": "directorysub%directoryabc" } }',
  'one',
  'dir%torysub@%dir%',
  '@'
);
--#
-- source: suite/json/t/json_no_table.test:1779
SELECT JSON_SEARCH
(
  '{ "a" : "1243", "b" : { "key" : "1234" } }',
  'one',
  '123%',
  null,
  '$.c'
);
--#
-- source: suite/json/t/json_no_table.test:1789
SELECT JSON_UNQUOTE
(
  JSON_SEARCH
  (
    '{ "onepotato": "foot", "one potato": "food" , "one \\"potato": "fool" }',
    'all',
    'food'
  )
);
--#
-- source: suite/json/t/json_no_table.test:1799
select json_type(case (null is null) when 1 then
                cast('null' as json) else
                cast('[1,2,3]' as json) end);
--#
-- source: suite/json/t/json_no_table.test:1803
select json_type(case (null is not null) when 1 then
                cast('null' as json) else
                cast('[1,2,3]' as json) end);
--#
-- source: suite/json/t/json_no_table.test:1807
select json_type( if(null is null,
                    cast('null' as json),
                    cast('[1,2,3]' as json)) );
--#
-- source: suite/json/t/json_no_table.test:1811
select json_type( if(null is not null,
                    cast('null' as json),
                    cast('[1,2,3]' as json)));
--#
-- source: suite/json/t/json_no_table.test:1815
select cast(json_extract(cast(concat('[', cast('["A",2]' as json), ']') as json),
            '$[0][1]') as char) = 2;
--#
-- source: suite/json/t/json_no_table.test:1822
select max(cast('[1,2,3]' as json));
--#
-- source: suite/json/t/json_no_table.test:1829
select json_quote();
--#
-- source: suite/json/t/json_no_table.test:1831
select json_quote('abc', 'def');
--#
-- source: suite/json/t/json_no_table.test:1833
select json_quote(NULL, 'def');
--#
-- source: suite/json/t/json_no_table.test:1835
select json_quote('abc', NULL);
--#
-- source: suite/json/t/json_no_table.test:1838
select json_unquote();
--#
-- source: suite/json/t/json_no_table.test:1840
select json_unquote('"abc"', '"def"');
--#
-- source: suite/json/t/json_no_table.test:1842
select json_unquote(NULL, 'def');
--#
-- source: suite/json/t/json_no_table.test:1844
select json_unquote('"abc"', NULL);
--#
-- source: suite/json/t/json_no_table.test:1846
select json_quote(NULL);
--#
-- source: suite/json/t/json_no_table.test:1847
select json_unquote(NULL);
--#
-- source: suite/json/t/json_no_table.test:1849
select json_quote('abc');
--#
-- source: suite/json/t/json_no_table.test:1855
select json_unquote('abc');
--#
-- source: suite/json/t/json_no_table.test:1857
select json_unquote('"abc"');
--#
-- source: suite/json/t/json_no_table.test:1863
select json_quote('"');
--#
-- source: suite/json/t/json_no_table.test:1864
select json_unquote('"');
--#
-- source: suite/json/t/json_no_table.test:1867
select json_quote(123);
--#
-- source: suite/json/t/json_no_table.test:1869
select json_unquote(123);
--#
-- source: suite/json/t/json_no_table.test:1871
select json_unquote('""');
--#
-- source: suite/json/t/json_no_table.test:1872
select char_length(json_unquote('""'));
--#
-- source: suite/json/t/json_no_table.test:1873
select json_unquote('"" ');
--#
-- source: suite/json/t/json_no_table.test:1874
select json_unquote(cast(json_quote('abc') as json));
--#
-- source: suite/json/t/json_no_table.test:1877
select cast('{"abc": "foo"}' as json);
--#
-- source: suite/json/t/json_no_table.test:1878
select json_unquote(cast('{"abc": "foo"}' as json));
--#
-- source: suite/json/t/json_no_table.test:1881
select json_extract(cast('{"abc": "foo"}' as json), '$.abc');
--#
-- source: suite/json/t/json_no_table.test:1882
select json_unquote(json_extract(cast('{"abc": "foo"}' as json), '$.abc'));
--#
-- source: suite/json/t/json_no_table.test:1885
select json_unquote('["a", "b", "c"]');
--#
-- source: suite/json/t/json_no_table.test:1886
select json_unquote(cast('["a", "b", "c"]' as json));
--#
-- source: suite/json/t/json_no_table.test:1888
select charset(json_unquote('"abc"'));
--#
-- source: suite/json/t/json_no_table.test:1897
select  json_quote(json_quote(json_quote('abc')));
--#
-- source: suite/json/t/json_no_table.test:1898
select  json_unquote(json_unquote(json_unquote(        
          json_quote(json_quote(json_quote('abc'))))));
--#
-- source: suite/json/t/json_no_table.test:1902
select cast(cast('2015-01-15 23:24:25' as datetime) as json);
--#
-- source: suite/json/t/json_no_table.test:1903
select json_unquote(cast(cast('2015-01-15 23:24:25' as datetime) as json));
--#
-- source: suite/json/t/json_no_table.test:1906
select cast(st_geomfromtext('point(1 1)') as json);
--#
-- source: suite/json/t/json_no_table.test:1907
select json_unquote(cast(st_geomfromtext('point(1 1)') as json));
--#
-- source: suite/json/t/json_no_table.test:1911
SELECT JSON_UNQUOTE( '"abc"' );
--#
-- source: suite/json/t/json_no_table.test:1914
SELECT JSON_UNQUOTE( '"abc' );
--#
-- source: suite/json/t/json_no_table.test:1917
SELECT JSON_UNQUOTE( 123 );
--#
-- source: suite/json/t/json_no_table.test:1920
SELECT JSON_UNQUOTE
( CAST( CAST( '"abc"' AS JSON ) AS CHAR ) );
--#
-- source: suite/json/t/json_no_table.test:1924
SELECT JSON_UNQUOTE
(
  CAST(
    JSON_EXTRACT( '{ "userName" : "fred" }', '$.userName' )
    AS CHAR
  )
) = 'fred';
--#
-- source: suite/json/t/json_no_table.test:1933
SELECT
  CAST(
    JSON_EXTRACT( '{ "userName" : "fred" }', '$.userName' )
    AS CHAR
  ) = 'fred';
--#
-- source: suite/json/t/json_no_table.test:1940
SELECT JSON_QUOTE( 'abc' );
--#
-- source: suite/json/t/json_no_table.test:1943
SELECT JSON_QUOTE( 123 );
--#
-- source: suite/json/t/json_no_table.test:1946
SELECT CAST( JSON_QUOTE( '123' ) AS JSON );
--#
-- source: suite/json/t/json_no_table.test:1953
select json_contains(NULL, NULL);
--#
-- source: suite/json/t/json_no_table.test:1954
select json_contains(cast('{"a": 1, "b": 2}' as json), NULL);
--#
-- source: suite/json/t/json_no_table.test:1955
select json_contains(NULL, cast('null' as json));
--#
-- source: suite/json/t/json_no_table.test:1956
select json_contains(cast('[1]' as json), cast('[1]' as json), NULL);
--#
-- source: suite/json/t/json_no_table.test:1959
select json_contains(cast(3.14 as json), cast(3 as json));
--#
-- source: suite/json/t/json_no_table.test:1962
select json_contains(cast('{"a": {"b": 7}}' as json), cast('{"b": 7}' as json));
--#
-- source: suite/json/t/json_no_table.test:1965
select json_contains(cast('{"a": {"b": 7}}' as json), cast('{"b": 7}' as json), '$.a');
--#
-- source: suite/json/t/json_no_table.test:1968
select json_contains(cast('[1,[2.0, 3.0]]' as json), cast('[2.0]' as json));
--#
-- source: suite/json/t/json_no_table.test:1969
select json_contains(cast('[1, 2, [3, [4, 5]], 6, 7]' as json), cast('5' as json));
--#
-- source: suite/json/t/json_no_table.test:1972
select json_contains(cast('{"a": 1, "b": 2}' as json), cast('"a"' as json));
--#
-- source: suite/json/t/json_no_table.test:1975
select json_contains(cast('[1]' as json), cast('[1,2]' as json));
--#
-- source: suite/json/t/json_no_table.test:1978
select json_contains(cast('null' as json), cast('null' as json));
--#
-- source: suite/json/t/json_no_table.test:1980
select json_contains(cast('{"a": 1, "b": 2}' as json), cast( '{"a": 1}' as json));
--#
-- source: suite/json/t/json_no_table.test:1982
select json_contains(cast('[1, 2, 3]' as json), cast('[1, 3]' as json));
--#
-- source: suite/json/t/json_no_table.test:1984
select json_contains(cast('[1, 2, 3]' as json), cast(3 as json));
--#
-- source: suite/json/t/json_no_table.test:1986
select json_contains(cast('{"person": {"id": 1, "country": "norway"}}' as json),
                    cast('{"person": {"country": "norway"}}' as json));
--#
-- source: suite/json/t/json_no_table.test:1989
select json_contains(cast('[1,3,5]' as json), cast('[5,3,1,5]' as json));
--#
-- source: suite/json/t/json_no_table.test:1991
select json_contains(cast('[{"b": 4, "a":7}]' as json), cast('[{"a":7},{"b":4}]' as json));
--#
-- source: suite/json/t/json_no_table.test:1992
select json_contains(cast('[{"b": 4, "a":7}, 5]' as json), cast('[5, {"a":7, "b":4}]' as json));
--#
-- source: suite/json/t/json_no_table.test:1994
select json_contains(cast('[{"b": 4, "a":7}, 5.0]' as json), cast('[5, {"a":7.0E0, "b":4}]' as json));
--#
-- source: suite/json/t/json_no_table.test:1997
select json_contains( '{"customer": "cust3"}', '{"customer": "cust1"}' );
--#
-- source: suite/json/t/json_no_table.test:1999
SELECT JSON_CONTAINS('[null,1,[2,3],true,false]', '[null,1,[3],false]');
--#
-- source: suite/json/t/json_no_table.test:2000
SELECT JSON_CONTAINS('[null,1,[2,3],true,false]', '[null,1,[4],false]');
--#
-- source: suite/json/t/json_no_table.test:2001
SELECT JSON_CONTAINS('[true,false]', '[[true]]');
--#
-- source: suite/json/t/json_no_table.test:2002
SELECT JSON_CONTAINS('[1,2]', '[[1]]');
--#
-- source: suite/json/t/json_no_table.test:2003
SELECT JSON_CONTAINS('[1,2]', '1', '$.abc');
--#
-- source: suite/json/t/json_no_table.test:2004
SELECT JSON_CONTAINS('{}', '{}');
--#
-- source: suite/json/t/json_no_table.test:2005
SELECT JSON_CONTAINS('{}', '{"a":1}');
--#
-- source: suite/json/t/json_no_table.test:2006
SELECT JSON_CONTAINS('{"a":1}', '{"a":1,"b":2}');
--#
-- source: suite/json/t/json_no_table.test:2010
SELECT JSON_CONTAINS
(
   CAST('[1, 4, 6]' AS JSON),
   CAST('[1, 6]' AS JSON)
);
--#
-- source: suite/json/t/json_no_table.test:2017
SELECT JSON_CONTAINS
(
   CAST('{"person": {"id": 1, "country": "norway"}}' AS JSON),
   CAST('{"person": {"country": "norway"}}' AS JSON)
);
--#
-- source: suite/json/t/json_no_table.test:2024
SELECT JSON_CONTAINS
(
   CAST('[1,3,5]' AS JSON),
   CAST('[5,3,1,5]' AS JSON)
);
--#
-- source: suite/json/t/json_no_table.test:2031
SELECT JSON_CONTAINS
(
   CAST('[3.14]' AS JSON),
   CAST('[3]' AS JSON)
);
--#
-- source: suite/json/t/json_no_table.test:2038
SELECT JSON_CONTAINS
(
   CAST('[1, 2, 3]' AS JSON),
   CAST(3 AS JSON)
);
--#
-- source: suite/json/t/json_no_table.test:2045
SELECT JSON_CONTAINS();
--#
-- source: suite/json/t/json_no_table.test:2047
SELECT JSON_CONTAINS('[1]');
--#
-- source: suite/json/t/json_no_table.test:2049
SELECT JSON_CONTAINS('[1]', '[1]', '$', '$[0]');
--#
-- source: suite/json/t/json_no_table.test:2056
select json_object("a", ifnull(json_quote('test'), cast('null' as json)));
--#
-- source: suite/json/t/json_no_table.test:2057
select cast(concat('[', json_quote('ab'), ']') as json);
--#
-- source: suite/json/t/json_no_table.test:2058
select cast(concat('[', json_unquote('"12"'), ']') as json);
--#
-- source: suite/json/t/json_no_table.test:2059
select cast(concat('["', json_type(cast(1 as json)), '"]') as json);
--#
-- source: suite/json/t/json_no_table.test:2064
(SELECT JSON_KEYS('{ "key80": "2015-04-20 11:53:55"}')) UNION ALL
(SELECT JSON_KEYS('{ "key80": "2015-04-20 11:53:55" }') LIMIT 0);
--#
-- source: suite/json/t/json_no_table.test:2066
SELECT CAST(1 AS JSON) UNION ALL SELECT CAST(1 AS JSON);
--#
-- source: suite/json/t/json_no_table.test:2069
SELECT COUNT(*), CAST(NULL AS JSON);
--#
-- source: suite/json/t/json_no_table.test:2071
SELECT COUNT(*), JSON_EXTRACT('not valid json!', '$');
--#
-- source: suite/json/t/json_no_table.test:2077
EXPLAIN SELECT COUNT(*), JSON_KEYS('{}');
--#
-- source: suite/json/t/json_no_table.test:2079
select json_search( '{ "a": "foo" }', 'one', 'foo', 'a' );
--#
-- source: suite/json/t/json_no_table.test:2080
select json_search( '{ "a": "foo" }', 'one', 'foo', null );
--#
-- source: suite/json/t/json_no_table.test:2098
select json_remove( '[ 1, { "a": true, "b": false, "c": null }, 5 ]', '$.' ) is null;
--#
-- source: suite/json/t/json_no_table.test:2210
select json_quote( json_type( json_object() ) );
--#
-- source: suite/json/t/json_no_table.test:2211
select json_quote( json_type( cast('{}' as json) ) );
--#
-- source: suite/json/t/json_no_table.test:2218
SELECT JSON_TYPE(JSON_OBJECT());
--#
-- source: suite/json/t/json_no_table.test:2219
CREATE VIEW v1 AS SELECT JSON_TYPE(JSON_OBJECT());
--#
-- source: suite/json/t/json_no_table.test:2222
SELECT JSON_TYPE(CAST(CAST('2015-05-25 11:23:55' AS DATETIME) AS JSON));
--#
-- source: suite/json/t/json_no_table.test:2223
CREATE VIEW v2 AS SELECT JSON_TYPE(CAST(CAST('2015-05-25 11:23:55' AS
DATETIME) AS JSON));
--#
-- source: suite/json/t/json_no_table.test:2234
SELECT MIN(JSON_EXTRACT('not json', '$'));
--#
-- source: suite/json/t/json_no_table.test:2240
SELECT JSON_QUOTE('This is a string that should not be truncated') AS field1;
--#
-- source: suite/json/t/json_no_table.test:2241
SELECT JSON_UNQUOTE(JSON_QUOTE('This is a string that should not be truncated')) AS field1;
--#
-- source: suite/json/t/json_no_table.test:2243
SELECT * FROM (SELECT JSON_QUOTE('This is a string that should not be truncated') AS field1) AS DERIVED_TABLE;
--#
-- source: suite/json/t/json_no_table.test:2244
SELECT * FROM (SELECT JSON_UNQUOTE("This is a string that should not be truncated") AS field1) AS DERIVED_TABLE;
--#
-- source: suite/json/t/json_no_table.test:2245
SELECT * FROM (SELECT JSON_UNQUOTE(JSON_QUOTE('This is a string that should not be truncated')) AS field1) AS DERIVED_TABLE;
--#
-- source: suite/json/t/json_no_table.test:2252
SELECT JSON_OBJECT('key1', false, 'key2', true);
--#
-- source: suite/json/t/json_no_table.test:2253
SELECT JSON_ARRAY('key1', false, 'key2', true);
--#
-- source: suite/json/t/json_no_table.test:2254
CREATE VIEW v1 AS SELECT JSON_OBJECT('key1', false, 'key2', true);
--#
-- source: suite/json/t/json_no_table.test:2256
CREATE VIEW v2 AS SELECT JSON_ARRAY('key1', false, 'key2', true);
--#
-- source: suite/json/t/json_no_table.test:2265
SELECT JSON_CONTAINS('[]', '{"a" : 1}');
--#
-- source: suite/json/t/json_no_table.test:2266
SELECT JSON_CONTAINS('[]', '[1, 2, 3, 4, 5]');
--#
-- source: suite/json/t/json_no_table.test:2267
SELECT JSON_CONTAINS('[]', '[1, 2, 3, 4, {"a" : 1}]');
--#
-- source: suite/json/t/json_no_table.test:2268
SELECT JSON_CONTAINS('[]', '{"a" : [1, 2, 3, 4, 5]}');
--#
-- source: suite/json/t/json_no_table.test:2269
SELECT JSON_CONTAINS('[]', '[]');
--#
-- source: suite/json/t/json_no_table.test:2275
SELECT JSON_VALID(REPEAT('[', 100000));
--#
-- source: suite/json/t/json_no_table.test:2277
SELECT JSON_VALID(REPEAT('{"a":', 100000));
--#
-- source: suite/json/t/json_no_table.test:2279
SELECT JSON_VALID(REPEAT('{"a":[', 100000));
--#
-- source: suite/json/t/json_no_table.test:2281
SELECT JSON_VALID(REPEAT('[{"a":', 100000));
--#
-- source: suite/json/t/json_no_table.test:2286
SELECT JSON_SET(CASE WHEN 1 THEN NULL ELSE NULL END, '{}', '{}');
--#
-- source: suite/json/t/json_no_table.test:2287
SELECT JSON_VALID(CASE WHEN 1 THEN NULL ELSE NULL END);
--#
-- source: suite/json/t/json_no_table.test:2288
SELECT JSON_ARRAY(CASE WHEN 1 THEN NULL ELSE NULL END);
--#
-- source: suite/json/t/json_no_table.test:2294
SELECT JSON_EXTRACT('-1E-36181012216111515851075235238', '$');
--#
-- source: suite/json/t/json_no_table.test:2295
SELECT JSON_EXTRACT('1E-36181012216111515851075235238', '$');
--#
-- source: suite/json/t/json_no_table.test:2296
SELECT JSON_EXTRACT('1E-325', '$');
--#
-- source: suite/json/t/json_no_table.test:2297
SELECT JSON_EXTRACT('1E-324', '$');
--#
-- source: suite/json/t/json_no_table.test:2298
SELECT JSON_EXTRACT('1E-323', '$');
--#
-- source: suite/json/t/json_no_table.test:2299
SELECT JSON_EXTRACT('1E+308', '$');
--#
-- source: suite/json/t/json_no_table.test:2301
SELECT JSON_EXTRACT('1E+309', '$');
--#
-- source: suite/json/t/json_no_table.test:2303
SELECT JSON_EXTRACT('1E+36181012216111515851075235238', '$');
--#
-- source: suite/json/t/json_no_table.test:2305
SELECT JSON_EXTRACT('-1E+36181012216111515851075235238', '$');
--#
-- source: suite/json/t/json_no_table.test:2311
SELECT 1 FROM dual WHERE JSON_SEARCH('{}', 'one', 'foo', 'too-long-escape');
--#
-- source: suite/json/t/json_no_table.test:2313
SELECT 1 FROM dual WHERE JSON_SEARCH('{}', 'one', 'foo', JSON_EXTRACT('', '$'));
--#
-- source: suite/json/t/json_no_table.test:2319
SELECT JSON_SET('1', '$', 100);
--#
-- source: suite/json/t/json_no_table.test:2320
SELECT JSON_SET('1', '$[0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2321
SELECT JSON_SET('1', '$[0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2322
SELECT JSON_SET('1', '$[0][0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2324
SELECT JSON_SET('[]', '$', 100);
--#
-- source: suite/json/t/json_no_table.test:2325
SELECT JSON_SET('[]', '$[0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2326
SELECT JSON_SET('[]', '$[0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2327
SELECT JSON_SET('[]', '$[0][0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2329
SELECT JSON_SET('[1]', '$', 100);
--#
-- source: suite/json/t/json_no_table.test:2330
SELECT JSON_SET('[1]', '$[0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2331
SELECT JSON_SET('[1]', '$[0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2332
SELECT JSON_SET('[1]', '$[0][0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2334
SELECT JSON_SET('[[1]]', '$', 100);
--#
-- source: suite/json/t/json_no_table.test:2335
SELECT JSON_SET('[[1]]', '$[0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2336
SELECT JSON_SET('[[1]]', '$[0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2337
SELECT JSON_SET('[[1]]', '$[0][0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2339
SELECT JSON_SET('[[[1]]]', '$', 100);
--#
-- source: suite/json/t/json_no_table.test:2340
SELECT JSON_SET('[[[1]]]', '$[0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2341
SELECT JSON_SET('[[[1]]]', '$[0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2342
SELECT JSON_SET('[[[1]]]', '$[0][0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2344
SELECT JSON_REPLACE('1', '$', 100);
--#
-- source: suite/json/t/json_no_table.test:2345
SELECT JSON_REPLACE('1', '$[0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2346
SELECT JSON_REPLACE('1', '$[0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2347
SELECT JSON_REPLACE('1', '$[0][0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2349
SELECT JSON_REPLACE('[]', '$', 100);
--#
-- source: suite/json/t/json_no_table.test:2350
SELECT JSON_REPLACE('[]', '$[0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2351
SELECT JSON_REPLACE('[]', '$[0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2352
SELECT JSON_REPLACE('[]', '$[0][0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2354
SELECT JSON_REPLACE('[1]', '$', 100);
--#
-- source: suite/json/t/json_no_table.test:2355
SELECT JSON_REPLACE('[1]', '$[0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2356
SELECT JSON_REPLACE('[1]', '$[0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2357
SELECT JSON_REPLACE('[1]', '$[0][0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2359
SELECT JSON_REPLACE('[[1]]', '$', 100);
--#
-- source: suite/json/t/json_no_table.test:2360
SELECT JSON_REPLACE('[[1]]', '$[0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2361
SELECT JSON_REPLACE('[[1]]', '$[0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2362
SELECT JSON_REPLACE('[[1]]', '$[0][0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2364
SELECT JSON_REPLACE('[[[1]]]', '$', 100);
--#
-- source: suite/json/t/json_no_table.test:2365
SELECT JSON_REPLACE('[[[1]]]', '$[0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2366
SELECT JSON_REPLACE('[[[1]]]', '$[0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2367
SELECT JSON_REPLACE('[[[1]]]', '$[0][0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2376
SELECT JSON_ARRAY(LEAST(NULL, NULL), GREATEST(NULL, NULL), LEAST(j1, NULL),
                  GREATEST(NULL, j2), LEAST(j1, j2), GREATEST(j1, j2)) AS j
FROM (SELECT CAST('1' AS JSON) AS j1, CAST('2' AS JSON) AS j2) t;
--#
-- source: suite/json/t/json_no_table.test:2383
SELECT JSON_SET(JSON_ARRAY(JSON_MERGE_PRESERVE('{"a":1}', '{"a":2}')),
                '$[0].a', 123);
--#
-- source: suite/json/t/json_no_table.test:2389
SELECT NULLIF(CASE WHEN 1 THEN NULL ELSE JSON_ARRAY() END, 1);
--#
-- source: suite/json/t/json_no_table.test:2390
SELECT JSON_TYPE(CASE WHEN 1 THEN NULL ELSE JSON_ARRAY() END);
--#
-- source: suite/json/t/json_no_table.test:2391
SELECT MIN(CASE 0 WHEN 1 THEN JSON_ARRAY() ELSE NULL END);
--#
-- source: suite/json/t/json_no_table.test:2408
SELECT JSON_UNQUOTE(CAST('ABCD' AS BINARY));
--#
-- source: suite/json/t/json_no_table.test:2427
SELECT SUM(CAST('5.45' AS JSON));
--#
-- source: suite/json/t/json_no_table.test:2434
SELECT CAST('2e308' AS JSON);
--#
-- source: suite/json/t/json_no_table.test:2436
SELECT CAST('-2e308' AS JSON);
--#
-- source: suite/json/t/json_no_table.test:2439
SELECT CAST('2e309' AS JSON);
--#
-- source: suite/json/t/json_no_table.test:2441
SELECT CAST('-2e309' AS JSON);
--#
-- source: suite/json/t/json_no_table.test:2446
SELECT JSON_EXTRACT(NULLIF(JSON_OBJECT('a', 123), JSON_ARRAY()), '$.a');
--#
-- source: suite/json/t/json_no_table.test:2447
SELECT JSON_EXTRACT(NULLIF('a', 'a'), '$');
--#
-- source: suite/json/t/json_no_table.test:2448
SELECT JSON_EXTRACT(NULLIF('1', '2'), '$');
--#
-- source: suite/json/t/json_no_table.test:2454
SELECT JSON_EXTRACT('[1,2,3,4]', '$[0 to 0]');
--#
-- source: suite/json/t/json_no_table.test:2455
SELECT JSON_EXTRACT('[1,2,3,4]', '$[1 to 1]');
--#
-- source: suite/json/t/json_no_table.test:2456
SELECT JSON_EXTRACT('[1,2,3,4]', '$[1 to 2]');
--#
-- source: suite/json/t/json_no_table.test:2457
SELECT JSON_EXTRACT('[1,2,3,4]', '$[1 to 3]');
--#
-- source: suite/json/t/json_no_table.test:2458
SELECT JSON_EXTRACT('[1,2,3,4]', '$[1 to 4]');
--#
-- source: suite/json/t/json_no_table.test:2459
SELECT JSON_EXTRACT('[1,2,3,4]', '$[0 to 2]');
--#
-- source: suite/json/t/json_no_table.test:2460
SELECT JSON_EXTRACT('[1,2,3,4]', '$[0 to 3]');
--#
-- source: suite/json/t/json_no_table.test:2461
SELECT JSON_EXTRACT('[1,2,3,4]', '$[0 to 4]');
--#
-- source: suite/json/t/json_no_table.test:2462
SELECT JSON_EXTRACT('[1,2,3,4]', '$[99 to 100]');
--#
-- source: suite/json/t/json_no_table.test:2463
SELECT JSON_EXTRACT('[1,2,3,4]', '$[100 to 100]');
--#
-- source: suite/json/t/json_no_table.test:2464
SELECT JSON_EXTRACT('[1,2,3,4]', '$[last to last]');
--#
-- source: suite/json/t/json_no_table.test:2465
SELECT JSON_EXTRACT('[1,2,3,4]', '$[last-1 to last-1]');
--#
-- source: suite/json/t/json_no_table.test:2466
SELECT JSON_EXTRACT('[1,2,3,4]', '$[last-1 to last]');
--#
-- source: suite/json/t/json_no_table.test:2467
SELECT JSON_EXTRACT('[1,2,3,4]', '$[last-3 to last-1]');
--#
-- source: suite/json/t/json_no_table.test:2468
SELECT JSON_EXTRACT('[1,2,3,4]', '$[last-4 to last]');
--#
-- source: suite/json/t/json_no_table.test:2469
SELECT JSON_EXTRACT('[1,2,3,4]', '$[last-4 to 5]');
--#
-- source: suite/json/t/json_no_table.test:2470
SELECT JSON_EXTRACT('[1,2,3,4]', '$[last to 2]');
--#
-- source: suite/json/t/json_no_table.test:2471
SELECT JSON_EXTRACT('[1,2,3,4]', '$[last-1 to 2]');
--#
-- source: suite/json/t/json_no_table.test:2472
SELECT JSON_EXTRACT('[1,2,3,4]', '$[last-1 to 3]');
--#
-- source: suite/json/t/json_no_table.test:2473
SELECT JSON_EXTRACT('[1,2,3,4]', '$[last-100 to last-99]');
--#
-- source: suite/json/t/json_no_table.test:2474
SELECT JSON_EXTRACT('[1,2,3,4]', '$[last-100 to last-100]');
--#
-- source: suite/json/t/json_no_table.test:2475
SELECT JSON_EXTRACT('[1,2,3,4]', '$[1 to last-1]');
--#
-- source: suite/json/t/json_no_table.test:2476
SELECT JSON_EXTRACT('[1,2,3,4]', '$[2 to last-2]');
--#
-- source: suite/json/t/json_no_table.test:2477
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[1 to 2]');
--#
-- source: suite/json/t/json_no_table.test:2478
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[1 to 3]');
--#
-- source: suite/json/t/json_no_table.test:2479
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[1 to 4]');
--#
-- source: suite/json/t/json_no_table.test:2480
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[0 to 2]');
--#
-- source: suite/json/t/json_no_table.test:2481
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[0 to 3]');
--#
-- source: suite/json/t/json_no_table.test:2482
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[0 to 4]');
--#
-- source: suite/json/t/json_no_table.test:2483
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[99 to 100]');
--#
-- source: suite/json/t/json_no_table.test:2484
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[last-1 to last]');
--#
-- source: suite/json/t/json_no_table.test:2485
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[last-3 to last-1]');
--#
-- source: suite/json/t/json_no_table.test:2486
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[last-4 to last]');
--#
-- source: suite/json/t/json_no_table.test:2487
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[last-4 to 5]');
--#
-- source: suite/json/t/json_no_table.test:2488
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[last to 2]');
--#
-- source: suite/json/t/json_no_table.test:2489
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[last-1 to 2]');
--#
-- source: suite/json/t/json_no_table.test:2490
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[last-1 to 3]');
--#
-- source: suite/json/t/json_no_table.test:2491
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[last-100 to last-99]');
--#
-- source: suite/json/t/json_no_table.test:2492
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[1 to last-1]');
--#
-- source: suite/json/t/json_no_table.test:2493
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[2 to last-2]');
--#
-- source: suite/json/t/json_no_table.test:2495
SELECT JSON_EXTRACT('[]', '$[0 to 1]');
--#
-- source: suite/json/t/json_no_table.test:2496
SELECT JSON_EXTRACT('[]', '$[last-1 to last]');
--#
-- source: suite/json/t/json_no_table.test:2498
SELECT JSON_CONTAINS_PATH('[1,2]', 'one', '$[0 to 2]') AS o,
       JSON_CONTAINS_PATH('[1,2]', 'all', '$[0 to 2]') AS a,
       JSON_CONTAINS_PATH('[1,2]', 'one', '$**[0 to 2]') AS o_e,
       JSON_CONTAINS_PATH('[1,2]', 'all', '$**[0 to 2]') AS a_e;
--#
-- source: suite/json/t/json_no_table.test:2503
SELECT JSON_EXTRACT('[1,2,3,4]', '$[2][0 to 10]');
--#
-- source: suite/json/t/json_no_table.test:2504
SELECT JSON_EXTRACT('[1,2,3,4]', '$[2][0 to last-2]');
--#
-- source: suite/json/t/json_no_table.test:2505
SELECT JSON_EXTRACT('[1,2,3,4]', '$[2][0 to last]');
--#
-- source: suite/json/t/json_no_table.test:2506
SELECT JSON_EXTRACT('[1,2,3,4]', '$[2][1 to last]');
--#
-- source: suite/json/t/json_no_table.test:2507
SELECT JSON_EXTRACT('[1,2,3,4]', '$[2][last-2 to last]');
--#
-- source: suite/json/t/json_no_table.test:2508
SELECT JSON_EXTRACT('[1,2,3,4]', '$[2][last-2 to 0]');
--#
-- source: suite/json/t/json_no_table.test:2509
SELECT JSON_EXTRACT('[1,2,3,4]', '$[1 to 2][last]');
--#
-- source: suite/json/t/json_no_table.test:2510
SELECT JSON_EXTRACT('[1,2,3,4]', '$[1 to 2][0 to 10]');
--#
-- source: suite/json/t/json_no_table.test:2511
SELECT JSON_EXTRACT('[1,2,3,4]', '$[1 to 2][last-10 to last]');
--#
-- source: suite/json/t/json_no_table.test:2513
SELECT JSON_REMOVE('[1,2,3]', '$[last]');
--#
-- source: suite/json/t/json_no_table.test:2514
SELECT JSON_REMOVE('[1,2,3]', '$[last-1]');
--#
-- source: suite/json/t/json_no_table.test:2515
SELECT JSON_REMOVE('[1,2,3]', '$[last-2]');
--#
-- source: suite/json/t/json_no_table.test:2516
SELECT JSON_REMOVE('[1,2,3]', '$[last-3]');
--#
-- source: suite/json/t/json_no_table.test:2519
SELECT JSON_EXTRACT('true', '$[2 to 1]');
--#
-- source: suite/json/t/json_no_table.test:2521
SELECT JSON_EXTRACT('true', '$[last to last-1]');
--#
-- source: suite/json/t/json_no_table.test:2523
SELECT JSON_SET('[1,2,3]', '$[0 to 1]', 123);
--#
-- source: suite/json/t/json_no_table.test:2524
SELECT JSON_LENGTH('[1,2,3]', '$[0 to 1]');
--#
-- source: suite/json/t/json_no_table.test:2526
SELECT j->'$[last]', j->'$[last-1]', j->'$[last-2]',
       j->'$**[last]', j->'$**[last-1]', j->'$**[last-2]'
FROM (SELECT JSON_ARRAY(1,2) j) t;
--#
-- source: suite/json/t/json_no_table.test:2534
SELECT JSON_MERGE('{}', '{}');
--#
-- source: suite/json/t/json_no_table.test:2536
CREATE VIEW v AS SELECT JSON_MERGE('{}', '{}') AS col;
--#
-- source: suite/json/t/json_no_table.test:2545
SELECT CAST('{"a": [1,2,3], "a": [4,5,6]}' AS JSON);
--#
-- source: suite/json/t/json_no_table.test:2550
SELECT JSON_INSERT('{"a":1}', '$.a[1]', 123) AS c1,
       JSON_INSERT('{"a":1}', '$[0].a[1]', 123) AS c2,
       JSON_INSERT('{"a":1}', '$.a[0][1]', 123) AS c3;
--#
-- source: suite/json/t/json_no_table.test:2559
SELECT JSON_INSERT('{"a":1}', '$[1]', 2) AS c1,
       JSON_INSERT('{"a":1}', '$[0][1]', 2) AS c2,
       JSON_INSERT('{"a":1}', '$[0][0][1]', 2) AS c3,
       JSON_INSERT('{"a":1}', '$[last][1]', 2) AS c4;
--#
-- source: suite/json/t/json_no_table.test:2575
SELECT CAST(CAST(@floating_points AS JSON) AS CHAR) AS x;
--#
-- source: suite/json/t/json_no_table.test:2576
SELECT JSON_PRETTY(@floating_points);
--#
-- source: suite/json/t/json_no_table.test:2585
SELECT JSON_QUOTE(RIGHT(REPEAT(_utf8mb4'b', 64), 50));
--#
-- source: suite/json/t/json_no_table.test:2586
SELECT JSON_QUOTE(RIGHT(REPEAT(_utf8mb4'\n', 64), 50));
--#
-- source: suite/json/t/json_no_table.test:2587
SELECT JSON_QUOTE(RIGHT(REPEAT(_latin1'b', 64), 50));
--#
-- source: suite/json/t/json_no_table.test:2588
SELECT JSON_QUOTE(RIGHT(REPEAT(_latin1'\n', 64), 50));
--#
-- source: suite/json/t/json_no_table.test:2593
SELECT CAST(CAST(CAST(CAST(REPEAT('a', 100) AS BINARY) AS JSON) AS CHAR) AS JSON);
--#
-- source: suite/json/t/json_no_table.test:2602
CREATE TABLE sink(i INTEGER);
--#
-- source: suite/json/t/json_no_table.test:2604
INSERT INTO sink SELECT 'x'= JSON_ARRAY(CAST(12345 AS CHAR(4)));
--#
-- source: suite/json/t/json_no_table.test:2606
INSERT INTO sink SELECT 'x'= JSON_ARRAY(CAST('bad' AS SIGNED));
--#
-- source: suite/json/t/json_no_table.test:2608
INSERT INTO sink SELECT 'x'= JSON_ARRAY(CAST('bad' AS DECIMAL(10,4)));
--#
-- source: suite/json/t/json_no_table.test:2610
INSERT INTO sink SELECT 'x'= JSON_ARRAY(CAST('bad' AS DATE));
--#
-- source: suite/json/t/json_no_table.test:2612
INSERT INTO sink SELECT 'x'= JSON_ARRAY(CAST('bad' AS DOUBLE));
--#
-- source: suite/json/t/json_no_table.test:2614
INSERT INTO sink SELECT 'x'= JSON_ARRAY(ST_GEOMFROMTEXT('MULTIPOINT(1 2 3 4)'));
--#
-- source: suite/json/t/json_no_table.test:2616
DROP TABLE sink;
--#
-- source: suite/json/t/json_no_table.test:2623
SELECT JSON_OBJECT("a",1) IN (1,(LEAD(1,70) OVER()));
--#
-- source: suite/json/t/json_no_table.test:2644
SELECT JSON_ARRAY(CAST('' AS JSON) = 1, 1);
--#
-- source: suite/json/t/json_no_table.test:2647
SELECT JSON_OBJECT(CAST('' AS JSON), '');
--#
-- source: suite/json/t/json_no_table.test:2653
SELECT JSON_ARRAY(CAST(CAST('' AS JSON) AS DATE), 1);
--#
-- source: suite/json/t/json_no_table.test:2656
SELECT JSON_ARRAY(JSON_SEARCH('{}', CAST('' AS JSON), 'abc'), 1);
--#
-- source: suite/json/t/json_no_table.test:2659
SELECT JSON_ARRAY(JSON_EXTRACT('{}', CAST('' AS JSON)), 1);
--#
-- source: suite/json/t/json_no_table.test:2665
CREATE TABLE t1(c1 JSON);
--#
-- source: suite/json/t/json_no_table.test:2666
INSERT INTO t1 VALUES ('["a", "b"]'), ('["b", "c"]'), ('["c", "a"]');
--#
-- source: suite/json/t/json_no_table.test:2670
execute s1 using @x 

DROP TABLE t1;
--#
-- source: suite/json/t/json_no_table.test:2677
SELECT JSON_ARRAY_APPEND(@j, '$[1]', 'z');
--#
-- source: suite/json/t/json_no_table.test:2678
SELECT JSON_ARRAY_APPEND(@j, '$[1]', '"z"');
--#
-- source: suite/json/t/json_no_table.test:2688
SELECT JSON_ARRAY_INSERT(@j, '$[1]', 'z');
--#
-- source: suite/json/t/json_no_table.test:2689
SELECT JSON_ARRAY_INSERT(@j, '$[1]', '"z"');
--#
-- source: suite/json/t/json_no_table.test:2698
SELECT JSON_OVERLAPS("true","true");
--#
-- source: suite/json/t/json_no_table.test:2702
SELECT JSON_OVERLAPS('"abc"','"abc"');
--#
-- source: suite/json/t/json_no_table.test:2734
select JSON_CONTAINS('{"a": "x", "b": "y"}', 'x', '$.a');
--#
-- source: suite/json/t/json_no_table.test:2735
select JSON_CONTAINS('{"a": "x", "b": "y"}', '"x"', '$.a');
--#
-- source: suite/json/t/json_no_table.test:2747
SELECT JSON_SEARCH(@j, 'one', 'abc');
--#
-- source: suite/json/t/json_no_table.test:2748
SELECT JSON_SEARCH(@j, 'one', '"abc"');
--#
-- source: suite/json/t/json_no_table.test:2759
SELECT JSON_MERGE_PATCH('[1, 2]', 'xyz');
--#
-- source: suite/json/t/json_no_table.test:2760
SELECT JSON_MERGE_PATCH('[1, 2]', '"xyz"');
--#
-- source: suite/json/t/json_no_table.test:2771
SELECT JSON_MERGE_PRESERVE('[1, 2]', 'xyz');
--#
-- source: suite/json/t/json_no_table.test:2772
SELECT JSON_MERGE_PRESERVE('[1, 2]', '"xyz"');
--#
-- source: suite/json/t/json_no_table.test:2782
SELECT JSON_INSERT('{"a" : 1}', '$.b', 'xyz');
--#
-- source: suite/json/t/json_no_table.test:2783
SELECT JSON_INSERT('{"a" : 1}', '$.b', '"xyz"');
--#
-- source: suite/json/t/json_no_table.test:2792
SELECT JSON_REPLACE('{"a" : 1}', '$.a', 'xyz');
--#
-- source: suite/json/t/json_no_table.test:2793
SELECT JSON_REPLACE('{"a" : 1}', '$.a', '"xyz"');
--#
-- source: suite/json/t/json_no_table.test:2802
SELECT JSON_SET('{"a" : 1}', '$.a', 'xyz');
--#
-- source: suite/json/t/json_no_table.test:2803
SELECT JSON_SET('{"a" : 1}', '$.a', '"xyz"');
--#
-- source: suite/json/t/json_no_table.test:2990
SELECT CAST(5e36 AS JSON) AS v1, CAST('5e36' AS JSON) AS v2,
       CAST(5.0000000000000004e36 AS JSON) AS v3,
       CAST('5.0000000000000004e36' AS JSON) AS v4;
--#
-- source: suite/json/t/json_perfschema.test:6
SELECT CAST(123 AS JSON);
--#
-- source: suite/json/t/json_perfschema.test:9
SELECT event_name, count_alloc > 0, count_alloc = count_free,
sum_number_of_bytes_alloc > 0,
sum_number_of_bytes_alloc = sum_number_of_bytes_free
FROM performance_schema.memory_summary_global_by_event_name
WHERE event_name = 'memory/sql/JSON';
--#
-- source: suite/json/t/json_prep_stmts.test:199
INSERT INTO t VALUES (0),(1),(2);
--#
-- source: suite/json/t/json_schema.test:2
SELECT JSON_SCHEMA_VALID(NULL, NULL);
--#
-- source: suite/json/t/json_schema.test:3
SELECT JSON_SCHEMA_VALID('{}', NULL);
--#
-- source: suite/json/t/json_schema.test:4
SELECT JSON_SCHEMA_VALID(NULL, '{}');
--#
-- source: suite/json/t/json_schema.test:11
SELECT JSON_SCHEMA_VALID('{
  "type": "object",
  "properties": {
    "latitude": {
      "type": "number",
      "minimum": 63
    },
    "longitude": {
      "type": "number"
    }
  },
  "required": ["latitude", "longitude"]
}','{
  "latitude": 63.444697,
  "longitude": 10.445118
}') AS should_be_valid;
--#
-- source: suite/json/t/json_schema.test:28
SELECT JSON_SCHEMA_VALID('{
  "type": "object",
  "properties": {
    "latitude": {
      "type": "number",
      "minimum": 63
    },
    "longitude": {
      "type": "number"
    }
  },
  "required": ["latitude", "longitude"]
}','{
  "longitude": 10.445118
}') AS should_be_invalid;
--#
-- source: suite/json/t/json_schema.test:44
SELECT JSON_SCHEMA_VALID('{
  "type": "object",
  "properties": {
    "latitude": {
      "type": "number",
      "minimum": 63
    },
    "longitude": {
      "type": "number"
    }
  },
  "required": ["latitude", "longitude"]
}','{
  "latitude": 62,
  "longitude": 10.445118
}') AS should_be_invalid;
--#
-- source: suite/json/t/json_schema.test:61
SELECT JSON_SCHEMA_VALID('{
  "type": "object",
  "properties": {
    "a_string": {
      "type": "string",
      "pattern": "[5-9]"
    }
  }
}','{
  "a_string": "8"
}') AS should_be_valid;
--#
-- source: suite/json/t/json_schema.test:73
SELECT JSON_SCHEMA_VALID('{
  "type": "object",
  "properties": {
    "a_string": {
      "type": "string",
      "pattern": "[5-9]"
    }
  }
}','{
  "a_string": "4"
}') AS should_be_invalid;
--#
-- source: suite/json/t/json_schema.test:86
SELECT JSON_SCHEMA_VALID('{
  "type": "object",
  "properties": { "$ref": "http://example.com" }
}','
{
  "latitude": 63.444697
}') AS invalid;
--#
-- source: suite/json/t/json_schema.test:95
SELECT JSON_SCHEMA_VALID(repeat('[', 100000), json_object());
--#
-- source: suite/json/t/json_schema.test:98
SELECT JSON_SCHEMA_VALID(json_object(), repeat('[', 100000));
--#
-- source: suite/json/t/json_schema.test:101
CREATE TABLE t1 (
  geometry JSON,
  CHECK(JSON_SCHEMA_VALID('{
      "type": "object",
      "properties": {
        "latitude": {
          "type": "number",
          "minimum": -90,
          "maximum": 90
        },
        "longitude": {
          "type": "number",
          "minimum": -180,
          "maximum": 180
        }
      },
      "required": ["latitude", "longitude"]
    }', geometry)
  )
);
--#
-- source: suite/json/t/json_schema.test:122
INSERT INTO t1 VALUES ('{"latitude": 0, "longitude": 0}');
--#
-- source: suite/json/t/json_schema.test:123
INSERT INTO t1 VALUES ('{"latitude": -90, "longitude": -180}');
--#
-- source: suite/json/t/json_schema.test:124
INSERT INTO t1 VALUES ('{"latitude": 90, "longitude": 180}');
--#
-- source: suite/json/t/json_schema.test:126
SELECT geometry FROM t1;
--#
-- source: suite/json/t/json_schema.test:129
INSERT INTO t1  VALUES ('{"latitude": 0}');
--#
-- source: suite/json/t/json_schema.test:131
INSERT INTO t1 VALUES ('{"latitude": 181, "longitude": 0}');
--#
-- source: suite/json/t/json_schema.test:137
SELECT JSON_SCHEMA_VALID();
--#
-- source: suite/json/t/json_schema.test:140
SELECT JSON_SCHEMA_VALID(NULL);
--#
-- source: suite/json/t/json_schema.test:143
SELECT JSON_SCHEMA_VALID(NULL, NULL, NULL);
--#
-- source: suite/json/t/json_schema.test:149
SELECT JSON_SCHEMA_VALID(@valid_json, @valid_json) AS should_be_true;
--#
-- source: suite/json/t/json_schema.test:152
SELECT JSON_SCHEMA_VALID(@invalid_json, @valid_json);
--#
-- source: suite/json/t/json_schema.test:155
SELECT JSON_SCHEMA_VALID(@valid_json, @invalid_json);
--#
-- source: suite/json/t/json_schema.test:158
SELECT JSON_SCHEMA_VALID(@invalid_json, @invalid_json);
--#
-- source: suite/json/t/json_schema.test:162
SELECT JSON_SCHEMA_VALID('{"type":"string","pattern":"("}', '"abc"') AS should_be_true;
--#
-- source: suite/json/t/json_schema.test:164
SELECT JSON_SCHEMA_VALID('{"type":"string","pattern":"[asdf@123"}', '"abc"') AS should_be_true;
--#
-- source: suite/json/t/json_schema.test:167
SELECT JSON_SCHEMA_VALID('{
  "type": "object",
  "properties": {
    "a_string": {
      "type": "string",
      "pattern": "[5-9]"
    }
  }
}','{
  "a_string": "a8"
}') AS should_be_valid;
--#
-- source: suite/json/t/json_schema.test:179
SELECT JSON_SCHEMA_VALID('{
  "type": "object",
  "properties": {
    "a_string": {
      "type": "string",
      "pattern": "^[5-9]"
    }
  }
}','{
  "a_string": "a8"
}') AS should_be_invalid;
--#
-- source: suite/json/t/json_schema.test:191
SELECT JSON_SCHEMA_VALID('{
  "type": "object",
  "properties": {
    "a_string": {
      "type": "string",
      "pattern": "[5-9]"
    }
  }
}','{
  "a_string": "8a"
}') AS should_be_valid;
--#
-- source: suite/json/t/json_schema.test:203
SELECT JSON_SCHEMA_VALID('{
  "type": "object",
  "properties": {
    "a_string": {
      "type": "string",
      "pattern": "[5-9]$"
    }
  }
}','{
  "a_string": "8a"
}') AS should_be_invalid;
--#
-- source: suite/json/t/json_schema.test:215
SELECT JSON_SCHEMA_VALID('{
  "type": "object",
  "properties": {
    "a_string": {
      "type": "string",
      "pattern": "^[5-9]$"
    }
  }
}','{
  "a_string": "8"
}') AS should_be_valid;
--#
-- source: suite/json/t/json_schema.test:227
SELECT JSON_SCHEMA_VALID('{
  "type": "object",
  "properties": {
    "a_string": {
      "type": "string",
      "pattern": "^[5-9]$"
    }
  }
}','{
  "a_string": "a8"
}') AS should_be_invalid;
--#
-- source: suite/json/t/json_schema.test:239
SELECT JSON_SCHEMA_VALID('{
  "type": "object",
  "properties": {
    "a_string": {
      "type": "string",
      "pattern": "^[5-9]$"
    }
  }
}','{
  "a_string": "8a"
}') AS should_be_invalid;
--#
-- source: suite/json/t/json_schema.test:255
SELECT JSON_SCHEMA_VALID('[]', '{}');
--#
-- source: suite/json/t/json_schema.test:258
SELECT JSON_SCHEMA_VALID(CAST('test' AS JSON), '{}');
--#
-- source: suite/json/t/json_schema.test:260
SELECT JSON_SCHEMA_VALID('{"type":"object"}', '{');
--#
-- source: suite/json/t/json_schema.test:267
INSERT INTO t1 VALUES ('[]');
--#
-- source: suite/json/t/json_schema.test:271
SELECT JSON_SCHEMA_VALID(NULL, col1) FROM t1;
--#
-- source: suite/json/t/json_schema.test:274
SELECT JSON_SCHEMA_VALID('{"type":"object"}', col1) AS valid FROM t1;
--#
-- source: suite/json/t/json_schema.test:278
SELECT JSON_SCHEMA_VALID(JSON_DEPTH(col1), col1) FROM t1;
--#
-- source: suite/json/t/json_schema.test:280
SELECT JSON_SCHEMA_VALID('{"type":"object"}', JSON_DEPTH(col1)) FROM t1;
--#
-- source: suite/json/t/json_schema.test:282
SELECT JSON_SCHEMA_VALID(123, col1) FROM t1;
--#
-- source: suite/json/t/json_schema.test:288
INSERT INTO t1 VALUES ('{"type":"object"}');
--#
-- source: suite/json/t/json_schema.test:289
INSERT INTO t1 VALUES ('{"type":"array"}');
--#
-- source: suite/json/t/json_schema.test:291
INSERT INTO t1 VALUES ('{"type":"string"}');
--#
-- source: suite/json/t/json_schema.test:294
SELECT JSON_SCHEMA_VALID(col1, NULL) FROM t1;
--#
-- source: suite/json/t/json_schema.test:297
SELECT JSON_SCHEMA_VALID(col1, '[]') AS valid FROM t1;
--#
-- source: suite/json/t/json_schema.test:301
CREATE TABLE t1(s VARCHAR(100), d VARCHAR(100));
--#
-- source: suite/json/t/json_schema.test:303
INSERT INTO t1 VALUES('{"type":"object"}', '{');
--#
-- source: suite/json/t/json_schema.test:305
SELECT JSON_SCHEMA_VALID(s, d) FROM t1;
--#
-- source: suite/json/t/json_schema.test:307
UPDATE t1 SET s = '{', d = '{}';
--#
-- source: suite/json/t/json_schema.test:325
SELECT JSON_SCHEMA_VALID(CAST('NULL' AS JSON), CAST('NULL' AS JSON));
--#
-- source: suite/json/t/json_schema.test:329
SELECT JSON_SCHEMA_VALID(JSON_OBJECT(), 123);
--#
-- source: suite/json/t/json_schema.test:331
SELECT JSON_SCHEMA_VALID(JSON_OBJECT(), POINT(1, 1));
--#
-- source: suite/json/t/json_schema.test:333
SELECT JSON_SCHEMA_VALID(JSON_OBJECT(), true);
--#
-- source: suite/json/t/json_schema.test:336
SELECT JSON_SCHEMA_VALID(123, JSON_OBJECT());
--#
-- source: suite/json/t/json_schema.test:338
SELECT JSON_SCHEMA_VALID(POINT(1, 1), JSON_OBJECT());
--#
-- source: suite/json/t/json_schema.test:340
SELECT JSON_SCHEMA_VALID(true, JSON_OBJECT());
--#
-- source: suite/json/t/json_schema.test:347
CREATE TABLE t1 (pk INT PRIMARY KEY, j JSON);
--#
-- source: suite/json/t/json_schema.test:348
INSERT INTO t1 VALUES (1, '{"key": "foobar"}' );
--#
-- source: suite/json/t/json_schema.test:349
SELECT JSON_SCHEMA_VALID(j, j) FROM t1 WHERE pk = 1;
--#
-- source: suite/json/t/json_schema.test:350
SELECT JSON_SCHEMA_VALID(t2.j, t2.j)
FROM t1, (SELECT * FROM t1 WHERE pk = 1) t2;
--#
-- source: suite/json/t/json_schema.test:358
CREATE TABLE t1 (id INT,
  geometry JSON,
  CHECK(JSON_SCHEMA_VALID('{
      "type": "object",
      "properties": {
        "latitude": {
          "type": "number",
          "minimum": -90,
          "maximum": 90
        },
        "longitude": {
          "type": "number",
          "minimum": -180,
          "maximum": 180
        }
      },
      "required": ["latitude", "longitude"]
    }', geometry)
  )
);
--#
-- source: suite/json/t/json_schema.test:387
INSERT INTO t1 VALUES (1, '{"latitude": 0}');
--#
-- source: suite/json/t/json_schema.test:390
SELECT @p1, @p2;
--#
-- source: suite/json/t/json_schema.test:394
INSERT INTO t1 VALUES (1, '{"latitude": 181, "longitude": 0}');
--#
-- source: suite/json/t/json_schema.test:402
INSERT INTO t1 VALUES (1, '{"latitude": 0, "longitude": 0}'),
                      (2, '{"latitude": -90, "longitude": -180}'),
                      (3, '{"latitude": 181, "longitude": 0}'),
                      (4, '{"latitude": 90, "longitude": 180}');
--#
-- source: suite/json/t/json_schema.test:410
INSERT INTO t1 VALUES (1, '{"latitude": 0, "longitude": 0}'),
                      (2, '{"latitude": -90, "longitude": -180}'),
                      (3, '{"latitude": 90, "longitude": 180}');
--#
-- source: suite/json/t/json_schema.test:416
UPDATE t1 SET geometry = '{"latitude": 90}';
--#
-- source: suite/json/t/json_schema.test:423
UPDATE t1 SET geometry = '{"latitude": 181, "longitude": 0}';
--#
-- source: suite/json/t/json_schema.test:431
UPDATE t1 SET geometry = IF (id = 3, '{"latitude": 181, "longitude": 0}',
                                     '{"latitude": 90, "longitude": 0}');
--#
-- source: suite/json/t/json_schema.test:440
CREATE TABLE t1 (id INT AUTO_INCREMENT PRIMARY KEY);
--#
-- source: suite/json/t/json_schema.test:475
INSERT INTO t1 ( jcol1 ) VALUES ('{"id": 2, "name": "shiva", "price": 1 }');
--#
-- source: suite/json/t/json_schema.test:490
INSERT INTO t1 ( jcol3 ) VALUES ('{"id": 3, "$ref": "http://example.com"}');
--#
-- source: suite/json/t/json_schema.test:498
CREATE TABLE t(j JSON, g GEOMETRY);
--#
-- source: suite/json/t/json_schema_validation_report.test:2
SELECT JSON_SCHEMA_VALIDATION_REPORT(NULL, NULL);
--#
-- source: suite/json/t/json_schema_validation_report.test:3
SELECT JSON_SCHEMA_VALIDATION_REPORT(JSON_OBJECT(), NULL);
--#
-- source: suite/json/t/json_schema_validation_report.test:4
SELECT JSON_SCHEMA_VALIDATION_REPORT(NULL, JSON_OBJECT());
--#
-- source: suite/json/t/json_schema_validation_report.test:7
SELECT JSON_SCHEMA_VALIDATION_REPORT('{"type": "object"}', '{}');
--#
-- source: suite/json/t/json_schema_validation_report.test:8
SELECT JSON_SCHEMA_VALIDATION_REPORT('{"type": "array"}', '[]');
--#
-- source: suite/json/t/json_schema_validation_report.test:11
SELECT JSON_SCHEMA_VALIDATION_REPORT('{"type": "object"}', '[]');
--#
-- source: suite/json/t/json_schema_validation_report.test:12
SELECT JSON_SCHEMA_VALIDATION_REPORT('{
  "type": "object",
  "properties": {
    "geometry": {
      "type": "object",
      "properties": {
        "latitude": {
          "minimum": -90
        }
      }
    }
 }
}',
'{
  "geometry": {
    "longitude": -90,
    "latitude": -180
  }
}');
--#
-- source: suite/json/t/json_schema_validation_report.test:33
SELECT JSON_SCHEMA_VALIDATION_REPORT('{"type": "object-object"}', '{}');
--#
-- source: suite/json/t/json_schema_validation_report.test:37
SELECT JSON_SCHEMA_VALIDATION_REPORT(POINT(1, 1), '{}');
--#
-- source: suite/json/t/json_schema_validation_report.test:39
SELECT JSON_SCHEMA_VALIDATION_REPORT('{ bar', '{}');
--#
-- source: suite/json/t/json_schema_validation_report.test:43
SELECT JSON_SCHEMA_VALIDATION_REPORT('[]', '{}');
--#
-- source: suite/json/t/json_schema_validation_report.test:47
SELECT JSON_SCHEMA_VALIDATION_REPORT('{}', POINT(1, 1));
--#
-- source: suite/json/t/json_schema_validation_report.test:49
SELECT JSON_SCHEMA_VALIDATION_REPORT('{}', '{ bar');
--#
-- source: suite/json/t/json_schema_validation_report.test:53
SELECT JSON_SCHEMA_VALIDATION_REPORT();
--#
-- source: suite/json/t/json_schema_validation_report.test:55
SELECT JSON_SCHEMA_VALIDATION_REPORT(NULL);
--#
-- source: suite/json/t/json_schema_validation_report.test:57
SELECT JSON_SCHEMA_VALIDATION_REPORT(NULL, NULL, NULL);
--#
-- source: suite/json/t/json_schema_validation_report.test:76
SELECT JSON_SCHEMA_VALIDATION_REPORT(j, j) FROM t1 WHERE pk = 1;
--#
-- source: suite/json/t/json_schema_validation_report.test:77
SELECT JSON_SCHEMA_VALIDATION_REPORT(t2.j, t2.j)
FROM t1, (SELECT * FROM t1 WHERE pk = 1) t2;
--#
-- source: suite/json/t/json_schema_validation_report.test:97
SELECT JSON_ARRAY(JSON_SCHEMA_VALIDATION_REPORT('{}', '{'), 1);
--#
-- source: suite/json/t/json_schema_validation_report.test:99
SELECT JSON_ARRAY(JSON_SCHEMA_VALIDATION_REPORT('{}', CAST('{' AS JSON)), 1);
--#
-- source: suite/json/t/json_schema_validation_report.test:101
SELECT JSON_ARRAY(JSON_SCHEMA_VALIDATION_REPORT(
                  CAST(CONCAT('{', RAND()) AS JSON), '{}'), 1);
--#
-- source: suite/json/t/json_table.test:8
json_table(
    '[{"a":"3"},{"a":2},{"b":1},{"a":0}]',
    '$[*]' columns (id for ordinality,
             jpath varchar(100) path '$.a',
             jexst int exists path '$.b')
  ) as tt;
--#
-- source: suite/json/t/json_table.test:29
json_table(
    '[{"x":"3"},{"a":2},{"b":1},{"a":0},{"a":[1,2]}]',
    '$[*]' columns (id for ordinality,
             jpath varchar(100) path '$.a'
                default '33' on empty
                default '66' on error,
             jsn_path json path '$.a' default '{"x":33}' on empty,
             jexst int exists path '$.b')
  ) as tt;
--#
-- source: suite/json/t/json_table.test:42
json_table(
    '[{"a":"3"},{"a":2},{"b":1},{"a":0.33},{"a":"asd"}]',
    '$[*]' columns (id for ordinality,
             jpath_i int path '$.a'
                default '33' on empty
                default '66' on error,
             jpath_r real path '$.a'
                default '33.3' on empty
                default '77.7' on error,
             jsn_path json path '$.a' default '{"x":33}' on empty,
             jexst int exists path '$.b')
  ) as tt;
--#
-- source: suite/json/t/json_table.test:80
json_table(
    '[{"a":"3"},{"a":2},{"b":1},{"a":0}]',
    '$[*]' columns (id for ordinality,
             jpath varchar(100) path '$.a',
             json_path json path '$.a',
             jexst int exists path '$.b')
  ) as tt
  where id = 3;
--#
-- source: suite/json/t/json_table.test:152
json_table(
    '[
      {"a":"3", "n": { "l": 1}},
      {"a":2, "n": { "l": 1}},
      {"b":1, "n": { "l": 1}},
      {"a":0, "n": { "l": 1}}
    ]',
    '$[*]' columns (
      id for ordinality,
      jpath varchar(100) path '$.a',
      jexst int exists path '$.b',
      nested path '$.n' columns (
        id_n for ordinality,
        jpath_n varchar(50) path '$.l')
    )
  ) as tt;
--#
-- source: suite/json/t/json_table.test:177
json_table(
    '[
      {"a":2, "n": [{ "l": 1}, {"l": 11}]},
      {"a":1, "n": [{ "l": 2}, {"l": 22}]}
    ]',
    '$[*]' columns (
      id for ordinality,
      jpath varchar(50) path '$.a',
      nested path '$.n[*]' columns (
        id_n for ordinality,
        jpath_n varchar(50) path '$.l'),
      nested path '$.n[*]' columns (
        id_m for ordinality,
        jpath_m varchar(50) path '$.l')
    )
  ) as tt;
--#
-- source: suite/json/t/json_table.test:235
'[
    {"a":"3", "n": [ {"ll":["b1","b2","b3"]}, {"ll": ["a1","a2"]},
    {"ll":["c"]} ]},
    {"a":2, "n": [{"ll":[1,11,111]},{"ll":[2]}]},
    {"b":1, "n": [{"ll":["zzz"]}]},
    {"a":0, "n": [{"ll":[0.1,0.01]}, {"ll":[0.02,0.002,0.0002]}]}
    ]',
  '$[*]' columns (
    id1 for ordinality,
    jpath varchar(100) path '$.a',
    jexst int exists path '$.b',
    nested path '$.n[*]' columns (
      id2 for ordinality,
      nested path '$.ll[*]' columns (
        id3 for ordinality,
        jpath_3 varchar(50) path '$')
      ),
    nested path '$.n[*]' columns (
      id4 for ordinality,
      jpath_4 json path '$')
    )
  ) as tt;
--#
-- source: suite/json/t/json_table.test:291
CREATE TABLE jt( i JSON );
--#
-- source: suite/json/t/json_table.test:363
CREATE TABLE t1(id int, jd JSON);
--#
-- source: suite/json/t/json_table.test:364
INSERT INTO t1 values (1, '[1,3,5]'),(2,'[2,4,6]');
--#
-- source: suite/json/t/json_table.test:443
SELECT * FROM
  JSON_TABLE('{}', '$' COLUMNS (x INT PATH '$.x' DEFAULT NULL ON EMPTY)) jt;
--#
-- source: suite/json/t/json_table.test:446
SELECT * FROM
  JSON_TABLE('{}', '$' COLUMNS (x INT PATH '$.x' DEFAULT NULL ON ERROR)) jt;
--#
-- source: suite/json/t/json_table.test:519
CREATE TABLE t1 (j JSON);
--#
-- source: suite/json/t/json_table.test:541
CREATE TABLE t1 (id INT, jc JSON);
--#
-- source: suite/json/t/json_table.test:608
INSERT INTO t1 VALUES(1,"1"),(2,"4"),(3,"3");
--#
-- source: suite/json/t/json_table.test:792
CREATE TABLE t1(jd JSON);
--#
-- source: suite/json/t/json_table.test:793
INSERT INTO t1 VALUES('["asdf"]'),('["ghjk"]');
--#
-- source: suite/json/t/json_table.test:808
DELETE JSON_TABLE(t1.c1,'$[*]' COLUMNS (a INT PATH '$.a')) AS jt1
  FROM t1;
--#
-- source: suite/json/t/json_table.test:811
DELETE t1, JSON_TABLE(t1.c1,'$[*]' COLUMNS (a INT PATH '$.a')) AS jt1
  USING t1;
--#
-- source: suite/json/t/json_table.test:830
CREATE TABLE j1(j JSON);
--#
-- source: suite/json/t/json_table.test:831
INSERT INTO j1 VALUES('[1,2,3]'),('[1,2,4]');
--#
-- source: suite/json/t/json_table.test:835
DROP TABLE j1;
--#
-- source: suite/json/t/json_table.test:877
CREATE TABLE t1(c VARCHAR(10)) ENGINE=MEMORY;
--#
-- source: suite/json/t/json_table.test:878
INSERT INTO t1 VALUES('fiheife');
--#
-- source: suite/json/t/json_table.test:901
CREATE TABLE t1(
  txt TEXT, ty TINYTEXT, tm MEDIUMTEXT, tl LONGTEXT);
--#
-- source: suite/json/t/json_table.test:903
INSERT INTO t1 values (
  '{"k": "text"}','{"k": "tinytext"}','{"k": "mediumtext"}','{"k": "longtext"}');
--#
-- source: suite/json/t/json_table.test:970
INSERT INTO t1 VALUES(1),(2),(3),(4),(5),(6),(7);
--#
-- source: suite/json/t/json_table.test:985
CREATE TABLE t1 (
  col_varchar_key varchar(1) DEFAULT NULL
) ENGINE=InnoDB;
--#
-- source: suite/json/t/json_table.test:989
INSERT INTO t1 VALUES(1),(4);
--#
-- source: suite/json/t/json_table.test:1016
CREATE TABLE t(x int, y int);
--#
-- source: suite/json/t/json_table.test:1017
INSERT INTO t(x) VALUES (1);
--#
-- source: suite/json/t/json_table.test:1026
CREATE TABLE t1(id INT, f1 JSON);
--#
-- source: suite/json/t/json_table.test:1027
INSERT INTO t1 VALUES (1, '{\"1\": 1}'), (2, '{\"1\": 2}'), (3, '{\"1\": 3}'),
(4, '{\"1\": 4}'), (5, '{\"1\": 5}'), (6, '{\"1\": 6}');
--#
-- source: suite/json/t/json_table.test:1062
CREATE TABLE t (j JSON);
--#
-- source: suite/json/t/json_table.test:1063
INSERT INTO t VALUES
('[1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17]'),
('[1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17]');
--#
-- source: suite/json/t/json_table.test:1087
CREATE TABLE t2 (j JSON);
--#
-- source: suite/json/t/json_table.test:1088
INSERT INTO t2 (j) VALUES ('[1,2,3]');
--#
-- source: suite/json/t/json_table.test:1101
CREATE VIEW v2 AS SELECT * FROM t1 LIMIT 2;
--#
-- source: suite/json/t/json_table.test:1133
SELECT * FROM test.v;
--#
-- source: suite/json/t/json_table.test:1134
DROP VIEW test.v;
--#
-- source: suite/json/t/json_table.test:1143
CREATE TABLE t1 (col1 VARCHAR(255) CHARACTER SET ucs2,
                 col2 VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_as_cs);
--#
-- source: suite/json/t/json_table.test:1168
CREATE TABLE t1 (c JSON);
--#
-- source: suite/json/t/json_table.test:1169
INSERT INTO t1 VALUES('[1,2,3]');
--#
-- source: suite/json/t/json_table.test:1177
SELECT t1.c FROM t1;
--#
-- source: suite/json/t/json_table.test:1238
SELECT * FROM foo.v;
--#
-- source: suite/json/t/json_table.test:1338
SELECT FN_COUNT_ROWS('[1, 2]') CNT;
--#
-- source: suite/json/t/json_table.test:1339
SELECT FN_COUNT_ROWS('[1, 2, 3]') CNT;
--#
-- source: suite/json/t/json_table.test:1340
SELECT FN_COUNT_ROWS('[1, 2, 3, 4]') CNT;
--#
-- source: suite/json/t/json_table.test:1379
CREATE TABLE t (id INT PRIMARY KEY, j JSON);
--#
-- source: suite/json/t/json_table.test:1380
INSERT INTO t VALUES (1, '{"x":1}');
--#
-- source: suite/json/t/json_table.test:1406
CREATE TABLE t(id INT, a TINYINT, b VARCHAR(3), c DATE, d DECIMAL);
--#
-- source: suite/json/t/json_table.test:1438
SELECT VIEW_DEFINITION FROM INFORMATION_SCHEMA.VIEWS
  WHERE TABLE_SCHEMA = 'test' AND TABLE_NAME = 'v';
--#
-- source: suite/json/t/json_table.test:1479
SELECT x, y, z, COLLATION(x) c_x, COLLATION(y) c_y, COLLATION(z) c_z FROM v;
--#
-- source: suite/json/t/json_table.test:1556
CREATE TABLE t (c0 INT PRIMARY KEY);
--#
-- source: suite/json/t/json_table.test:1578
CREATE TABLE t(txt LONGTEXT);
--#
-- source: suite/json/t/json_table.test:1579
INSERT INTO t VALUES ('[1]'), ('[2]'), ('[3]');
--#
-- source: suite/json/t/json_value.test:14
SELECT JSON_VALUE('{"data": "asdf"}', '$.data') v;
--#
-- source: suite/json/t/json_value.test:15
SELECT JSON_VALUE('{"data": 123.45}', '$.data') v;
--#
-- source: suite/json/t/json_value.test:75
SELECT JSON_VALUE('{}', '$.x' DEFAULT NULL ON EMPTY);
--#
-- source: suite/json/t/json_value.test:77
SELECT JSON_VALUE('{}', '$.x' DEFAULT NULL ON ERROR);
--#
-- source: suite/json/t/json_value.test:79
SELECT JSON_VALUE(1, '$');
--#
-- source: suite/json/t/json_value.test:81
SELECT JSON_VALUE(CAST('[]' AS BINARY), '$');
--#
-- source: suite/json/t/json_value.test:85
SELECT JSON_VALUE('[1,2,3]', '$') v;
--#
-- source: suite/json/t/json_value.test:86
SELECT JSON_VALUE('{"a":"b"}', '$') v;
--#
-- source: suite/json/t/json_value.test:254
SELECT JSON_VALUE(CAST(JSON_EXTRACT('not json', '$') AS CHAR), '$') v;
--#
-- source: suite/json/t/json_value.test:259
SELECT JSON_VALUE(REPEAT('[', 200), '$') v;
--#
-- source: suite/json/t/json_value.test:275
CREATE TABLE json_value(json_value JSON);
--#
-- source: suite/json/t/json_value.test:276
SELECT JSON_VALUE(json_value, '$.a') AS json_value FROM json_value;
--#
-- source: suite/json/t/json_value.test:277
DROP TABLE json_value;
--#
-- source: suite/json/t/json_value.test:280
CREATE TABLE returning(returning JSON);
--#
-- source: suite/json/t/json_value.test:282
DROP TABLE returning;
--#
-- source: suite/json/t/json_value.test:295
SELECT JSON_VALUE('{"data": 123}',
                  '$.num' RETURNING SIGNED NULL ON EMPTY NULL ON EMPTY);
--#
-- source: suite/json/t/json_value.test:375
SELECT JSON_VALUE('{"data": "asd"}',
                  '$.data' RETURNING SIGNED NULL ON ERROR NULL ON ERROR);
--#
-- source: suite/json/t/json_value.test:468
SELECT JSON_VALUE('{"data": "asd"}',
                  '$.data' RETURNING SIGNED NULL ON ERROR NULL ON EMPTY);
--#
-- source: suite/json/t/json_value.test:479
SELECT JSON_VALUE('{"data": "asd"}', '$.data' RETURNING SIGNED ARRAY);
--#
-- source: suite/json/t/json_value.test:639
SELECT JSON_VALUE('"1"', '$') + 1.0e0;
--#
-- source: suite/json/t/json_value.test:651
SELECT JSON_VALUE('"123"', '$') DIV 2;
--#
-- source: suite/json/t/json_value.test:665
SELECT CONCAT('x', JSON_VALUE('"1"', '$'));
--#
-- source: suite/json/t/json_value.test:678
SELECT DATE_ADD(JSON_VALUE('"2000-01-02"', '$'), INTERVAL 1 DAY);
--#
-- source: suite/json/t/json_value.test:690
SELECT TIME_TO_SEC(JSON_VALUE('"12:13:14"', '$'));
--#
-- source: suite/json/t/json_value.test:706
SELECT TIMESTAMPADD(MINUTE, 1, JSON_VALUE('"2000-01-02 12:13:14"', '$'));
--#
-- source: suite/json/t/json_value.test:723
SELECT CAST(JSON_VALUE('"1234"', '$') AS SIGNED);
--#
-- source: suite/json/t/json_value.test:739
SELECT CAST(JSON_VALUE('"1234"', '$') AS UNSIGNED);
--#
-- source: suite/json/t/json_value.test:840
INSERT INTO t1 VALUES('1'),('2'),('-3'),('-4');
--#
-- source: suite/json/t/json_value.test:850
EXPLAIN SELECT * FROM t1 WHERE JSON_VALUE(j, '$') = -3;
--#
-- source: suite/json/t/json_value.test:860
INSERT INTO t1 VALUES('1'),('2'),('3'),('4');
--#
-- source: suite/json/t/json_value.test:865
INSERT INTO t1 VALUES('-1'),('-2');
--#
-- source: suite/json/t/json_value.test:870
INSERT INTO t1 VALUES('1.1'),('2.2'),('3.3'),('4.4');
--#
-- source: suite/json/t/json_value.test:914
INSERT INTO t1 VALUES('"asdf"'),('"dfgh"'),('"FghJ"'),('"fghj"'),('"hjkl"');
--#
-- source: suite/json/t/json_value.test:921
EXPLAIN SELECT * FROM t1 WHERE JSON_VALUE(j, '$') = 'fghj';
--#
-- source: suite/json/t/json_value.test:939
CREATE TABLE t1(j JSON, KEY i1((JSON_VALUE(j, '$'))));
--#
-- source: suite/json/t/json_value.test:941
INSERT INTO t1 VALUES('"asdf"'),('"dfgh"'),('"fghj"'),('"hjkl"');
--#
-- source: suite/json/t/json_value.test:950
INSERT INTO t1 VALUES('"2019-01-01 11:11:11"'),('"2019-01-01 11:11:12"'),
  ('"2019-01-01 11:11:13"'),('"2019-01-01 11:11:14"');
--#
-- source: suite/json/t/json_value.test:965
INSERT INTO t1 VALUES('"11:11:11"'),('"11:11:12"'),
  ('"11:11:13"'),('"11:11:14"');
--#
-- source: suite/json/t/json_value.test:976
INSERT INTO t1 VALUES('"2019-01-01"'),('"2019-01-02"'),
  ('"2019-01-03"'),('"2019-01-04"');
--#
-- source: suite/json/t/json_value.test:987
INSERT INTO t VALUES ('[1]'), (NULL), ('[2]'), (NULL), ('[3]');
--#
-- source: suite/json/t/json_value.test:993
CREATE TABLE t1(id INT PRIMARY KEY, vc VARCHAR(100));
--#
-- source: suite/json/t/json_value.test:994
INSERT INTO t1 VALUES
  (1, '{"a":"a very long string"}'),
  (2, '{invalid json}'),
  (3, '{"a":"good"}'),
  (4, '{"b":"xyz"}');
--#
-- source: suite/json/t/json_value.test:999
CREATE TABLE t2(id INT PRIMARY KEY, vc VARCHAR(100));
--#
-- source: suite/json/t/json_value.test:1013
INSERT INTO t VALUES ('["abcde"]');
--#
-- source: suite/json/t/json_value.test:1022
INSERT INTO t VALUES ('1'), ('2');
--#
-- source: suite/json/t/json_value.test:1031
INSERT INTO t VALUES
  ('"foobar"'),
  ('"Peh4UsNdzmNQbUhbXSK7L0uY0SP1U5F1PvIDDqbaUpR2Gu8NTnXnUmsDy"');
--#
-- source: suite/json/t/json_value.test:1094
CREATE TABLE test (id INT, j JSON);
--#
-- source: suite/json/t/json_value.test:1095
INSERT INTO test VALUES (1, '{"some_key": true}');
--#
-- source: suite/json/t/json_value.test:1096
INSERT INTO test VALUES (2, '{"some_key": false}');
--#
-- source: suite/json/t/json_value.test:1097
INSERT INTO test VALUES (3, '{"some_key": null}');
--#
-- source: suite/json/t/json_value.test:1098
INSERT INTO test VALUES (4, '{"some_key": "true"}');
--#
-- source: suite/json/t/json_value.test:1104
SELECT j, (j->'$.some_key' IS TRUE) AS ist,
          (j->'$.some_key' IS FALSE) AS isf,
          (j->'$.some_key' IS NULL) AS isn
FROM test;
--#
-- source: suite/json/t/json_value.test:1109
SELECT j FROM test
WHERE j->'$.some_key';
--#
-- source: suite/json/t/json_value.test:1112
SELECT j FROM test
WHERE NOT j->'$.some_key';
--#
-- source: suite/json/t/json_value.test:1131
SELECT json_extract(json_object( "a",FALSE),'$.a') IS TRUE;
--#
-- source: suite/json/t/json_value.test:1133
SELECT CAST(TRUE AS JSON) IS TRUE AS ist,
       CAST(TRUE AS JSON) IS FALSE AS isf;
--#
-- source: suite/json/t/json_value.test:1136
SELECT CAST(FALSE AS JSON) IS TRUE AS ist,
       CAST(FALSE AS JSON) IS FALSE AS isf;
--#
-- source: suite/json/t/json_value.test:1139
SELECT CAST(NULL AS JSON) IS TRUE AS ist,
       CAST(NULL AS JSON) IS FALSE AS isf;
--#
-- source: suite/json/t/json_value.test:1142
SELECT CAST(123 AS JSON) IS TRUE AS ist,
       CAST(123 AS JSON) IS FALSE AS isf;
--#
-- source: suite/json/t/json_value.test:1145
SELECT CAST('"ab"' AS JSON) IS TRUE AS ist,
       CAST('"ab"' AS JSON) IS FALSE AS isf;
--#
-- source: suite/json/t/json_value.test:1172
CREATE TABLE t(a JSON);
--#
-- source: suite/json/t/json_value.test:1173
INSERT INTO t VALUES('[1,2,3,null]');
--#
-- source: suite/json/t/json_value.test:1178
INSERT INTO t VALUES('{"k1":"xy", "k2":null}');
--#
-- source: suite/json/t/json_value.test:1183
INSERT INTO t VALUES('{"k1":"2020-05-12", "k2":null}');
--#
-- source: suite/json/t/json_value.test:1196
SELECT JSON_VALUE(JSON_OBJECT('a', 'value'), '$.a'),
       JSON_VALUE(JSON_OBJECT('a', NULL), '$.a');
--#
-- source: suite/json_ndb/t/json_group_concat_ndb.test:13
create table t(j json, c varchar(20));
--#
-- source: suite/large_tests/t/alter_table.test:29
create table `t1` (`c1` tinyint unsigned not null, key `c1` (`c1`))
engine=myisam default charset=utf8mb3;
--#
-- source: suite/large_tests/t/alter_table.test:62
insert into t1 select * from t1 limit 2147483647;
--#
-- source: suite/large_tests/t/innodb_innochecksum_3gb.test:24
CREATE TABLE tab2(col_1 CHAR (255) ,
col_2 VARCHAR (255), col_3 longtext,
col_4 longtext,col_5 BLOB,
col_6 LONGBLOB , col_7 bigint)
engine = innodb ;
--#
-- source: suite/large_tests/t/innodb_innochecksum_3gb.test:67
SELECT COUNT(*) FROM tab2;
--#
-- source: suite/large_tests/t/innodb_innochecksum_3gb.test:96
SELECT COUNT(*) FROM tab2 where col_7=1000;
--#
-- source: suite/large_tests/t/innodb_innochecksum_3gb.test:141
SELECT COUNT(*) FROM tab2 where col_7=2000;
--#
-- source: suite/large_tests/t/lock_tables_big.test:21
create table t (i int);
--#
-- source: suite/large_tests/t/rpl_replica_net_timeout.test:39
SOURCE_USER = 'root', SOURCE_HEARTBEAT_PERIOD = 0;
--#
-- source: suite/lock_order/t/cycle.test:45
select "In SSL session";
--#
-- source: suite/lock_order/t/cycle.test:51
select "Dumping lock_order.txt file now" as title;
--#
-- source: suite/max_parts/t/innodb-import-partition-1.test:73
SELECT * FROM t1 PARTITION (p0,p1,p2,p3,p4,p5,p6,p7,p8) ORDER BY i;
--#
-- source: suite/max_parts/t/innodb-import-partition-1.test:91
SELECT COUNT(*) FROM t1 ORDER BY i;
--#
-- source: suite/max_parts/t/innodb-import-partition-1.test:92
SELECT * FROM t1 WHERE i%1000 = 0 ORDER BY i;
--#
-- source: suite/multi_factor_authentication/t/webauthn_authentication.test:11
SELECT @@global.authentication_webauthn_rp_id;
--#
-- source: suite/multi_factor_authentication/t/webauthn_authentication.test:33
SELECT user,plugin,user_attributes FROM mysql.user WHERE user='u1';
--#
-- source: suite/multi_factor_authentication/t/webauthn_authentication_option_tracker_usage.test:18
CREATE TABLE `mysql_option`.`option_usage` (
        `CLUSTER_ID` VARCHAR(36) NOT NULL COLLATE utf8mb4_general_ci,
        `SERVER_ID` VARCHAR(36) NOT NULL COLLATE utf8mb4_general_ci,
        `OPTION_NAME` VARCHAR(64) NOT NULL COLLATE utf8mb4_general_ci,
        `USAGE_DATA` JSON NOT NULL,
        PRIMARY KEY(`CLUSTER_ID`, `SERVER_ID`, `OPTION_NAME`)
) Engine=InnoDB;
--#
-- source: suite/multi_factor_authentication/t/webauthn_authentication_option_tracker_usage.test:29
SELECT VARIABLE_VALUE > 0 FROM performance_schema.global_status
  WHERE VARIABLE_NAME = 'option_tracker_usage:WebauthN authentication';
--#
-- source: suite/multi_factor_authentication/t/webauthn_authentication_option_tracker_usage.test:48
DROP TABLE `mysql_option`.`option_usage`;
--#
-- source: suite/ndb/t/apply_stored_grants.test:23
CREATE TABLE t1 (i int primary key not null) engine = ndb;
--#
-- source: suite/ndb/t/apply_stored_grants.test:24
CREATE TABLE t2 (i int primary key not null) engine = ndb;
--#
-- source: suite/ndb/t/apply_stored_grants.test:25
CREATE TABLE t3 (i int primary key not null) engine = ndb;
--#
-- source: suite/ndb/t/apply_stored_grants.test:28
INSERT INTO t3 VALUES(1),(2),(3);
--#
-- source: suite/ndb/t/apply_stored_grants.test:122
CREATE TABLE ib_table (pk INT PRIMARY KEY, a INT) engine = innodb;
--#
-- source: suite/ndb/t/apply_stored_grants.test:123
INSERT INTO ib_table VALUES(0,0),(1,1),(2,2);
--#
-- source: suite/ndb/t/apply_stored_grants.test:155
DELETE FROM t2 where i=3;
--#
-- source: suite/ndb/t/apply_stored_grants.test:170
INSERT INTO t1 values (45);
--#
-- source: suite/ndb/t/backup_passwords.test:168
DROP TABLE test  .   t_gis;
--#
-- source: suite/ndb/t/backup_passwords.test:169
DROP TABLE test  .   t_num;
--#
-- source: suite/ndb/t/backup_passwords.test:170
DROP TABLE test  .   t_string_1;
--#
-- source: suite/ndb/t/backup_passwords.test:171
DROP TABLE test  .   t_string_2;
--#
-- source: suite/ndb/t/backup_passwords.test:172
DROP TABLE test  .   t_string_3;
--#
-- source: suite/ndb/t/backup_passwords.test:173
DROP TABLE test  .   t_string_4;
--#
-- source: suite/ndb/t/backup_passwords.test:174
DROP TABLE test  .   t_string_5;
--#
-- source: suite/ndb/t/backup_passwords.test:175
DROP TABLE test  .   t_datetime;
--#
-- source: suite/ndb/t/clusterj.test:51
DROP TABLE allprimitives;
--#
-- source: suite/ndb/t/clusterj.test:52
DROP TABLE autopkint;
--#
-- source: suite/ndb/t/clusterj.test:53
DROP TABLE autopkbigint;
--#
-- source: suite/ndb/t/clusterj.test:54
DROP TABLE autopkmediumint;
--#
-- source: suite/ndb/t/clusterj.test:55
DROP TABLE autopksmallint;
--#
-- source: suite/ndb/t/clusterj.test:56
DROP TABLE autopktinyint;
--#
-- source: suite/ndb/t/clusterj.test:57
DROP TABLE b0;
--#
-- source: suite/ndb/t/clusterj.test:58
DROP TABLE bigintegertypes;
--#
-- source: suite/ndb/t/clusterj.test:59
DROP TABLE binarypk;
--#
-- source: suite/ndb/t/clusterj.test:60
DROP TABLE binarytypes;
--#
-- source: suite/ndb/t/clusterj.test:61
DROP TABLE bittypes;
--#
-- source: suite/ndb/t/clusterj.test:62
DROP TABLE blobtypes;
--#
-- source: suite/ndb/t/clusterj.test:63
DROP TABLE bytepk;
--#
-- source: suite/ndb/t/clusterj.test:64
DROP TABLE bytestype;
--#
-- source: suite/ndb/t/clusterj.test:65
DROP TABLE cassandra_byte_array;
--#
-- source: suite/ndb/t/clusterj.test:66
DROP TABLE cassandra_string;
--#
-- source: suite/ndb/t/clusterj.test:67
DROP TABLE charsetbig5;
--#
-- source: suite/ndb/t/clusterj.test:68
DROP TABLE charsetlatin1;
--#
-- source: suite/ndb/t/clusterj.test:69
DROP TABLE charsetsjis;
--#
-- source: suite/ndb/t/clusterj.test:70
DROP TABLE charsetswedishutf8;
--#
-- source: suite/ndb/t/clusterj.test:71
DROP TABLE charsetutf8;
--#
-- source: suite/ndb/t/clusterj.test:72
DROP TABLE conversation_summary;
--#
-- source: suite/ndb/t/clusterj.test:73
DROP TABLE datetypes_pk;
--#
-- source: suite/ndb/t/clusterj.test:74
DROP TABLE datetimetypes;
--#
-- source: suite/ndb/t/clusterj.test:75
DROP TABLE datetypes;
--#
-- source: suite/ndb/t/clusterj.test:76
DROP TABLE decimaltypes;
--#
-- source: suite/ndb/t/clusterj.test:77
DROP TABLE dn2id;
--#
-- source: suite/ndb/t/clusterj.test:78
DROP TABLE doubletypes;
--#
-- source: suite/ndb/t/clusterj.test:79
DROP TABLE dynamicstringpks;
--#
-- source: suite/ndb/t/clusterj.test:80
DROP TABLE floattypes;
--#
-- source: suite/ndb/t/clusterj.test:81
DROP TABLE hashpk;
--#
-- source: suite/ndb/t/clusterj.test:82
DROP TABLE hope;
--#
-- source: suite/ndb/t/clusterj.test:83
DROP TABLE longintstringfk;
--#
-- source: suite/ndb/t/clusterj.test:84
DROP TABLE longintstringix;
--#
-- source: suite/ndb/t/clusterj.test:85
DROP TABLE longintstringpk;
--#
-- source: suite/ndb/t/clusterj.test:86
DROP TABLE longlongstringfk;
--#
-- source: suite/ndb/t/clusterj.test:87
DROP TABLE longlongstringpk;
--#
-- source: suite/ndb/t/clusterj.test:88
DROP TABLE longvarbinarypk;
--#
-- source: suite/ndb/t/clusterj.test:89
DROP TABLE longvarcharpk;
--#
-- source: suite/ndb/t/clusterj.test:90
DROP TABLE mediumintegertypes;
--#
-- source: suite/ndb/t/clusterj.test:91
DROP TABLE mediumunsignedtypes;
--#
-- source: suite/ndb/t/clusterj.test:92
DROP TABLE nullvalues;
--#
-- source: suite/ndb/t/clusterj.test:93
DROP TABLE same_table;
--#
-- source: suite/ndb/t/clusterj.test:94
DROP TABLE shortpk;
--#
-- source: suite/ndb/t/clusterj.test:95
DROP TABLE stress;
--#
-- source: suite/ndb/t/clusterj.test:96
DROP TABLE stringtype;
--#
-- source: suite/ndb/t/clusterj.test:97
DROP TABLE t_basic;
--#
-- source: suite/ndb/t/clusterj.test:98
DROP TABLE timestamptypes;
--#
-- source: suite/ndb/t/clusterj.test:99
DROP TABLE timestamp2types;
--#
-- source: suite/ndb/t/clusterj.test:100
DROP TABLE timetypes;
--#
-- source: suite/ndb/t/clusterj.test:101
DROP TABLE twopk;
--#
-- source: suite/ndb/t/clusterj.test:102
DROP TABLE yeartypes;
--#
-- source: suite/ndb/t/clusterj.test:103
DROP TABLE localetypes;
--#
-- source: suite/ndb/t/clusterj.test:104
DROP TABLE stringtypes;
--#
-- source: suite/ndb/t/clusterj.test:105
DROP TABLE subscriber;
--#
-- source: suite/ndb/t/clusterj.test:106
DROP TABLE hashonlylongintstringpk;
--#
-- source: suite/ndb/t/clusterj.test:107
DROP TABLE varbinarypk;
--#
-- source: suite/ndb/t/clusterj.test:108
DROP TABLE varbinarytypes;
--#
-- source: suite/ndb/t/clusterj.test:109
DROP TABLE varcharpk;
--#
-- source: suite/ndb/t/clusterj.test:110
DROP TABLE fgtest;
--#
-- source: suite/ndb/t/clusterj.test:111
DROP TABLE notnulltable;
--#
-- source: suite/ndb/t/clusterj.test:112
DROP TABLE IF EXISTS test2.t_basic2;
--#
-- source: suite/ndb/t/clusterj.test:113
DROP TABLE IF EXISTS test2.same_table;
--#
-- source: suite/ndb/t/clusterj.test:115
DROP TABLE IF EXISTS test3.t_basic3;
--#
-- source: suite/ndb/t/clusterj.test:116
DROP TABLE IF EXISTS test3.same_table;
--#
-- source: suite/ndb/t/concurrent_grants.test:17
CREATE TABLE t1 (pk INT PRIMARY KEY, a INT) engine = ndb;
--#
-- source: suite/ndb/t/large_txn.test:13
create table t1 (a int primary key) engine=ndb;
--#
-- source: suite/ndb/t/large_txn.test:14
create table t2 (a int primary key) engine=ndb;
--#
-- source: suite/ndb/t/large_txn.test:19
create procedure do_insert(count int)
begin
  set @x = 0;
  repeat
    insert into t1 values
      (@x+0),  (@x+1),  (@x+2),  (@x+3),
      (@x+4),  (@x+5),  (@x+6),  (@x+7),
      (@x+8),  (@x+9),  (@x+10), (@x+11),
      (@x+12), (@x+13), (@x+14), (@x+15),
      (@x+16), (@x+17), (@x+18), (@x+19),
      (@x+20), (@x+21), (@x+22), (@x+23),
      (@x+24), (@x+25), (@x+26), (@x+27),
      (@x+28), (@x+29), (@x+30), (@x+31);
  set @x = @x + 32;
  until @x >= count
  end repeat;
end %


delimiter ;%


begin;
call do_insert(500000);
rollback;

begin;
call do_insert(500000);
commit;

begin;
insert into t2 select * from t1;
rollback;

begin;
insert into t2 select * from t1;
commit;

begin;
delete from t2;
commit;

begin;
delete from t1;
commit;

drop procedure do_insert;
drop table t1,t2;

--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 

create table t (
  pk int primary key,
  uq int,
  i int,
  unique key (uq),
  key(i)
) engine = ndbcluster;

create table t100000 (
  i int
) engine = ndbcluster;

insert into t values
   (0,0,1), (1,1,1), (2,2,1), (3,3,1), (4,4,1),
   (5,5,1), (6,6,1), (7,7,1), (8,8,1), (9,9,1);


insert into t100000
select t1.i from
  t as t1
    straight_join t as t2 on t2.i=t1.i
    straight_join t as t3 on t3.i=t2.i
    straight_join t as t4 on t4.i=t3.i
    straight_join t as t5 on t5.i=t4.i;


set ndb_join_pushdown=off;



select   count(*) from
  t100000 as t1
    straight_join t on t.uq=t1.i;

set ndb_join_pushdown=default;

drop table t;
drop table t100000;
--#
-- source: suite/ndb/t/ndb_TCtakeover_stall.test:16
create table t1(id int primary key, val int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_TCtakeover_stall.test:39
select * from t1 where id = 1 for update;
--#
-- source: suite/ndb/t/ndb_TCtakeover_stall.test:44
select tc_node_id from ndbinfo.cluster_operations;
--#
-- source: suite/ndb/t/ndb_TCtakeover_stall.test:47
select ndbinfo.cluster_transactions.state,
  ndbinfo.cluster_operations.operation_type, ndbinfo.cluster_operations.state,
  ndbinfo.cluster_locks.mode
from ndbinfo.cluster_transactions, ndbinfo.cluster_operations,
  ndbinfo.cluster_locks
where
  ndbinfo.cluster_transactions.transid = ndbinfo.cluster_locks.transid and
  ndbinfo.cluster_locks.transid = ndbinfo.cluster_operations.transid;
--#
-- source: suite/ndb/t/ndb_TCtakeover_stall.test:100
select Variable_value into @epoch
    from performance_schema.global_status
   where Variable_name like 'Ndb_last_commit_epoch_session';
--#
-- source: suite/ndb/t/ndb_add_partition.test:20
CREATE TABLE t1 (a int unsigned not null,
                 b int unsigned not null,
                 c int unsigned not null,
                 primary key(a,c),
                 unique (b))
ENGINE = NDB
COMMENT="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_LDM"
partition by key(a);
--#
-- source: suite/ndb/t/ndb_add_partition.test:46
CREATE TABLE t3 (a int unsigned not null,
                 b int unsigned not null,
                 c int unsigned not null,
                 primary key(a,b),
                 unique (b))
MAX_ROWS=50000000
ENGINE = NDB;
--#
-- source: suite/ndb/t/ndb_add_partition.test:57
CREATE TABLE t4 (a int unsigned not null,
                 b int unsigned not null,
                 c int unsigned not null,
                 primary key(a,b),
                 unique (b))
ENGINE = NDB
COMMENT="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_LDM";
--#
-- source: suite/ndb/t/ndb_add_partition.test:65
CREATE TABLE t5 (a int unsigned not null,
                 b int unsigned not null,
                 c int unsigned null,
                 primary key(a,b),
                 unique (b),
                 unique (c))
ENGINE = NDB
partition by key(a) partitions 3;
--#
-- source: suite/ndb/t/ndb_add_partition.test:107
INSERT INTO t1 VALUES
(1,1,1),(2,2,2),(3,3,3),(4,4,4),(5,5,5),
(6,6,6),(7,7,7),(8,8,8),(9,9,9),(10,10,10),
(11,11,11),(12,12,12),(13,13,13),(14,14,14),(15,15,15),
(16,16,16),(17,17,17),(18,18,18),(19,19,19),(20,20,20),
(21,21,21),(22,22,22),(23,23,23),(24,24,24),(25,25,25),
(26,26,26),(27,27,27),(28,28,28),(29,29,29),(30,30,30),
(31,31,31),(32,32,32),(33,33,33),(34,34,34),(35,35,35),
(36,36,36),(37,37,37),(38,38,38),(39,39,39),(40,40,40),
(41,41,41),(42,42,42),(43,43,43),(44,44,44),(45,45,45),
(46,46,46),(47,47,47),(48,48,48),(49,49,49),(50,50,50),
(51,51,51),(52,52,52),(53,53,53),(54,54,54),(55,55,55),
(56,56,56),(57,57,57),(58,58,58),(59,59,59),(60,60,60),
(61,61,61),(62,62,62),(63,63,63),(64,64,64),(65,65,65),
(66,66,66),(67,67,67),(68,68,68),(69,69,69),(70,70,70),
(71,71,71),(72,72,72),(73,73,73),(74,74,74),(75,75,75),
(76,76,76),(77,77,77),(78,78,78),(79,79,79),(80,80,80),
(81,81,81),(82,82,82),(83,83,83),(84,84,84),(85,85,85),
(86,86,86),(87,87,87),(88,88,88),(89,89,89),(90,90,90),
(91,91,91),(92,92,92),(93,93,93),(94,94,94),(95,95,95),
(96,96,96),(97,97,97),(98,98,98),(99,99,99),(100,100,100);
--#
-- source: suite/ndb/t/ndb_add_partition.test:131
insert into t4 select * from t1;
--#
-- source: suite/ndb/t/ndb_add_partition.test:132
insert into t5 (a,b,c) select a,b,if(a%2,b,NULL) as c from t1;
--#
-- source: suite/ndb/t/ndb_add_partition.test:137
select count(*) from t4;
--#
-- source: suite/ndb/t/ndb_add_partition.test:138
select count(*) from t5;
--#
-- source: suite/ndb/t/ndb_add_partition.test:140
select * from t1 where a < 20;
--#
-- source: suite/ndb/t/ndb_add_partition.test:142
select * from t1 where a = 20;
--#
-- source: suite/ndb/t/ndb_add_partition.test:144
select * from t1 where a = 30;
--#
-- source: suite/ndb/t/ndb_add_partition.test:146
select * from t1 where a = 40;
--#
-- source: suite/ndb/t/ndb_add_partition.test:148
select * from t1 where a = 50;
--#
-- source: suite/ndb/t/ndb_add_partition.test:149
select * from t1 where b = 20;
--#
-- source: suite/ndb/t/ndb_add_partition.test:150
select * from t1 where b = 30;
--#
-- source: suite/ndb/t/ndb_add_partition.test:151
select * from t1 where b = 40;
--#
-- source: suite/ndb/t/ndb_add_partition.test:152
select * from t1 where b = 50;
--#
-- source: suite/ndb/t/ndb_add_partition.test:155
select * from t2 where a < 20;
--#
-- source: suite/ndb/t/ndb_add_partition.test:157
select * from t2 where a = 20;
--#
-- source: suite/ndb/t/ndb_add_partition.test:159
select * from t2 where a = 30;
--#
-- source: suite/ndb/t/ndb_add_partition.test:161
select * from t2 where a = 40;
--#
-- source: suite/ndb/t/ndb_add_partition.test:163
select * from t2 where a = 50;
--#
-- source: suite/ndb/t/ndb_add_partition.test:164
select * from t2 where b = 20;
--#
-- source: suite/ndb/t/ndb_add_partition.test:165
select * from t2 where b = 30;
--#
-- source: suite/ndb/t/ndb_add_partition.test:166
select * from t2 where b = 40;
--#
-- source: suite/ndb/t/ndb_add_partition.test:167
select * from t2 where b = 50;
--#
-- source: suite/ndb/t/ndb_add_partition.test:170
select * from t3 where a < 20;
--#
-- source: suite/ndb/t/ndb_add_partition.test:172
select * from t3 where a = 20;
--#
-- source: suite/ndb/t/ndb_add_partition.test:174
select * from t3 where a = 30;
--#
-- source: suite/ndb/t/ndb_add_partition.test:176
select * from t3 where a = 40;
--#
-- source: suite/ndb/t/ndb_add_partition.test:178
select * from t3 where a = 50;
--#
-- source: suite/ndb/t/ndb_add_partition.test:179
select * from t3 where b = 20;
--#
-- source: suite/ndb/t/ndb_add_partition.test:180
select * from t3 where b = 30;
--#
-- source: suite/ndb/t/ndb_add_partition.test:181
select * from t3 where b = 40;
--#
-- source: suite/ndb/t/ndb_add_partition.test:182
select * from t3 where b = 50;
--#
-- source: suite/ndb/t/ndb_add_partition.test:185
select * from t4 where a < 20;
--#
-- source: suite/ndb/t/ndb_add_partition.test:187
select * from t4 where a = 20;
--#
-- source: suite/ndb/t/ndb_add_partition.test:189
select * from t4 where a = 30;
--#
-- source: suite/ndb/t/ndb_add_partition.test:191
select * from t4 where a = 40;
--#
-- source: suite/ndb/t/ndb_add_partition.test:193
select * from t4 where a = 50;
--#
-- source: suite/ndb/t/ndb_add_partition.test:194
select * from t4 where b = 20;
--#
-- source: suite/ndb/t/ndb_add_partition.test:195
select * from t4 where b = 30;
--#
-- source: suite/ndb/t/ndb_add_partition.test:196
select * from t4 where b = 40;
--#
-- source: suite/ndb/t/ndb_add_partition.test:197
select * from t4 where b = 50;
--#
-- source: suite/ndb/t/ndb_add_partition.test:456
drop table t1,t2,t3,t5;
--#
-- source: suite/ndb/t/ndb_add_partition.test:461
create table t1 (a int primary key, b int, c int, d int, unique(b), unique(c)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_add_partition.test:465
insert into t1 select a+1, b+1, c+1, d+1 from t1;
--#
-- source: suite/ndb/t/ndb_add_partition.test:466
insert into t1 select a+2, b+2, c+2, d+2 from t1;
--#
-- source: suite/ndb/t/ndb_add_partition.test:467
insert into t1 select a+4, b+4, c+4, d+4 from t1;
--#
-- source: suite/ndb/t/ndb_add_partition.test:468
insert into t1 select a+8, b+8, c+8, d+8 from t1;
--#
-- source: suite/ndb/t/ndb_add_partition.test:469
insert into t1 select a+16, b+16, c+16, d+16 from t1;
--#
-- source: suite/ndb/t/ndb_add_partition.test:470
insert into t1 select a+32, b+32, c+32, d+32 from t1;
--#
-- source: suite/ndb/t/ndb_add_partition.test:471
insert into t1 select a+64, b+64, c+64, d+64 from t1;
--#
-- source: suite/ndb/t/ndb_add_partition.test:472
insert into t1 select a+128, b+128, c+128, d+128 from t1;
--#
-- source: suite/ndb/t/ndb_add_partition.test:473
insert into t1 select a+256, b+256, c+256, d+256 from t1;
--#
-- source: suite/ndb/t/ndb_add_partition.test:474
insert into t1 select a+512, b+512, c+512, d+512 from t1;
--#
-- source: suite/ndb/t/ndb_add_partition.test:475
insert into t1 select a+1024, b+1024, c+1024, d+1024 from t1;
--#
-- source: suite/ndb/t/ndb_add_partition.test:476
insert into t1 select a+2048, b+2048, c+2048, d+2048 from t1;
--#
-- source: suite/ndb/t/ndb_add_partition.test:481
create procedure scans (max_iterations int)
sp: begin
  DECLARE sum_d int;
  set @x=0;
  repeat
    select sum(d) into sum_d from t1;
    set @x = @x + 1;
    if sum_d = 0
    then
      leave sp;
    end if;
  until @x=max_iterations
  end repeat;
end%

delimiter ;%

--send call scans(20000);

--connection server1

alter table t1 algorithm=inplace, add partition partitions 1;

--echo Alter ok, run again

alter table t1 algorithm=inplace, add partition partitions 1;

--echo Second alter ok, finish scans
select sum(d) into @sum_d from t1;
insert into t1 values (20000,20000,20000, 0 - @sum_d);

--connection server2
--reap

drop procedure scans;

--connection server1
drop table t1;

alter tablespace ts1 drop datafile 'datafile.dat';
drop tablespace ts1;
drop logfile group lg1 engine = ndb;
--#
-- source: suite/ndb/t/ndb_addnode.test:34
create table t1(id int, data char(8), id2 binary(80), primary key (id, id2)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_addnode.test:38
create table t5(id int NOT NULL PRIMARY KEY, data char(8)) max_rows=50000000 engine=ndb;
