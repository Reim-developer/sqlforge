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
-- source: suite/gis/t/spatial_testing_functions_within.test:977
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:979
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:981
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:983
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(0 0,5 5,10 10),GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:985
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:987
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0))))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:992
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:994
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:996
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_bottom_left)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1001
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1003
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1005
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=208;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1007
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=308;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1012
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1014
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1016
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1018
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1023
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1025
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1027
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1032
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1034
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1036
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1038
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1040
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_elem_horizontal)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1045
SELECT ST_WITHIN(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1047
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1049
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1051
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1053
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1058
SELECT ST_WITHIN(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 30,30 25)'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1060
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1062
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=109;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1064
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=209;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1066
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=309;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1068
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1073
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1075
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_bottom_left));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1077
SELECT ST_WITHIN(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=110 and fid2=105;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1082
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1084
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1086
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1088
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=311;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1090
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT('MULTIPOINT(15 10,15 25)')) FROM gis_geometrycollection WHERE fid=411;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1095
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_line_vertical),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1097
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_top_to_center),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1099
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=111;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1101
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=311;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1103
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=411;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1108
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1110
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1112
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_lines_near_horizontal)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1117
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('POLYGON((11 15,19 15,19 10,11 15))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1119
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1121
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1123
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_elem_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1125
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT('POLYGON((11 15,19 15,19 25,11 15,11 15))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1130
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,19 25,11 15,11 15)),((25 0,0 15,25 10,25 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1132
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1134
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1136
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_of_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1138
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT('MULTIPOLYGON(((11 15,19 15,19 25,11 15,11 15)),((25 0,0 15,25 10,25 0)))')) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1143
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1145
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_2));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1147
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1149
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1151
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_line_horizontal),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1156
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1158
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1160
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center_2));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1162
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_center_3));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1164
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1169
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1171
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1173
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1175
SELECT ST_WITHIN(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=114 and fid2=108;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1180
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1182
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1184
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1186
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_line_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1188
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1193
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1195
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1197
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1199
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT('MULTILINESTRING((0 5,15 25,0 15))')) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1204
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1206
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1208
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal_2));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1210
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_elem_horizontal_3));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1212
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1214
SELECT ST_WITHIN(ST_GEOMFROMTEXT('MULTILINESTRING((4 10, 3 10, 10 6),(5 0, 7 5, 9 10))'), ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,5 5,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1219
SELECT ST_WITHIN(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1221
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1223
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1228
SELECT ST_WITHIN(ST_GEOMFROMTEXT('MULTILINESTRING((0 25,25 0,25 30))'),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1230
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1232
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1234
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_lines_near_vertical),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1239
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_bottom_left));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1241
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1243
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1245
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=200;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1247
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1249
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1254
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1256
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT('MULTIPOINT(0 0,30 25)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1258
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1260
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1262
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_all_points)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1267
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_line_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1269
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1271
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1273
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1275
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_line_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1277
SELECT ST_WITHIN(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=100 and fid2=111;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1282
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1284
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1286
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1288
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1290
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1295
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1297
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1299
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT('POLYGON((25 0,25 5,30 0,25 0))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1301
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT('POLYGON((25 15,25 20,30 15,25 15))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1303
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0))'), ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0),(2 2,2 4,4 4,4 2,2 2))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1305
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))'),
                 ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0),(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1308
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1313
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1315
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1317
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT('MULTIPOLYGON(((25 0,25 5,30 0,25 0)),((25 15,25 20,30 15,25 15)))')) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1319
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1321
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1326
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1328
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_elem_vertical),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1330
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_collection_elem)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1332
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=300;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1334
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=400;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1336
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1341
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1343
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POINT(30 30)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1345
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1347
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1352
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1354
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1356
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1358
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1363
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1365
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1367
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1369
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1374
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1376
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1378
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1380
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1385
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1387
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((25 0,25 5,30 0,25 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1389
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1391
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1393
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1395
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1400
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((25 0,25 5,30 0,25 0)),((25 15,25 20,30 15,25 15)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1402
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0,0 0),(5 0,15 25,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1404
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1406
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1408
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1410
SELECT ST_WITHIN(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1415
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1417
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=303;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1419
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=403;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1421
SELECT ST_WITHIN(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=115;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1423
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1428
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1430
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POINT(30 30)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1432
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1434
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1439
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1441
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOINT(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1443
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1445
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1450
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1452
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('LINESTRING(30 30,0 35)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1454
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1456
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1461
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1463
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTILINESTRING((0 30,30 30,0 35))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1465
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1467
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1472
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1474
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POLYGON((25 0,25 5,30 0,25 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1476
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('POLYGON((0 0,15 25,35 0,0 0,0 0))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1478
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1480
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=315;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1482
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_elem_vertical)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1487
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((25 0,25 5,30 0,25 0)),((25 15,25 20,30 15,25 15)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1489
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,15 25,35 0,0 0,0 0),(5 0,15 25,25 0,15 5,5 0)))'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1491
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1493
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=315;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1495
SELECT ST_WITHIN(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=415;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1497
SELECT ST_WITHIN(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1508
SELECT ST_WITHIN(g,g2) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=115 and fid2=115;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1510
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_collection_elems),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1519
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_top,0),ST_GEOMFROMTEXT(@star_center,0));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1521
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4145));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1523
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_top,4326),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1525
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_top,4135),ST_GEOMFROMTEXT(@star_center,4135));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1528
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_top,-1),ST_GEOMFROMTEXT(@star_center,-1));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1531
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_top,-1024),ST_GEOMFROMTEXT(@star_center,-1024));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1534
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_top,4294967295000),ST_GEOMFROMTEXT(@star_center,4294967295000));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1539
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_top,0),ST_GEOMFROMTEXT(@star_center,0));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1541
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4145));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1543
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_top,4326),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1545
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_top,4135),ST_GEOMFROMTEXT(@star_center,4135));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1554
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_top,-1),ST_GEOMFROMTEXT(@star_center,-1));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1557
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_top,-1024),ST_GEOMFROMTEXT(@star_center,-1024));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1560
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_top,4294967295000),ST_GEOMFROMTEXT(@star_center,4294967295000));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1570
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1573
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1578
SELECT ST_WITHIN(NULL,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1580
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_of_elems),NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1582
SELECT ST_WITHIN(g,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1584
SELECT ST_WITHIN(NULL,NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1586
SELECT ST_WITHIN(fid,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1589
SELECT ST_WITHIN(fid,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1592
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_of_elems),fid) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1595
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(a 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1598
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(! 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1601
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT('!' 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1604
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POINT(12,34 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1607
SELECT ST_WITHIN(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1610
SELECT ST_WITHIN(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1613
SELECT ST_WITHIN(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1616
SELECT ST_WITHIN(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1619
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1622
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1625
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1628
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1631
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1634
SELECT ST_WITHIN(,);
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1637
SELECT ST_WITHIN(ST_GEOMFROMTEXT(@star_of_elems),);
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1640
SELECT ST_WITHIN(,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1646
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1649
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_top,4145),ST_GEOMFROMTEXT(@star_center,4326));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1654
SELECT MBRWITHIN(NULL,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1656
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_of_elems),NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1658
SELECT MBRWITHIN(g,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1660
SELECT MBRWITHIN(NULL,NULL);
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1662
SELECT MBRWITHIN(fid,NULL) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1665
SELECT MBRWITHIN(fid,ST_GEOMFROMTEXT(@star_top)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1668
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_of_elems),fid) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1671
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(a 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1674
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(! 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1677
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT('!' 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1680
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POINT(12,34 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1683
SELECT MBRWITHIN(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1686
SELECT MBRWITHIN(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1689
SELECT MBRWITHIN(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1692
SELECT MBRWITHIN(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1695
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1698
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1701
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1704
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1707
SELECT MBRWITHIN(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0)'),ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1710
SELECT MBRWITHIN(,);
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1713
SELECT MBRWITHIN(ST_GEOMFROMTEXT(@star_of_elems),);
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1716
SELECT MBRWITHIN(,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1807
SELECT ST_WITHIN(a.g, b.g) FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1808
SELECT MBRWITHIN(a.g, b.g) FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1810
SELECT ST_WITHIN(ST_SRID(a.g, 4326), ST_SRID(b.g, 4326))
FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1812
SELECT MBRWITHIN(ST_SRID(a.g, 4326), ST_SRID(b.g, 4326))
FROM t1 AS a JOIN t1 AS b;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1826
SELECT ST_WITHIN(
  ST_GEOMFROMTEXT('POINT(0 0)', 0),
  ST_GEOMFROMTEXT('POINT(0 0)', 0)
);
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1830
SELECT MBRWITHIN(
  ST_GEOMFROMTEXT('POINT(0 0)', 0),
  ST_GEOMFROMTEXT('POINT(0 0)', 0)
);
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1836
SELECT ST_WITHIN(
  ST_GEOMFROMTEXT('POINT(0 0)', 2000),
  ST_GEOMFROMTEXT('POINT(0 0)', 2000)
);
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1840
SELECT MBRWITHIN(
  ST_GEOMFROMTEXT('POINT(0 0)', 2000),
  ST_GEOMFROMTEXT('POINT(0 0)', 2000)
);
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1846
SELECT ST_WITHIN(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT('POINT(0 0)', 4326)
);
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1850
SELECT MBRWITHIN(
  ST_GEOMFROMTEXT('POINT(0 0)', 4326),
  ST_GEOMFROMTEXT('POINT(0 0)', 4326)
);
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1874
SELECT ST_Within(@pt_lat_minus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1876
SELECT ST_Within(@pt_lat_plus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1878
SELECT ST_Within(@pt_long_minus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1880
SELECT ST_Within(@pt_long_plus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1882
SELECT MBRWithin(@pt_lat_minus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1884
SELECT MBRWithin(@pt_lat_plus_91, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1886
SELECT MBRWithin(@pt_long_minus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1888
SELECT MBRWithin(@pt_long_plus_181, @pt);
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1917
SELECT id, ST_AsText(c)
  FROM t1 IGNORE INDEX(c_idx)
  WHERE ST_Within(c, @cart_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1921
SELECT id, ST_AsText(c)
  FROM t1 FORCE INDEX(c_idx)
  WHERE ST_Within(c, @cart_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1927
SELECT id, ST_AsText(g)
  FROM t1 IGNORE INDEX(g_idx)
  WHERE ST_Within(g, @geo_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1931
SELECT id, ST_AsText(g)
  FROM t1 FORCE INDEX(g_idx)
  WHERE ST_Within(g, @geo_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1937
SELECT id, ST_AsText(c)
  FROM t1 IGNORE INDEX(c_idx)
  WHERE MBRWithin(c, @cart_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1941
SELECT id, ST_AsText(c)
  FROM t1 FORCE INDEX(c_idx)
  WHERE MBRWithin(c, @cart_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1945
SELECT id, ST_AsText(c)
  FROM t1 IGNORE INDEX(c_idx)
  WHERE MBRWithin(c, @cart_mpt)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1949
SELECT id, ST_AsText(c)
  FROM t1 FORCE INDEX(c_idx)
  WHERE MBRWithin(c, @cart_mpt)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1955
SELECT id, ST_AsText(g)
  FROM t1 IGNORE INDEX(g_idx)
  WHERE MBRWithin(g, @geo_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1959
SELECT id, ST_AsText(g)
  FROM t1 FORCE INDEX(g_idx)
  WHERE MBRWithin(g, @geo_py)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1963
SELECT id, ST_AsText(g)
  FROM t1 IGNORE INDEX(g_idx)
  WHERE MBRWithin(g, @geo_mpt)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_testing_functions_within.test:1967
SELECT id, ST_AsText(g)
  FROM t1 FORCE INDEX(g_idx)
  WHERE MBRWithin(g, @geo_mpt)
  ORDER BY id;
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:17
SELECT ST_DISTANCE_SPHERE(NULL, NULL);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:18
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(0 0)'), NULL);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:22
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)', 4326), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:25
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:26
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 0)'), ST_GEOMFROMTEXT('MULTIPOINT(1 1)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:29
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)'), 1);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:30
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 0)'), ST_GEOMFROMTEXT('MULTIPOINT(1 1)'), 1);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:33
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)', 4047), ST_GEOMFROMTEXT('POINT(1 1)', 4047));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:34
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 0)', 4047), ST_GEOMFROMTEXT('MULTIPOINT(1 1)', 4047));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:37
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)', 4326), ST_GEOMFROMTEXT('POINT(1 1)', 4326));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:38
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 0)', 4326), ST_GEOMFROMTEXT('MULTIPOINT(1 1)', 4326));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:42
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)', 3857), ST_GEOMFROMTEXT('POINT(1 1)', 3857), 1);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:46
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)'), 0);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:48
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)'), -1);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:52
SELECT ST_Distance_Sphere(POINT(-50, -50), POINT(50, 50), 1.0e308);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:115
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:117
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(180 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:120
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(0 90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:123
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(-179 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:126
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(0 -90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:129
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(180 90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:132
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(180 -90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:135
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(-179 90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:138
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(-179 -90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:142
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(0.0000 -0.000)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:146
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 -1)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:148
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(-1 1)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:150
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(-1 -1)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:153
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(90 45)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:156
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(90 -45)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:159
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(-90 45)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:162
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(-90 -45)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:165
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(180 90)'), ST_GEOMFROMTEXT('POINT(180 90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:168
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(180 -90)'), ST_GEOMFROMTEXT('POINT(180 -90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:170
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(-179.999 -90)'), ST_GEOMFROMTEXT('POINT(-179.999 -90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:172
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(-179.999 -89.999)'), ST_GEOMFROMTEXT('POINT(-179.999 -89.999)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:175
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(-179.9 90)'), ST_GEOMFROMTEXT('POINT(-179.99 90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:178
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(-179.9 -90)'), ST_GEOMFROMTEXT('POINT(-179.9999 -90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:184
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('MULTIPOINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:186
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('MULTIPOINT(180 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:189
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('MULTIPOINT(0 90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:192
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('MULTIPOINT(-179 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:194
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('MULTIPOINT(0 0,1 1,2 2)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:196
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('MULTIPOINT(0 0,180 90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:198
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('MULTIPOINT(180 90,0 0,-179 -90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:200
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('MULTIPOINT(0 1)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:202
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('MULTIPOINT(0 1,1 0,1 1)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:205
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(180 90)'), ST_GEOMFROMTEXT('MULTIPOINT(180 -90,-179 90,-179 -90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:207
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(37 -42)'), ST_GEOMFROMTEXT('MULTIPOINT(57 32)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:210
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(-85 48)'), ST_GEOMFROMTEXT('MULTIPOINT(159 -49)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:213
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(168 -21)'), ST_GEOMFROMTEXT('MULTIPOINT(-22 -32)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:216
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(-64 67)'), ST_GEOMFROMTEXT('MULTIPOINT(-103 45,155 57,-166 85)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:218
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(-36 -41)'), ST_GEOMFROMTEXT('MULTIPOINT(-37 45,-49 23,97 -19)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:221
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(138 86)'), ST_GEOMFROMTEXT('MULTIPOINT(15 -79,-110 -76,49 31)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:224
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(164 -41)'), ST_GEOMFROMTEXT('MULTIPOINT(-11 2,-81 3,161 62,-119 31)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:227
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(-106 -23)'), ST_GEOMFROMTEXT('MULTIPOINT(-152 72,89 -3,-23 -42,126 59)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:230
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(168 -15)'), ST_GEOMFROMTEXT('MULTIPOINT(68 73,157 -55,-178 -29,46 78,-133 59,180 59)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:233
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(106 76)'), ST_GEOMFROMTEXT('MULTIPOINT(53 20,148 -40,-61 -90,170 -37,-64 -82,-167 85)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:236
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(-50 36)'), ST_GEOMFROMTEXT('MULTIPOINT(-32 -64,-116 -35,148 89,-75 16,-99 87,-51 -2,-113 24,93 46,168 53)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:239
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(-139 54)'), ST_GEOMFROMTEXT('MULTIPOINT(151 -57,-74 61,10 28,170 -47,97 -45,-5 -82,121 -21,-96 -44,81 -68)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:245
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 0)'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:247
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 0)'), ST_GEOMFROMTEXT('POINT(180 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:250
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 0)'), ST_GEOMFROMTEXT('POINT(0 90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:253
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 0)'), ST_GEOMFROMTEXT('POINT(-179 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:255
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,1 1,2 2)'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:257
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(180 90,0 0,180 -90)'), ST_GEOMFROMTEXT('POINT(-0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:260
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-179 90,0 0,-179 -90)'), ST_GEOMFROMTEXT('POINT(-179 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:262
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-179 90,0 0,-179 -90)'), ST_GEOMFROMTEXT('POINT(-179 -90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:264
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-172 -70)'), ST_GEOMFROMTEXT('POINT(45 90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:267
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-157 -67)'), ST_GEOMFROMTEXT('POINT(-92 -88)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:269
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(156 -64,-96 57,-15 -18)'), ST_GEOMFROMTEXT('POINT(-73 -1)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:272
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-110 43,-79 -82,-32 24)'), ST_GEOMFROMTEXT('POINT(61 27)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:275
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-85 87,-155 48,-163 -84)'), ST_GEOMFROMTEXT('POINT(-95 84)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:278
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(33 -49,174 -25,-4 -56)'), ST_GEOMFROMTEXT('POINT(48 46)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:281
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-36 -87,-75 20,-157 78)'), ST_GEOMFROMTEXT('POINT(-165 18)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:284
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(151 17,-150 -43,-165 76,87 53)'), ST_GEOMFROMTEXT('POINT(152 27)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:286
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-159 -88,-177 -82,17 76,79 1)'), ST_GEOMFROMTEXT('POINT(35 -74)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:289
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-130 -20,-118 -63,-57 0)'), ST_GEOMFROMTEXT('POINT(-156 89)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:292
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-84 25,-52 53,125 -50,-171 51,55 -13,-4 -69)'), ST_GEOMFROMTEXT('POINT(-127 52)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:295
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(56 -45,158 84,112 2,85 21,88 89,-151 33,-158 40)'), ST_GEOMFROMTEXT('POINT(-172 87)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:298
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-6 -56,-73 54,20 -74,-160 72,-4 42,-120 -62,-54 -8,-85 48,159 -49,100 -75)'),
                          ST_GEOMFROMTEXT('POINT(167 -17)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:305
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 0)'), ST_GEOMFROMTEXT('MULTIPOINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:307
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 0)'), ST_GEOMFROMTEXT('MULTIPOINT(180 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:310
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 0)'), ST_GEOMFROMTEXT('MULTIPOINT(0 90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:313
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 0)'), ST_GEOMFROMTEXT('MULTIPOINT(-179 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:315
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,1 1,2 2)'), ST_GEOMFROMTEXT('MULTIPOINT(1 1,0 0,2 2)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:317
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(180 90,0 0)'), ST_GEOMFROMTEXT('MULTIPOINT(180 90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:319
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(180 0,0 0)'), ST_GEOMFROMTEXT('MULTIPOINT(180 0,0 90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:322
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-179 90,0 0)'), ST_GEOMFROMTEXT('MULTIPOINT(-179 0,0 -90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:324
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(111 11,11 1)'), ST_GEOMFROMTEXT('MULTIPOINT(1 11,11 11)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:326
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(10 10,20 20,30 30)'), ST_GEOMFROMTEXT('MULTIPOINT(15 15,20 20,25 25)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:328
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-10 -10,-20 -20,-30 -30)'), ST_GEOMFROMTEXT('MULTIPOINT(180 0,-30 -30,180 -90)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:330
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-150 -79)'), ST_GEOMFROMTEXT('MULTIPOINT(145 -2)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:333
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(164 -37)'), ST_GEOMFROMTEXT('MULTIPOINT(67 59)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:335
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(135 62)'), ST_GEOMFROMTEXT('MULTIPOINT(-116 -22)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:338
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-123 85)'), ST_GEOMFROMTEXT('MULTIPOINT(-54 -40)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:341
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(152 43)'), ST_GEOMFROMTEXT('MULTIPOINT(106 76,53 20,148 -40)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:344
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-177 -88,-165 9,153 40,2 17)'), ST_GEOMFROMTEXT('MULTIPOINT(-150 -4)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:347
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(154 84,-124 37,17 50)'), ST_GEOMFROMTEXT('MULTIPOINT(42 34)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:350
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(88 -65,49 85,68 77)'), ST_GEOMFROMTEXT('MULTIPOINT(125 82,-83 -5,3 -40)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:353
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(174 59,91 24,26 28)'), ST_GEOMFROMTEXT('MULTIPOINT(-35 -33,-171 -37,-30 -43)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:356
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-140 -63,103 -42,160 -53)'), ST_GEOMFROMTEXT('MULTIPOINT(-78 -80,-133 -24,73 -15)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:358
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(137 -65,-63 13,38 9)'), ST_GEOMFROMTEXT('MULTIPOINT(-166 -35,107 -18,-83 -18,91 -24)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:361
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-128 90,90 -17,-176 -37,40 -78,156 -82,37 -42)'), ST_GEOMFROMTEXT('MULTIPOINT(57 32,-3 22,24 -88)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:363
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(87 -12,-25 31,-47 23,134 83,120 69,39 -41)'), ST_GEOMFROMTEXT('MULTIPOINT(-9 -4,-171 -82,140 -26)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:366
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-119 50,28 22,-122 -74)'), ST_GEOMFROMTEXT('MULTIPOINT(134 14,-32 -84,96 74,44 59,-88 73,-136 12)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:368
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-144 73,81 61,-78 4,50 -28)'),
                          ST_GEOMFROMTEXT('MULTIPOINT(-176 48,-154 -39,-140 -60,135 72,-97 28,-35 69)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:372
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-14 49)'),
                          ST_GEOMFROMTEXT('MULTIPOINT(-160 -51,-141 72,50 -30,96 -64,-41 -59,-128 -28,0 -77,179 -78,-84 -67)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:375
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(-165 61,-43 -47,-89 40,-137 -64,11 26,-8 -31,28 -77,37 -44,124 51)'),
                          ST_GEOMFROMTEXT('MULTIPOINT(63 39,98 14,-123 79,-30 -27)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:378
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(11 -38,-17 54,-104 73)'),
                          ST_GEOMFROMTEXT('MULTIPOINT(167 -50,103 -21,-122 24,-122 80,-41 37,-175 -25,-155 48,-23 -34,-105 48)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:385
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(0 0)'), 1);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:387
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(0 0)'), 10);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:389
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(0 0)'), 100);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:391
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(0 0)'), 2000);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:393
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(0 0)'), 1234567);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:395
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(0 0)'), 6370986);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:397
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(0 0)'), 6370987);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:399
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(0 0)'), 1234567890);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:406
SELECT ST_DISTANCE_SPHERE();
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:409
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(10 10)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:411
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(10 10)'),NULL);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:413
SELECT ST_DISTANCE_SPHERE(NULL,ST_GEOMFROMTEXT('POINT(10 10)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:415
SELECT ST_DISTANCE_SPHERE(NULL,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:417
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT(@star_of_elems),NULL);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:419
SELECT ST_DISTANCE_SPHERE(NULL,NULL);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:422
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT()'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:425
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(a 0)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:428
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(! 0)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:431
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT('!' 0)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:434
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(12,34 0)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:437
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT()'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:440
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(1 12,34 a)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:443
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(1 12,34 0,1)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:446
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(1 1,2 2,'!' 0)'),ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:449
SELECT ST_DISTANCE_SPHERE(,);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:452
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT(@star_of_elems),);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:455
SELECT ST_DISTANCE_SPHERE(,ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:458
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 1)'), ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:461
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 1)'), ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:464
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 1)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:467
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(1 1))'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:470
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 1)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:473
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 1)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(0 0)))'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:476
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 1)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:479
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 1)'), ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:482
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 1)'), ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:485
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 1)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:488
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(1 1))'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:491
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 1)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:494
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 1)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(0 0)))'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:497
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 1)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:500
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:503
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(0 0)'), -200);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:506
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(0 0)'), -1);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:509
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(0 0)'), 0);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:512
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(200 1)'), ST_GEOMFROMTEXT('POINT(0 0)'), 200);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:515
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(20 1)'), ST_GEOMFROMTEXT('POINT(0 100)'), 200);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:518
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(0 0)'), 200, 300);
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:529
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)', 0), ST_GEOMFROMTEXT('POINT(1 1)', 0));
--#
-- source: suite/gis/t/spatial_utility_function_distance_sphere.test:534
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)', 2000), ST_GEOMFROMTEXT('POINT(1 1)', 2000));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:78
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:80
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:82
SELECT ST_ISVALID(g) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:84
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POINT(2.34 -2.34)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:86
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POINT(1e308 -1e308)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:91
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:93
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:95
SELECT ST_ISVALID(g) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:97
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 0,0 0,0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:99
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 5,5 5,5 0,0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:101
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOINT(1 -1,1e308 -1e308,0.0001 0.000)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:106
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:108
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:110
SELECT ST_ISVALID(g) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:113
SELECT ST_ISVALID(ST_GEOMFROMTEXT('LINESTRING(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:115
SELECT ST_ISVALID(ST_GEOMFROMTEXT('LINESTRING(0 0,-0.00 0,0.0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:117
SELECT ST_ISVALID(ST_GEOMFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:119
SELECT ST_ISVALID(ST_GEOMFROMTEXT('LINESTRING(1 -1,1e308 -1e308,0.0001 0.000)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:124
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:126
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:128
SELECT ST_ISVALID(g) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:131
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTILINESTRING((0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:134
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,1 1,2 2),(3 3))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:137
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,-0.00 0),(0.0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:139
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 5,5 5,5 0,0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:141
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTILINESTRING((0 10,10 0),(10 0,0 0),(0 0,10 10))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:143
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTILINESTRING((1 -1,1e308 -1e308,0.0001 0.000),(2 2,4 -9.002))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:148
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:150
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:152
SELECT ST_ISVALID(g) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:155
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:157
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:159
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:161
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,-10 0,-10 -10,0 -10,0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:163
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:165
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0),(0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:167
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((4 4,4 6,6 6,6 4,4 4,4 4),(0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:169
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((4 4,4 6,6 6,6 4,4 4,4 4),(8 8,8 10,10 10,10 8,8 8))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:171
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0),(4 4,6 4,6 6,4 6,4 4),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:173
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0),(4 4,6 4,6 6,4 6,4 4),(6 6,6 8,8 8,8 6,6 6))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:178
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:180
SELECT ST_ISVALID(g) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:182
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,0 0)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:184
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((1 1, 1 1, 1 1, 1 1, 1 1)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:186
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 10,10 0,0 0,0 10)),((0 0,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:188
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,0 0)),((10 10,10 15,15 15,10 10)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:190
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0)),((4 4,4 6,6 6,6 4,4 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:192
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:194
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0),(0 0,0 10,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:196
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 6,6 6,6 4,4 4,4 4),(0 0,0 10,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:198
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 6,6 6,6 4,4 4,4 4),(8 8,8 10,10 10,10 8,8 8)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:200
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((10 10,10 0,5 10,10 10)),((0 10,0 20,5 10,0 10)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:202
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4)),((4 4,4 6,6 6,6 4,4 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:204
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0),(0 0,0 10,10 10,10 0,0 0)),((0 0,0 10,10 10,10 0,0 0,0 0)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:206
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0),(0 0,0 10,10 10,10 0,0 0)),((0 0,0 10,10 10,10 0,0 0,0 0),(4 4,4 6,6 6,4 4)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:211
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:213
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:215
SELECT ST_ISVALID(g) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:217
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:220
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:222
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:224
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(10 10),MULTIPOINT(0 0,10 10))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:226
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),MULTIPOINT(0 0,10 10)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:229
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0),POINT(10 10))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:232
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0),GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:234
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,1 1,2 2,0 0)),GEOMETRYCOLLECTION())'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:236
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,10 10,20 20),POLYGON((0 0,10 10,100 100,0 0)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:239
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0),POLYGON((0 0,0 10,10 10,10 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:241
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                     'MULTILINESTRING((0 0,0 10,10 10,10 0),(10 10,10 15,15 15,10 10)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:244
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(10 10),'
                                                     'MULTIPOINT(0 0,10 10),'
                                                     'LINESTRING(1 1,2 2,3 3),'
                                                     'MULTILINESTRING((0 0,0 10,10 10,10 0),(10 10,10 15,15 15,10 10)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:249
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0)))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:251
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION('
                                                           'GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0)))))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:254
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                     'MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0)),((10 10,10 15,15 15,15 10,10 10))))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:257
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                        'MULTIPOINT(0 0,10 10)),'
                                                     'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                        'MULTILINESTRING((0 0,0 10,10 10,10 0),(10 10,10 15,15 15,10 10))))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:262
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                        'MULTIPOINT(0 0,10 10)),'
                                                     'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                        'MULTILINESTRING((0 0,0 10,10 10,10 0),(10 10,10 15,15 15,10 10))),'
                                                     'GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                                        'MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0)),((10 10,10 15,15 15,15 10,10 10)))))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:269
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                        'MULTIPOINT(0 0,10 10)),'
                                                     'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                        'MULTILINESTRING((0 0,0 10,10 10,10 0),(10 10,10 15,15 15,10 10))),'
                                                     'GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:275
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),'
                                                     'LINESTRING(1 1,2 2,3 3),'
                                                     'POLYGON((0 0,0 10,10 10,10 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                     'MULTIPOINT(0 0,10 10),'
                                                     'MULTILINESTRING((0 0,0 10,10 10,10 0),(10 10,10 15,15 15,10 10)),'
                                                     'MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0)),((10 10,10 15,15 15,15 10,10 10))))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:282
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((-7 -2,-9 3,-2 -8),(3 7,5 6,-7 -9,7 -1,-2 -8,2 9,4 6,-5 -5)),'
                                                     'MULTILINESTRING((2 -2,2 -3,2 -1,-10 7,1 -2,-2 0,-9 -2,10 5,-7 -8,-9 -1,1 -1,-2 3,5 -9,-8 -9,-10 -9)),'
                                                     'MULTIPOINT(-7 -5,6 9,7 4))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:291
SELECT ST_ISVALID();
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:293
SELECT ST_ISVALID(NULL);
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:296
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POINT()'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:299
SELECT ST_ISVALID(ST_GEOMFROMTEXT('LINESTRING()'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:302
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON(())'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:305
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOINT()'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:308
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTILINESTRING(())'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:311
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON((()))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:314
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POINT(a 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:317
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POINT(! 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:320
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POINT('!' 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:323
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POINT(12,34 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:326
SELECT ST_ISVALID(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:329
SELECT ST_ISVALID(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:332
SELECT ST_ISVALID(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:335
SELECT ST_ISVALID(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:338
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:341
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:344
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:347
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:355
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_lines_near_vertical,4236));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:358
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_elem_vertical,4294967295));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:361
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_of_elems,4294967297));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:364
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_collection_elems,4294967295000));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:368
SELECT ST_ISVALID( x'e6100000010100000000000000000000000000000000000000');
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:371
SELECT ST_ISVALID( x'e6100000020000000100000000000000000000000000000000');
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:374
SELECT ST_ISVALID( x'00000000000001000001010000000000000000000000000000');
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:377
SELECT ST_ISVALID( x'e6100000060100000000000000000000000000000000000000');
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:380
SELECT ST_ISVALID(0x000000000600000001000000000200000002000000);
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:383
SELECT ST_ISVALID(0x000000000200000001000000050000000000000000);
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:386
SELECT ST_ISVALID(0x010300000002000000010300000002000000050000);
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:389
SELECT ST_ISVALID(0x010400000002000000010100000000000000000000);
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:397
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((72.8714768817168
-167.0048853643874,9274.40641550926 3433.5957427942167,-58.09039811390054
187.50989457746405,-81.09039811390053 179.50989457746405,-207.99999999999997
135.36742435621204,-208 1,-208 0,-208 -276.9111154485375,49.8714768817168
-176.0048853643874,72.8714768817168 -167.0048853643874))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:403
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((-200 0,-207.99999999999997
135.36742435621204,-208 1,-208 0,-208 -276.9111154485375,-200 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:411
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POINT(0 0)', 0));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:414
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POINT(0 0)', 2000));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:417
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POINT(0 0)', 4326));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:424
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POINT(0 0)',4053));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:430
SELECT ST_ISVALID( ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY','4326'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:432
SELECT ST_ISVALID( ST_GEOMFROMTEXT('POINT(1 1)',4053));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:433
SELECT ST_ISVALID( ST_GEOMFROMTEXT('POINT(1 1)'));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:434
SELECT ST_ISVALID( ST_GEOMFROMTEXT('POINT(1 1)',4326));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:435
SELECT ST_ISVALID( ST_GEOMFROMTEXT('POLYGON((0 0,0 1,1 1,1 0,0 0),(0.25 0.25,0.75 0.25, 0.25 0.75, 0.25 0.25))',4053));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:436
SELECT ST_ISVALID( ST_GEOMFROMTEXT('POLYGON((0 0,0 1,1 1,1 0,0 0),(0.25 0.25,0.75 0.25, 0.25 0.75, 0.25 0.25))',4326));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:438
SELECT ST_ISVALID( ST_GEOMFROMTEXT('POLYGON((0 0,0 1,1 1,1 0,0 0),(0.25 0.25,1.75 0.25, 0.25 0.75, 0.25 0.25))',4053));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:439
SELECT ST_ISVALID( ST_GEOMFROMTEXT('POLYGON((0 0,0 1,1 1,1 0,0 0),(0.25 0.25,1.75 0.25, 0.25 0.75, 0.25 0.25))',4326));
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:451
SELECT ST_ISVALID(ST_GEOMFROMTEXT('multipoint((0 0),(1 1))',4053 )) AS RESULT;
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:452
SELECT ST_IsValid(ST_GeomFromText('MULTIPOLYGON(((9 11,14 84,43 54,9 11)),((-144
-58,-142 -6,-4 -70,-144 -58)))', '4326', 'axis-order=long-lat')) AS RESULT;
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:454
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 1,1 1,1 0,0 0),(0.25 0.25,0.75 0.25, 0.25 0.75, 0.25 0.25)),POINT(1 1))',4053)) as result;
--#
-- source: suite/gis/t/spatial_utility_function_isvalid.test:455
SELECT ST_IsValid(ST_GeomFromText('GEOMETRYCOLLECTION(MULTIPOLYGON(((9 11,14 84,43 54,9 11)),((-144
-58,-142 -6,-4 -70,-144 -58))), point( 1 1))', '4326', 'axis-order=long-lat')) AS RESULT;
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:75
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:77
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 -1)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:79
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(-1 1)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:81
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(-1 -1)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:83
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:85
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(1 -1)'), ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:87
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(-1 1)'), ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:89
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(-1 -1)'), ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:91
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 10)'), ST_GEOMFROMTEXT('POINT(10 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:93
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(10 0)'), ST_GEOMFROMTEXT('POINT(0 10)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:95
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(10 0)'), ST_GEOMFROMTEXT('POINT(10 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:97
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(100 -100)'), ST_GEOMFROMTEXT('POINT(100.00 -100.000)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:99
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:101
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(0 1)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:103
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(1 0)'), ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:105
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(-1 -1)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:107
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0.0 -0.0)'), ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:109
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(1 1)'), ST_GEOMFROMTEXT('POINT(1 -100)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:111
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(1e100 -1e100)'), ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:113
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(1e100 -1e100)'), ST_GEOMFROMTEXT('POINT(1e100 -1e100)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:115
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(1e100 1e100)'), ST_GEOMFROMTEXT('POINT(-1e100 -1e100)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:117
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(-1e100 -1e100)'), ST_GEOMFROMTEXT('POINT(1e100 -1e100)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:124
SELECT ST_ASTEXT(ST_MAKEENVELOPE());
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:127
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(10 10)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:129
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(10 10)'),NULL));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:131
SELECT ST_ASTEXT(ST_MAKEENVELOPE(NULL,ST_GEOMFROMTEXT('POINT(10 10)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:133
SELECT ST_ASTEXT(ST_MAKEENVELOPE(NULL,ST_GEOMFROMTEXT(@star_top)));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:135
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT(@star_of_elems),NULL));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:137
SELECT ST_ASTEXT(ST_MAKEENVELOPE(NULL,NULL));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:140
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(a 0)'),ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:143
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(! 0)'),ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:146
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT('!' 0)'),ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:149
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(12,34 0)'),ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:152
SELECT ST_ASTEXT(ST_MAKEENVELOPE(,));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:155
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT(@star_of_elems),));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:158
SELECT ST_ASTEXT(ST_MAKEENVELOPE(,ST_GEOMFROMTEXT(@star_top)));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:161
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 0)', -1024), ST_GEOMFROMTEXT('POINT(-1 1)', -1024)));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:164
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 0)', -1), ST_GEOMFROMTEXT('POINT(-1 1)', -1)));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:167
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 0)', 0), ST_GEOMFROMTEXT('POINT(-1 1)', 4145)));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:170
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 1)', 0), ST_GEOMFROMTEXT('POINT(0 0)', 4236)));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:173
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 1)'), ST_GEOMFROMTEXT('MULTIPOINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:176
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('MULTIPOINT(0 1)'), ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:179
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('MULTIPOINT(0 1)'), ST_GEOMFROMTEXT('MULTIPOINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:182
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 1)'), ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:185
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 1)'), ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:188
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 1)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:191
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(1 1))'), ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:194
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 1)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:197
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 1)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(0 0)))')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:200
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 1)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),GEOMETRYCOLLECTION())')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:203
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:206
SELECT ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 0)', 4326), ST_GEOMFROMTEXT('POINT(1 1)'));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:209
SELECT ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1e1000)'));
--#
-- source: suite/gis/t/spatial_utility_function_make_envelope.test:212
SELECT ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:74
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT(17 14)'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:76
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT(-8 2)'), 2));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:78
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT(9 0)'), 3));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:80
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT(10 -8)'), 4));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:82
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT(20 -2)'), 5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:84
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT(7 13)'), 10));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:86
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT(-16 11)'), 1000));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:88
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT(-5 -2)'), 2000000));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:90
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT(-10 6)'), 1234567890));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:92
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT(-16 -8)'), 111111111111));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:98
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOINT(19 -4, -2 -6, -8 2)'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:100
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOINT(-3 14, 19 8, 10 -8)'), 2));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:102
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOINT(1 -8, -1 12, -11 16)'), 3));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:104
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOINT(-16 11, -2 -7, -11 11)'), 4));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:106
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOINT(19 12, 0 9, 5 10, 20 -16, 7 -17, 9 -18, 19 -7)'), 10));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:108
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOINT(-1 11, -17 -11, -15 16, 6 -6, 11 -13, -4 -12, -13 -5)'), 1000));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:110
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOINT(17 -11, -19 -6, 5 17, -14 13, 20 13, 20 2, 0 -12)'), 200000));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:112
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOINT(-15 12, 17 -12, -7 14, 1 6, 19 -10, 11 -9, 0 -17)'), 9999999));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:114
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOINT(3 -13, 18 -2, -5 -13, -12 1, 20 0, -6 14, 5 -4)'), 1234567890));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:120
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,10 10)'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:122
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,5 0,5 5)'), 3.5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:124
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,5 0,5 5)'), 3.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:126
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,4 4,6 -6,10 0)'), 5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:128
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,5 0,5 5,0 5,0 0)'), 3.5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:130
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,5 0,5 5,0 5,0 0)'), 3.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:132
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,0 10,-5 5,0 0)'), 4.9));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:134
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,0 10,-5 5,0 0)'), 5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:136
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,3 -3,5 5,7 -7,9 9,10 10)'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:141
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,0 1,1 1,1 2,2 2,2 3,3 3,3 4,4 4,4 5,5 5)'), 0.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:146
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,0 1,1 1,1 2,2 2,2 3,3 3,3 4,4 4,4 5,5 5)'), 0.8));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:148
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,2 0,3 -1,4 0,5 1,6 0,7 -1,8 0,9 1,10 0)'), 0.9));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:150
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,2 0,3 -1,4 0,5 1,6 0,7 -1,8 0,9 1,10 0)'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:152
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,2 0,3 1,4 0,5 1,6 0,5 -1,4 0,3 -1,2 0,1 -1,0 0)'), 0.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:157
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,2 0,3 1,4 0,5 1,6 0,5 -1,4 0,3 -1,2 0,1 -1,0 0)'), 0.8));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:163
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 5,10 10))'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:165
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 5,10 10),(0 0,5 0,5 5))'), 3.5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:167
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 5,10 10),(0 0,5 0,5 5))'), 3.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:169
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0,5 5),(0 0,5 0,5 5,0 5,0 0))'), 3.5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:171
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 0,5 5),(0 0,5 0,5 5,0 5,0 0))'), 3.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:173
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 5,0 10),(0 0,-5 5,0 10))'), 4.9));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:175
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,5 5,0 10),(0 0,-5 5,0 10))'), 5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:177
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,1 1,3 -3,5 5,7 -7,9 9,10 10,0 0))'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:183
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 1,1 1,1 2,2 2,2 3,3 3,3 4,4 4,4 5,5 5),'
                                                             '(0 0,1 0,1 1,2 1,2 2,3 2,3 3,4 3,4 4,5 4,4 4))'), 0.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:186
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 1,1 1,1 2,2 2,2 3,3 3,3 4,4 4,4 5,5 5),'
                                                             '(0 0,1 0,1 1,2 1,2 2,3 2,3 3,4 3,4 4,5 4,4 4))'), 0.7));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:189
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,1 1,2 0,3 1,4 0,5 1,6 0),(6 0,5 -1,4 0,3 -1,2 0,1 -1,0 0))'), 0.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:194
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,1 1,2 0,3 1,4 0,5 1,6 0),(6 0,5 -1,4 0,3 -1,2 0,1 -1,0 0))'), 0.8));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:201
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,4 4,6 -6,10 0,0 0,0 0,0 0))'), 5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:203
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))'), 3.5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:205
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))'), 3.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:207
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,10 10,-10 10,0 0))'), 14));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:209
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,10 10,-10 10,0 0))'), 15));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:211
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,5 5,0 10,-5 5,0 0))'), 4.9));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:213
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,5 5,0 10,-5 5,0 0))'), 5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:215
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,1 1,3 -3,5 5,7 -7,9 9,10 10,0 0))'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:217
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((5 0,10 10,-10 10,-5 0,-10 -10,10 -10,5 0))'), 4.9));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:219
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((5 0,10 10,-10 10,-5 0,-10 -10,10 -10,5 0))'), 5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:221
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((5 0,10 10,-10 10,-5 0,-10 -10,10 -10,5 0))'), 12));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:223
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((5 0,10 10,-10 10,-5 0,-10 -10,10 -10,5 0))'), 17));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:225
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4))'), 1.4));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:227
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4))'), 1.5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:229
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4))'), 7));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:231
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4))'), 7.1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:233
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((10 2,5 2,5 10,-5 10,-5 2,-10 2,-10 -2,-5 -2,-5 -10,5 -10,5 -2,10 -2,10 2))'), 3));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:235
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((10 2,5 2,5 10,-5 10,-5 2,-10 2,-10 -2,-5 -2,-5 -10,5 -10,5 -2,10 -2,10 2))'), 4));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:237
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((10 2,5 2,5 10,-5 10,-5 2,-10 2,-10 -2,-5 -2,-5 -10,5 -10,5 -2,10 -2,10 2))'), 5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:239
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((10 2,5 2,5 10,-5 10,-5 2,-10 2,-10 -2,-5 -2,-5 -10,5 -10,5 -2,10 -2,10 2))'), 11));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:245
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)))'), 3.5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:247
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)))'), 3.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:250
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,1 1,3 -3,5 5,7 -7,9 9,10 10,0 0)))'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:252
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'), 1.4));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:254
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'), 1.5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:256
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'), 7));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:258
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'), 7.1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:260
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0)),((4 4,4 6,6 6,6 4,4 4,4 4,4 4,4 4)))'), 1.4));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:262
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0)),((4 4,4 6,6 6,6 4,4 4,4 4,4 4,4 4)))'), 1.5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:264
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0)),((4 4,4 6,6 6,6 4,4 4,4 4,4 4,4 4)))'), 7));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:266
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0)),((4 4,4 6,6 6,6 4,4 4,4 4,4 4,4 4)))'), 7.1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:268
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((0 0,0 -5,-5 -5,-5 0,0 0)))'), 3.5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:270
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((0 0,0 -5,-5 -5,-5 0,0 0)))'), 3.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:272
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 10,-10 10,0 0)),((0 0,-10 -10,10 -10,0 0)))'), 14));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:274
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,10 10,-10 10,0 0)),((0 0,-10 -10,10 -10,0 0)))'), 15));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:276
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,5 5,0 10,-5 5,0 0)),((0 0,-5 -5,0 -10,5 -5,0 0)))'), 4.9));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:278
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,5 5,0 10,-5 5,0 0)),((0 0,-5 -5,0 -10,5 -5,0 0)))'), 5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:280
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,4 6,0 10,-4 6,0 0)),((0 0,-6 4,-10 0,-6 -4,0 0)),'
                                                          '((0 0,-4 -6,0 -10,4 -6,0 0)),((0 0,6 -4,10 0,6 4,0 0)))'), 3));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:283
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,4 6,0 10,-4 6,0 0)),((0 0,-6 4,-10 0,-6 -4,0 0)),'
                                                          '((0 0,-4 -6,0 -10,4 -6,0 0)),((0 0,6 -4,10 0,6 4,0 0)))'), 4));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:290
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:292
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(0 0,1 0,1 1,2 0,2 2))'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:294
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 0,5 5,0 5,0 0))'), 3.5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:296
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 0,5 5,0 5,0 0))'), 3.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:298
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,4 4,6 -6,10 0))'), 5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:300
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 0,0 4,4 4),(0 0,5 0,5 5,0 5,0 0)))'), 3.5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:302
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 0,0 5,5 5),(0 0,5 0,5 5,0 5,0 0)))'), 3.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:304
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 0,1 1,3 -3,5 5,7 -7,9 9,10 10,0 0)))'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:306
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0)))'), 7));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:308
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0)))'), 8));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:310
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0)),((0 0,0 -8,-8 -8,-8 0,0 0))))'), 7));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:312
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0)),((0 0,0 -8,-8 -8,-8 0,0 0))))'), 8));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:314
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:316
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:318
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(), LINESTRING(0 0,5 0,5 5))'), 3.5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:320
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(), LINESTRING(0 0,5 0,5 5))'), 3.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:322
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(), POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0)))'), 7));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:324
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(), POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0)))'), 8));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:326
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'POINT(0 0),'
                                                   'LINESTRING(0 0,0 5,5 5,5 0,0 0),'
                                                   'POLYGON((0 0,0 -5,-5 -5,-5 0,0 0)))'), 3.5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:331
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'POINT(0 0),'
                                                   'LINESTRING(0 0,0 5,5 5,5 0,0 0),'
                                                   'POLYGON((0 0,0 -5,-5 -5,-5 0,0 0)))'), 3.6));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:336
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'LINESTRING(0 0,5 5,0 10,-5 5,0 0),'
                                                   'POLYGON((0 0,-5 -5,0 -10,5 -5,0 0)))'), 4.9));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:340
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'LINESTRING(0 0,5 5,0 10,-5 5,0 0),'
                                                   'POLYGON((0 0,-5 -5,0 -10,5 -5,0 0)))'), 5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:344
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'MULTILINESTRING((0 0,5 5,0 10,-5 5,0 0),(0 0,-5 -5,0 -10,5 -5,0 0)),'
                                                   'MULTIPOLYGON(((0 0,5 -5,10 0,5 5,0 0)),((0 0,-5 5,-10 0,-5 -5,0 0))))'), 4.9));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:348
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'MULTILINESTRING((0 0,5 5,0 10,-5 5,0 0),(0 0,-5 -5,0 -10,5 -5,0 0)),'
                                                   'MULTIPOLYGON(((0 0,5 -5,10 0,5 5,0 0)),((0 0,-5 5,-10 0,-5 -5,0 0))))'), 5));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:352
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'POINT(10 10),'
                                                   'MULTIPOINT(0 0,1 1,2 2,3 3,4 4,5 5),'
                                                   'LINESTRING(0 0,5 0,0 -1,5 -1,0 -2,5 -2,0 -3,5 -3,0 -4,5 -4,0 0))'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:357
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'POINT(10 10),'
                                                   'MULTIPOINT(0 0,1 1,2 2,3 3,4 4,5 5),'
                                                   'LINESTRING(0 0,5 0,0 -1,5 -1,0 -2,5 -2,0 -3,5 -3,0 -4,5 -4,0 0))'), 2));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:362
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'POINT(10 10),'
                                                   'MULTIPOINT(0 0,1 1,2 2,3 3,4 4,5 5),'
                                                   'LINESTRING(0 0,5 0,0 -1,5 -1,0 -2,5 -2,0 -3,5 -3,0 -4,5 -4,0 0))'), 3));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:367
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'POINT(10 10),'
                                                   'MULTIPOINT(0 0,1 1,2 2,3 3,4 4,5 5),'
                                                   'LINESTRING(0 0,5 0,0 -1,5 -1,0 -2,5 -2,0 -3,5 -3,0 -4,5 -4,0 0))'), 4));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:372
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'POINT(10 10),'
                                                   'MULTIPOINT(0 0,1 1,2 2,3 3,4 4,5 5),'
                                                   'LINESTRING(0 0,5 0,0 -1,5 -1,0 -2,5 -2,0 -3,5 -3,0 -4,5 -4,0 0))'), 7));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:378
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'POINT(0 0),'
                                                   'LINESTRING(0 0,2.5 2.5,0 5,-2.5 7.5,0 10),'
                                                   'POLYGON((0 0,5 0,0 -1,5 -1,0 -2,5 -2,0 -3,5 -3,0 -4,5 -4,0 0)),'
                                                   'MULTIPOINT(0 0,1 1,2 2,3 3,4 4,5 5),'
                                                   'MULTILINESTRING((0 0,1 1,-1 1,0 0),(0 0,2 2,-2 2,0 0),(0 0,3 3,-3 3,0 0),(0 0,4 4,-4 4,0 0)),'
                                                   'MULTIPOLYGON(((0 0,2.5 2.5,-2.5 2.5,0 0)),((0 0,-2.5 -2.5,2.5 -2.5,0 0))))'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:387
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'POINT(0 0),'
                                                   'LINESTRING(0 0,2.5 2.5,0 5,-2.5 7.5,0 10),'
                                                   'POLYGON((0 0,5 0,0 -1,5 -1,0 -2,5 -2,0 -3,5 -3,0 -4,5 -4,0 0)),'
                                                   'MULTIPOINT(0 0,1 1,2 2,3 3,4 4,5 5),'
                                                   'MULTILINESTRING((0 0,1 1,-1 1,0 0),(0 0,2 2,-2 2,0 0),(0 0,3 3,-3 3,0 0),(0 0,4 4,-4 4,0 0)),'
                                                   'MULTIPOLYGON(((0 0,2.5 2.5,-2.5 2.5,0 0)),((0 0,-2.5 -2.5,2.5 -2.5,0 0))))'), 2));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:396
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'POINT(0 0),'
                                                   'LINESTRING(0 0,2.5 2.5,0 5,-2.5 7.5,0 10),'
                                                   'POLYGON((0 0,5 0,0 -1,5 -1,0 -2,5 -2,0 -3,5 -3,0 -4,5 -4,0 0)),'
                                                   'MULTIPOINT(0 0,1 1,2 2,3 3,4 4,5 5),'
                                                   'MULTILINESTRING((0 0,1 1,-1 1,0 0),(0 0,2 2,-2 2,0 0),(0 0,3 3,-3 3,0 0),(0 0,4 4,-4 4,0 0)),'
                                                   'MULTIPOLYGON(((0 0,2.5 2.5,-2.5 2.5,0 0)),((0 0,-2.5 -2.5,2.5 -2.5,0 0))))'), 3));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:405
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                   'POINT(0 0),'
                                                   'LINESTRING(0 0,2.5 2.5,0 5,-2.5 7.5,0 10),'
                                                   'POLYGON((0 0,5 0,0 -1,5 -1,0 -2,5 -2,0 -3,5 -3,0 -4,5 -4,0 0)),'
                                                   'MULTIPOINT(0 0,1 1,2 2,3 3,4 4,5 5),'
                                                   'MULTILINESTRING((0 0,1 1,-1 1,0 0),(0 0,2 2,-2 2,0 0),(0 0,3 3,-3 3,0 0),(0 0,4 4,-4 4,0 0)),'
                                                   'MULTIPOLYGON(((0 0,2.5 2.5,-2.5 2.5,0 0)),((0 0,-2.5 -2.5,2.5 -2.5,0 0))))'), 4));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:418
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT(@star_center,-1024), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:421
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT(@star_all_points,-1), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:423
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT(@star_top_to_center,0), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:426
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT(@star_lines_near_vertical,4326), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:429
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT(@star_of_elems,4294967296), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:432
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT(@star_collection_elems,4294967295000), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:439
SELECT ST_ASTEXT(ST_SIMPLIFY());
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:442
SELECT ST_ASTEXT(ST_SIMPLIFY(NULL));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:444
SELECT ST_ASTEXT(ST_SIMPLIFY(NULL,1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:447
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT()'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:450
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING()'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:453
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON(())'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:456
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOINT()'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:459
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTILINESTRING(())'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:462
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOLYGON((()))'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:465
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT(a 0)'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:468
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT(! 0)'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:471
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT('!' 0)'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:474
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POINT(12,34 0)'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:477
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:480
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:483
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:486
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:489
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:492
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:495
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:498
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'), 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:501
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0))'), 0));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:504
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0))'), -1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:507
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0))'), -1024));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:510
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0))'), 'a'));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:513
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0,0 0))'), a));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:519
SELECT ST_ASTEXT(ST_SIMPLIFY(0x010100000001000000010100000000000000000000, 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:522
SELECT ST_ASTEXT(ST_SIMPLIFY(0x010100000002000000000000000000000000000000, 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:525
SELECT ST_ASTEXT(ST_SIMPLIFY(0x000000000600000001000000000200000002000000, 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:528
SELECT ST_ASTEXT(ST_SIMPLIFY(0x000000000200000001000000050000000000000000, 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:531
SELECT ST_ASTEXT(ST_SIMPLIFY(0x010300000002000000010300000002000000050000, 1));
--#
-- source: suite/gis/t/spatial_utility_function_simplify.test:534
SELECT ST_ASTEXT(ST_SIMPLIFY(0x010400000002000000010100000000000000000000, 1));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:15
CREATE TABLE gis_point_srid (fid INTEGER NOT NULL PRIMARY KEY, g POINT);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:16
CREATE TABLE gis_linestring_srid (fid INTEGER NOT NULL PRIMARY KEY, g LINESTRING);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:17
CREATE TABLE gis_polygon_srid (fid INTEGER NOT NULL PRIMARY KEY, g POLYGON);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:18
CREATE TABLE gis_multi_point_srid (fid INTEGER NOT NULL PRIMARY KEY, g MULTIPOINT);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:19
CREATE TABLE gis_multi_linestring_srid (fid INTEGER NOT NULL PRIMARY KEY, g MULTILINESTRING);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:20
CREATE TABLE gis_multi_polygon_srid (fid INTEGER NOT NULL PRIMARY KEY, g MULTIPOLYGON);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:21
CREATE TABLE gis_geometrycollection_srid (fid INTEGER NOT NULL PRIMARY KEY, g GEOMETRYCOLLECTION);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:29
INSERT INTO gis_point_srid  VALUES
    (101, ST_POINTFROMTEXT('POINT(0 0)')),
    (102, ST_POINTFROMTEXT('POINT(1 0)')),
    (103, ST_POINTFROMTEXT('POINT(0 1)')),
    (104, ST_POINTFROMTEXT('POINT(1 1)')),
    (105, ST_POINTFROMTEXT('POINT(-1 1)'));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:36
INSERT INTO gis_point_srid VALUES
    (106, ST_POINTFROMWKB(ST_ASWKB(POINT(0,0)))),
    (107, ST_POINTFROMWKB(ST_ASWKB(POINT(10,0)))),
    (108, ST_POINTFROMWKB(ST_ASWKB(POINT(0,10)))),
    (109, ST_POINTFROMWKB(ST_ASWKB(POINT(-10,0)))),
    (110, ST_POINTFROMWKB(ST_ASWKB(POINT(0,-10))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:43
INSERT INTO gis_point_srid  VALUES
    (111, ST_POINTFROMWKB(ST_ASWKB(ST_POINTFROMTEXT('POINT(1 1)'))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:49
SELECT ST_ASTEXT(g), ST_SRID(g) FROM gis_point_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:51
UPDATE gis_point_srid SET g=ST_SRID(g, 4326);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:61
INSERT INTO gis_linestring_srid VALUES
    (201, ST_LINEFROMTEXT('LINESTRING(0 0,5 5)')),
    (202, ST_LINEFROMTEXT('LINESTRING(0 0,2 2,4 4)')),
    (203, ST_LINEFROMTEXT('LINESTRING(0 0,5 5,10 10)'));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:66
INSERT INTO gis_linestring_srid VALUES
    (204, ST_LINESTRINGFROMTEXT('LINESTRING(10 10,5 5)')),
    (205, ST_LINESTRINGFROMTEXT('LINESTRING(0 0,12 12,24 24)')),
    (206, ST_LINESTRINGFROMTEXT('LINESTRING(0 0,50 50,90 90)'));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:71
INSERT INTO gis_linestring_srid VALUES
    (207, ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5))))),
    (208, ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(-5,-5), POINT(-10,10))))),
    (209, ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(2,2), POINT(4,4), POINT(6,6), POINT(8,8)))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:76
INSERT INTO gis_linestring_srid VALUES
    (210, ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5))))),
    (211, ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(-50,-50), POINT(10,-10)))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:81
SELECT ST_ASTEXT(g), ST_SRID(g) FROM gis_linestring_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:83
UPDATE gis_linestring_srid SET g=ST_SRID(g, 4326);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:94
INSERT INTO gis_polygon_srid VALUES
    (301, ST_POLYFROMTEXT('POLYGON((0 0,5 5,0 5, 0 0))')),
    (302, ST_POLYFROMTEXT('POLYGON((0 0,5 0,5 5,0 5,0 0))')),
    (303, ST_POLYFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:99
INSERT INTO gis_polygon_srid  VALUES
    (304, ST_POLYGONFROMTEXT('POLYGON((0 0,50 0,50 50,0 50,0 0))')),
    (305, ST_POLYGONFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4,4 4))')),
    (306, ST_POLYGONFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0),(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))'));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:104
INSERT INTO gis_polygon_srid  VALUES
    (307, ST_POLYFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(5,5), POINT(0,5), POINT(0,0)))))),
    (308, ST_POLYFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(15,0), POINT(15,15), POINT(0,15), POINT(0,0)))))),
    (309, ST_POLYFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(10,0), POINT(10,10), POINT(0,10), POINT(0,0)),
                                 LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:110
INSERT INTO gis_polygon_srid  VALUES
    (310, ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(5,5), POINT(0,5), POINT(0,0)))))),
    (311, ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(10,10), POINT(15,10), POINT(15,15), POINT(10,15), POINT(10,10)))))),
    (312, ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(10,10), POINT(20,10), POINT(20,20), POINT(10,20), POINT(10,10)),
                                    LINESTRING(POINT(14,14), POINT(14,16), POINT(16,16), POINT(16,14), POINT(14,14))))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:116
INSERT INTO gis_polygon_srid  VALUES
    (313, ST_POLYFROMWKB(ST_ASWKB(ST_POLYFROMTEXT('POLYGON((10 0,10 10,0 10,-10 10,-10 0,-10 -10,0 9,10 -10,10 0))')))),
    (314, ST_POLYFROMWKB(ST_ASWKB(ST_POLYGONFROMTEXT('POLYGON((10 0,10 10,0 10,-10 10,-10 0,-10 -10,0 10,10 -10,10 0))')))),
    (315, ST_POLYGONFROMWKB(ST_ASWKB(ST_POLYGONFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0),(2 2,4 2,4 4,2 4,2 2),(6 6,8 6,8 8,6 8,6 6))'))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:123
SELECT ST_ASTEXT(g), ST_SRID(g) FROM gis_polygon_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:125
UPDATE gis_polygon_srid SET g=ST_SRID(g, 4326);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:136
INSERT INTO gis_multi_point_srid VALUES
    (401, ST_MPOINTFROMTEXT('MULTIPOINT((0 0))')),
    (402, ST_MPOINTFROMTEXT('MULTIPOINT((0 0),(2 2),(4 4))')),
    (403, ST_MPOINTFROMTEXT('MULTIPOINT((0 0),(5 5),(10 10))'));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:141
INSERT INTO gis_multi_point_srid VALUES
    (407, ST_MPOINTFROMWKB(ST_ASWKB(MULTIPOINT(POINT(0,0))))),
    (408, ST_MPOINTFROMWKB(ST_ASWKB(MULTIPOINT(POINT(0,0), POINT(10,10))))),
    (409, ST_MPOINTFROMWKB(ST_ASWKB(MULTIPOINT(POINT(0,0), POINT(2,2), POINT(4,4), POINT(6,6)))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:148
SELECT ST_ASTEXT(g), ST_SRID(g) FROM gis_multi_point_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:150
UPDATE gis_multi_point_srid SET g=ST_SRID(g, 4326);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:160
INSERT INTO gis_multi_linestring_srid VALUES
    (501, ST_MLINEFROMTEXT('MULTILINESTRING((0 0,2 2))')),
    (502, ST_MLINEFROMTEXT('MULTILINESTRING((0 0,2 2,4 4))')),
    (503, ST_MLINEFROMTEXT('MULTILINESTRING((0 0,2 2,4 4),(6 6,8 8,10 10))'));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:165
INSERT INTO gis_multi_linestring_srid VALUES
    (504, ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((0 0,90 90,-90 -90))'));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:168
INSERT INTO gis_multi_linestring_srid VALUES
    (507, ST_MLINEFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(0,0), POINT(2,2)))))),
    (508, ST_MLINEFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(0,0), POINT(12,12), POINT(24,24)))))),
    (509, ST_MLINEFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(0,0), POINT(2,2), POINT(4,4)),
                                          LINESTRING(POINT(6,6), POINT(8,8), POINT(10,10))))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:174
INSERT INTO gis_multi_linestring_srid VALUES
    (510, ST_MULTILINESTRINGFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(0,0), POINT(2,2), POINT(4,4)))))),
    (511, ST_MULTILINESTRINGFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(0,0), POINT(1,1), POINT(2,2)))))),
    (512, ST_MULTILINESTRINGFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(0,0), POINT(12,12), POINT(24,24)),
                                                    LINESTRING(POINT(36,36), POINT(48,48), POINT(50,50))))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:180
INSERT INTO gis_multi_linestring_srid VALUES
    (513, ST_MLINEFROMWKB(ST_ASWKB(ST_MLINEFROMTEXT('MULTILINESTRING((0 0,10 10),(0 10,10 0))')))),
    (514, ST_MLINEFROMWKB(ST_ASWKB(ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((0 0,10 10,-10 10,0 0),(0 0,-10 -10,10 -10,0 0))')))),
    (515, ST_MULTILINESTRINGFROMWKB(ST_ASWKB(ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((0 0,0 90),(0 0,90 0),(0 0,0 -90),(0 0,-90 0))'))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:187
SELECT ST_ASTEXT(g), ST_SRID(g) FROM gis_multi_linestring_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:189
UPDATE gis_multi_linestring_srid SET g=ST_SRID(g, 4326);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:200
INSERT INTO gis_multi_polygon_srid VALUES
    (601, ST_MPOLYFROMTEXT('MULTIPOLYGON(((0 0,5 5,0 5,0 0)))')),
    (602, ST_MPOLYFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,0 0)),((5 5,5 10,10 10,5 5)))')),
    (603, ST_MPOLYFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,6 4,6 6,4 6,4 4)))'));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:205
INSERT INTO gis_multi_polygon_srid  VALUES
    (604, ST_MULTIPOLYGONFROMTEXT('MULTIPOLYGON(((0 0,5 5,0 5, 0 0)))')),
    (605, ST_MULTIPOLYGONFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,6 4,6 6,4 6, 4 4)),((0 0,-2 -2,0 -2, 0 0)))')),
    (606, ST_MULTIPOLYGONFROMTEXT('MULTIPOLYGON(((0 0,5 5,-5 5,0 0)),((0 0,-5 -5,5 -5,0 0)))'));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:210
INSERT INTO gis_multi_polygon_srid  VALUES
    (607, ST_MPOLYFROMWKB(ST_ASWKB(MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0), POINT(0,5), POINT(5,5), POINT(5,0), POINT(0,0))))))),
    (608, ST_MPOLYFROMWKB(ST_ASWKB(MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0), POINT(10,0), POINT(10,10), POINT(0,10), POINT(0,0)),
                                               LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))))))),
    (609, ST_MPOLYFROMWKB(ST_ASWKB(MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0), POINT(5,0), POINT(5,5), POINT(0,5), POINT(0,0))),
                                       POLYGON(LINESTRING(POINT(0,0), POINT(-5,0), POINT(-5,-5), POINT(0,-5), POINT(0,0)))))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:217
INSERT INTO gis_multi_polygon_srid  VALUES
    (610, ST_MULTIPOLYGONFROMWKB(ST_ASWKB(MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0), POINT(-5,0), POINT(-5,-5), POINT(0,-5), POINT(0,0))))))),
    (611, ST_MULTIPOLYGONFROMWKB(ST_ASWKB(MULTIPOLYGON(POLYGON(LINESTRING(POINT(10,10), POINT(10,20), POINT(20,20), POINT(20,10), POINT(10,10)),
                                                      LINESTRING(POINT(14,14), POINT(14,16), POINT(16,16), POINT(16,14), POINT(14,14))))))),
    (612, ST_MULTIPOLYGONFROMWKB(ST_ASWKB(MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0), POINT(10,0), POINT(10,10), POINT(0,10), POINT(0,0)),
                                                      LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))),
                                              POLYGON(LINESTRING(POINT(0,0), POINT(-5,0), POINT(-5,-5), POINT(0,-5), POINT(0,0)))))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:225
INSERT INTO gis_multi_polygon_srid  VALUES
    (613, ST_MPOLYFROMWKB(ST_ASWKB(ST_MPOLYFROMTEXT('MULTIPOLYGON(((0 0,-5 5,5 5,0 0)),((0 0,-5 5,-5 -5,0 0)))')))),
    (614, ST_MPOLYFROMWKB(ST_ASWKB(ST_MULTIPOLYGONFROMTEXT('MULTIPOLYGON(((0 0,10 10,-10 10,0 0)),((0 0,-10 -10,10 -10,0 0)))')))),
    (615, ST_MULTIPOLYGONFROMWKB(ST_ASWKB(ST_MULTIPOLYGONFROMTEXT('MULTIPOLYGON(((0 0,5 -5,10 0,5 5,0 0)))'))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:233
SELECT ST_ASTEXT(g), ST_SRID(g) FROM gis_multi_polygon_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:235
UPDATE gis_multi_polygon_srid SET g=ST_SRID(g, 4326);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:246
INSERT INTO gis_geometrycollection_srid VALUES
    (701, ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))')),
    (702, ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(0 0,10 10))')),
    (703, ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5), POLYGON((0 0,10 0,10 10,0 10,0 0)))'));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:251
INSERT INTO gis_geometrycollection_srid  VALUES
    (704, ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(0 0,10 10))')),
    (705, ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),'
                                                           'LINESTRING(0 0,10 10),'
                                                           'POLYGON((0 0,10 0,10 10,0 10, 0 0)))')),
    (706, ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT((0 0),(5 5),(10 10)),'
                                                           'MULTILINESTRING((0 0,10 10),(0 10,10 0)),'
                                                           'MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)),'
                                                                        '((0 0,-10 0,-10 -10,0 -10,0 0))))'));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:261
INSERT INTO gis_geometrycollection_srid  VALUES
    (707, ST_GEOMCOLLFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(POINT(0,0))))),
    (708, ST_GEOMCOLLFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(POINT(0,0),
                                                LINESTRING(POINT(0,0), POINT(2,2), POINT(4,4), POINT(6,6), POINT(8,8)),
                                                POLYGON(LINESTRING(POINT(0,0), POINT(10,0), POINT(10,10), POINT(0,10), POINT(0,0)),
                                                        LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))))))),
    (709, ST_GEOMCOLLFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(MULTIPOINT(POINT(0,0), POINT(5,5), POINT(10,10)),
                                                MULTILINESTRING(LINESTRING(POINT(0,0), POINT(2,2), POINT(4,4), POINT(6,6), POINT(8,8)),
                                                                LINESTRING(POINT(10,10), POINT(5,5), POINT(0,10))),
                                                MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0), POINT(10,0), POINT(10,10), POINT(0,10), POINT(0,0)),
                                                                     LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))),
                                                             POLYGON(LINESTRING(POINT(0,0), POINT(-10,0), POINT(-10,-10), POINT(0,0))))))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:274
INSERT INTO gis_geometrycollection_srid  VALUES
    (710, ST_GEOMETRYCOLLECTIONFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(POINT(0,0),
                                                          LINESTRING(POINT(0,0), POINT(90,90)))))),
    (711, ST_GEOMETRYCOLLECTIONFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(POINT(10,10),
                                                          LINESTRING(POINT(10,10), POINT(12,12), POINT(14,14), POINT(16,16), POINT(18,18)),
                                                          POLYGON(LINESTRING(POINT(0,0), POINT(10,0), POINT(10,10), POINT(0,10), POINT(0,0)),
                                                                  LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))))))),
    (712, ST_GEOMETRYCOLLECTIONFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(MULTIPOINT(POINT(10,10), POINT(15,15), POINT(20,20)),
                                                          MULTILINESTRING(LINESTRING(POINT(0,0), POINT(2,2), POINT(4,4), POINT(6,6), POINT(8,8)),
                                                                          LINESTRING(POINT(10,10), POINT(5,5), POINT(0,10))),
                                                          MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0), POINT(10,0), POINT(10,10), POINT(0,10), POINT(0,0)),
                                                                               LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))),
                                                                       POLYGON(LINESTRING(POINT(0,0), POINT(-10,0), POINT(-10,-10), POINT(0,0))))))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:288
INSERT INTO gis_geometrycollection_srid  VALUES
    (713, ST_GEOMCOLLFROMWKB(ST_ASWKB(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION('
                                                                'POINT(0 0),'
                                                                'LINESTRING(0 0,10 10),'
                                                                'POLYGON((0 0,10 0,10 10,0 10, 0 0)),'
                                                                'MULTIPOINT((0 0),(2 2),(4 4),(6 6),(8 8),(10 10)),'
                                                                'MULTILINESTRING((0 0,10 10),(0 10,10 0)),'
                                                                'MULTIPOLYGON(((0 0,5 0,5 5,0 5,0 0)),((5 5,10 5,10 10,5 10,5 5))))')))),
    (714, ST_GEOMCOLLFROMWKB(ST_ASWKB(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION('
                                                                'GEOMETRYCOLLECTION('
                                                                      'POINT(0 0)),'
                                                                'GEOMETRYCOLLECTION('
                                                                      'LINESTRING(0 0,10 10)),'
                                                                'GEOMETRYCOLLECTION('
                                                                      'POLYGON((0 0,10 0,10 10,0 10, 0 0))),'
                                                                'GEOMETRYCOLLECTION('
                                                                       'MULTIPOINT((0 0),(2 2),(4 4),(6 6),(8 8),(10 10))),'
                                                                'GEOMETRYCOLLECTION('
                                                                       'MULTILINESTRING((0 0,10 10),(0 10,10 0))),'
                                                                'GEOMETRYCOLLECTION('
                                                                       'MULTIPOLYGON(((0 0,5 0,5 5,0 5,0 0)),((5 5,10 5,10 10,5 10,5 5)))))')))),
    (715, ST_GEOMCOLLFROMWKB(ST_ASWKB(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION('
                                                                'GEOMETRYCOLLECTION(),'
                                                                'POINT(0 0),'
                                                                'GEOMETRYCOLLECTION('
                                                                      'LINESTRING(0 0,10 10),'
                                                                      'GEOMETRYCOLLECTION('
                                                                            'GEOMETRYCOLLECTION())),'
                                                                'GEOMETRYCOLLECTION(),'
                                                                'GEOMETRYCOLLECTION('
                                                                       'GEOMETRYCOLLECTION()),'
                                                                'POLYGON((0 0,10 0,10 10,0 10, 0 0)),'
                                                                'MULTIPOINT((0 0),(2 2),(4 4),(6 6),(8 8),(10 10)),'
                                                                'MULTILINESTRING((0 0,10 10),(0 10,10 0)),'
                                                                'MULTIPOLYGON(((0 0,5 0,5 5,0 5,0 0)),((5 5,10 5,10 10,5 10,5 5))))'))));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:327
SELECT ST_ASTEXT(g), ST_SRID(g) FROM gis_geometrycollection_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:330
UPDATE gis_geometrycollection_srid SET g=ST_SRID(g, 4326);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:344
UPDATE gis_point_srid SET g=ST_SRID(g, -100);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:346
UPDATE gis_point_srid SET g=ST_SRID(g, 5094967295);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:349
UPDATE gis_linestring_srid SET g=ST_SRID(g, -100);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:351
UPDATE gis_linestring_srid SET g=ST_SRID(g, 5094967295);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:354
UPDATE gis_polygon_srid SET g=ST_SRID(g, -100);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:356
UPDATE gis_polygon_srid SET g=ST_SRID(g, 5094967295);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:359
UPDATE gis_multi_point_srid SET g=ST_SRID(g, -100);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:361
UPDATE gis_multi_point_srid SET g=ST_SRID(g, 5094967295);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:364
UPDATE gis_multi_linestring_srid SET g=ST_SRID(g, -100);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:366
UPDATE gis_multi_linestring_srid SET g=ST_SRID(g, 5094967295);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:369
UPDATE gis_multi_polygon_srid SET g=ST_SRID(g, -100);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:371
UPDATE gis_multi_polygon_srid SET g=ST_SRID(g, 5094967295);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:374
UPDATE gis_geometrycollection_srid SET g=ST_SRID(g, -100);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:376
UPDATE gis_geometrycollection_srid SET g=ST_SRID(g, 5094967295);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:386
UPDATE gis_point_srid SET g=ST_SRID();
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:388
UPDATE gis_point_srid SET g=ST_SRID(g, 4145, 0);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:391
UPDATE gis_linestring_srid SET g=ST_SRID();
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:393
UPDATE gis_linestring_srid SET g=ST_SRID(g, 4145, 0);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:396
UPDATE gis_polygon_srid SET g=ST_SRID();
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:398
UPDATE gis_polygon_srid SET g=ST_SRID(g, 4145, 0);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:401
UPDATE gis_multi_point_srid SET g=ST_SRID();
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:403
UPDATE gis_multi_point_srid SET g=ST_SRID(g, 4145, 0);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:406
UPDATE gis_multi_linestring_srid SET g=ST_SRID();
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:408
UPDATE gis_multi_linestring_srid SET g=ST_SRID(g, 4145, 0);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:411
UPDATE gis_multi_polygon_srid SET g=ST_SRID();
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:413
UPDATE gis_multi_polygon_srid SET g=ST_SRID(g, 4145, 0);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:416
UPDATE gis_geometrycollection_srid SET g=ST_SRID();
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:418
UPDATE gis_geometrycollection_srid SET g=ST_SRID(g, 4145, 0);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:426
UPDATE gis_point_srid SET g=ST_SRID(g, 10101);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:429
UPDATE gis_linestring_srid SET g=ST_SRID(g, 10101);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:432
UPDATE gis_polygon_srid SET g=ST_SRID(g, 10101);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:435
UPDATE gis_multi_point_srid SET g=ST_SRID(g, 10101);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:438
UPDATE gis_multi_linestring_srid SET g=ST_SRID(g, 10101);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:441
UPDATE gis_multi_polygon_srid SET g=ST_SRID(g, 10101);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:444
UPDATE gis_geometrycollection_srid SET g=ST_SRID(g, 10101);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:462
SELECT ST_SRID(@geom_obj_too_short, 4145);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:464
SELECT ST_SRID(@geom_obj_badly_formed, 4145);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:472
SELECT ST_SRID(g, NULL) FROM gis_point_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:473
SELECT ST_SRID(g, NULL) FROM gis_linestring_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:474
SELECT ST_SRID(g, NULL) FROM gis_polygon_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:475
SELECT ST_SRID(g, NULL) FROM gis_multi_point_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:476
SELECT ST_SRID(g, NULL) FROM gis_multi_linestring_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:477
SELECT ST_SRID(g, NULL) FROM gis_multi_polygon_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:478
SELECT ST_SRID(g, NULL) FROM gis_geometrycollection_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:481
SELECT ST_SRID(NULL, 4145) FROM gis_point_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:482
SELECT ST_SRID(NULL, 4145) FROM gis_linestring_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:483
SELECT ST_SRID(NULL, 4145) FROM gis_polygon_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:484
SELECT ST_SRID(NULL, 4145) FROM gis_multi_point_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:485
SELECT ST_SRID(NULL, 4145) FROM gis_multi_linestring_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:486
SELECT ST_SRID(NULL, 4145) FROM gis_multi_polygon_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:487
SELECT ST_SRID(NULL, 4145) FROM gis_geometrycollection_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:490
SELECT ST_SRID(NULL, NULL) FROM gis_point_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:491
SELECT ST_SRID(NULL, NULL) FROM gis_linestring_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:492
SELECT ST_SRID(NULL, NULL) FROM gis_polygon_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:493
SELECT ST_SRID(NULL, NULL) FROM gis_multi_point_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:494
SELECT ST_SRID(NULL, NULL) FROM gis_multi_linestring_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:495
SELECT ST_SRID(NULL, NULL) FROM gis_multi_polygon_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:496
SELECT ST_SRID(NULL, NULL) FROM gis_geometrycollection_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:503
UPDATE gis_point_srid SET g=ST_SRID(g, 0);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:504
UPDATE gis_linestring_srid SET g=ST_SRID(g, 0);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:505
UPDATE gis_polygon_srid SET g=ST_SRID(g, 0);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:506
UPDATE gis_multi_point_srid SET g=ST_SRID(g, 0);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:507
UPDATE gis_multi_linestring_srid SET g=ST_SRID(g, 0);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:508
UPDATE gis_multi_polygon_srid SET g=ST_SRID(g, 0);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:509
UPDATE gis_geometrycollection_srid SET g=ST_SRID(g, 0);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:512
SELECT ST_SRID(ST_SRID(g, 'a')) from gis_point_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:513
SELECT ST_SRID(ST_SRID(g, 'a')) from gis_linestring_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:514
SELECT ST_SRID(ST_SRID(g, 'a')) from gis_polygon_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:515
SELECT ST_SRID(ST_SRID(g, 'a')) from gis_multi_point_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:516
SELECT ST_SRID(ST_SRID(g, 'a')) from gis_multi_linestring_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:517
SELECT ST_SRID(ST_SRID(g, 'a')) from gis_multi_polygon_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:518
SELECT ST_SRID(ST_SRID(g, 'a')) from gis_geometrycollection_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:523
UPDATE gis_point_srid SET g=ST_SRID(g, 4294967295);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:525
UPDATE gis_linestring_srid SET g=ST_SRID(g, 4294967295);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:527
UPDATE gis_polygon_srid SET g=ST_SRID(g, 4294967295);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:529
UPDATE gis_multi_point_srid SET g=ST_SRID(g, 4294967295);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:531
UPDATE gis_multi_linestring_srid SET g=ST_SRID(g, 4294967295);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:533
UPDATE gis_multi_polygon_srid SET g=ST_SRID(g, 4294967295);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:535
UPDATE gis_geometrycollection_srid SET g=ST_SRID(g, 4294967295);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:539
UPDATE gis_point_srid SET g=ST_SRID(g, -1);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:541
UPDATE gis_linestring_srid SET g=ST_SRID(g, -1);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:543
UPDATE gis_polygon_srid SET g=ST_SRID(g, -1);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:545
UPDATE gis_multi_point_srid SET g=ST_SRID(g, -1);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:547
UPDATE gis_multi_linestring_srid SET g=ST_SRID(g, -1);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:549
UPDATE gis_multi_polygon_srid SET g=ST_SRID(g, -1);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:551
UPDATE gis_geometrycollection_srid SET g=ST_SRID(g, -1);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:555
UPDATE gis_point_srid SET g=ST_SRID(g, 4294967296);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:557
UPDATE gis_linestring_srid SET g=ST_SRID(g, 4294967296);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:559
UPDATE gis_polygon_srid SET g=ST_SRID(g, 4294967296);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:561
UPDATE gis_multi_point_srid SET g=ST_SRID(g, 4294967296);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:563
UPDATE gis_multi_linestring_srid SET g=ST_SRID(g, 4294967296);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:565
UPDATE gis_multi_polygon_srid SET g=ST_SRID(g, 4294967296);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:567
UPDATE gis_geometrycollection_srid SET g=ST_SRID(g, 4294967296);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:571
SELECT ST_SRID(g) FROM gis_point_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:572
SELECT ST_SRID(g) FROM gis_linestring_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:573
SELECT ST_SRID(g) FROM gis_polygon_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:574
SELECT ST_SRID(g) FROM gis_multi_point_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:575
SELECT ST_SRID(g) FROM gis_multi_linestring_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:576
SELECT ST_SRID(g) FROM gis_multi_polygon_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:577
SELECT ST_SRID(g) FROM gis_geometrycollection_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:580
DROP TABLE gis_point_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:581
DROP TABLE gis_linestring_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:582
DROP TABLE gis_polygon_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:583
DROP TABLE gis_multi_point_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:584
DROP TABLE gis_multi_linestring_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:585
DROP TABLE gis_multi_polygon_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:586
DROP TABLE gis_geometrycollection_srid;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:592
INSERT INTO t1 VALUES (POINT(10, 10)), (NULL);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:593
SELECT ST_AsText(ST_SRID(g, 4326)) FROM t1;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:604
CREATE TABLE t1 (srid INT);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:605
INSERT INTO t1 VALUES (NULL), (4326);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:606
SELECT srid, HEX(ST_SRID(POINT(0, 0), srid)) FROM t1;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:609
CREATE TABLE t1 (pk INT PRIMARY KEY, g GEOMETRY);
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:610
INSERT INTO t1 VALUES (0, NULL), (1, ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:611
SELECT pk, ST_SRID(g) FROM t1;
--#
-- source: suite/gis/t/spatial_utility_function_srid.test:612
SELECT pk, HEX(ST_SRID(g, 4326)) FROM t1;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:37
INSERT INTO gis_point VALUES
    (101, POINT(1.1111,-2.2222)),
    (102, POINT(10.0000,20.0000));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:41
INSERT INTO gis_point VALUES
    (103, POINT(1e308, 1e202));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:53
INSERT INTO gis_linestring VALUES
    (201, ST_LINEFROMTEXT('LINESTRING(0 2,2 4,4 8)'));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:56
INSERT INTO gis_linestring VALUES
    (202, ST_LINESTRINGFROMTEXT('LINESTRING(0 12,12 24,24 48)'));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:59
INSERT INTO gis_linestring VALUES
    (203, LINESTRING(POINT(0,0), POINT(-5,7),
POINT(-10,70)));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:72
INSERT INTO gis_polygon VALUES
    (301, ST_POLYFROMTEXT('POLYGON((0 0,5 0,5 5, 0 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:75
INSERT INTO gis_polygon VALUES
    (302, ST_POLYGONFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0),
(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))'));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:79
INSERT INTO gis_polygon VALUES
    (303, POLYGON(LINESTRING(POINT(0,0), POINT(10,0),
POINT(10,10), POINT(0,10), POINT(0,0)), LINESTRING(POINT(4,4), POINT(4,6),
POINT(6,6), POINT(6,4), POINT(4,4))));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:93
INSERT INTO gis_multi_point VALUES
    (401, ST_MPOINTFROMTEXT('MULTIPOINT(0 0,5 5,10 10)'));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:96
INSERT INTO gis_multi_point VALUES
    (402, ST_MULTIPOINTFROMTEXT('MULTIPOINT(1e308 1e308,1e308 -1e308,-1e308
1e308,-1e308 -1e308)'));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:100
INSERT INTO gis_multi_point VALUES
    (403, ST_MPOINTFROMTEXT('MULTIPOINT(1e308
1e308, 1e308 -1e308, -1e308 1e308, -1e308 -1e308, 1e308 1e308)'));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:113
INSERT INTO gis_multi_linestring VALUES
    (501, ST_MLINEFROMTEXT('MULTILINESTRING((0 0,2 2,4 4),(6 6,8 8,10 10))'));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:116
INSERT INTO gis_multi_linestring VALUES
    (502, MULTILINESTRING(LINESTRING(POINT(0,0),
POINT(12,12), POINT(24,24)),
LINESTRING(POINT(36,36), POINT(48,48), POINT(50,50))));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:121
INSERT INTO gis_multi_linestring VALUES
    (503, ST_MULTILINESTRINGFROMTEXT
('MULTILINESTRING((0 0,0 100),(0 0,100 0),(0 0,0 -100),(0 0,-100 0))'));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:134
INSERT INTO gis_multi_polygon VALUES
    (601, MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0),
POINT(5,0), POINT(5,5), POINT(0,5), POINT(0,0))))),
    (602, MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0),
POINT(10, 0), POINT(10,10), POINT(10, 0), POINT(0,0)),
                                               LINESTRING(POINT(4,4),
                                               POINT(4,6), POINT(6,6),
                                               POINT(6,4), POINT(4,4))))),
    (603, MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0),
POINT(5,0), POINT(5,5), POINT(0,5), POINT(0,0))),
                                       POLYGON(LINESTRING(POINT(0,0),
                                       POINT(-5, 0), POINT(-5,-5), POINT(0 ,-5),
                                       POINT(0,0)))));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:155
INSERT INTO gis_geometrycollection VALUES
    (701, ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))')),
    (702, ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),
    LINESTRING(0 0,10 10))')),
    (703, ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5),
    POLYGON((0 0,10 0,10 10,0 10,0 0)))'));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:173
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_point WHERE fid = 101;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:174
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_point WHERE fid = 102;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:175
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_point WHERE fid = 103;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:177
SELECT ST_ASTEXT(ST_SWAPXY(ST_POINTFROMTEXT(
'POINT(1.1111 -2.2222)')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:179
SELECT ST_ASTEXT(ST_SWAPXY(ST_POINTFROMTEXT(
'POINT(10.0000 20.0000)')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:181
SELECT ST_ASTEXT(ST_SWAPXY(ST_POINTFROMTEXT(
'POINT(1e308 1e202)')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:189
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_linestring WHERE fid = 201;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:190
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_linestring WHERE fid = 202;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:191
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_linestring WHERE fid = 203;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:193
SELECT ST_ASTEXT(ST_SWAPXY(ST_LINEFROMTEXT('LINESTRING(0 2,2 4,4 8)')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:194
SELECT ST_ASTEXT(ST_SWAPXY(ST_LINESTRINGFROMTEXT('LINESTRING(0 12,12 24,24 48)')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:195
SELECT ST_ASTEXT(ST_SWAPXY(LINESTRING(POINT(0,2), POINT(-5,7),
POINT(-10,70))));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:203
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_polygon WHERE fid = 301;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:204
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_polygon WHERE fid = 302;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:205
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_polygon WHERE fid = 303;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:207
SELECT ST_ASTEXT(ST_SWAPXY(ST_POLYFROMTEXT('POLYGON((0 0,5 0,5 5, 0 0))')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:208
SELECT ST_ASTEXT(ST_SWAPXY(ST_POLYGONFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0),
(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:210
SELECT ST_ASTEXT(ST_SWAPXY(POLYGON(LINESTRING(POINT(0,0), POINT(10,0),
POINT(10,10), POINT(0,10), POINT(0,0)), LINESTRING(POINT(4,4), POINT(4,6),
POINT(6,6), POINT(6,4), POINT(4,4)))));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:218
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_multi_point WHERE fid = 401;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:219
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_multi_point WHERE fid = 402;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:220
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_multi_point WHERE fid = 403;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:222
SELECT ST_ASTEXT(ST_SWAPXY(ST_MPOINTFROMTEXT('MULTIPOINT(0 5,5 10,10 20)')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:223
SELECT ST_ASTEXT(ST_SWAPXY(ST_MPOINTFROMTEXT('MULTIPOINT(
1e308 1e208,1e308 -1e208,-1e308 1e208,-1e308 -1e208)')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:225
SELECT ST_ASTEXT(ST_SWAPXY(ST_MPOINTFROMTEXT(
'MULTIPOINT(1e308 1e308,1e308 -1e308,-1e308 1e308,
-1e308 -1e308,1e308 1e308)')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:234
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_multi_linestring WHERE fid = 501;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:235
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_multi_linestring WHERE fid = 502;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:236
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_multi_linestring WHERE fid = 503;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:238
SELECT ST_ASTEXT(ST_SWAPXY(ST_MLINEFROMTEXT('MULTILINESTRING((0 0,2 2,4 4),
(6 6,8 8,10 10))')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:241
SELECT ST_ASTEXT(ST_SWAPXY(MULTILINESTRING(
LINESTRING(POINT(0,0), POINT(12,12), POINT(24,24)), LINESTRING(POINT(36,36),
POINT(48,48), POINT(50,50)))));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:245
SELECT ST_ASTEXT(ST_SWAPXY(
ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((0 0,0 100),(0 0,100 0),
(0 0,0 -100),(0 0,-100 0))')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:254
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_multi_polygon WHERE fid = 601;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:255
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_multi_polygon WHERE fid = 602;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:256
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_multi_polygon WHERE fid = 603;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:258
SELECT ST_ASTEXT(ST_SWAPXY(MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0),
POINT(5,0), POINT(5,5), POINT(0,5), POINT(0,0))))));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:261
SELECT ST_ASTEXT(ST_SWAPXY(MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0),
POINT(10,0), POINT(10,10), POINT(0,10), POINT(0,0)), LINESTRING(POINT(4,4),
POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))))));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:265
SELECT ST_ASTEXT(ST_SWAPXY(MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0),
POINT(5,0), POINT(5,5), POINT(0,5), POINT(0,0))),
POLYGON(LINESTRING(POINT(0,0), POINT(-5, 0), POINT(-5,-5), POINT(0, -5),
POINT(0,0))))));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:275
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_geometrycollection WHERE fid = 701;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:276
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_geometrycollection WHERE fid = 702;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:277
SELECT ST_ASTEXT(ST_SWAPXY(g)) FROM gis_geometrycollection WHERE fid = 703;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:279
SELECT ST_ASTEXT(ST_SWAPXY(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:280
SELECT ST_ASTEXT(ST_SWAPXY(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),
LINESTRING(0 0,10 10))')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:282
SELECT ST_ASTEXT(ST_SWAPXY(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5),
POLYGON((0 0,10 0,10 10,0 10,0 0)))')));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:289
SELECT ST_ASTEXT(ST_SWAPXY(NULL));
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:296
SELECT ST_ASTEXT(ST_SWAPXY());
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:299
SELECT ST_SWAPXY('foobar');
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:303
SELECT ST_SWAPXY(x'0101000000');
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:307
SELECT ST_SWAPXY(x'010200000000000000');
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:310
DROP TABLE gis_point;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:311
DROP TABLE gis_linestring;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:312
DROP TABLE gis_polygon;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:313
DROP TABLE gis_multi_point;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:314
DROP TABLE gis_multi_linestring;
--#
-- source: suite/gis/t/spatial_utility_function_swapxy.test:315
DROP TABLE gis_multi_polygon;
--#
-- source: suite/gis/t/spatial_utility_function_validate.test:20
SELECT ST_ASTEXT(ST_VALIDATE( NULL ));
--#
-- source: suite/gis/t/spatial_utility_function_validate.test:21
SELECT ST_ASTEXT(ST_VALIDATE( ST_GEOMFROMTEXT(NULL,0)));
--#
-- source: suite/gis/t/spatial_utility_function_validate.test:22
SELECT ST_ASTEXT(ST_VALIDATE( ST_GEOMFROMTEXT(NULL,4053)));
--#
-- source: suite/gis/t/spatial_utility_function_validate.test:41
SELECT ST_ASTEXT(ST_VALIDATE( ST_GEOMFROMTEXT('POLYGON((0 0, 1 0, 1 1, 0 1, 0
0),( 0.25 0.25, 0.25 0.75, 0.75 0.75, 0.75 0.25, 0.25 0.25))'))) AS
valid_polygon;
--#
-- source: suite/gis/t/spatial_utility_function_validate.test:44
SELECT ST_ASTEXT(ST_VALIDATE( ST_GEOMFROMTEXT('POLYGON((0 0, 1 0, 1 1, 0 1, 0
0),( 0.25 0.25, 0.25 0.75, 0.75 0.75, 0.75 0.25, 0.25 0.25))',4053))) AS
valid_polygon;
--#
-- source: suite/gis/t/spatial_utility_function_validate.test:47
SELECT ST_ASTEXT(ST_VALIDATE( ST_GEOMFROMTEXT('POLYGON((0 0, 1 0, 1 1, 0 1, 0
0),( 0.25 0.25, 0.25 0.75, 0.75 0.75, 0.75 0.25, 0.25 0.25))',2000))) AS
valid_polygon;
--#
-- source: suite/gis/t/spatial_utility_function_validate.test:50
SELECT ST_ASTEXT(ST_VALIDATE( ST_GEOMFROMTEXT('POLYGON((0 0, 1 0, 1 1, 0 1, 0
0),( 0.25 0.25, 0.25 0.75, 0.75 0.75, 0.75 0.25, 0.25 0.25))',4326))) AS
valid_polygon;
--#
-- source: suite/gis/t/spatial_utility_function_validate.test:55
SELECT ST_ASTEXT(ST_VALIDATE( ST_GEOMFROMTEXT('POLYGON((0 0, 1 0, 1 1, 0 1, 0
0),( 0.25 0.25, 1.75 0.25, 0.75 0.75, 0.25 0.75, 0.25 0.25))'))) AS
should_be_null;
--#
-- source: suite/gis/t/spatial_utility_function_validate.test:58
SELECT ST_ASTEXT(ST_VALIDATE( ST_GEOMFROMTEXT('POLYGON((0 0, 1 0, 1 1, 0 1, 0
0),( 0.25 0.25, 1.75 0.25, 0.75 0.75, 0.25 0.75, 0.25 0.25))',4053))) AS
should_be_null;
--#
-- source: suite/gis/t/spatial_utility_function_validate.test:61
SELECT ST_ASTEXT(ST_VALIDATE( ST_GEOMFROMTEXT('POLYGON((0 0, 1 0, 1 1, 0 1, 0
0),( 0.25 0.25, 1.75 0.25, 0.75 0.75, 0.25 0.75, 0.25 0.25))',2000))) AS
should_be_null;
--#
-- source: suite/gis/t/spatial_utility_function_validate.test:64
SELECT ST_ASTEXT(ST_VALIDATE( ST_GEOMFROMTEXT('POLYGON((0 0, 1 0, 1 1, 0 1, 0
0),( 0.25 0.25, 1.75 0.25, 0.75 0.75, 0.25 0.75, 0.25 0.25))',4326))) AS
should_be_null;
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:61
SELECT ST_ASTEXT(ST_X(ST_POINTFROMTEXT('POINT(0 0)'),5));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:63
SELECT ST_ASTEXT(ST_X(ST_POINTFROMTEXT('POINT(10 10)'), 5));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:65
SELECT ST_ASTEXT(ST_X(ST_POINTFROMTEXT('POINT(1e308 1e308)'), 1e205));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:67
SELECT ST_ASTEXT(ST_X(ST_POINTFROMWKB(ST_ASWKB(POINT(1.1111,-1.1111))), 5.5555));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:69
SELECT ST_ASTEXT(ST_X(ST_POINTFROMWKB(ST_ASWKB(POINT(10.0000,10.0000))), 50.0000));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:71
SELECT ST_ASTEXT(ST_X(ST_POINTFROMWKB(ST_ASWKB(POINT(-1e308,-1e308))), -1e205));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:77
SELECT ST_ASTEXT(ST_Y(ST_POINTFROMTEXT('POINT(0 0)'),5));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:79
SELECT ST_ASTEXT(ST_Y(ST_POINTFROMTEXT('POINT(10 10)'), 5));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:81
SELECT ST_ASTEXT(ST_Y(ST_POINTFROMTEXT('POINT(1e308 1e308)'), 1e205));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:83
SELECT ST_ASTEXT(ST_Y(ST_POINTFROMWKB(ST_ASWKB(POINT(1.1111,-1.1111))), 5.5555));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:85
SELECT ST_ASTEXT(ST_Y(ST_POINTFROMWKB(ST_ASWKB(POINT(10.0000,10.0000))), 50.0000));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:87
SELECT ST_ASTEXT(ST_Y(ST_POINTFROMWKB(ST_ASWKB(POINT(-1e308,-1e308))), -1e205));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:97
SELECT ST_ASTEXT(ST_X(NULL, 5));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:98
SELECT ST_ASTEXT(ST_X(POINT(4, 5), NULL));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:99
SELECT ST_ASTEXT(ST_X(NULL, NULL));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:101
SELECT ST_ASTEXT(ST_X(ST_POINTFROMWKB(NULL), NULL));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:107
SELECT ST_ASTEXT(ST_X(ST_POINTFROMWKB(ST_ASWKB(POINT(1)), )));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:110
SELECT ST_ASTEXT(ST_X(ST_POINTFROMWKB(ST_ASWKB(POINT(1, 2)), a)));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:113
SELECT ST_ASTEXT(ST_X(ST_POINTFROMWKB(ST_ASWKB(POINT(a,b)), c)));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:116
SELECT ST_ASTEXT(ST_X(ST_POINTFROMTEXT('NULL'), NULL));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:119
SELECT ST_ASTEXT(ST_X(ST_POINTFROMTEXT('POINT()'), 5));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:122
SELECT ST_ASTEXT(ST_X(ST_POINTFROMTEXT('POINT(1)'), 5));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:132
SELECT ST_ASTEXT(ST_Y(NULL, 5));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:133
SELECT ST_ASTEXT(ST_Y(POINT(4, 5), NULL));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:134
SELECT ST_ASTEXT(ST_Y(NULL, NULL));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:136
SELECT ST_ASTEXT(ST_Y(ST_POINTFROMWKB(NULL), NULL));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:142
SELECT ST_ASTEXT(ST_Y(ST_POINTFROMWKB(ST_ASWKB(POINT(1)), )));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:145
SELECT ST_ASTEXT(ST_Y(ST_POINTFROMWKB(ST_ASWKB(POINT(1, 2)), a)));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:148
SELECT ST_ASTEXT(ST_Y(ST_POINTFROMWKB(ST_ASWKB(POINT(a,b)), c)));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:151
SELECT ST_ASTEXT(ST_Y(ST_POINTFROMTEXT('NULL'), NULL));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:154
SELECT ST_ASTEXT(ST_Y(ST_POINTFROMTEXT('POINT()'), 5));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:157
SELECT ST_ASTEXT(ST_Y(ST_POINTFROMTEXT('POINT(1)'), 5));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:166
SELECT ST_X(POINT(pow(2, 2048), 4), 5);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:168
SELECT ST_Y(POINT(pow(2, 2048), 4), 5);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:171
SELECT ST_Y(POINT(4, pow(2, 2048)), 5);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:173
SELECT ST_X(POINT(4, pow(2, 2048)), 5);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:176
SELECT ST_X(POINT(4, 5), pow(2, 2048));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:178
SELECT ST_Y(POINT(4, 5), pow(2, 2048));
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:185
SELECT ST_X(ST_GeomFromText('LINESTRING(0 0, 1 1)'), 5);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:188
SELECT ST_Y(ST_GeomFromText('LINESTRING(0 0, 1 1)'), 5);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:191
SELECT ST_X(ST_GEOMFROMTEXT('POLYGON((0 0,2 2,0 2,0 0))'), -1024);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:194
SELECT ST_Y(ST_GEOMFROMTEXT('POLYGON((0 0,2 2,0 2,0 0))'), -1024);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:197
SELECT ST_X(ST_GEOMFROMTEXT('MULTIPOINT(10 40, 40 30, 20 20, 30 10)'), 1024);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:200
SELECT ST_Y(ST_GEOMFROMTEXT('MULTIPOINT(10 40, 40 30, 20 20, 30 10)'), 1024);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:203
SELECT ST_X(ST_GEOMFROMTEXT("MULTILINESTRING((10 10, 20 20, 10 40)," 
"(40 40, 30 30, 40 20, 30 10))"), 1024);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:207
SELECT ST_Y(ST_GEOMFROMTEXT("MULTILINESTRING((10 10, 20 20, 10 40)," 
"(40 40, 30 30, 40 20, 30 10))"), 1024);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:211
SELECT ST_X(ST_GEOMFROMTEXT("MULTIPOLYGON(((40 40, 20 45, 45 30, 40 40))," 
"((20 35, 10 30, 10 10, 30 5, 45 20, 20 35)))"), -1024);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:215
SELECT ST_Y(ST_GEOMFROMTEXT("MULTIPOLYGON(((40 40, 20 45, 45 30, 40 40))," 
"((20 35, 10 30, 10 10, 30 5, 45 20, 20 35)))"), -1024);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:219
SELECT ST_X(ST_GEOMFROMTEXT("GEOMETRYCOLLECTION("
                               "POINT(4 6),"
                               "LINESTRING(4 6,7 10),"
                               "POLYGON ((30 10, 40 40, 20 40, 10 20, 30 10)),"
                               "MULTIPOINT (10 40, 40 30, 20 20, 30 10),"
                               "MULTILINESTRING ((10 10, 20 20, 10 40),"
                                 "(40 40, 30 30, 40 20, 30 10)),"
                               "MULTIPOLYGON (((30 20, 45 40, 10 40, 30 20)),"
                                 "((15 5, 40 10, 10 20, 5 10, 15 5)))"
                               ")"
                             ), 1024);
--#
-- source: suite/gis/t/spatial_utility_functions_xy.test:232
SELECT ST_Y(ST_GEOMFROMTEXT("GEOMETRYCOLLECTION("
                               "POINT(4 6),"
                               "LINESTRING(4 6,7 10),"
                               "POLYGON ((30 10, 40 40, 20 40, 10 20, 30 10)),"
                               "MULTIPOINT (10 40, 40 30, 20 20, 30 10),"
                               "MULTILINESTRING ((10 10, 20 20, 10 40),"
                                 "(40 40, 30 30, 40 20, 30 10)),"
                               "MULTIPOLYGON (((30 20, 45 40, 10 40, 30 20)),"
                                 "((15 5, 40 10, 10 20, 5 10, 15 5)))"
                               ")"
                             ), 1024);
--#
-- source: suite/gis/t/srs.test:17
SELECT
  ST_DISTANCE(
    ST_GEOMFROMTEXT('POINT(0 0)', srs_id),
    ST_GEOMFROMTEXT('POINT(0 0)', srs_id)
  )
  FROM information_schema.ST_SPATIAL_REFERENCE_SYSTEMS;
--#
-- source: suite/gis/t/srs.test:26
SELECT * FROM information_schema.ST_SPATIAL_REFERENCE_SYSTEMS WHERE srs_id=4326;
--#
-- source: suite/gis/t/srs.test:111
CREATE SPATIAL REFERENCE SYSTEM -1
NAME 'foo'
DEFINITION 'GEOGCS["WGS 84",DATUM["World Geodetic System 1984",SPHEROID["WGS 84",6378137,298.257223563,AUTHORITY["EPSG","7030"]],AUTHORITY["EPSG","6326"]],PRIMEM["Greenwich",0,AUTHORITY["EPSG","8901"]],UNIT["degree",0.017453292519943278,AUTHORITY["EPSG","9122"]],AXIS["Lat",NORTH],AXIS["Lon",EAST],AUTHORITY["EPSG","4326"]]';
--#
-- source: suite/gis/t/srs.test:230
CREATE SPATIAL REFERENCE SYSTEM 1000000000
NAME 'foo'
ORGANIZATION 'foo' IDENTIFIED BY -1
DEFINITION 'GEOGCS["WGS 84",DATUM["World Geodetic System 1984",SPHEROID["WGS 84",6378137,298.257223563,AUTHORITY["EPSG","7030"]],AUTHORITY["EPSG","6326"]],PRIMEM["Greenwich",0,AUTHORITY["EPSG","8901"]],UNIT["degree",0.017453292519943278,AUTHORITY["EPSG","9122"]],AXIS["Lat",NORTH],AXIS["Lon",EAST],AUTHORITY["EPSG","4326"]]';
--#
-- source: suite/gis/t/srs.test:309
CREATE TABLE t1 (g GEOMETRY SRID 1000000000);
--#
-- source: suite/gis/t/srs.test:384
CREATE TABLE t1 (g GEOMETRY SRID 1000000001);
--#
-- source: suite/gis/t/srs.test:565
DROP SPATIAL REFERENCE SYSTEM -1;
--#
-- source: suite/gis/t/srs.test:601
SELECT COUNT(*) AS should_be_zero FROM information_schema.ST_SPATIAL_REFERENCE_SYSTEMS
WHERE srs_id >= 1000000 AND srs_id < 2000000;
--#
-- source: suite/gis/t/srs.test:2217
SELECT @number_of_srss = COUNT(*) AS should_be_true
FROM INFORMATION_SCHEMA.ST_SPATIAL_REFERENCE_SYSTEMS;
--#
-- source: suite/gis/t/st_buffer.test:4
CREATE TABLE gis_geometries (fid INTEGER NOT NULL PRIMARY KEY, g GEOMETRY);
--#
-- source: suite/gis/t/st_buffer.test:8
INSERT INTO gis_geometries VALUES
  (119,ST_GEOMFROMTEXT('POINT(0 179)', 4326)),
  (120,ST_GEOMFROMTEXT('POINT(0 -179)', 4326));
--#
-- source: suite/gis/t/st_buffer.test:15
SELECT count(ST_ASTEXT(g) != 'NULL') FROM gis_geometries;
--#
-- source: suite/gis/t/st_buffer.test:49
SELECT ST_ASTEXT(ST_BUFFER(@cart_pt, 2, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/st_buffer.test:50
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 2, @p_square));
--#
-- source: suite/gis/t/st_buffer.test:53
SELECT ST_ASTEXT(ST_BUFFER(g, 200000)) FROM gis_geometries WHERE fid=119;
--#
-- source: suite/gis/t/st_buffer.test:55
SELECT ST_ASTEXT(ST_BUFFER(g, 200000)) FROM gis_geometries WHERE fid=120;
--#
-- source: suite/gis/t/st_buffer.test:56
DROP TABLE gis_geometries;
--#
-- source: suite/gis/t/st_buffer.test:63
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'), 20));
--#
-- source: suite/gis/t/st_collect.test:4
CREATE TABLE table_simple_aggregation ( running_number INTEGER NOT NULL
AUTO_INCREMENT, grouping_condition INTEGER, location GEOMETRY , PRIMARY KEY (
running_number));
--#
-- source: suite/gis/t/st_collect.test:7
INSERT INTO table_simple_aggregation ( grouping_condition, location ) VALUES
( 0,ST_GEOMFROMTEXT('POINT(0 0)',4326)),
( 1,ST_GEOMFROMTEXT('POINT(0 0)',4326)),
( 0,ST_GEOMFROMTEXT('POINT(1 0)',4326)),
( 1,ST_GEOMFROMTEXT('POINT(2 0)',4326)),
( 0,ST_GEOMFROMTEXT('POINT(3 0)',4326));
--#
-- source: suite/gis/t/st_collect.test:17
SELECT ST_EQUALS( (SELECT ST_COLLECT( location ) AS t FROM
table_simple_aggregation) , ST_GEOMFROMTEXT('MULTIPOINT((0 0),(0 0),(1 0),(2
0),(3 0)) ',4326));
--#
-- source: suite/gis/t/st_collect.test:22
SELECT ST_EQUALS( (SELECT ST_COLLECT( DISTINCT location ) AS t FROM
table_simple_aggregation) , ST_GEOMFROMTEXT('MULTIPOINT((0 0),(1 0),(2 0),(3
0)) ',4326));
--#
-- source: suite/gis/t/st_collect.test:31
SELECT ST_ASTEXT(ST_COLLECT( DISTINCT location )) AS t FROM
table_simple_aggregation GROUP BY grouping_condition;
--#
-- source: suite/gis/t/st_collect.test:35
SELECT st_astext(ST_COLLECT( distinct location )) AS t from
table_simple_aggregation group by st_latitude(location) with rollup;
--#
-- source: suite/gis/t/st_collect.test:39
INSERT INTO table_simple_aggregation (location) VALUES
( ST_GEOMFROMTEXT('POINT(0 -0)'         ,4326)),
( NULL);
--#
-- source: suite/gis/t/st_collect.test:46
SELECT ST_EQUALS((SELECT ST_COLLECT(LOCATION) AS T FROM
table_simple_aggregation), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION( MULTIPOINT((0
0),(1 0),(3 0)), MULTIPOINT((2 0),(0 0)), POINT(0 0))',4326));
--#
-- source: suite/gis/t/st_collect.test:53
SELECT  (SELECT ST_COLLECT(location) AS t FROM table_simple_aggregation WHERE
location = NULL) IS NULL;
--#
-- source: suite/gis/t/st_collect.test:57
SELECT  (SELECT ST_COLLECT(location) AS t FROM table_simple_aggregation WHERE
st_srid(location)=2110) IS NULL;
--#
-- source: suite/gis/t/st_collect.test:60
INSERT INTO table_simple_aggregation (location) VALUES
( ST_GEOMFROMTEXT('POINT(0 -0)'         ,4326)),
( NULL),
( NULL);
--#
-- source: suite/gis/t/st_collect.test:64
SELECT ST_ASTEXT(ST_COLLECT(location) OVER ( ROWS BETWEEN 1 PRECEDING AND
CURRENT ROW))  FROM table_simple_aggregation;
--#
-- source: suite/gis/t/st_collect.test:70
SELECT ST_ASTEXT(ST_COLLECT(DISTINCT location)) AS geo, SUM(running_number)
OVER()  FROM table_simple_aggregation GROUP BY running_number;
--#
-- source: suite/gis/t/st_collect.test:73
SELECT ST_ASTEXT(ST_COLLECT(DISTINCT location)) AS geo, SUM(grouping_condition)
OVER(), grouping_condition FROM table_simple_aggregation GROUP BY
grouping_condition;
--#
-- source: suite/gis/t/st_collect.test:77
SELECT ST_ASTEXT(ST_COLLECT(location)) AS geo, SUM(grouping_condition) OVER(),
grouping_condition FROM table_simple_aggregation GROUP BY grouping_condition;
--#
-- source: suite/gis/t/st_collect.test:80
SELECT ST_ASTEXT(ST_COLLECT(location)) AS geo, SUM(running_number) OVER()  FROM
table_simple_aggregation GROUP BY running_number;
--#
-- source: suite/gis/t/st_collect.test:86
DROP TABLE table_simple_aggregation;
--#
-- source: suite/gis/t/st_collect.test:90
CREATE TABLE multi_srs_table ( running_number INTEGER NOT NULL AUTO_INCREMENT,
geometry GEOMETRY , PRIMARY KEY ( running_number ));
--#
-- source: suite/gis/t/st_collect.test:92
INSERT INTO multi_srs_table( geometry ) VALUES
(ST_GEOMFROMTEXT('POINT(60 -24)'         ,4326)),
(ST_GEOMFROMTEXT('POINT(61 -24)'         ,4326)),
(ST_GEOMFROMTEXT('POINT(38 77)'));
--#
-- source: suite/gis/t/st_collect.test:100
SELECT ST_ASTEXT(ST_COLLECT(geometry)) AS t FROM multi_srs_table;
--#
-- source: suite/gis/t/st_collect.test:108
SELECT st_srid(geometry),ST_ASTEXT(ST_COLLECT( geometry )) AS t FROM
multi_srs_table GROUP BY ST_SRID(geometry);
--#
-- source: suite/gis/t/st_collect.test:113
SELECT st_srid(geometry),ST_ASTEXT(ST_COLLECT( geometry )) AS t FROM
multi_srs_table GROUP BY ST_SRID(geometry) WITH ROLLUP;
--#
-- source: suite/gis/t/st_collect.test:117
INSERT INTO multi_srs_table( geometry ) VALUES
(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(60 -24))'         ,4326));
--#
-- source: suite/gis/t/st_collect.test:125
DROP TABLE multi_srs_table;
--#
-- source: suite/gis/t/st_collect.test:128
CREATE TABLE simple_table ( running_number INTEGER NOT NULL AUTO_INCREMENT ,
geo GEOMETRY, PRIMARY KEY ( RUNNING_NUMBER));
--#
-- source: suite/gis/t/st_collect.test:130
INSERT INTO simple_table ( geo) VALUES
(ST_GEOMFROMTEXT('POINT(0 0)')),
(ST_GEOMFROMTEXT('LINESTRING(1 0, 1 1)')),
(ST_GEOMFROMTEXT('LINESTRING(2 0, 2 1)')),
(ST_GEOMFROMTEXT('POLYGON((3 0, 0 0, 0 3, 3 3, 3 0))')),
(ST_GEOMFROMTEXT('POLYGON((4 0, 0 0, 0 4, 4 4, 4 0))')),
(ST_GEOMFROMTEXT('MULTIPOINT(5 0)')),
(ST_GEOMFROMTEXT('MULTIPOINT(6 0)')),
(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY')),
(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/st_collect.test:153
SELECT ST_ASTEXT(ST_COLLECT(geo) OVER( ORDER BY running_number ROWS BETWEEN 1
PRECEDING AND CURRENT ROW)) AS geocollect  FROM simple_table;
--#
-- source: suite/gis/t/st_collect.test:158
SELECT ST_ASTEXT(ST_COLLECT( DISTINCT geo) OVER( ORDER BY running_number ROWS
BETWEEN 1 PRECEDING AND CURRENT ROW)) AS geocollect  FROM simple_table WHERE
ST_EQUALS(geo,ST_GEOMFROMTEXT('GEOMETRYCOLLECTION EMPTY'));
--#
-- source: suite/gis/t/st_collect.test:163
SELECT ST_ASTEXT(ST_COLLECT(geo)) FROM simple_table GROUP BY geo WITH ROLLUP;
--#
-- source: suite/gis/t/st_collect.test:166
SELECT CAST(ST_COLLECT(geo) AS DECIMAL ) FROM simple_table;
--#
-- source: suite/gis/t/st_collect.test:168
DROP TABLE simple_table;
--#
-- source: suite/gis/t/st_collect.test:172
select st_collect(substr(@d,110,47));
--#
-- source: suite/gis/t/st_collect.test:174
select st_collect(left(@d,42));
--#
-- source: suite/gis/t/st_collect.test:176
select st_collect(right(@d,42));
--#
-- source: suite/gis/t/st_collect.test:179
create table t(a datetime);
--#
-- source: suite/gis/t/st_collect.test:181
select st_astext(st_collect(point(1,1))) from t group by a ;
--#
-- source: suite/gis/t/st_difference.test:19
INSERT INTO gis_geometrycollection VALUES (103,ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/st_difference.test:23
SELECT count(g IS NULL) FROM gis_geometrycollection;
--#
-- source: suite/gis/t/st_difference.test:25
SELECT count(g2 IS NULL) FROM gis_geometrycollection_2;
--#
-- source: suite/gis/t/st_difference.test:30
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems)));
--#
-- source: suite/gis/t/st_difference.test:31
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((1 1,2 1,2 2,1 2,1 1))')));
--#
-- source: suite/gis/t/st_difference.test:32
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POLYGON((1 1,2 1,2 2,1 2,1 1))')));
--#
-- source: suite/gis/t/st_difference.test:34
SELECT ST_ASTEXT(ST_DIFFERENCE(g,ST_GEOMFROMTEXT('POINT(0 0)'))) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_difference.test:41
SELECT ST_ASTEXT(ST_DIFFERENCE(NULL,ST_GEOMFROMTEXT(@star_of_elems)));
--#
-- source: suite/gis/t/st_difference.test:42
SELECT ST_ASTEXT(ST_DIFFERENCE(NULL,ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/st_difference.test:43
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('POINT(0 0)'),NULL));
--#
-- source: suite/gis/t/st_difference.test:44
SELECT ST_ASTEXT(ST_DIFFERENCE(g,NULL)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_difference.test:46
SELECT ST_ASTEXT(ST_DIFFERENCE(fid,NULL)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_difference.test:83
SELECT ST_ASTEXT(ST_DIFFERENCE(fid,ST_GEOMFROMTEXT('POINT(0 0)'))) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_difference.test:85
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('POINT(0 0)'),fid)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_difference.test:116
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('POLYGON((1 1,2 1,2 2,1 2,1 1))'),ST_GEOMFROMTEXT('POLYGON((0 1,1.5 1,1 2,0 2,0 1))')));
--#
-- source: suite/gis/t/st_difference.test:118
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('POLYGON((1 1,1 2,2 2,2 1,1 1))', 4326),ST_GEOMFROMTEXT('POLYGON((0 1,0 2,1 2,1 1,0 1))', 4326)));
--#
-- source: suite/gis/t/st_frechet_distance.test:4
SELECT ST_FRECHETDISTANCE(NULL,NULL);
--#
-- source: suite/gis/t/st_frechet_distance.test:5
SELECT ST_FRECHETDISTANCE(NULL,'');
--#
-- source: suite/gis/t/st_frechet_distance.test:16
SELECT ST_FRECHETDISTANCE(0xffffffff01020000000500000000000000000000000000000000000000000000000000F03F000000000000F03F000000000000F03F00000000000000400000000000000040000000000000F03F00000000000000400000000000000040,0xffffffff01020000000500000000000000000000000000000000000000000000000000F03F000000000000F03F000000000000F03F00000000000000400000000000000040000000000000F03F00000000000000400000000000000040);
--#
-- source: suite/gis/t/st_frechet_distance.test:54
SELECT
  ROUND(
    ST_FRECHETDISTANCE
       (ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,2 1,1 2,2 2)', 0),
        ST_GEOMFROMTEXT('LINESTRING(0 1,1 0,1 1,1 2,1 3)', 0)),
    2
  ) AS dfd;
--#
-- source: suite/gis/t/st_frechet_distance.test:63
SELECT
  ROUND(
    ST_FRECHETDISTANCE
       (ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,2 1,1 2,2 2)', 4326),
        ST_GEOMFROMTEXT('LINESTRING(0 1,1 0,1 1,1 2,1 3)', 4326),
        'foot'),
    2
  ) AS dfd;
--#
-- source: suite/gis/t/st_hausdorff_distance.test:4
SELECT ST_HausdorffDistance(NULL,NULL);
--#
-- source: suite/gis/t/st_hausdorff_distance.test:5
SELECT ST_HausdorffDistance(NULL,'');
--#
-- source: suite/gis/t/st_hausdorff_distance.test:16
SELECT st_hausdorffdistance(0xffffffff01020000000500000000000000000000000000000000000000000000000000F03F000000000000F03F000000000000F03F00000000000000400000000000000040000000000000F03F00000000000000400000000000000040,0xffffffff01020000000500000000000000000000000000000000000000000000000000F03F000000000000F03F000000000000F03F00000000000000400000000000000040000000000000F03F00000000000000400000000000000040);
--#
-- source: suite/gis/t/st_hausdorff_distance.test:52
SELECT
  ROUND(
    ST_HausdorffDistance
       (ST_GEOMFROMTEXT('LINESTRING(0 0, 100 0)', 0),
        ST_GEOMFROMTEXT('LINESTRING(0 0, 50 50, 100 0)', 0)),
    2
  ) AS dfd;
--#
-- source: suite/gis/t/st_hausdorff_distance.test:61
SELECT
  ROUND(
    ST_HausdorffDistance
       (ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,2 1,1 2,2 2)', 4326),
        ST_GEOMFROMTEXT('LINESTRING(0 1,1 0,1 1,1 2,1 3)', 4326),
        'foot'),
    2
  ) AS dfd;
--#
-- source: suite/gis/t/st_intersection.test:31
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems)));
--#
-- source: suite/gis/t/st_intersection.test:32
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((1 1,2 1,2 2,1 2,1 1))')));
--#
-- source: suite/gis/t/st_intersection.test:33
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POLYGON((1 1,2 1,2 2,1 2,1 1))')));
--#
-- source: suite/gis/t/st_intersection.test:34
SELECT ST_ASTEXT(ST_INTERSECTION(g,ST_GEOMFROMTEXT(@star_of_elems))) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_intersection.test:35
SELECT ST_ASTEXT(ST_INTERSECTION(g,ST_GEOMFROMTEXT('POINT(0 0)'))) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_intersection.test:36
SELECT ST_ASTEXT(ST_INTERSECTION(g,g2)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/st_intersection.test:42
SELECT ST_ASTEXT(ST_INTERSECTION(NULL,ST_GEOMFROMTEXT(@star_of_elems)));
--#
-- source: suite/gis/t/st_intersection.test:43
SELECT ST_ASTEXT(ST_INTERSECTION(NULL,ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/st_intersection.test:44
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'),NULL));
--#
-- source: suite/gis/t/st_intersection.test:45
SELECT ST_ASTEXT(ST_INTERSECTION(g,NULL)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_intersection.test:47
SELECT ST_ASTEXT(ST_INTERSECTION(fid,NULL)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_intersection.test:84
SELECT ST_ASTEXT(ST_INTERSECTION(fid,ST_GEOMFROMTEXT('POINT(0 0)'))) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_intersection.test:86
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(0 0)'),fid)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_intersection.test:113
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('POLYGON((1 1,2 1,2 2,1 2,1 1))'),ST_GEOMFROMTEXT('POLYGON((0 1,1.5 1,1 2,0 2,0 1))')));
--#
-- source: suite/gis/t/st_latitude.test:4
SELECT ST_LATITUDE(NULL);
--#
-- source: suite/gis/t/st_latitude.test:5
SELECT ST_LATITUDE(NULL, NULL);
--#
-- source: suite/gis/t/st_latitude.test:6
SELECT ST_LATITUDE(NULL, 1);
--#
-- source: suite/gis/t/st_latitude.test:7
SELECT ST_LATITUDE(ST_GEOMFROMTEXT('POINT(0 0)', 4326), NULL);
--#
-- source: suite/gis/t/st_latitude.test:81
SELECT ST_LATITUDE(ST_GEOMFROMTEXT('POINT(1 0)', 4326));
--#
-- source: suite/gis/t/st_latitude.test:82
SELECT HEX(ST_LATITUDE(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 1));
--#
-- source: suite/gis/t/st_latitude.test:85
SELECT ST_LATITUDE(ST_GEOMFROMTEXT('POINT(0 1)', 7035));
--#
-- source: suite/gis/t/st_latitude.test:86
SELECT HEX(ST_LATITUDE(ST_GEOMFROMTEXT('POINT(0 0)', 7035), 1));
--#
-- source: suite/gis/t/st_latitude.test:90
SELECT ST_LATITUDE(ST_GEOMFROMTEXT('POINT(1 0)', 4801));
--#
-- source: suite/gis/t/st_latitude.test:91
SELECT HEX(ST_LATITUDE(ST_GEOMFROMTEXT('POINT(1 0)', 4801), 1));
--#
-- source: suite/gis/t/st_line_interpolate.test:8
CREATE TABLE gis_geometrycollection(fid INTEGER NOT NULL PRIMARY KEY, g GEOMETRY);
--#
-- source: suite/gis/t/st_line_interpolate.test:10
INSERT INTO gis_geometrycollection VALUES (101,ST_GEOMFROMTEXT(@ls));
--#
-- source: suite/gis/t/st_line_interpolate.test:15
SELECT ST_ASTEXT(ST_POINTATDISTANCE(ST_GEOMFROMTEXT(@ls), 0.5));
--#
-- source: suite/gis/t/st_line_interpolate.test:16
SELECT ST_ASTEXT(ST_POINTATDISTANCE(g, 0.5)) FROM gis_geometrycollection WHERE fid=101;
--#
-- source: suite/gis/t/st_line_interpolate.test:17
SELECT ST_ASTEXT(ST_POINTATDISTANCE(ST_GEOMFROMTEXT('LINESTRING(0 0,0 1)'), 0.5));
--#
-- source: suite/gis/t/st_line_interpolate.test:26
SELECT ST_POINTATDISTANCE(NULL, NULL);
--#
-- source: suite/gis/t/st_line_interpolate.test:27
SELECT ST_POINTATDISTANCE(NULL, 2);
--#
-- source: suite/gis/t/st_line_interpolate.test:28
SELECT ST_POINTATDISTANCE(ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)', 4326), NULL);
--#
-- source: suite/gis/t/st_line_interpolate.test:109
SELECT ST_ASTEXT(ST_POINTATDISTANCE(ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)'), 0.5));
--#
-- source: suite/gis/t/st_line_interpolate.test:110
SELECT ST_ASTEXT(ST_LINEINTERPOLATEPOINT(ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)'), 0.5));
--#
-- source: suite/gis/t/st_line_interpolate.test:111
SELECT ST_ASTEXT(ST_LINEINTERPOLATEPOINTS(ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)'), 0.2));
--#
-- source: suite/gis/t/st_lineinterpolate.test:8
CREATE PROCEDURE geom_lineinterpolate()
BEGIN
SET @g1 = ST_GeomFromText('LINESTRING(10 10,20 20,30 30,40 40,50 50,60 60,70 70,80 80,90 90)', 4326);
SELECT ST_ASTEXT(ST_PointAtDistance(@g1,0.0));
SELECT ST_ASTEXT(ST_LINEINTERPOLATEPOINT(@g1,0.0));
SELECT ST_ASTEXT(ST_LINEINTERPOLATEPOINTS(@g1,0.0));
SELECT ST_ASTEXT(ST_LINEINTERPOLATEPOINT(@g1,NULL));
SELECT ST_ASTEXT(ST_LINEINTERPOLATEPOINTS(@g1,NULL));
SELECT ST_ASTEXT(ST_PointAtDistance(@g1,NULL));
END || 

DELIMITER ;||

CALL geom_lineinterpolate();


DROP PROCEDURE geom_lineinterpolate;

--echo 

CREATE TABLE tab(c1 INT,c2 LINESTRING,c3 POINT,c4 GEOMETRY);

CREATE VIEW view1 AS SELECT * FROM tab;

SET @ls = ST_GEOMFROMTEXT('LINESTRING(10 10,20 20,30 30,40 40,50 50,60 60,70 70,80 80,90 90)');

INSERT INTO tab(c1,c2) VALUES(1,@g1);

SET @pt = ST_GEOMFROMTEXT('POINT(10 10)',4326);


SELECT c1, ST_ASTEXT(ST_LINEINTERPOLATEPOINT(c2,0.0)) FROM view1 WHERE ST_INTERSECTS(ST_LINEINTERPOLATEPOINT(c2,0.0),@pt) = 0;
SELECT c1, ST_ASTEXT(ST_LINEINTERPOLATEPOINT(c2,0.0)) FROM view1 WHERE ST_INTERSECTS(ST_LINEINTERPOLATEPOINT(c2,0.0),@pt) = 1;

SELECT c1, ST_ASTEXT(ST_LINEINTERPOLATEPOINTS(c2,0.0)) FROM view1 WHERE ST_INTERSECTS(ST_LINEINTERPOLATEPOINTS(c2,0.0),@pt) = 0;
SELECT c1, ST_ASTEXT(ST_LINEINTERPOLATEPOINTS(c2,0.0)) FROM view1 WHERE ST_INTERSECTS(ST_LINEINTERPOLATEPOINTS(c2,0.0),@pt) = 1;
SELECT c1, ST_ASTEXT(ST_POINTATDISTANCE(c2,0.0)) FROM view1 WHERE ST_INTERSECTS(ST_POINTATDISTANCE(c2,0.0),@pt) = 1;

SELECT c1, ST_ASTEXT(ST_POINTATDISTANCE(c2,0.0)) FROM view1 WHERE ST_INTERSECTS(ST_POINTATDISTANCE(c2,0.0),@pt) = 0;
UPDATE tab SET c3 = ST_LINEINTERPOLATEPOINT(@ls,0.0) WHERE c1 = 1;
SELECT ST_ASTEXT(c3) FROM tab;
UPDATE tab SET c3 = ST_POINTATDISTANCE(@ls,0.1) WHERE c1 = 1;
SELECT ST_ASTEXT(c3) FROM tab;
UPDATE tab SET c4 = ST_LINEINTERPOLATEPOINTS(@ls,0.0) WHERE c1 = 1;
SELECT ST_ASTEXT(c4) FROM tab;

DROP VIEW view1;
DROP TABLE tab;

--echo 
--echo 
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINT(ST_GEOMFROMTEXT('POINT(0 0)', 0), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINT(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 1, 0 0))', 0), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINT(ST_GEOMFROMTEXT('MULTIPOINT((0 0), (1 1))', 0), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINT(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 1))', 0), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINT(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))', 0), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINT(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))', 0), 1);

--echo 
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINT(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINT(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 1, 0 0))', 4326), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINT(ST_GEOMFROMTEXT('MULTIPOINT((0 0), (1 1))', 4326), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINT(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 1))', 4326), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINT(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))', 4326), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINT(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))', 4326), 1);

--echo 
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINTS(ST_GEOMFROMTEXT('POINT(0 0)', 0), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINTS(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 1, 0 0))', 0), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINTS(ST_GEOMFROMTEXT('MULTIPOINT((0 0), (1 1))', 0), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINTS(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 1))', 0), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINT(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))', 0), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINTS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))', 0), 1);

--echo 
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINTS(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINTS(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 1, 0 0))', 4326), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINTS(ST_GEOMFROMTEXT('MULTIPOINT((0 0), (1 1))', 4326), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINTS(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 1 1))', 4326), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINTS(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))', 4326), 1);
--error ER_UNEXPECTED_GEOMETRY_TYPE
DO ST_LINEINTERPOLATEPOINTS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))', 4326), 1);

--echo 
SET @g1 = ST_GeomFromText('LINESTRING(10 10,20 20,30 30,40 40,50 50,60 60,70 70,80 80,90 90)', 4326);
SELECT ST_LINEINTERPOLATEPOINTS(NULL, NULL);
SELECT ST_LINEINTERPOLATEPOINTS(@g1, NULL);

--echo 
SET @g1 = ST_GeomFromText('LINESTRING(10 10,20 20,30 30,40 40,50 50,60 60,70 70,80 80,90 90)', 4326);
SELECT ST_LINEINTERPOLATEPOINT(NULL, NULL);
SELECT ST_LINEINTERPOLATEPOINT(@g1, NULL);

--echo 
--error ER_GEOMETRY_PARAM_LATITUDE_OUT_OF_RANGE
SELECT ST_LINEINTERPOLATEPOINT(0xE6100000010200000002000000000000000000000000000000000000000000000000000000F2D24D62108056C0, 1);
--error ER_GEOMETRY_PARAM_LATITUDE_OUT_OF_RANGE
SELECT ST_LINEINTERPOLATEPOINT(0xE6100000010200000002000000000000000000000000000000000000000000000000000000F2D24D6210805640, 1);
--echo 
--error ER_GEOMETRY_PARAM_LONGITUDE_OUT_OF_RANGE
SELECT ST_LINEINTERPOLATEPOINT(0xE610000001020000000200000079E92631088066C0000000000000000000000000000000000000000000000000, 1);
--error ER_GEOMETRY_PARAM_LONGITUDE_OUT_OF_RANGE
SELECT ST_LINEINTERPOLATEPOINT(0xE61000000102000000020000000000000000000000000000000000000079E92631088066400000000000000000, 1);

--echo 
--error ER_GEOMETRY_PARAM_LATITUDE_OUT_OF_RANGE
SELECT ST_LINEINTERPOLATEPOINTS(0xE6100000010200000002000000000000000000000000000000000000000000000000000000F2D24D62108056C0, 1);
--error ER_GEOMETRY_PARAM_LATITUDE_OUT_OF_RANGE
SELECT ST_LINEINTERPOLATEPOINTS(0xE6100000010200000002000000000000000000000000000000000000000000000000000000F2D24D6210805640, 1);
--echo 
--error ER_GEOMETRY_PARAM_LONGITUDE_OUT_OF_RANGE
SELECT ST_LINEINTERPOLATEPOINTS(0xE610000001020000000200000079E92631088066C0000000000000000000000000000000000000000000000000, 1);
--error ER_GEOMETRY_PARAM_LONGITUDE_OUT_OF_RANGE
SELECT ST_LINEINTERPOLATEPOINTS(0xE61000000102000000020000000000000000000000000000000000000079E92631088066400000000000000000, 1);
--#
-- source: suite/gis/t/st_longitude.test:4
SELECT ST_LONGITUDE(NULL);
--#
-- source: suite/gis/t/st_longitude.test:5
SELECT ST_LONGITUDE(NULL, NULL);
--#
-- source: suite/gis/t/st_longitude.test:6
SELECT ST_LONGITUDE(NULL, 1);
--#
-- source: suite/gis/t/st_longitude.test:7
SELECT ST_LONGITUDE(ST_GEOMFROMTEXT('POINT(0 0)', 4326), NULL);
--#
-- source: suite/gis/t/st_longitude.test:81
SELECT ST_LONGITUDE(ST_GEOMFROMTEXT('POINT(0 1)', 4326));
--#
-- source: suite/gis/t/st_longitude.test:82
SELECT HEX(ST_LONGITUDE(ST_GEOMFROMTEXT('POINT(0 1)', 4326), 1));
--#
-- source: suite/gis/t/st_longitude.test:85
SELECT ST_LONGITUDE(ST_GEOMFROMTEXT('POINT(1 0)', 7035));
--#
-- source: suite/gis/t/st_longitude.test:86
SELECT HEX(ST_LONGITUDE(ST_GEOMFROMTEXT('POINT(0 0)', 7035), 1));
--#
-- source: suite/gis/t/st_longitude.test:90
SELECT ST_LONGITUDE(ST_GEOMFROMTEXT('POINT(0 1)', 4801));
--#
-- source: suite/gis/t/st_longitude.test:91
SELECT HEX(ST_LONGITUDE(ST_GEOMFROMTEXT('POINT(0 1)', 4801), 1));
--#
-- source: suite/gis/t/st_symdifference.test:30
SELECT ST_AREA(ST_GeometryN((ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems))),1));
--#
-- source: suite/gis/t/st_symdifference.test:31
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((1 1,2 1,2 2,1 2,1 1))')));
--#
-- source: suite/gis/t/st_symdifference.test:32
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POLYGON((1 1,2 1,2 2,1 2,1 1))')));
--#
-- source: suite/gis/t/st_symdifference.test:33
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT(@star_of_elems))) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_symdifference.test:34
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(g,ST_GEOMFROMTEXT('POINT(0 0)'))) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_symdifference.test:35
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(g,g2)) FROM gis_geometrycollection,gis_geometrycollection_2 WHERE fid=103 and fid2=103;
--#
-- source: suite/gis/t/st_symdifference.test:41
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(NULL,ST_GEOMFROMTEXT(@star_of_elems)));
--#
-- source: suite/gis/t/st_symdifference.test:42
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(NULL,ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/st_symdifference.test:43
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POINT(0 0)'),NULL));
--#
-- source: suite/gis/t/st_symdifference.test:44
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(g,NULL)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_symdifference.test:46
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(fid,NULL)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_symdifference.test:83
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(fid,ST_GEOMFROMTEXT('POINT(0 0)'))) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_symdifference.test:85
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POINT(0 0)'),fid)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_symdifference.test:116
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POLYGON((1 1,2 1,2 2,1 2,1 1))'),ST_GEOMFROMTEXT('POLYGON((0 1,1.5 1,1 2,0 2,0 1))')));
--#
-- source: suite/gis/t/st_symdifference.test:118
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POLYGON((1 1,1 2,2 2,2 1,1 1))', 4326),ST_GEOMFROMTEXT('POLYGON((0 1,0 2,1 2,1 1,0 1))', 4326)));
--#
-- source: suite/gis/t/st_transform.test:8
SELECT ST_TRANSFORM(NULL, NULL);
--#
-- source: suite/gis/t/st_transform.test:9
SELECT ST_TRANSFORM(NULL, 4326);
--#
-- source: suite/gis/t/st_transform.test:10
SELECT ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 4326), NULL);
--#
-- source: suite/gis/t/st_transform.test:35
SELECT
  ST_EQUALS(
    ST_GEOMFROMTEXT('POINT(0 0)'),
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)'), 0)
  ) AS is_noop;
--#
-- source: suite/gis/t/st_transform.test:253
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 1000004326), 4326)
  ) AS lon_should_be_plus_one;
--#
-- source: suite/gis/t/st_transform.test:257
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 1000004326)
  ) AS lon_should_be_minus_one;
--#
-- source: suite/gis/t/st_transform.test:268
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 1000004326), 4326)
  ) AS lon_should_be_minus_one;
--#
-- source: suite/gis/t/st_transform.test:272
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 1000004326)
  ) AS lon_should_be_plus_one;
--#
-- source: suite/gis/t/st_transform.test:282
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 1000004326), 4326)
  ) AS lon_should_be_180;
--#
-- source: suite/gis/t/st_transform.test:288
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 1000004326)
  ) AS lon_should_be_minus_180;
--#
-- source: suite/gis/t/st_transform.test:300
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 1000004326), 4326)
  ) AS lon_should_be_minus_180;
--#
-- source: suite/gis/t/st_transform.test:304
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 1000004326)
  ) AS lon_should_be_180;
--#
-- source: suite/gis/t/st_transform.test:314
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 1000004326), 4326)
  ) AS should_be_0_0;
--#
-- source: suite/gis/t/st_transform.test:318
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 1000004326)
  ) AS should_be_0_0;
--#
-- source: suite/gis/t/st_transform.test:322
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(100 100)', 1000004326), 4326)
  ) AS should_be_90_90;
--#
-- source: suite/gis/t/st_transform.test:326
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(90 90)', 4326), 1000004326)
  ) AS should_be_100_100;
--#
-- source: suite/gis/t/st_transform.test:330
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(-100 -100)', 1000004326), 4326)
  ) AS should_be_minus_90_minus_90;
--#
-- source: suite/gis/t/st_transform.test:334
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(ST_GEOMFROMTEXT('POINT(-90 -90)', 4326), 1000004326)
  ) AS should_be_minus_100_minus_100;
--#
-- source: suite/gis/t/st_transform.test:346
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(
      ST_GEOMFROMTEXT('POINT(63.4269121428687 10.3969184885902)', 4326),
      4230
    )
  ) AS ED50;
--#
-- source: suite/gis/t/st_transform.test:354
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(
      ST_GEOMFROMTEXT('POINT(63.42724046084803 10.398501870897267)', 4230),
      4326
    )
  ) AS WGS84;
--#
-- source: suite/gis/t/st_transform.test:364
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(
      ST_GEOMFROMTEXT('POINT(52.381389 13.064444)', 4326),
      4230
    )
  ) AS ED50;
--#
-- source: suite/gis/t/st_transform.test:372
SELECT
  ST_ASTEXT(
    ST_TRANSFORM(
      ST_GEOMFROMTEXT('POINT(52.38208611407426 13.065520672345304)', 4230),
      4326
    )
  ) AS WGS84;
--#
-- source: suite/gis/t/st_union.test:26
SELECT count(g2 is NULL) FROM gis_geometrycollection_2;
--#
-- source: suite/gis/t/st_union.test:32
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_collection_elems)));
--#
-- source: suite/gis/t/st_union.test:33
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT('POLYGON((1 1,2 1,2 2,1 2,1 1))')));
--#
-- source: suite/gis/t/st_union.test:34
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POLYGON((1 1,2 1,2 2,1 2,1 1))')));
--#
-- source: suite/gis/t/st_union.test:36
SELECT ST_ASTEXT(ST_UNION(g,ST_GEOMFROMTEXT('POINT(0 0)'))) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_union.test:43
SELECT ST_ASTEXT(ST_UNION(NULL,ST_GEOMFROMTEXT(@star_of_elems)));
--#
-- source: suite/gis/t/st_union.test:44
SELECT ST_ASTEXT(ST_UNION(NULL,ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/st_union.test:45
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POINT(0 0)'),NULL));
--#
-- source: suite/gis/t/st_union.test:46
SELECT ST_ASTEXT(ST_UNION(g,NULL)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_union.test:48
SELECT ST_ASTEXT(ST_UNION(fid,NULL)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_union.test:85
SELECT ST_ASTEXT(ST_UNION(fid,ST_GEOMFROMTEXT('POINT(0 0)'))) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_union.test:87
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POINT(0 0)'),fid)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/st_union.test:115
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POLYGON((1 1,2 1,2 2,1 2,1 1))'),ST_GEOMFROMTEXT('POLYGON((0 1,1 1,1 2,0 2,0 1))')));
--#
-- source: suite/gis/t/st_union.test:117
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POLYGON((1 1,1 2,2 2,2 1,1 1))', 4326),ST_GEOMFROMTEXT('POLYGON((0 1,0 2,1 2,1 1,0 1))', 4326)));
--#
-- source: suite/gis/t/st_x.test:5
SELECT ST_X(NULL, NULL);
--#
-- source: suite/gis/t/st_x.test:6
SELECT ST_X(NULL, 1);
--#
-- source: suite/gis/t/st_x.test:7
SELECT ST_X(ST_GEOMFROMTEXT('POINT(0 0)', 4326), NULL);
--#
-- source: suite/gis/t/st_x.test:71
SELECT ST_X(ST_GEOMFROMTEXT('POINT(1 0)', 0));
--#
-- source: suite/gis/t/st_x.test:72
SELECT HEX(ST_X(ST_GEOMFROMTEXT('POINT(0 0)', 0), 1));
--#
-- source: suite/gis/t/st_x.test:75
SELECT ST_X(ST_GEOMFROMTEXT('POINT(1 0)', 3857));
--#
-- source: suite/gis/t/st_x.test:76
SELECT HEX(ST_X(ST_GEOMFROMTEXT('POINT(0 0)', 3857), 1));
--#
-- source: suite/gis/t/st_x.test:79
SELECT ST_X(ST_GEOMFROMTEXT('POINT(1 0)', 4326));
--#
-- source: suite/gis/t/st_x.test:80
SELECT HEX(ST_X(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 1));
--#
-- source: suite/gis/t/st_x.test:83
SELECT ST_X(ST_GEOMFROMTEXT('POINT(1 0)', 7035));
--#
-- source: suite/gis/t/st_x.test:84
SELECT HEX(ST_X(ST_GEOMFROMTEXT('POINT(0 0)', 7035), 1));
--#
-- source: suite/gis/t/st_y.test:5
SELECT ST_Y(NULL, NULL);
--#
-- source: suite/gis/t/st_y.test:6
SELECT ST_Y(NULL, 1);
--#
-- source: suite/gis/t/st_y.test:7
SELECT ST_Y(ST_GEOMFROMTEXT('POINT(0 0)', 4326), NULL);
--#
-- source: suite/gis/t/st_y.test:71
SELECT ST_Y(ST_GEOMFROMTEXT('POINT(0 1)', 0));
--#
-- source: suite/gis/t/st_y.test:72
SELECT HEX(ST_Y(ST_GEOMFROMTEXT('POINT(0 0)', 0), 1));
--#
-- source: suite/gis/t/st_y.test:75
SELECT ST_Y(ST_GEOMFROMTEXT('POINT(0 1)', 3857));
--#
-- source: suite/gis/t/st_y.test:76
SELECT HEX(ST_Y(ST_GEOMFROMTEXT('POINT(0 0)', 3857), 1));
--#
-- source: suite/gis/t/st_y.test:79
SELECT ST_Y(ST_GEOMFROMTEXT('POINT(0 1)', 4326));
--#
-- source: suite/gis/t/st_y.test:80
SELECT HEX(ST_Y(ST_GEOMFROMTEXT('POINT(0 0)', 4326), 1));
--#
-- source: suite/gis/t/st_y.test:83
SELECT ST_Y(ST_GEOMFROMTEXT('POINT(0 1)', 7035));
--#
-- source: suite/gis/t/st_y.test:84
SELECT HEX(ST_Y(ST_GEOMFROMTEXT('POINT(0 0)', 7035), 1));
--#
-- source: suite/gis/t/wkb.test:34
SELECT ST_AsText(ST_GeomFromWKB(@wkb_pt));
--#
-- source: suite/gis/t/wkb.test:35
SELECT ST_AsText(ST_GeomFromWKB(@wkb_ln));
--#
-- source: suite/gis/t/wkb.test:36
SELECT ST_AsText(ST_GeomFromWKB(@wkb_py));
--#
-- source: suite/gis/t/wkb.test:37
SELECT ST_AsText(ST_GeomFromWKB(@wkb_mpt));
--#
-- source: suite/gis/t/wkb.test:38
SELECT ST_AsText(ST_GeomFromWKB(@wkb_mln));
--#
-- source: suite/gis/t/wkb.test:39
SELECT ST_AsText(ST_GeomFromWKB(@wkb_mpy));
--#
-- source: suite/gis/t/wkb.test:40
SELECT ST_AsText(ST_GeomFromWKB(@wkb_gc));
--#
-- source: suite/gis/t/wkb.test:43
SELECT ST_AsText(ST_GeometryFromWKB(@wkb_pt));
--#
-- source: suite/gis/t/wkb.test:44
SELECT ST_AsText(ST_GeometryFromWKB(@wkb_ln));
--#
-- source: suite/gis/t/wkb.test:45
SELECT ST_AsText(ST_GeometryFromWKB(@wkb_py));
--#
-- source: suite/gis/t/wkb.test:46
SELECT ST_AsText(ST_GeometryFromWKB(@wkb_mpt));
--#
-- source: suite/gis/t/wkb.test:47
SELECT ST_AsText(ST_GeometryFromWKB(@wkb_mln));
--#
-- source: suite/gis/t/wkb.test:48
SELECT ST_AsText(ST_GeometryFromWKB(@wkb_mpy));
--#
-- source: suite/gis/t/wkb.test:49
SELECT ST_AsText(ST_GeometryFromWKB(@wkb_gc));
--#
-- source: suite/gis/t/wkb.test:56
SELECT ST_AsText(ST_PointFromWKB(@wkb_pt));
--#
-- source: suite/gis/t/wkb.test:63
SELECT ST_AsText(ST_LineFromWKB(@wkb_ln));
--#
-- source: suite/gis/t/wkb.test:66
SELECT ST_AsText(ST_LineStringFromWKB(@wkb_ln));
--#
-- source: suite/gis/t/wkb.test:73
SELECT ST_AsText(ST_PolyFromWKB(@wkb_py));
--#
-- source: suite/gis/t/wkb.test:76
SELECT ST_AsText(ST_PolygonFromWKB(@wkb_py));
--#
-- source: suite/gis/t/wkb.test:83
SELECT ST_AsText(ST_MPointFromWKB(@wkb_mpt));
--#
-- source: suite/gis/t/wkb.test:86
SELECT ST_AsText(ST_MultiPointFromWKB(@wkb_mpt));
--#
-- source: suite/gis/t/wkb.test:93
SELECT ST_AsText(ST_MLineFromWKB(@wkb_mln));
--#
-- source: suite/gis/t/wkb.test:96
SELECT ST_AsText(ST_MultiLineStringFromWKB(@wkb_mln));
--#
-- source: suite/gis/t/wkb.test:103
SELECT ST_AsText(ST_MPolyFromWKB(@wkb_mpy));
--#
-- source: suite/gis/t/wkb.test:106
SELECT ST_AsText(ST_MultiPolygonFromWKB(@wkb_mpy));
--#
-- source: suite/gis/t/wkb.test:113
SELECT ST_AsText(ST_GeomCollFromWKB(@wkb_gc));
--#
-- source: suite/gis/t/wkb.test:116
SELECT ST_AsText(ST_GeometryCollectionFromWKB(@wkb_gc));
--#
-- source: suite/gis/t/wkb.test:123
SELECT ST_GeomFromWKB();
--#
-- source: suite/gis/t/wkb.test:125
SELECT ST_GeomFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:128
SELECT ST_GeomFromWKB(ST_GeomFromText('POINT()'));
--#
-- source: suite/gis/t/wkb.test:131
SELECT ST_GeomFromWKB(ST_GeomFromText('LINESTRING(0 0,! 10)'));
--#
-- source: suite/gis/t/wkb.test:134
SELECT ST_GeometryFromWKB();
--#
-- source: suite/gis/t/wkb.test:136
SELECT ST_GeometryFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:139
SELECT ST_GeometryFromWKB(ST_GeomFromText('POINT(! 0)'));
--#
-- source: suite/gis/t/wkb.test:142
SELECT ST_GeometryFromWKB(ST_GeomFromText('POLYGON((0 0,0 10,10 10,10 0,0 0)'));
--#
-- source: suite/gis/t/wkb.test:145
SELECT ST_PointFromWKB();
--#
-- source: suite/gis/t/wkb.test:147
SELECT ST_PointFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:150
SELECT ST_PointFromWKB(ST_GeomFromText('POINT()'));
--#
-- source: suite/gis/t/wkb.test:153
SELECT ST_LineFromWKB();
--#
-- source: suite/gis/t/wkb.test:155
SELECT ST_LineFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:158
SELECT ST_LineFromWKB(ST_GeomFromText('LINESTRING(a a,b b)'));
--#
-- source: suite/gis/t/wkb.test:161
SELECT ST_LineStringFromWKB();
--#
-- source: suite/gis/t/wkb.test:163
SELECT ST_LineStringFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:166
SELECT ST_LineStringFromWKB(ST_GeomFromText('LINESTRING(1 1,1 b)'));
--#
-- source: suite/gis/t/wkb.test:169
SELECT ST_PolyFromWKB();
--#
-- source: suite/gis/t/wkb.test:171
SELECT ST_PolyFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:174
SELECT ST_PolyFromWKB(ST_GeomFromText('POLYGON(())'));
--#
-- source: suite/gis/t/wkb.test:177
SELECT ST_PolygonFromWKB();
--#
-- source: suite/gis/t/wkb.test:179
SELECT ST_PolygonFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:182
SELECT ST_PolygonFromWKB(ST_GeomFromText('POLYGON((0 0,0 5,5 5,5 0,0 0),())'));
--#
-- source: suite/gis/t/wkb.test:185
SELECT ST_MPointFromWKB();
--#
-- source: suite/gis/t/wkb.test:187
SELECT ST_MPointFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:190
SELECT ST_MPointFromWKB(ST_GeomFromText('MULTIPOINT(0 0,1)'));
--#
-- source: suite/gis/t/wkb.test:193
SELECT ST_MultiPointFromWKB();
--#
-- source: suite/gis/t/wkb.test:195
SELECT ST_MultiPointFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:198
SELECT ST_MultiPointFromWKB(ST_GeomFromText('MULTIPOINT(0 0,1 1 1)'));
--#
-- source: suite/gis/t/wkb.test:201
SELECT ST_MLineFromWKB();
--#
-- source: suite/gis/t/wkb.test:203
SELECT ST_MLineFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:206
SELECT ST_MLineFromWKB(ST_GeomFromText('MULTILINESTRING((0 0,1),())'));
--#
-- source: suite/gis/t/wkb.test:209
SELECT ST_MultiLineStringFromWKB();
--#
-- source: suite/gis/t/wkb.test:211
SELECT ST_MultiLineStringFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:214
SELECT ST_MultiLineStringFromWKB(ST_GeomFromText('MULTILINESTRING((0 0,1),(1 1,2 2)'));
--#
-- source: suite/gis/t/wkb.test:217
SELECT ST_MPolyFromWKB();
--#
-- source: suite/gis/t/wkb.test:219
SELECT ST_MPolyFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:222
SELECT ST_MPolyFromWKB(ST_GeomFromText('MULTIPOLYGON(((0 0,1)),(()))'));
--#
-- source: suite/gis/t/wkb.test:225
SELECT ST_MultiPolygonFromWKB();
--#
-- source: suite/gis/t/wkb.test:227
SELECT ST_MultiPolygonFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:230
SELECT ST_MultiPolygonFromWKB(ST_GeomFromText('MULTIPOLYGON(((0 0,0 1,1 1,1 0,0 0)),(2 2,2 3,3 3,3 2,2 2))'));
--#
-- source: suite/gis/t/wkb.test:233
SELECT ST_GeomCollFromWKB();
--#
-- source: suite/gis/t/wkb.test:235
SELECT ST_GeomCollFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:238
SELECT ST_GeomCollFromWKB(ST_GeomFromText('GEOMETRYCOLLECTION(POINT(a a))'));
--#
-- source: suite/gis/t/wkb.test:241
SELECT ST_GeometryCollectionFromWKB();
--#
-- source: suite/gis/t/wkb.test:243
SELECT ST_GeometryCollectionFromWKB(NULL);
--#
-- source: suite/gis/t/wkb.test:246
SELECT ST_GeometryCollectionFromWKB(ST_GeomFromText('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(0 0,1 1)'));
--#
-- source: suite/gis/t/wkb_geometry_representation.test:50
INSERT INTO gis_point VALUES
    (101, ST_SRID(ST_POINTFROMTEXT('POINT(5 10)',0), 30000000)),
    (102, ST_SRID(ST_POINTFROMTEXT('POINT(5 10)',0), 30100000)),
    (103, ST_SRID(ST_POINTFROMTEXT('POINT(5 10)',0), 30200000)),
    (104, ST_SRID(ST_POINTFROMTEXT('POINT(5 10)',0), 30300000)),
    (105, ST_SRID(ST_POINTFROMTEXT('POINT(5 10)',0), 0));
--#
-- source: suite/gis/t/wkb_geometry_representation.test:63
INSERT INTO gis_linestring VALUES
    (201, ST_SRID(ST_LINEFROMTEXT('LINESTRING(0 5,5 10,10 15)',0), 30000000)),
    (202, ST_SRID(ST_LINEFROMTEXT('LINESTRING(0 5,5 10,10 15)',0), 30100000)),
    (203, ST_SRID(ST_LINEFROMTEXT('LINESTRING(0 5,5 10,10 15)',0), 30200000)),
    (204, ST_SRID(ST_LINEFROMTEXT('LINESTRING(0 5,5 10,10 15)',0), 30300000)),
    (205, ST_SRID(ST_LINEFROMTEXT('LINESTRING(0 5,5 10,10 15)',0), 0));
--#
-- source: suite/gis/t/wkb_geometry_representation.test:76
INSERT INTO gis_polygon VALUES
    (301, ST_SRID(ST_POLYFROMTEXT('POLYGON((0 0,5 0,5 5,0 5,0 0))',0), 30000000)),
    (302, ST_SRID(ST_POLYFROMTEXT('POLYGON((0 0,5 0,5 5,0 5,0 0))',0), 30100000)),
    (303, ST_SRID(ST_POLYFROMTEXT('POLYGON((0 0,5 0,5 5,0 5,0 0))',0), 30200000)),
    (304, ST_SRID(ST_POLYFROMTEXT('POLYGON((0 0,5 0,5 5,0 5,0 0))',0), 30300000)),
    (305, ST_SRID(ST_POLYFROMTEXT('POLYGON((0 0,5 0,5 5,0 5,0 0))',0), 0));
--#
-- source: suite/gis/t/wkb_geometry_representation.test:89
INSERT INTO gis_multi_point VALUES
    (401, ST_SRID(ST_MPOINTFROMTEXT('MULTIPOINT((0 2), (5 7), (8 2), (4 9))',0), 30000000)),
    (402, ST_SRID(ST_MPOINTFROMTEXT('MULTIPOINT((0 2), (5 7), (8 2), (4 9))',0), 30100000)),
    (403, ST_SRID(ST_MPOINTFROMTEXT('MULTIPOINT((0 2), (5 7), (8 2), (4 9))',0), 30200000)),
    (404, ST_SRID(ST_MPOINTFROMTEXT('MULTIPOINT((0 2), (5 7), (8 2), (4 9))',0), 30300000)),
    (405, ST_SRID(ST_MPOINTFROMTEXT('MULTIPOINT((0 2), (5 7), (8 2), (4 9))',0), 0));
--#
-- source: suite/gis/t/wkb_geometry_representation.test:102
INSERT INTO gis_multi_linestring VALUES
    (501, ST_SRID(ST_MLINEFROMTEXT('MULTILINESTRING((0 2,2 4,4 6),(8 11,11 14,14 17))',0), 30000000)),
    (502, ST_SRID(ST_MLINEFROMTEXT('MULTILINESTRING((0 2,2 4,4 6),(8 11,11 14,14 17))',0), 30100000)),
    (503, ST_SRID(ST_MLINEFROMTEXT('MULTILINESTRING((0 2,2 4,4 6),(8 11,11 14,14 17))',0), 30200000)),
    (504, ST_SRID(ST_MLINEFROMTEXT('MULTILINESTRING((0 2,2 4,4 6),(8 11,11 14,14 17))',0), 30300000)),
    (505, ST_SRID(ST_MLINEFROMTEXT('MULTILINESTRING((0 2,2 4,4 6),(8 11,11 14,14 17))',0), 0));
--#
-- source: suite/gis/t/wkb_geometry_representation.test:115
INSERT INTO gis_multi_polygon VALUES
    (601, ST_SRID(ST_MPOLYFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0)))',0), 30000000)),
    (602, ST_SRID(ST_MPOLYFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0)))',0), 30100000)),
    (603, ST_SRID(ST_MPOLYFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0)))',0), 30200000)),
    (604, ST_SRID(ST_MPOLYFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0)))',0), 30300000)),
    (605, ST_SRID(ST_MPOLYFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0)))',0), 0));
--#
-- source: suite/gis/t/wkb_geometry_representation.test:128
INSERT INTO gis_geometrycollection VALUES
    (701, ST_SRID(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(3 5), POLYGON((0 0,10 0,10 10,0 10,0 0)), MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0))))',0), 30000000)),
    (702, ST_SRID(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(3 5), POLYGON((0 0,10 0,10 10,0 10,0 0)), MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0))))',0), 30100000)),
    (703, ST_SRID(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(3 5), POLYGON((0 0,10 0,10 10,0 10,0 0)), MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0))))',0), 30200000)),
    (704, ST_SRID(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(3 5), POLYGON((0 0,10 0,10 10,0 10,0 0)), MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0))))',0), 30300000)),
    (705, ST_SRID(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(3 5), POLYGON((0 0,10 0,10 10,0 10,0 0)), MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0))))',0), 0));
--#
-- source: suite/gis/t/wkb_geometry_representation.test:141
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g))) FROM gis_point
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:145
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g))) FROM gis_linestring
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:149
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g))) FROM gis_polygon
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:153
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g))) FROM gis_multi_point
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:157
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g))) FROM gis_multi_linestring
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:161
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g))) FROM gis_multi_polygon
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:165
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g))) FROM gis_geometrycollection
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:174
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=lat-long'))) FROM gis_point
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:178
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=lat-long'))) FROM gis_linestring ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:181
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=lat-long'))) FROM gis_polygon
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:185
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=lat-long'))) FROM gis_multi_point ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:188
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=lat-long'))) FROM gis_multi_linestring ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:191
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=lat-long'))) FROM gis_multi_polygon ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:194
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=lat-long'))) FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:202
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=long-lat'))) FROM gis_point
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:206
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=long-lat'))) FROM gis_linestring ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:209
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=long-lat'))) FROM gis_polygon
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:213
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=long-lat'))) FROM gis_multi_point ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:216
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=long-lat'))) FROM gis_multi_linestring ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:219
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=long-lat'))) FROM gis_multi_polygon ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:222
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=long-lat'))) FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:230
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=srid-defined'))) FROM gis_point
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:234
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=srid-defined'))) FROM gis_linestring ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:237
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=srid-defined'))) FROM gis_polygon ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:240
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=srid-defined'))) FROM gis_multi_point ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:243
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=srid-defined'))) FROM gis_multi_linestring ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:246
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=srid-defined'))) FROM gis_multi_polygon ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:249
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=srid-defined'))) FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:257
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, ''))) FROM gis_point
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:261
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, ''))) FROM gis_linestring
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:265
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, ''))) FROM gis_polygon
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:269
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, ''))) FROM gis_multi_point
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:273
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, ''))) FROM gis_multi_linestring
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:277
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, ''))) FROM gis_multi_polygon
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:281
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, ''))) FROM gis_geometrycollection
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:290
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'aXIs-oRDer=sriD-dEFineD'))) FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:291
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=LaT-LOng'))) FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:292
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, 'axis-order=LOnG-lAT'))) FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:295
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, '   aXIs-oRDer=sriD-dEFineD    '))) FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:296
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, ' axis-order=LaT-LOng   '))) FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:297
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, '   axis-order=LOnG-lAT       '))) FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:300
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASWKB(g, '       '))) FROM gis_geometrycollection
 ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:310
SELECT ST_ASWKB(g, 'axis-order srid-defined') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:312
SELECT ST_ASWKB(g, '=axis-order srid-defined') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:314
SELECT ST_ASWKB(g, 'axis-order=srid-defined=') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:316
SELECT ST_ASWKB(g, 'axis-order== srid-defined') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:318
SELECT ST_ASWKB(g, 'axis-=order srid-def=ined') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:320
SELECT ST_ASWKB(g, 'axis-order srid-defined,') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:322
SELECT ST_ASWKB(g, ',axis-order srid-defined') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:324
SELECT ST_ASWKB(g, 'axis-order,,srid-defined') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:326
SELECT ST_ASWKB(g, 'axis-order=srid-defined, axis-order=lat-long') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:333
SELECT ST_ASWKB(g, 'axis-order=srid-defined, axis-order2=lat-long') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:338
SELECT ST_ASWKB(g, 'axix-order=srid-defined') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:340
SELECT ST_ASWKB(g, 'axix-order=lat-long') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:342
SELECT ST_ASWKB(g, 'axix-order=long-lat') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:347
SELECT ST_ASWKB(g, 'axis-order=invalid-option') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:352
SELECT ST_ASWKB(g, 'axis-order=long-lat', POINT(2, 4)) FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:357
SELECT ST_ASWKB(POINT(4, 2), 'axis-order=test,=long-lathello,=test');
--#
-- source: suite/gis/t/wkb_geometry_representation.test:360
SELECT ST_ASWKB(POINT(4, 2), 'axis-order=long-lat=, axis-order=lat-long');
--#
-- source: suite/gis/t/wkb_geometry_representation.test:365
SELECT ST_ASWKB(g, 'invalid_option=invalid-value') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:370
SELECT ST_AsWKB(NULL, 'axis-order=srid-defined');
--#
-- source: suite/gis/t/wkb_geometry_representation.test:371
SELECT ST_AsWKB(POINT(0, 0), NULL);
--#
-- source: suite/gis/t/wkb_geometry_representation.test:372
SELECT ST_AsWKB(NULL, NULL);
--#
-- source: suite/gis/t/wkb_geometry_representation.test:376
SELECT ST_AsText(ST_GeomFromWKB(ST_AsWKB(ST_GeomFromText('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(MULTILINESTRING((1 9,18 2,0 -17,5 -3),(19 19,-4 -14),(-16 5,19 6),(-6 0,6 12,12 19,-19 -12),(5 -19,8 -19),(14 0,-16 -1,-1 -4,-1 20)),MULTILINESTRING((-14 -4,6 -4),(1 -4,-13 -1),(-17 5,-10 -8),(9 -17,-17 0,4 -19,12 2)))))),LINESTRING(-5 -12,-5 -9))', 4016))));
--#
-- source: suite/gis/t/wkb_geometry_representation.test:381
SELECT HEX(ST_ASWKB(ST_GEOMFROMTEXT('POINT(0 0)'), x'00c0ffee'));
--#
-- source: suite/gis/t/wkb_geometry_representation.test:386
SELECT ST_AsWKB(POINT(1, 1), 'axis-order=lat-long,foo=bar');
--#
-- source: suite/gis/t/wkb_geometry_representation.test:388
SELECT ST_AsWKB(POINT(1, 1), 'axis-order=lat-long , foo=bar');
--#
-- source: suite/gis/t/wkb_geometry_representation.test:407
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASBINARY(g)))
FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:410
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASBINARY(g, 'axis-order=srid-defined')))
FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:413
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASBINARY(g, '')))
FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:416
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASBINARY(g, 'axis-order=lat-long')))
FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:419
SELECT ST_ASTEXT(ST_GEOMFROMWKB(ST_ASBINARY(g, 'axis-order=long-lat')))
FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:423
SELECT ST_ASBINARY(g, 'invalid_option=invalid-value')
FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:427
SELECT ST_ASBINARY(g, 'axis-order=srid-defined, axis-order2=lat-long')
FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:431
SELECT ST_ASBINARY(g, 'axis-order=long-lat', POINT(2, 4))
FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkb_geometry_representation.test:434
SELECT ST_ASBINARY(NULL, 'axis-order=srid-defined');
--#
-- source: suite/gis/t/wkb_geometry_representation.test:435
SELECT ST_ASBINARY(POINT(0, 0), NULL);
--#
-- source: suite/gis/t/wkb_geometry_representation.test:436
SELECT ST_ASBINARY(NULL, NULL);
--#
-- source: suite/gis/t/wkt.test:29
SELECT ST_AsText(ST_GeomFromText(@wkt_pt));
--#
-- source: suite/gis/t/wkt.test:30
SELECT ST_AsText(ST_GeomFromText(@wkt_ln));
--#
-- source: suite/gis/t/wkt.test:31
SELECT ST_AsText(ST_GeomFromText(@wkt_py));
--#
-- source: suite/gis/t/wkt.test:32
SELECT ST_AsText(ST_GeomFromText(@wkt_mpt));
--#
-- source: suite/gis/t/wkt.test:33
SELECT ST_AsText(ST_GeomFromText(@wkt_mln));
--#
-- source: suite/gis/t/wkt.test:34
SELECT ST_AsText(ST_GeomFromText(@wkt_mpy));
--#
-- source: suite/gis/t/wkt.test:35
SELECT ST_AsText(ST_GeomFromText(@wkt_gc));
--#
-- source: suite/gis/t/wkt.test:38
SELECT ST_AsText(ST_GeometryFromText(@wkt_pt));
--#
-- source: suite/gis/t/wkt.test:39
SELECT ST_AsText(ST_GeometryFromText(@wkt_ln));
--#
-- source: suite/gis/t/wkt.test:40
SELECT ST_AsText(ST_GeometryFromText(@wkt_py));
--#
-- source: suite/gis/t/wkt.test:41
SELECT ST_AsText(ST_GeometryFromText(@wkt_mpt));
--#
-- source: suite/gis/t/wkt.test:42
SELECT ST_AsText(ST_GeometryFromText(@wkt_mln));
--#
-- source: suite/gis/t/wkt.test:43
SELECT ST_AsText(ST_GeometryFromText(@wkt_mpy));
--#
-- source: suite/gis/t/wkt.test:44
SELECT ST_AsText(ST_GeometryFromText(@wkt_gc));
--#
-- source: suite/gis/t/wkt.test:51
SELECT ST_AsText(ST_PointFromText(@wkt_pt));
--#
-- source: suite/gis/t/wkt.test:58
SELECT ST_AsText(ST_LineFromText(@wkt_ln));
--#
-- source: suite/gis/t/wkt.test:61
SELECT ST_AsText(ST_LineStringFromText(@wkt_ln));
--#
-- source: suite/gis/t/wkt.test:68
SELECT ST_AsText(ST_PolyFromText(@wkt_py));
--#
-- source: suite/gis/t/wkt.test:71
SELECT ST_AsText(ST_PolygonFromText(@wkt_py));
--#
-- source: suite/gis/t/wkt.test:78
SELECT ST_AsText(ST_MPointFromText(@wkt_mpt));
--#
-- source: suite/gis/t/wkt.test:81
SELECT ST_AsText(ST_MultiPointFromText(@wkt_mpt));
--#
-- source: suite/gis/t/wkt.test:88
SELECT ST_AsText(ST_MLineFromText(@wkt_mln));
--#
-- source: suite/gis/t/wkt.test:91
SELECT ST_AsText(ST_MultiLineStringFromText(@wkt_mln));
--#
-- source: suite/gis/t/wkt.test:98
SELECT ST_AsText(ST_MPolyFromText(@wkt_mpy));
--#
-- source: suite/gis/t/wkt.test:101
SELECT ST_AsText(ST_MultiPolygonFromText(@wkt_mpy));
--#
-- source: suite/gis/t/wkt.test:108
SELECT ST_AsText(ST_GeomCollFromTxt(@wkt_gc));
--#
-- source: suite/gis/t/wkt.test:111
SELECT ST_AsText(ST_GeomCollFromText(@wkt_gc));
--#
-- source: suite/gis/t/wkt.test:114
SELECT ST_AsText(ST_GeometryCollectionFromText(@wkt_gc));
--#
-- source: suite/gis/t/wkt.test:121
SELECT ST_GeomFromText();
--#
-- source: suite/gis/t/wkt.test:123
SELECT ST_GeomFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:126
SELECT ST_GeomFromText('POINT()');
--#
-- source: suite/gis/t/wkt.test:129
SELECT ST_GeomFromText('LINESTRING(0 0,! 10)');
--#
-- source: suite/gis/t/wkt.test:132
SELECT ST_GeometryFromText();
--#
-- source: suite/gis/t/wkt.test:134
SELECT ST_GeometryFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:137
SELECT ST_GeometryFromText('POINT(! 0)');
--#
-- source: suite/gis/t/wkt.test:140
SELECT ST_GeometryFromText('POLYGON((0 0,0 10,10 10,10 0,0 0)');
--#
-- source: suite/gis/t/wkt.test:143
SELECT ST_PointFromText();
--#
-- source: suite/gis/t/wkt.test:145
SELECT ST_PointFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:148
SELECT ST_PointFromText('POINT()');
--#
-- source: suite/gis/t/wkt.test:151
SELECT ST_LineFromText();
--#
-- source: suite/gis/t/wkt.test:153
SELECT ST_LineFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:156
SELECT ST_LineFromText('LINESTRING(a a,b b)');
--#
-- source: suite/gis/t/wkt.test:159
SELECT ST_LineStringFromText();
--#
-- source: suite/gis/t/wkt.test:161
SELECT ST_LineStringFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:164
SELECT ST_LineStringFromText('LINESTRING(1 1,1 b)');
--#
-- source: suite/gis/t/wkt.test:167
SELECT ST_PolyFromText();
--#
-- source: suite/gis/t/wkt.test:169
SELECT ST_PolyFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:172
SELECT ST_PolyFromText('POLYGON(())');
--#
-- source: suite/gis/t/wkt.test:175
SELECT ST_PolygonFromText();
--#
-- source: suite/gis/t/wkt.test:177
SELECT ST_PolygonFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:180
SELECT ST_PolygonFromText('POLYGON((0 0,0 5,5 5,5 0,0 0),())');
--#
-- source: suite/gis/t/wkt.test:183
SELECT ST_MPointFromText();
--#
-- source: suite/gis/t/wkt.test:185
SELECT ST_MPointFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:188
SELECT ST_MPointFromText('MULTIPOINT(0 0,1)');
--#
-- source: suite/gis/t/wkt.test:191
SELECT ST_MultiPointFromText();
--#
-- source: suite/gis/t/wkt.test:193
SELECT ST_MultiPointFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:196
SELECT ST_MultiPointFromText('MULTIPOINT(0 0,1 1 1)');
--#
-- source: suite/gis/t/wkt.test:199
SELECT ST_MLineFromText();
--#
-- source: suite/gis/t/wkt.test:201
SELECT ST_MLineFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:204
SELECT ST_MLineFromText('MULTILINESTRING((0 0,1),())');
--#
-- source: suite/gis/t/wkt.test:207
SELECT ST_MultiLineStringFromText();
--#
-- source: suite/gis/t/wkt.test:209
SELECT ST_MultiLineStringFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:212
SELECT ST_MultiLineStringFromText('MULTILINESTRING((0 0,1),(1 1,2 2)');
--#
-- source: suite/gis/t/wkt.test:215
SELECT ST_MPolyFromText();
--#
-- source: suite/gis/t/wkt.test:217
SELECT ST_MPolyFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:220
SELECT ST_MPolyFromText('MULTIPOLYGON(((0 0,1)),(()))');
--#
-- source: suite/gis/t/wkt.test:223
SELECT ST_MultiPolygonFromText();
--#
-- source: suite/gis/t/wkt.test:225
SELECT ST_MultiPolygonFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:228
SELECT ST_MultiPolygonFromText('MULTIPOLYGON(((0 0,0 1,1 1,1 0,0 0)),(2 2,2 3,3 3,3 2,2 2))');
--#
-- source: suite/gis/t/wkt.test:231
SELECT ST_GeomCollFromTxt();
--#
-- source: suite/gis/t/wkt.test:233
SELECT ST_GeomCollFromTxt(NULL);
--#
-- source: suite/gis/t/wkt.test:236
SELECT ST_GeomCollFromTxt('GEOMETRYCOLLECTION(POINT())');
--#
-- source: suite/gis/t/wkt.test:239
SELECT ST_GeomCollFromText();
--#
-- source: suite/gis/t/wkt.test:241
SELECT ST_GeomCollFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:244
SELECT ST_GeomCollFromText('GEOMETRYCOLLECTION(POINT(a a))');
--#
-- source: suite/gis/t/wkt.test:247
SELECT ST_GeometryCollectionFromText();
--#
-- source: suite/gis/t/wkt.test:249
SELECT ST_GeometryCollectionFromText(NULL);
--#
-- source: suite/gis/t/wkt.test:252
SELECT ST_GeometryCollectionFromText('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(0 0,1 1)');
--#
-- source: suite/gis/t/wkt_geometry_representation.test:50
INSERT INTO gis_point VALUES
    (101, ST_SRID(ST_POINTFROMTEXT('POINT(5 10)',0), 30400000)),
    (102, ST_SRID(ST_POINTFROMTEXT('POINT(5 10)',0), 30500000)),
    (103, ST_SRID(ST_POINTFROMTEXT('POINT(5 10)',0), 30600000)),
    (104, ST_SRID(ST_POINTFROMTEXT('POINT(5 10)',0), 30700000)),
    (105, ST_SRID(ST_POINTFROMTEXT('POINT(5 10)',0), 0));
--#
-- source: suite/gis/t/wkt_geometry_representation.test:63
INSERT INTO gis_linestring VALUES
    (201, ST_SRID(ST_LINEFROMTEXT('LINESTRING(0 5,5 10,10 15)',0), 30400000)),
    (202, ST_SRID(ST_LINEFROMTEXT('LINESTRING(0 5,5 10,10 15)',0), 30500000)),
    (203, ST_SRID(ST_LINEFROMTEXT('LINESTRING(0 5,5 10,10 15)',0), 30600000)),
    (204, ST_SRID(ST_LINEFROMTEXT('LINESTRING(0 5,5 10,10 15)',0), 30700000)),
    (205, ST_SRID(ST_LINEFROMTEXT('LINESTRING(0 5,5 10,10 15)',0), 0));
--#
-- source: suite/gis/t/wkt_geometry_representation.test:76
INSERT INTO gis_polygon VALUES
    (301, ST_SRID(ST_POLYFROMTEXT('POLYGON((0 0,5 0,5 5,0 5,0 0))',0), 30400000)),
    (302, ST_SRID(ST_POLYFROMTEXT('POLYGON((0 0,5 0,5 5,0 5,0 0))',0), 30500000)),
    (303, ST_SRID(ST_POLYFROMTEXT('POLYGON((0 0,5 0,5 5,0 5,0 0))',0), 30600000)),
    (304, ST_SRID(ST_POLYFROMTEXT('POLYGON((0 0,5 0,5 5,0 5,0 0))',0), 30700000)),
    (305, ST_SRID(ST_POLYFROMTEXT('POLYGON((0 0,5 0,5 5,0 5,0 0))',0), 0));
--#
-- source: suite/gis/t/wkt_geometry_representation.test:89
INSERT INTO gis_multi_point VALUES
    (401, ST_SRID(ST_MPOINTFROMTEXT('MULTIPOINT((0 2), (5 7), (8 2), (4 9))',0), 30400000)),
    (402, ST_SRID(ST_MPOINTFROMTEXT('MULTIPOINT((0 2), (5 7), (8 2), (4 9))',0), 30500000)),
    (403, ST_SRID(ST_MPOINTFROMTEXT('MULTIPOINT((0 2), (5 7), (8 2), (4 9))',0), 30600000)),
    (404, ST_SRID(ST_MPOINTFROMTEXT('MULTIPOINT((0 2), (5 7), (8 2), (4 9))',0), 30700000)),
    (405, ST_SRID(ST_MPOINTFROMTEXT('MULTIPOINT((0 2), (5 7), (8 2), (4 9))',0), 0));
--#
-- source: suite/gis/t/wkt_geometry_representation.test:102
INSERT INTO gis_multi_linestring VALUES
    (501, ST_SRID(ST_MLINEFROMTEXT('MULTILINESTRING((0 2,2 4,4 6),(8 11,11 14,14 17))',0), 30400000)),
    (502, ST_SRID(ST_MLINEFROMTEXT('MULTILINESTRING((0 2,2 4,4 6),(8 11,11 14,14 17))',0), 30500000)),
    (503, ST_SRID(ST_MLINEFROMTEXT('MULTILINESTRING((0 2,2 4,4 6),(8 11,11 14,14 17))',0), 30600000)),
    (504, ST_SRID(ST_MLINEFROMTEXT('MULTILINESTRING((0 2,2 4,4 6),(8 11,11 14,14 17))',0), 30700000)),
    (505, ST_SRID(ST_MLINEFROMTEXT('MULTILINESTRING((0 2,2 4,4 6),(8 11,11 14,14 17))',0), 0));
--#
-- source: suite/gis/t/wkt_geometry_representation.test:115
INSERT INTO gis_multi_polygon VALUES
    (601, ST_SRID(ST_MPOLYFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0)))',0), 30400000)),
    (602, ST_SRID(ST_MPOLYFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0)))',0), 30500000)),
    (603, ST_SRID(ST_MPOLYFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0)))',0), 30600000)),
    (604, ST_SRID(ST_MPOLYFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0)))',0), 30700000)),
    (605, ST_SRID(ST_MPOLYFROMTEXT('MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0)))',0), 0));
--#
-- source: suite/gis/t/wkt_geometry_representation.test:128
INSERT INTO gis_geometrycollection VALUES
    (701, ST_SRID(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(3 5), POLYGON((0 0,10 0,10 10,0 10,0 0)), MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0))))',0), 30400000)),
    (702, ST_SRID(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(3 5), POLYGON((0 0,10 0,10 10,0 10,0 0)), MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0))))',0), 30500000)),
    (703, ST_SRID(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(3 5), POLYGON((0 0,10 0,10 10,0 10,0 0)), MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0))))',0), 30600000)),
    (704, ST_SRID(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(3 5), POLYGON((0 0,10 0,10 10,0 10,0 0)), MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0))))',0), 30700000)),
    (705, ST_SRID(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(3 5), POLYGON((0 0,10 0,10 10,0 10,0 0)), MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(4 4,4 6,6 6,6 4, 4 4)),((0 0,-2 -2,0 -2, 0 0))))',0), 0));
--#
-- source: suite/gis/t/wkt_geometry_representation.test:141
SELECT ST_ASTEXT(g) FROM gis_point
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:145
SELECT ST_ASTEXT(g) FROM gis_linestring
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:149
SELECT ST_ASTEXT(g) FROM gis_polygon
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:153
SELECT ST_ASTEXT(g) FROM gis_multi_point
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:157
SELECT ST_ASTEXT(g) FROM gis_multi_linestring
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:161
SELECT ST_ASTEXT(g) FROM gis_multi_polygon
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:165
SELECT ST_ASTEXT(g) FROM gis_geometrycollection
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:174
SELECT ST_ASTEXT(g, 'axis-order=lat-long') FROM gis_point
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:178
SELECT ST_ASTEXT(g, 'axis-order=lat-long') FROM gis_linestring ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:181
SELECT ST_ASTEXT(g, 'axis-order=lat-long') FROM gis_polygon
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:185
SELECT ST_ASTEXT(g, 'axis-order=lat-long') FROM gis_multi_point ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:188
SELECT ST_ASTEXT(g, 'axis-order=lat-long') FROM gis_multi_linestring ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:191
SELECT ST_ASTEXT(g, 'axis-order=lat-long') FROM gis_multi_polygon ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:194
SELECT ST_ASTEXT(g, 'axis-order=lat-long') FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:202
SELECT ST_ASTEXT(g, 'axis-order=long-lat') FROM gis_point
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:206
SELECT ST_ASTEXT(g, 'axis-order=long-lat') FROM gis_linestring ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:209
SELECT ST_ASTEXT(g, 'axis-order=long-lat') FROM gis_polygon
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:213
SELECT ST_ASTEXT(g, 'axis-order=long-lat') FROM gis_multi_point ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:216
SELECT ST_ASTEXT(g, 'axis-order=long-lat') FROM gis_multi_linestring ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:219
SELECT ST_ASTEXT(g, 'axis-order=long-lat') FROM gis_multi_polygon ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:222
SELECT ST_ASTEXT(g, 'axis-order=long-lat') FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:230
SELECT ST_ASTEXT(g, 'axis-order=srid-defined') FROM gis_point
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:234
SELECT ST_ASTEXT(g, 'axis-order=srid-defined') FROM gis_linestring ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:237
SELECT ST_ASTEXT(g, 'axis-order=srid-defined') FROM gis_polygon ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:240
SELECT ST_ASTEXT(g, 'axis-order=srid-defined') FROM gis_multi_point ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:243
SELECT ST_ASTEXT(g, 'axis-order=srid-defined') FROM gis_multi_linestring ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:246
SELECT ST_ASTEXT(g, 'axis-order=srid-defined') FROM gis_multi_polygon ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:249
SELECT ST_ASTEXT(g, 'axis-order=srid-defined') FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:257
SELECT ST_ASTEXT(g, '') FROM gis_point
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:261
SELECT ST_ASTEXT(g, '') FROM gis_linestring
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:265
SELECT ST_ASTEXT(g, '') FROM gis_polygon
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:269
SELECT ST_ASTEXT(g, '') FROM gis_multi_point
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:273
SELECT ST_ASTEXT(g, '') FROM gis_multi_linestring
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:277
SELECT ST_ASTEXT(g, '') FROM gis_multi_polygon
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:281
SELECT ST_ASTEXT(g, '') FROM gis_geometrycollection
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:290
SELECT ST_ASTEXT(g, 'aXIs-oRDer=sriD-dEFineD') FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:293
SELECT ST_ASTEXT(g, '   aXIs-oRDer=sriD-dEFineD    ') FROM gis_geometrycollection ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:296
SELECT ST_ASTEXT(g, '       ') FROM gis_geometrycollection
 ORDER BY fid;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:306
SELECT ST_ASTEXT(g, 'axis-order srid-defined') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:308
SELECT ST_ASTEXT(g, '=axis-order srid-defined') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:310
SELECT ST_ASWKT(g, 'axis-order=srid-defined, axis-order=lat-long') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:316
SELECT ST_ASTEXT(g, 'axis-order=srid-defined, axis-order2=lat-long') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:321
SELECT ST_ASTEXT(g, 'axis-order=invalid-option') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:326
SELECT ST_ASTEXT(g, 'axis-order=long-lat', POINT(2, 4)) FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:331
SELECT ST_ASTEXT(POINT(4, 2), 'axis-order=test,=long-lathello,=test');
--#
-- source: suite/gis/t/wkt_geometry_representation.test:334
SELECT ST_ASTEXT(POINT(4, 2), 'axis-order=long-lat=, axis-order=lat-long');
--#
-- source: suite/gis/t/wkt_geometry_representation.test:339
SELECT ST_ASTEXT(g, 'invalid_option=invalid-value') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:342
SELECT ST_ASWKT(g, 'axis-order=invalid-option') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/wkt_geometry_representation.test:345
SELECT ST_ASWKT(ST_POINTFROMTEXT('POINT(4 2)', 0));
--#
-- source: suite/gis/t/wkt_geometry_representation.test:350
SELECT ST_ASTEXT(NULL, 'axis-order=srid-defined');
--#
-- source: suite/gis/t/wkt_geometry_representation.test:351
SELECT ST_ASTEXT(POINT(0, 0), NULL);
--#
-- source: suite/gis/t/wkt_geometry_representation.test:352
SELECT ST_ASTEXT(NULL, NULL);
--#
-- source: suite/group_replication/t/comp_gr_elect_prefers_most_updated.test:53
SELECT * FROM performance_schema.global_status WHERE VARIABLE_NAME LIKE '%most_uptodate%';
--#
-- source: suite/group_replication/t/comp_gr_flow_control_stats_metrics.test:48
SELECT * FROM performance_schema.global_status WHERE VARIABLE_NAME LIKE 'Gr\_flow\_control%';
--#
-- source: suite/group_replication/t/gr_DML_error.test:16
CREATE TABLE t1(c1 INT PRIMARY KEY) ENGINE=innodb;
--#
-- source: suite/group_replication/t/gr_DML_error.test:17
CREATE TABLE t2(c1 INT PRIMARY KEY) ENGINE=innodb;
--#
-- source: suite/group_replication/t/gr_DML_error.test:43
INSERT INTO t1 SELECT 1 UNION SELECT 2;
--#
-- source: suite/group_replication/t/gr_DML_error.test:52
INSERT INTO t1 SELECT 3 UNION SELECT 2;
--#
-- source: suite/group_replication/t/gr_DML_error.test:67
UPDATE t1 SET c1=4;
--#
-- source: suite/group_replication/t/gr_DML_error.test:78
UPDATE t1, t2 SET t1.c1= 5, t2.c1=5;
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_error.test:46
CREATE TABLE t1 (a INT NOT NULL AUTO_INCREMENT PRIMARY KEY , b INT);
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_error.test:86
INSERT INTO test.t1 (b) VALUES (0);
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_error.test:112
INSERT INTO test.t1 (b) VALUES (1);
--#
-- source: suite/group_replication/t/gr_abort_query_on_plugin_recovery.test:36
CREATE TABLE test.t1 (a INT NOT NULL AUTO_INCREMENT PRIMARY KEY , b INT);
--#
-- source: suite/group_replication/t/gr_acf_basic.test:59
CREATE TABLE test.t1 (c1 INT NOT NULL PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_acf_enable_disable_on_secondaries.test:37
SELECT asynchronous_connection_failover_reset();
--#
-- source: suite/group_replication/t/gr_acf_enable_disable_on_secondaries.test:40
SELECT asynchronous_connection_failover_add_source('ch1', '127.0.0.1', 3306, '', 50);
--#
-- source: suite/group_replication/t/gr_acf_enable_disable_on_secondaries.test:43
SELECT asynchronous_connection_failover_delete_source('ch1', '127.0.0.1', 3306, '');
--#
-- source: suite/group_replication/t/gr_acf_enable_disable_on_secondaries.test:46
SELECT asynchronous_connection_failover_add_managed('ch1', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa','127.0.0.1', 3306, '', 80, 60);
--#
-- source: suite/group_replication/t/gr_acf_enable_disable_on_secondaries.test:49
SELECT asynchronous_connection_failover_delete_managed('ch1', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa');
--#
-- source: suite/group_replication/t/gr_acf_receive_channel_status_autocommit_off.test:46
"GLOBAL.autocommit"
];
--#
-- source: suite/group_replication/t/gr_acf_receiver_clone_on_rejoin.test:83
SELECT asynchronous_connection_failover_add_managed('ch1', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '10.0.0.2', 3306, '', 80, 70);
--#
-- source: suite/group_replication/t/gr_acf_receiver_clone_on_rejoin.test:298
SELECT asynchronous_connection_failover_add_source('ch1', '10.0.0.1', 3307, '', 50);
--#
-- source: suite/group_replication/t/gr_acf_receiver_member_join.test:32
SELECT asynchronous_connection_failover_add_source('ch1', '10.0.0.1', 3306, '', 50);
--#
-- source: suite/group_replication/t/gr_acf_receiver_member_join.test:33
SELECT asynchronous_connection_failover_add_managed('ch1', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '10.0.0.2', 3306, '', 90, 70);
--#
-- source: suite/group_replication/t/gr_acf_receiver_member_join.test:59
SELECT * FROM performance_schema.replication_asynchronous_connection_failover;
--#
-- source: suite/group_replication/t/gr_acf_receiver_member_join.test:61
SELECT * FROM performance_schema.replication_asynchronous_connection_failover_managed;
--#
-- source: suite/group_replication/t/gr_acf_receiver_member_join.test:63
SELECT * FROM performance_schema.replication_group_configuration_version WHERE name LIKE 'replication_asynchronous_connection_failover%';
--#
-- source: suite/group_replication/t/gr_acf_receiver_member_join.test:74
SELECT group_replication_disable_member_action("mysql_start_failover_channels_if_primary", "AFTER_PRIMARY_ELECTION");
--#
-- source: suite/group_replication/t/gr_acf_receiver_member_join.test:121
SELECT asynchronous_connection_failover_add_source('ch9', '10.0.0.19', 3306, '', 50);
--#
-- source: suite/group_replication/t/gr_acf_receiver_member_join.test:122
SELECT asynchronous_connection_failover_add_source('ch9', '10.0.0.20', 3306, '', 50);
--#
-- source: suite/group_replication/t/gr_acf_receiver_member_join.test:123
SELECT asynchronous_connection_failover_add_managed('ch9', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '10.0.0.29', 3306, '', 90, 70);
--#
-- source: suite/group_replication/t/gr_acf_receiver_mpm_to_spm.test:108
SELECT asynchronous_connection_failover_add_source('ch1', '10.0.0.2', 3306, '', 50);
--#
-- source: suite/group_replication/t/gr_acf_receiver_mpm_to_spm.test:119
SELECT * FROM performance_schema.replication_group_configuration_version WHERE name LIKE 'replication_asynchronous_connection_failover';
--#
-- source: suite/group_replication/t/gr_acf_receiver_network_partition.test:70
CREATE TABLE pid_table(pid_no INT);
--#
-- source: suite/group_replication/t/gr_acf_receiver_network_partition.test:75
DROP TABLE pid_table;
--#
-- source: suite/group_replication/t/gr_acf_receiver_spm_to_mpm.test:143
SELECT group_replication_switch_to_multi_primary_mode();
--#
-- source: suite/group_replication/t/gr_acf_source_unmanaged_and_group_member.test:83
SELECT * FROM performance_schema.replication_asynchronous_connection_failover ORDER BY weight DESC;
--#
-- source: suite/group_replication/t/gr_addmember_during_dml.test:46
CREATE TABLE test.t1 ( a int primary key);
--#
-- source: suite/group_replication/t/gr_addmember_insert_on_donor.test:23
CREATE TABLE test.t1 (a int primary key);
--#
-- source: suite/group_replication/t/gr_applier_error.test:28
CREATE TABLE t1(i INT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_applier_privileged_user.test:34
CREATE TABLE db1.t1 (c1 INT NOT NULL PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_applier_thread_error_detection.test:95
DELETE FROM t1 WHERE c1=1;
--#
-- source: suite/group_replication/t/gr_async_channel_transaction_retry.test:54
CREATE TABLE t1(c1 INT PRIMARY KEY, c2 INT, INDEX(c2)) ENGINE = InnoDB;
--#
-- source: suite/group_replication/t/gr_async_channel_transaction_retry.test:55
INSERT INTO t1 VALUES
    (1, NULL),
    (2, 2),
    (3, NULL),
    (4, 4),
    (5, NULL),
    (6, 6);
--#
-- source: suite/group_replication/t/gr_async_channel_transaction_retry.test:76
INSERT INTO t1 VALUES(13, 13);
--#
-- source: suite/group_replication/t/gr_auto_increment_start_stop_parallel.test:29
CREATE TABLE t1 (c1 INT NOT NULL PRIMARY KEY AUTO_INCREMENT) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_autoincrement_parallel_insert.test:18
CREATE TABLE t1 (a INT AUTO_INCREMENT, PRIMARY KEY (a)) engine=innodb;
--#
-- source: suite/group_replication/t/gr_autorejoin_error_during_rejoin.test:87
UPDATE t1 SET a=1 WHERE a=0;
--#
-- source: suite/group_replication/t/gr_autorejoin_member_expel_rejoin_parallel_group_mode_change.test:119
SELECT group_replication_switch_to_single_primary_mode();
--#
-- source: suite/group_replication/t/gr_autorejoin_option.test:185
SELECT * FROM performance_schema.global_status WHERE VARIABLE_NAME LIKE 'Gr\_data\_messages\_sent\_%' OR VARIABLE_NAME LIKE 'Gr\_transactions\_consistency\_%';
--#
-- source: suite/group_replication/t/gr_autorejoin_while_applier_locked.test:47
CREATE TABLE t1 (c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY, c2 INT);
--#
-- source: suite/group_replication/t/gr_autorejoin_while_applier_locked.test:92
CREATE TABLE pid_table(pid_no INT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_autorejoin_while_applier_locked.test:127
INSERT INTO test.t1 VALUES (1, 1);
--#
-- source: suite/group_replication/t/gr_autorejoin_while_applier_locked.test:128
INSERT INTO test.t1 VALUES (2, 1);
--#
-- source: suite/group_replication/t/gr_binlog_replay_to_group.test:43
UPDATE t1 SET c1=2 WHERE c1=0;
--#
-- source: suite/group_replication/t/gr_blob.test:32
DROP TABLE IF EXISTS test.t2;
--#
-- source: suite/group_replication/t/gr_blob.test:45
INSERT INTO test.t1 VALUES (NULL, NULL);
--#
-- source: suite/group_replication/t/gr_blob.test:46
INSERT INTO test.t1 VALUES (NULL, repeat('a',1*1024));
--#
-- source: suite/group_replication/t/gr_blob.test:47
INSERT INTO test.t1 VALUES (NULL, repeat('b',16*1024));
--#
-- source: suite/group_replication/t/gr_blob.test:52
SELECT LENGTH(data) FROM test.t1 WHERE c1 = 1;
--#
-- source: suite/group_replication/t/gr_blob.test:53
SELECT LENGTH(data) FROM test.t1 WHERE c1 = 8;
--#
-- source: suite/group_replication/t/gr_blob.test:54
SELECT LENGTH(data) FROM test.t1 WHERE c1 = 15;
--#
-- source: suite/group_replication/t/gr_blob.test:68
UPDATE test.t1 set data=repeat('a',18*1024) where c1 = 1;
--#
-- source: suite/group_replication/t/gr_blob.test:69
UPDATE t1 set data=repeat('c',17*1024) where c1 = 8;
--#
-- source: suite/group_replication/t/gr_blob.test:130
INSERT INTO test.t2 VALUES(1,@b1,111,@d1);
--#
-- source: suite/group_replication/t/gr_blob.test:131
INSERT INTO test.t2 VALUES(2,@b2,222,@d2);
--#
-- source: suite/group_replication/t/gr_blob.test:136
SELECT c1, LENGTH(c2), SUBSTR(c2,1+2*900,2), LENGTH(c4), SUBSTR(c4,1+3*900,3)
FROM test.t2 WHERE c1=1;
--#
-- source: suite/group_replication/t/gr_blob.test:138
SELECT c1, LENGTH(c2), SUBSTR(c2,1+2*900,2), LENGTH(c4), SUBSTR(c4,1+3*900,3)
FROM test.t2 WHERE c1=2;
--#
-- source: suite/group_replication/t/gr_blob.test:155
UPDATE test.t2 SET c2=@b2, c4=@d2 WHERE c1=1;
--#
-- source: suite/group_replication/t/gr_blob.test:156
UPDATE test.t2 SET c2=@b1, c4=@d1 WHERE c1=2;
--#
-- source: suite/group_replication/t/gr_certification_data_gc_psi_memory.test:31
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE 'memory/group_rpl/certification_data_gc';
--#
-- source: suite/group_replication/t/gr_certification_data_gc_psi_memory.test:35
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/certification_data_gc';
--#
-- source: suite/group_replication/t/gr_certification_data_gc_psi_memory.test:66
SELECT EVENT_NAME, CURRENT_NUMBER_OF_BYTES_USED FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/certification_data_gc';
--#
-- source: suite/group_replication/t/gr_certification_data_psi_memory.test:34
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE 'memory/group_rpl/certification_data';
--#
-- source: suite/group_replication/t/gr_certification_data_psi_memory.test:38
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/certification_data';
--#
-- source: suite/group_replication/t/gr_certification_data_psi_memory.test:96
SELECT EVENT_NAME, CURRENT_NUMBER_OF_BYTES_USED FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/certification_data';
--#
-- source: suite/group_replication/t/gr_certification_info_psi_memory.test:32
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE 'memory/group_rpl/certification_info';
--#
-- source: suite/group_replication/t/gr_certification_info_psi_memory.test:36
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/certification_info';
--#
-- source: suite/group_replication/t/gr_certification_info_psi_memory.test:83
SELECT EVENT_NAME, CURRENT_NUMBER_OF_BYTES_USED FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/certification_info';
--#
-- source: suite/group_replication/t/gr_certifier_garbage_collection.test:83
UPDATE t1 SET c1=2 WHERE c1=1;
--#
-- source: suite/group_replication/t/gr_certifier_garbage_collection.test:175
UPDATE t1 SET c1=3 WHERE c1=2;
--#
-- source: suite/group_replication/t/gr_certifier_garbage_collection2.test:55
UPDATE t1 SET b=10 WHERE a=1;
--#
-- source: suite/group_replication/t/gr_certifier_garbage_collection2.test:73
UPDATE t1 SET b=20 WHERE a=1;
--#
-- source: suite/group_replication/t/gr_certifier_garbage_collection_counter_overflow.test:47
CREATE TABLE t1 (c1 INT NOT NULL PRIMARY KEY, c2 INT UNIQUE KEY NOT NULL, c3 INT UNIQUE KEY NOT NULL);
--#
-- source: suite/group_replication/t/gr_certifier_garbage_collection_counter_overflow.test:105
INSERT INTO t1 VALUES (1001, 1001, 1001);
--#
-- source: suite/group_replication/t/gr_check_count_tx_remote_applier_queue_2.test:39
CREATE TABLE test.t1 (c1 INT NOT NULL PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_check_count_tx_remote_applier_queue_2.test:84
INSERT INTO test.t1 VALUES (2);
--#
-- source: suite/group_replication/t/gr_check_stage_values_correctness.test:25
CREATE TABLE test.t1 (a INT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_check_stage_values_correctness.test:73
INSERT INTO test.t1 values (1);
--#
-- source: suite/group_replication/t/gr_clone_applier_stop.test:198
INSERT INTO t1 values (6);
--#
-- source: suite/group_replication/t/gr_clone_integration_basics.test:94
CREATE TABLE t2 (c1 INT NOT NULL PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_collations_key_conflict.test:21
CREATE TABLE t1 (
  u_str VARCHAR(32) NOT NULL,
  value VARCHAR(32) NOT NULL,
  PRIMARY KEY (u_str)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/group_replication/t/gr_columns_partition_tables.test:44
INSERT INTO t1 VALUES (05, 2);
--#
-- source: suite/group_replication/t/gr_columns_partition_tables.test:47
INSERT INTO t1 VALUES (10, 5);
--#
-- source: suite/group_replication/t/gr_columns_partition_tables.test:50
INSERT INTO t1 VALUES (03, 1);
--#
-- source: suite/group_replication/t/gr_columns_partition_tables.test:53
INSERT INTO t1 VALUES (100, 50);
--#
-- source: suite/group_replication/t/gr_columns_partition_tables.test:59
INSERT INTO t2 VALUES (1, 'ab');
--#
-- source: suite/group_replication/t/gr_columns_partition_tables.test:62
INSERT INTO t2 VALUES (2, 'ab');
--#
-- source: suite/group_replication/t/gr_columns_partition_tables.test:65
INSERT INTO t2 VALUES (1, 'cc');
--#
-- source: suite/group_replication/t/gr_columns_partition_tables.test:74
INSERT INTO t1 VALUES (11, 5);
--#
-- source: suite/group_replication/t/gr_columns_partition_tables.test:76
DELETE FROM t1 WHERE c1= 5;
--#
-- source: suite/group_replication/t/gr_columns_partition_tables.test:78
DELETE FROM t2 WHERE c2= 'ab';
--#
-- source: suite/group_replication/t/gr_columns_partition_tables.test:81
INSERT INTO t2 VALUES (2, 'cd');
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:21
CREATE TABLE t1 (i INT, s VARCHAR(16), PRIMARY KEY (i));
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:23
INSERT INTO t1 VALUES (2, "");
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:24
INSERT INTO t1 VALUES (3, "5");
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:25
INSERT INTO t1 VALUES (4, "5.7");
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:26
INSERT INTO t1 VALUES (5, "5.7.14a");
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:27
INSERT INTO t1 VALUES (6, "5.7.13");
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:28
INSERT INTO t1 VALUES (7, "99.99.99");
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:104
SELECT group_replication_get_communication_protocol(1);
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:107
SELECT group_replication_get_communication_protocol(1.1);
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:110
SELECT group_replication_get_communication_protocol("hehe");
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:113
SELECT group_replication_get_communication_protocol(NULL);
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:118
SELECT group_replication_set_communication_protocol();
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:121
SELECT group_replication_set_communication_protocol(NULL);
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:124
SELECT group_replication_set_communication_protocol(1);
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:127
SELECT group_replication_set_communication_protocol(5.7);
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:130
SELECT group_replication_set_communication_protocol("");
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:133
SELECT group_replication_set_communication_protocol(" ");
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:136
SELECT group_replication_set_communication_protocol("5");
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:139
SELECT group_replication_set_communication_protocol("5.7");
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:142
SELECT group_replication_set_communication_protocol("5.7.14a");
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:148
SELECT group_replication_set_communication_protocol("5.7.13");
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:152
SELECT group_replication_set_communication_protocol("99.99.99");
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:158
SELECT group_replication_set_communication_protocol(s) FROM test.t1 WHERE i=1;
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:162
SELECT group_replication_set_communication_protocol(s) FROM test.t1 WHERE i=2;
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:166
SELECT group_replication_set_communication_protocol(s) FROM test.t1 WHERE i=3;
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:170
SELECT group_replication_set_communication_protocol(s) FROM test.t1 WHERE i=4;
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:174
SELECT group_replication_set_communication_protocol(s) FROM test.t1 WHERE i=5;
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:179
SELECT group_replication_set_communication_protocol(s) FROM test.t1 WHERE i=6;
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:184
SELECT group_replication_set_communication_protocol(s) FROM test.t1 WHERE i=7;
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:205
SELECT group_replication_get_communication_protocol();
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:208
SELECT group_replication_set_communication_protocol("5.7.14");
--#
-- source: suite/group_replication/t/gr_communication_protocol_adapt_on_join.test:35
SELECT group_replication_set_communication_protocol("8.0.14");
--#
-- source: suite/group_replication/t/gr_compare_control_metrics.test:147
INSERT INTO test.t1 values(1);
--#
-- source: suite/group_replication/t/gr_compare_control_metrics.test:158
SELECT VARIABLE_VALUE FROM performance_schema.global_status WHERE VARIABLE_NAME="Gr_last_consensus_end_timestamp";
--#
-- source: suite/group_replication/t/gr_compare_control_metrics.test:258
CREATE TABLE test.t1(num int PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_compare_control_metrics.test:313
INSERT INTO t1 VALUES (10002);
--#
-- source: suite/group_replication/t/gr_compare_control_metrics.test:336
INSERT INTO t1 VALUES (10001);
--#
-- source: suite/group_replication/t/gr_compression_options.test:131
CREATE TABLE t1 (c1 INT NOT NULL PRIMARY KEY, c2 LONGBLOB) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_concurrent_events_insert_with_select.test:17
CREATE TABLE IF NOT EXISTS t1 (a INT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_concurrent_select_group_communication_information.test:57
SELECT write_consensus_leaders_preferred FROM performance_schema.replication_group_communication_information;
--#
-- source: suite/group_replication/t/gr_concurrent_select_group_configuration_version.test:56
SELECT version FROM performance_schema.replication_group_configuration_version WHERE name = 'replication_group_member_actions';
--#
-- source: suite/group_replication/t/gr_concurrent_select_group_member_actions.test:56
SELECT enabled FROM performance_schema.replication_group_member_actions WHERE name = 'mysql_disable_super_read_only_if_primary';
--#
-- source: suite/group_replication/t/gr_concurrent_ticket_pop_with_channel_2.test:66
CREATE TABLE t1 (c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_consistent_members_that_must_prepare_transaction_psi_memory.test:41
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE 'memory/group_rpl/consistent_members_that_must_prepare_transaction';
--#
-- source: suite/group_replication/t/gr_consistent_members_that_must_prepare_transaction_psi_memory.test:46
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/consistent_members_that_must_prepare_transaction';
--#
-- source: suite/group_replication/t/gr_consistent_reads_before_and_after_async_channel.test:42
CREATE TABLE t2(c1 INT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_consistent_reads_member_state.test:90
SELECT COUNT(*) AS count FROM t1;
--#
-- source: suite/group_replication/t/gr_consistent_reads_member_unreachable.test:38
SELECT @@GLOBAL.group_replication_member_expel_timeout;
--#
-- source: suite/group_replication/t/gr_consistent_statement_hold_show.test:31
CREATE PROCEDURE procedure1()
     BEGIN
     end$$
delimiter ;$$

CREATE FUNCTION function1() RETURNS INT RETURN (SELECT COUNT(*) FROM t1);

delimiter;
--#
-- source: suite/group_replication/t/gr_consistent_transactions_delayed_view_change_psi_memory.test:99
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE 'memory/group_rpl/consistent_transactions_delayed_view_change';
--#
-- source: suite/group_replication/t/gr_consistent_transactions_delayed_view_change_psi_memory.test:104
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/consistent_transactions_delayed_view_change';
--#
-- source: suite/group_replication/t/gr_consistent_transactions_prepared_psi_memory.test:70
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE 'memory/group_rpl/consistent_transactions_prepared';
--#
-- source: suite/group_replication/t/gr_consistent_transactions_prepared_psi_memory.test:75
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/consistent_transactions_prepared';
--#
-- source: suite/group_replication/t/gr_consistent_transactions_prepared_psi_memory.test:87
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE 'memory/group_rpl/consistent_transactions_waiting';
--#
-- source: suite/group_replication/t/gr_consistent_transactions_prepared_psi_memory.test:92
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/consistent_transactions_waiting';
--#
-- source: suite/group_replication/t/gr_consistent_transactions_psi_memory.test:39
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE 'memory/group_rpl/consistent_transactions';
--#
-- source: suite/group_replication/t/gr_consistent_transactions_psi_memory.test:44
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/consistent_transactions';
--#
-- source: suite/group_replication/t/gr_core_replication_commands.test:120
CREATE TABLE test.t2 ( a int primary key);
--#
-- source: suite/group_replication/t/gr_core_replication_commands.test:161
SELECT COUNT(*)=2 FROM performance_schema.replication_group_members where MEMBER_STATE="ONLINE";
--#
-- source: suite/group_replication/t/gr_crash_safe_master.test:48
CREATE TABLE t1(i INT, a LONGBLOB, PRIMARY KEY(i)) ENGINE=INNODB;
--#
-- source: suite/group_replication/t/gr_crash_safe_master.test:111
CREATE TABLE temp (i INT PRIMARY KEY) engine=INNODB;
--#
-- source: suite/group_replication/t/gr_crash_safe_master.test:116
INSERT INTO temp VALUES (2);
--#
-- source: suite/group_replication/t/gr_crash_safe_master.test:210
CREATE TABLE t1(i INT AUTO_INCREMENT PRIMARY KEY, a LONGBLOB) ENGINE=INNODB;
--#
-- source: suite/group_replication/t/gr_crash_safe_master.test:219
INSERT INTO t1 (a) VALUES ( REPEAT('a',6144));
--#
-- source: suite/group_replication/t/gr_create_table_as_select_from_async_replication.test:56
CREATE TABLE t1 (c1 INT, c2 VARCHAR(80),PRIMARY KEY (c1));
--#
-- source: suite/group_replication/t/gr_create_table_as_select_from_async_replication.test:59
INSERT INTO t1 VALUES (1, 'aaaa');
--#
-- source: suite/group_replication/t/gr_crud_sql_service.test:23
CREATE TABLE t5(i INT PRIMARY KEY NOT NULL);
--#
-- source: suite/group_replication/t/gr_ddl_no_autocommit.test:27
CREATE TABLE tt_1 (ddl_case INT, PRIMARY KEY(ddl_case)) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_ddl_no_autocommit.test:28
CREATE TABLE tt_2 (ddl_case INT, PRIMARY KEY(ddl_case)) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_ddl_no_autocommit.test:30
INSERT INTO tt_1(ddl_case) VALUES(0);
--#
-- source: suite/group_replication/t/gr_ddl_no_autocommit.test:31
INSERT INTO tt_2(ddl_case) VALUES(0);
--#
-- source: suite/group_replication/t/gr_ddl_no_autocommit.test:117
DROP TABLE tt_1;
--#
-- source: suite/group_replication/t/gr_ddl_no_autocommit.test:118
DROP TABLE tt_2;
--#
-- source: suite/group_replication/t/gr_dependent_ddl_dml_same_server.test:25
INSERT INTO t1 (a) VALUES (10),(20);
--#
-- source: suite/group_replication/t/gr_dependent_ddl_dml_same_server.test:34
INSERT INTO t1 (a) values (30);
--#
-- source: suite/group_replication/t/gr_dependent_ddl_dml_same_server.test:35
UPDATE t1 set a= 1 where a= 10;
--#
-- source: suite/group_replication/t/gr_dependent_ddl_dml_same_server.test:36
DELETE FROM t1 WHERE a= 20;
--#
-- source: suite/group_replication/t/gr_dependent_ddl_dml_same_server.test:37
UPDATE t1 set a= 3 where a= 30;
--#
-- source: suite/group_replication/t/gr_dependent_ddl_dml_same_server.test:43
ALTER TABLE t1 add column b varchar(10) DEFAULT 'empty';
--#
-- source: suite/group_replication/t/gr_dependent_ddl_dml_same_server.test:59
INSERT INTO t1 (a,b) values (2, 'two');
--#
-- source: suite/group_replication/t/gr_dependent_ddl_dml_same_server.test:60
UPDATE t1 set b= 'one' WHERE a= 1;
--#
-- source: suite/group_replication/t/gr_dependent_ddl_dml_same_server.test:61
UPDATE t1 set b= 'three' WHERE a=3;
--#
-- source: suite/group_replication/t/gr_disallow_filters.test:61
SELECT COUNT(*) FROM performance_schema.replication_applier_global_filters;
--#
-- source: suite/group_replication/t/gr_disallow_filters.test:62
SELECT FILTER_NAME, FILTER_RULE, CONFIGURED_BY FROM performance_schema.replication_applier_global_filters;
--#
-- source: suite/group_replication/t/gr_disallow_filters.test:72
SELECT COUNT(*) FROM performance_schema.replication_applier_filters;
--#
-- source: suite/group_replication/t/gr_disallow_filters.test:73
SELECT CHANNEL_NAME, FILTER_NAME, FILTER_RULE, CONFIGURED_BY, COUNTER FROM performance_schema.replication_applier_filters;
--#
-- source: suite/group_replication/t/gr_disallow_filters.test:112
CREATE TABLE tab1 (a INT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_disallow_filters.test:113
CREATE TABLE itab1 (a INT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_disallow_filters.test:114
CREATE TABLE igtab1 (a INT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_disallow_filters.test:132
SELECT SCHEMA_NAME FROM INFORMATION_SCHEMA.SCHEMATA WHERE SCHEMA_NAME IN ('test', 'db1', 'db2', 'global_db') ORDER BY 1;
--#
-- source: suite/group_replication/t/gr_disallow_filters.test:135
SELECT CONCAT(TABLE_SCHEMA,'.',TABLE_NAME) AS TABNAME FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA IN ('test', 'db1', 'db2', 'global_db') ORDER BY 1;
--#
-- source: suite/group_replication/t/gr_disregard_nonunique_key.test:45
CREATE TABLE t1 (c1 INT PRIMARY KEY, c2 INT, KEY `c2` (`c2`));
--#
-- source: suite/group_replication/t/gr_error_on_transaction_prepare_message.test:131
Failed to decode Group Replication message: Transaction_prepared_message.
The Applier process of Group Replication found an error and was requested to stop:
Fatal error during execution on the Applier process of Group Replication. The server will now leave the group.
Due to a plugin error, some transactions were unable to be certified and will now rollback.
The server was automatically set into read only mode after an error was detected.
The server was automatically set into offline mode after an error was detected.
Error while waiting for conflict detection procedure to finish on session
Skipping leave operation: concurrent attempt to leave the group is on-going.
Replica SQL for channel 'group_replication_applier': Worker . failed executing transaction
Run function 'before_commit' in plugin 'group_replication' failed
.* The replica coordinator and worker threads are stopped, possibly leaving data in inconsistent state. *
Error on transaction .* while waiting for being prepared on all group members *
;
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_applier_error.test:103
DELETE FROM t1 WHERE a = 1;
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_applier_error.test:160
DELETE FROM t1 WHERE a = 2;
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_recovery_offline_mode.test:95
SELECT * FROM performance_schema.global_variable_attributes;
--#
-- source: suite/group_replication/t/gr_filter_crash.test:24
CREATE TABLE t1(c1 INT NOT NULL PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_force_member_expel.test:101
CREATE TABLE te (c1 INT NOT NULL PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_force_members_parallel_with_pfs.test:98
SELECT PROTOCOL_VERSION FROM performance_schema.replication_group_communication_information;
--#
-- source: suite/group_replication/t/gr_foreign_checks_disabled.test:35
CREATE TABLE child_table (c1 INT PRIMARY KEY,
                          FOREIGN KEY (c1) REFERENCES parent_table(c1));
--#
-- source: suite/group_replication/t/gr_foreign_checks_disabled.test:42
INSERT INTO child_table VALUES(1);
--#
-- source: suite/group_replication/t/gr_foreign_checks_disabled.test:46
CREATE TABLE parent_table (c1 INT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_foreign_checks_disabled.test:52
INSERT INTO child_table VALUES(2);
--#
-- source: suite/group_replication/t/gr_foreign_checks_disabled.test:63
INSERT INTO child_table VALUES(3);
--#
-- source: suite/group_replication/t/gr_foreign_checks_disabled.test:68
INSERT INTO parent_table VALUES(3);
--#
-- source: suite/group_replication/t/gr_foreign_checks_disabled.test:73
DROP TABLE child_table;
--#
-- source: suite/group_replication/t/gr_foreign_checks_disabled.test:74
DROP TABLE parent_table;
--#
-- source: suite/group_replication/t/gr_foreign_key_conflict.test:35
CREATE TABLE t2 (c2 INT PRIMARY KEY, FOREIGN KEY (c2) REFERENCES t1(c1));
--#
-- source: suite/group_replication/t/gr_foreign_key_on_referenced_unique_key_conflict.test:40
CREATE TABLE t1 (c1 INT PRIMARY KEY, c2 INT, UNIQUE KEY(c2));
--#
-- source: suite/group_replication/t/gr_foreign_key_on_referenced_unique_key_conflict.test:41
CREATE TABLE t2 (x1 INT PRIMARY KEY, x2 INT, FOREIGN KEY (x2) REFERENCES t1(c2));
--#
-- source: suite/group_replication/t/gr_foreign_key_on_referenced_unique_key_conflict.test:68
INSERT INTO t1 VALUES (2,2);
--#
-- source: suite/group_replication/t/gr_foreign_key_on_unique_key.test:48
CREATE TABLE t1 (c1 INT PRIMARY KEY, c2 INT UNIQUE KEY NOT NULL);
--#
-- source: suite/group_replication/t/gr_foreign_key_on_unique_key.test:49
CREATE TABLE t2 (c1 INT PRIMARY KEY, c2 INT, FOREIGN KEY (c2) REFERENCES t1(c2));
--#
-- source: suite/group_replication/t/gr_foreign_key_on_unique_key.test:51
INSERT INTO t1 VALUES(2, 2);
--#
-- source: suite/group_replication/t/gr_foreign_key_on_unique_key.test:138
CREATE TABLE t1 (a INT,b INT UNIQUE NOT NULL, PRIMARY KEY(a));
--#
-- source: suite/group_replication/t/gr_foreign_key_on_unique_key.test:140
CREATE TABLE t2 (c1 INT PRIMARY KEY,c2 INT,FOREIGN KEY(c2) REFERENCES t1(b));
--#
-- source: suite/group_replication/t/gr_foreign_key_on_unique_key.test:147
INSERT INTO t1 VALUES(11,1);
--#
-- source: suite/group_replication/t/gr_foreign_key_on_unique_key.test:149
INSERT INTO t1 VALUES(12,2);
--#
-- source: suite/group_replication/t/gr_foreign_key_on_unique_key.test:151
INSERT INTO t2 VALUES(31,1);
--#
-- source: suite/group_replication/t/gr_foreign_key_on_unique_key.test:153
INSERT INTO t2 VALUES(32,2);
--#
-- source: suite/group_replication/t/gr_foreign_key_on_unique_key.test:155
UPDATE t2 SET c1=21 WHERE c2=1;
--#
-- source: suite/group_replication/t/gr_foreign_key_on_unique_key.test:157
DELETE FROM t2 WHERE c2=2;
--#
-- source: suite/group_replication/t/gr_foreign_key_on_unique_key.test:159
DELETE FROM t1 WHERE b=2;
--#
-- source: suite/group_replication/t/gr_foreign_key_on_unique_key.test:161
DELETE FROM t2 WHERE c1=21;
--#
-- source: suite/group_replication/t/gr_foreign_key_unique_conflict.test:24
CREATE TABLE t1 (c1 INT UNIQUE KEY NOT NULL);
--#
-- source: suite/group_replication/t/gr_foreign_key_unique_conflict.test:25
CREATE TABLE t2 (c2 INT UNIQUE KEY NOT NULL, FOREIGN KEY (c2) REFERENCES t1(c1));
--#
-- source: suite/group_replication/t/gr_gcs_message_data_psi_memory.test:36
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE 'memory/group_rpl/Gcs_message_data::m_buffer';
--#
-- source: suite/group_replication/t/gr_gcs_message_data_psi_memory.test:40
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/Gcs_message_data::m_buffer';
--#
-- source: suite/group_replication/t/gr_gcs_message_data_psi_memory.test:53
CREATE TABLE t1(c1 INT NOT NULL PRIMARY KEY, c2 LONGBLOB) ENGINE=innodb;
--#
-- source: suite/group_replication/t/gr_gcs_message_data_psi_memory.test:61
INSERT INTO t1 VALUES (1, repeat('a',1024*1024));
--#
-- source: suite/group_replication/t/gr_gcs_message_data_psi_memory.test:112
SELECT EVENT_NAME, CURRENT_NUMBER_OF_BYTES_USED FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/Gcs_message_data::m_buffer';
--#
-- source: suite/group_replication/t/gr_gcs_psi_mutex_cond.test:64
SELECT * FROM performance_schema.setup_instruments WHERE (NAME LIKE "wait/synch/mutex/group_rpl/GCS_%" OR NAME LIKE "wait/synch/cond/group_rpl/GCS_%") ORDER BY NAME;
--#
-- source: suite/group_replication/t/gr_gcs_psi_mutex_cond.test:70
SELECT NAME FROM performance_schema.cond_instances WHERE NAME LIKE "wait/synch/cond/group_rpl/GCS_%" ORDER BY NAME;
--#
-- source: suite/group_replication/t/gr_gcs_psi_mutex_cond.test:76
SELECT NAME FROM performance_schema.mutex_instances WHERE NAME LIKE "wait/synch/mutex/group_rpl/GCS_%" ORDER BY NAME;
--#
-- source: suite/group_replication/t/gr_gcs_xcom_psi_memory.test:26
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE '%GCS_XCom::xcom_cache%';
--#
-- source: suite/group_replication/t/gr_gcs_xcom_psi_memory.test:30
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE '%GCS_XCom::xcom_cache%';
--#
-- source: suite/group_replication/t/gr_gcs_xcom_psi_memory.test:54
SELECT EVENT_NAME, CURRENT_NUMBER_OF_BYTES_USED FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE '%GCS_XCom::xcom_cache%';
--#
-- source: suite/group_replication/t/gr_generated_column.test:43
CREATE TABLE st1 (c1 INT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_generated_column.test:47
INSERT INTO st1(c1) VALUES(1);
--#
-- source: suite/group_replication/t/gr_generated_column.test:48
INSERT INTO st1(c1) VALUES(2);
--#
-- source: suite/group_replication/t/gr_generated_column.test:49
UPDATE st1 SET c1=3 WHERE c2=3;
--#
-- source: suite/group_replication/t/gr_generated_column.test:50
UPDATE st1 SET c1=4 WHERE c1=3;
--#
-- source: suite/group_replication/t/gr_generated_column.test:51
DELETE FROM st1 WHERE c2=5;
--#
-- source: suite/group_replication/t/gr_generated_column.test:64
CREATE TABLE st2 (c1 VARCHAR(10),c2 CHAR(2) GENERATED ALWAYS AS (SUBSTRING(c1, 1, 2)) STORED PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_generated_column.test:67
INSERT INTO st2(c1) VALUES("abcd");
--#
-- source: suite/group_replication/t/gr_generated_column.test:68
INSERT INTO st2(c1) VALUES("efgh");
--#
-- source: suite/group_replication/t/gr_generated_column.test:69
UPDATE st2 SET c1="abgh" WHERE c1='abcd';
--#
-- source: suite/group_replication/t/gr_generated_column.test:70
UPDATE st2 SET c1="cdgh" WHERE c2='ef';
--#
-- source: suite/group_replication/t/gr_generated_column.test:71
DELETE FROM st2 WHERE c2='cd';
--#
-- source: suite/group_replication/t/gr_generated_column.test:84
CREATE TABLE st3 (
	c1 INT AUTO_INCREMENT PRIMARY KEY,
	c2 VARCHAR(10) NOT NULL,
	c3 VARCHAR(10) NOT NULL,
	c4 VARCHAR(21) AS (CONCAT(c2,c3)) STORED UNIQUE
);
--#
-- source: suite/group_replication/t/gr_generated_column.test:92
INSERT INTO st3(c2,c3) VALUES('first','insert');
--#
-- source: suite/group_replication/t/gr_generated_column.test:93
INSERT INTO st3(c2,c3) VALUES('second','insert');
--#
-- source: suite/group_replication/t/gr_generated_column.test:97
INSERT INTO st3 (c2,c3) VALUES('first','insert');
--#
-- source: suite/group_replication/t/gr_generated_column.test:99
UPDATE st3 SET c3='update' WHERE c2='first';
--#
-- source: suite/group_replication/t/gr_generated_column.test:100
UPDATE st3 SET c3='update' WHERE c2='second';
--#
-- source: suite/group_replication/t/gr_generated_column.test:101
DELETE FROM st3 WHERE c2='first';
--#
-- source: suite/group_replication/t/gr_generated_column.test:102
DELETE FROM st3 WHERE c3='update';
--#
-- source: suite/group_replication/t/gr_generated_column.test:116
CREATE TABLE t1 (a INT,b INT GENERATED ALWAYS AS (a-10)STORED, PRIMARY KEY(b));
--#
-- source: suite/group_replication/t/gr_generated_column.test:117
CREATE TABLE st4 (c1 INT PRIMARY KEY,c2 INT GENERATED ALWAYS AS (c1%10)STORED,FOREIGN KEY(c2) REFERENCES t1(b));
--#
-- source: suite/group_replication/t/gr_generated_column.test:120
INSERT INTO t1(a) VALUES(11);
--#
-- source: suite/group_replication/t/gr_generated_column.test:121
INSERT INTO t1(a) VALUES(12);
--#
-- source: suite/group_replication/t/gr_generated_column.test:124
INSERT INTO st4(c1) VALUES(31);
--#
-- source: suite/group_replication/t/gr_generated_column.test:125
INSERT INTO st4(c1) VALUES(32);
--#
-- source: suite/group_replication/t/gr_generated_column.test:126
UPDATE st4 SET c1=21 WHERE c2=1;
--#
-- source: suite/group_replication/t/gr_generated_column.test:127
DELETE FROM st4 WHERE c2=2;
--#
-- source: suite/group_replication/t/gr_generated_column.test:128
DELETE FROM st4 WHERE c1=21;
--#
-- source: suite/group_replication/t/gr_generated_column.test:141
CREATE TABLE vt1 (c1 DATE PRIMARY KEY,c2 INT AS (year(c1)) VIRTUAL);
--#
-- source: suite/group_replication/t/gr_generated_column.test:144
INSERT INTO vt1(c1) VALUES('2008-09-02');
--#
-- source: suite/group_replication/t/gr_generated_column.test:145
INSERT INTO vt1(c1) VALUES('1998-06-17');
--#
-- source: suite/group_replication/t/gr_generated_column.test:146
UPDATE vt1 SET c1='2009-09-02' WHERE c2=2008;
--#
-- source: suite/group_replication/t/gr_generated_column.test:147
UPDATE vt1 SET c1='1999-06-17' WHERE c1='1998-06-17';
--#
-- source: suite/group_replication/t/gr_generated_column.test:148
DELETE FROM vt1 WHERE c1='2009-09-02';
--#
-- source: suite/group_replication/t/gr_generated_column.test:149
DELETE FROM vt1 WHERE c2=1999;
--#
-- source: suite/group_replication/t/gr_generated_column.test:162
CREATE TABLE vt2 (c1 TEXT,PRIMARY KEY(c1(20)),c2 TEXT GENERATED ALWAYS AS (SUBSTRING(c1, 1, 2)) VIRTUAL ,UNIQUE(c2(2)));
--#
-- source: suite/group_replication/t/gr_generated_column.test:165
INSERT INTO vt2(c1) VALUES('first insert');
--#
-- source: suite/group_replication/t/gr_generated_column.test:166
INSERT INTO vt2(c1) VALUES('second insert');
--#
-- source: suite/group_replication/t/gr_generated_column.test:167
UPDATE vt2 SET c1='first update' WHERE c1='first insert';
--#
-- source: suite/group_replication/t/gr_generated_column.test:168
UPDATE vt2 SET c1='second update' WHERE c2='se';
--#
-- source: suite/group_replication/t/gr_generated_column.test:169
DELETE FROM vt2 WHERE c1='first update';
--#
-- source: suite/group_replication/t/gr_generated_column.test:170
DELETE FROM vt2 WHERE c2='se';
--#
-- source: suite/group_replication/t/gr_generated_column.test:184
CREATE TABLE t2(a INT PRIMARY KEY,b INT GENERATED ALWAYS AS (a+1) VIRTUAL,INDEX(b));
--#
-- source: suite/group_replication/t/gr_generated_column.test:185
CREATE TABLE vt3(a INT PRIMARY KEY,b INT,FOREIGN KEY(b) REFERENCES t2(a) ON UPDATE RESTRICT ON DELETE RESTRICT,c INT AS (a*b)VIRTUAL);
--#
-- source: suite/group_replication/t/gr_generated_column.test:188
INSERT INTO t2(a) VALUES(1);
--#
-- source: suite/group_replication/t/gr_generated_column.test:189
INSERT INTO t2(a) VALUES(3);
--#
-- source: suite/group_replication/t/gr_generated_column.test:192
INSERT INTO vt3(a,b) VALUES(100,1),(200,3);
--#
-- source: suite/group_replication/t/gr_generated_column.test:193
UPDATE vt3 SET b=NULL WHERE b=3;
--#
-- source: suite/group_replication/t/gr_generated_column.test:194
UPDATE t2 SET a=2 WHERE b=4;
--#
-- source: suite/group_replication/t/gr_generated_column.test:195
UPDATE vt3 SET b=2 WHERE b IS NULL;
--#
-- source: suite/group_replication/t/gr_generated_column.test:196
UPDATE t2,vt3 SET vt3.a=t2.a WHERE t2.b=vt3.b;
--#
-- source: suite/group_replication/t/gr_generated_column.test:200
DELETE FROM t2 WHERE a=2;
--#
-- source: suite/group_replication/t/gr_generated_column.test:202
DELETE FROM vt3 WHERE a=1;
--#
-- source: suite/group_replication/t/gr_generated_column.test:203
DELETE FROM vt3 WHERE c=100;
--#
-- source: suite/group_replication/t/gr_generated_column.test:216
CREATE TABLE gt1 (a INT, b INT AS (a+1)STORED PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_generated_column.test:217
ALTER TABLE gt1 ADD COLUMN c INT GENERATED ALWAYS AS (b+1)VIRTUAL;
--#
-- source: suite/group_replication/t/gr_generated_column.test:218
ALTER TABLE gt1 ADD COLUMN d INT GENERATED  ALWAYS AS (c+10) STORED;
--#
-- source: suite/group_replication/t/gr_generated_column.test:226
UPDATE gt1 SET a=21 WHERE b=2;
--#
-- source: suite/group_replication/t/gr_generated_column.test:227
UPDATE gt1 SET a=22 WHERE c=4;
--#
-- source: suite/group_replication/t/gr_generated_column.test:228
UPDATE gt1 SET a=23 WHERE d=15;
--#
-- source: suite/group_replication/t/gr_generated_column.test:229
UPDATE gt1 SET a=24 WHERE a=4;
--#
-- source: suite/group_replication/t/gr_generated_column.test:230
DELETE FROM gt1 WHERE a=5;
--#
-- source: suite/group_replication/t/gr_generated_column.test:231
DELETE FROM gt1 WHERE b=24;
--#
-- source: suite/group_replication/t/gr_generated_column.test:232
DELETE FROM gt1 WHERE c=24;
--#
-- source: suite/group_replication/t/gr_generated_column.test:233
DELETE FROM gt1 WHERE d=33;
--#
-- source: suite/group_replication/t/gr_generated_column.test:242
DROP TABLE st1,st2,st3,st4;
--#
-- source: suite/group_replication/t/gr_generated_column.test:243
DROP TABLE vt1,vt2,vt3;
--#
-- source: suite/group_replication/t/gr_generated_column.test:244
DROP TABLE gt1;
--#
-- source: suite/group_replication/t/gr_gno_exhausted_no_vcle.test:93
INSERT INTO t1 values(0);
--#
-- source: suite/group_replication/t/gr_group_member_info_psi_memory.test:34
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE 'memory/group_rpl/group_member_info';
--#
-- source: suite/group_replication/t/gr_group_member_info_psi_memory.test:38
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/group_member_info';
--#
-- source: suite/group_replication/t/gr_group_member_info_psi_memory.test:69
SELECT EVENT_NAME, CURRENT_NUMBER_OF_BYTES_USED FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/group_member_info';
--#
-- source: suite/group_replication/t/gr_gtid_assignment_blocks_gaps_in_the_beginning.test:71
CREATE TABLE t1 (c1 INT PRIMARY KEY AUTO_INCREMENT NOT NULL);
--#
-- source: suite/group_replication/t/gr_hash_partition_tables.test:21
CREATE TABLE t1 ( c1 int PRIMARY KEY )
                 CHARSET=utf8mb4
                 PARTITION BY HASH(c1)
                 PARTITIONS 3;
--#
-- source: suite/group_replication/t/gr_hash_partition_tables.test:38
INSERT INTO t1 values (1),(5),(11),(18),(20),(100),(33);
--#
-- source: suite/group_replication/t/gr_hash_partition_tables.test:42
INSERT INTO t2 values (1),(5),(11),(18),(20),(100);
--#
-- source: suite/group_replication/t/gr_hash_partition_tables.test:50
INSERT INTO t1 VALUES (15);
--#
-- source: suite/group_replication/t/gr_hash_partition_tables.test:54
DELETE FROM t2 WHERE c1= 100;
--#
-- source: suite/group_replication/t/gr_high_prio_trx.test:62
UPDATE t1 SET c1=1 WHERE c1=0;
--#
-- source: suite/group_replication/t/gr_huge_write_set.test:27
CREATE TABLE t1(id INT PRIMARY KEY, balance INT);
--#
-- source: suite/group_replication/t/gr_immediate_commit_timestamp.test:66
CREATE TABLE test.t2 (c1 INT NOT NULL PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_implicit_commit.test:31
CREATE TABLE t1(a INT, b INT) engine=memory;
--#
-- source: suite/group_replication/t/gr_inject_pipeline_error_local_gtid.test:28
CREATE TABLE t1 (i int PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_innodb_doublewrite_dir.test:58
CREATE TABLE test.tab ( c1 int primary key, c2 TEXT);
--#
-- source: suite/group_replication/t/gr_innodb_doublewrite_dir.test:59
INSERT INTO test.tab VALUES(1, 'Test wl#5655');
--#
-- source: suite/group_replication/t/gr_innodb_doublewrite_dir.test:61
SELECT @@innodb_doublewrite_dir;
--#
-- source: suite/group_replication/t/gr_innodb_doublewrite_dir.test:63
SELECT @@innodb_doublewrite_files;
--#
-- source: suite/group_replication/t/gr_innodb_doublewrite_dir.test:65
SELECT @@innodb_doublewrite_pages;
--#
-- source: suite/group_replication/t/gr_innodb_doublewrite_dir.test:67
SELECT @@innodb_doublewrite_batch_size;
--#
-- source: suite/group_replication/t/gr_innodb_doublewrite_dir.test:112
SELECT * FROM test.tab;
--#
-- source: suite/group_replication/t/gr_innodb_doublewrite_dir.test:182
DROP TABLE test.tab;
--#
-- source: suite/group_replication/t/gr_innodb_unknown_dir.test:45
PARTITION BY HASH(c1) (
         PARTITION p1  DATA DIRECTORY='$UNKNOWN_DIR',
         PARTITION p2  DATA DIRECTORY='$UNKNOWN_DIR',
         PARTITION p3  DATA DIRECTORY='$UNKNOWN_DIR');
--#
-- source: suite/group_replication/t/gr_internal_chunk_memory_release.test:33
CREATE TABLE t1 (c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY, c2 INT) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_internal_chunk_memory_release.test:36
INSERT INTO t1 (c2) values (2);
--#
-- source: suite/group_replication/t/gr_invoked_features.test:31
INSERT INTO t11 VALUES (1,1,'1');
--#
-- source: suite/group_replication/t/gr_invoked_features.test:33
INSERT INTO t11 VALUES (2,2,UUID());
--#
-- source: suite/group_replication/t/gr_invoked_features.test:36
INSERT INTO t12 VALUES (1,1,'1');
--#
-- source: suite/group_replication/t/gr_invoked_features.test:38
INSERT INTO t12 VALUES (2,2,UUID());
--#
-- source: suite/group_replication/t/gr_invoked_features.test:44
CREATE VIEW v11 AS SELECT * FROM t11;
--#
-- source: suite/group_replication/t/gr_invoked_features.test:50
CREATE TRIGGER t11_tr1 BEFORE INSERT ON t11 FOR EACH ROW
BEGIN
  INSERT INTO t12 VALUES (NEW.a, NEW.b, NEW.c);
  INSERT INTO t13 VALUES (NEW.a, NEW.b, NEW.c);
END|

DELIMITER ;|

--connection server2

DELIMITER;
--#
-- source: suite/group_replication/t/gr_invoked_features.test:61
CREATE EVENT e1 ON SCHEDULE EVERY 1 SECOND DISABLE DO
BEGIN
  ALTER EVENT e1 DISABLE;
  CALL p11(10, '');
END|

DELIMITER ;|


--connection server1

DELIMITER;
--#
-- source: suite/group_replication/t/gr_invoked_features.test:74
CREATE FUNCTION f1 (x INT) RETURNS VARCHAR(64)
BEGIN
  IF x > 5 THEN
    RETURN UUID();
  END IF;
  RETURN '';
END|

DELIMITER ;|

--connection server2

DELIMITER;
--#
-- source: suite/group_replication/t/gr_jdv.test:56
INSERT INTO p_dv1 VALUES ('{
    "_id" : 2,
    "f4" : 300,
    "ChildNode" : {
        "f1" : 2,
        "f2" : 300
    }
}');
--#
-- source: suite/group_replication/t/gr_jdv.test:127
SELECT * FROM p_dv1 WHERE JSON_EXTRACT(data, "$._id") = 2;
--#
-- source: suite/group_replication/t/gr_jdv.test:155
UPDATE p_dv1 SET data = '
{
"_id": 2,
"ChildNode": {"f1": 2, "f2": 400},
"_metadata": {"etag": "b0cf66f4ef72fc205c0b9b874842a7ca"}
}';
--#
-- source: suite/group_replication/t/gr_jdv.test:186
DELETE FROM p_dv1
WHERE json_value(data, '$._id') = 2;
--#
-- source: suite/group_replication/t/gr_jdv.test:211
DROP VIEW p_dv1;
--#
-- source: suite/group_replication/t/gr_json_array_unique_key_conflict.test:42
INSERT INTO t1(c1,data) VALUES (1,'[0,1,2]');
--#
-- source: suite/group_replication/t/gr_json_array_unique_key_conflict.test:43
INSERT INTO t1(c1,data) VALUES (2,'[100,101]');
--#
-- source: suite/group_replication/t/gr_large_view_change_event_size.test:75
CREATE TABLE test.mytable (f1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY, f2 VARCHAR(100)) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_last_conflict_free_empty_after_joining.test:82
SELECT gm.MEMBER_PORT, gms.LAST_CONFLICT_FREE_TRANSACTION
 FROM performance_schema.replication_group_member_stats gms
  JOIN performance_schema.replication_group_members gm
  ON gms.MEMBER_ID=gm.MEMBER_ID
  ORDER BY gm.MEMBER_PORT ASC;
--#
-- source: suite/group_replication/t/gr_list_partition_tables.test:57
INSERT INTO t1 VALUES (21, 10);
--#
-- source: suite/group_replication/t/gr_list_partition_tables.test:59
DELETE FROM t1 WHERE id= 5;
--#
-- source: suite/group_replication/t/gr_mem_cnt_sql_keys.test:38
CREATE TABLE t1(f0 INT NOT NULL PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_member_actions_8026_newer_version_join.test:30
DELETE FROM mysql.replication_group_member_actions WHERE name="mysql_start_failover_channels_if_primary";
--#
-- source: suite/group_replication/t/gr_member_actions_enable_disable_errors_1.test:41
SELECT group_replication_enable_member_action();
--#
-- source: suite/group_replication/t/gr_member_actions_enable_disable_errors_1.test:44
SELECT group_replication_disable_member_action();
--#
-- source: suite/group_replication/t/gr_member_actions_enable_disable_errors_1.test:47
SELECT group_replication_enable_member_action("mysql_disable_super_read_only_if_primary", "AFTER_PRIMARY_ELECTION", 42);
--#
-- source: suite/group_replication/t/gr_member_actions_enable_disable_errors_1.test:50
SELECT group_replication_disable_member_action("mysql_disable_super_read_only_if_primary", "AFTER_PRIMARY_ELECTION", 42);
--#
-- source: suite/group_replication/t/gr_member_actions_enable_disable_errors_1.test:53
SELECT group_replication_enable_member_action(42, "AFTER_PRIMARY_ELECTION");
--#
-- source: suite/group_replication/t/gr_member_actions_enable_disable_errors_1.test:56
SELECT group_replication_disable_member_action(42, "AFTER_PRIMARY_ELECTION");
--#
-- source: suite/group_replication/t/gr_member_actions_enable_disable_errors_1.test:59
SELECT group_replication_enable_member_action("mysql_disable_super_read_only_if_primary", 42);
--#
-- source: suite/group_replication/t/gr_member_actions_enable_disable_errors_1.test:62
SELECT group_replication_disable_member_action("mysql_disable_super_read_only_if_primary", 42);
--#
-- source: suite/group_replication/t/gr_member_actions_enable_disable_errors_1.test:88
SELECT group_replication_enable_member_action("buh", "AFTER_PRIMARY_ELECTION");
--#
-- source: suite/group_replication/t/gr_member_actions_enable_disable_errors_1.test:91
SELECT group_replication_disable_member_action("buh", "AFTER_PRIMARY_ELECTION");
--#
-- source: suite/group_replication/t/gr_member_actions_enable_disable_errors_1.test:101
SELECT group_replication_enable_member_action("mysql_disable_super_read_only_if_primary", "COFFEE");
--#
-- source: suite/group_replication/t/gr_member_actions_enable_disable_errors_1.test:104
SELECT group_replication_disable_member_action("mysql_disable_super_read_only_if_primary", "COFFEE");
--#
-- source: suite/group_replication/t/gr_member_actions_reset.test:109
SELECT group_replication_reset_member_actions(1);
--#
-- source: suite/group_replication/t/gr_member_actions_reset.test:112
SELECT group_replication_reset_member_actions("foo");
--#
-- source: suite/group_replication/t/gr_member_join_with_inbound_channel_error.test:120
Replica SQL for channel 'ch1': Worker .* failed executing transaction '.*' at source log .* Could not execute Write_rows event on table test.t1
Replica SQL for channel 'ch1': ... The replica coordinator and worker threads are stopped, possibly leaving data in inconsistent state.
Plugin group_replication reported: 'The requested GTID '.*' was already used, the transaction will rollback.*'
;
--#
-- source: suite/group_replication/t/gr_member_join_with_inbound_channel_error.test:261
DELETE FROM t1 WHERE c1 = 1;
--#
-- source: suite/group_replication/t/gr_message_cache_size_min.test:63
UPDATE t1 SET c2 = NULL;
--#
-- source: suite/group_replication/t/gr_message_service.test:46
SELECT group_replication_service_message_send("tag", "Server2 sent a message");
--#
-- source: suite/group_replication/t/gr_message_service.test:55
SELECT group_replication_service_message_send("tag", "Server1 sent a message");
--#
-- source: suite/group_replication/t/gr_message_service_invalid_tag.test:46
SELECT group_replication_service_message_send("", "Server2 sent a message");
--#
-- source: suite/group_replication/t/gr_message_service_invalid_tag.test:49
SELECT group_replication_service_message_send(NULL, "Server2 sent a message");
--#
-- source: suite/group_replication/t/gr_message_service_queue_psi_memory.test:43
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE 'memory/group_rpl/message_service_queue';
--#
-- source: suite/group_replication/t/gr_message_service_queue_psi_memory.test:48
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/message_service_queue';
--#
-- source: suite/group_replication/t/gr_message_service_queue_psi_memory.test:99
SELECT EVENT_NAME, CURRENT_NUMBER_OF_BYTES_USED FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/message_service_queue';
--#
-- source: suite/group_replication/t/gr_message_service_received_message_psi_memory.test:43
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE 'memory/group_rpl/message_service_received_message';
--#
-- source: suite/group_replication/t/gr_message_service_received_message_psi_memory.test:48
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/message_service_received_message';
--#
-- source: suite/group_replication/t/gr_message_service_received_message_psi_memory.test:109
SELECT EVENT_NAME, CURRENT_NUMBER_OF_BYTES_USED FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/message_service_received_message';
--#
-- source: suite/group_replication/t/gr_message_service_server_status.test:87
SELECT group_replication_service_message_send("tag", "Server1 sent a message when OFFLINE");
--#
-- source: suite/group_replication/t/gr_message_service_server_status.test:95
SELECT group_replication_service_message_send("tag", "Server2 sent a message when server1 was OFFLINE");
--#
-- source: suite/group_replication/t/gr_message_service_server_status.test:119
SELECT group_replication_service_message_send("tag", "Server1 sent a message when RECOVERING");
--#
-- source: suite/group_replication/t/gr_message_service_server_status.test:127
SELECT group_replication_service_message_send("tag", "Server2 sent a message when server1 was RECOVERING");
--#
-- source: suite/group_replication/t/gr_message_service_server_status.test:155
SELECT group_replication_service_message_send("tag", "Server1 sent a message when ONLINE");
--#
-- source: suite/group_replication/t/gr_message_service_server_status.test:163
SELECT group_replication_service_message_send("tag", "Server2 sent a message when server1 was ONLINE");
--#
-- source: suite/group_replication/t/gr_message_service_server_status.test:175
INSERT INTO test.t1 (a, b) VALUES (1, 1);
--#
-- source: suite/group_replication/t/gr_message_service_server_status.test:200
SELECT group_replication_service_message_send("tag", "Server1 sent a message when ERROR");
--#
-- source: suite/group_replication/t/gr_message_service_server_status.test:208
SELECT group_replication_service_message_send("tag", "Server2 sent a message when server1 was ERROR");
--#
-- source: suite/group_replication/t/gr_message_service_server_status.test:260
SELECT group_replication_service_message_send("tag", "Server1 sent a message without QUORUM");
--#
-- source: suite/group_replication/t/gr_message_service_server_status.test:279
INSERT INTO test.t1 (a, b) VALUES (3, 3);
--#
-- source: suite/group_replication/t/gr_message_service_stop_uninstall_gr.test:89
SELECT group_replication_service_message_send("tag", "Server1 sent another message");
--#
-- source: suite/group_replication/t/gr_message_service_stop_uninstall_gr.test:98
SELECT group_replication_service_message_send("tag", "Server2 sent another message");
--#
-- source: suite/group_replication/t/gr_metrics.test:30
SELECT * FROM performance_schema.global_status WHERE VARIABLE_NAME LIKE 'Gr\_%';
--#
-- source: suite/group_replication/t/gr_metrics.test:213
SELECT * FROM performance_schema.global_status WHERE VARIABLE_NAME LIKE 'Gr\_data\_messages\_sent\_count' OR VARIABLE_NAME LIKE 'Gr\_transactions\_consistency\_%\_count';
--#
-- source: suite/group_replication/t/gr_multi_level_foreign_key.test:24
CREATE TABLE t2 (c1 INT PRIMARY KEY, c2 INT, FOREIGN KEY (c2) REFERENCES t1(c1));
--#
-- source: suite/group_replication/t/gr_multi_level_foreign_key.test:25
CREATE TABLE t3 (c1 INT PRIMARY KEY, c2 INT, FOREIGN KEY (c2) REFERENCES t2(c1));
--#
-- source: suite/group_replication/t/gr_multi_level_foreign_key.test:26
INSERT INTO t1 VALUES (1), (3);
--#
-- source: suite/group_replication/t/gr_multi_primary_foreign_key_conflict.test:52
CREATE TABLE t2 (b INT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_multi_primary_foreign_key_conflict.test:53
CREATE TABLE t3 (c1 INT, c2 INT UNIQUE KEY, PRIMARY KEY(c1, c2), FOREIGN KEY(c1) REFERENCES t1(a), FOREIGN KEY(c2) REFERENCES t2(b));
--#
-- source: suite/group_replication/t/gr_multi_primary_foreign_key_conflict.test:68
INSERT INTO t3 values(1,5);
--#
-- source: suite/group_replication/t/gr_multi_primary_foreign_key_conflict.test:86
UPDATE t1 SET a=2 WHERE a=1;
--#
-- source: suite/group_replication/t/gr_multi_primary_foreign_key_conflict.test:147
INSERT INTO t3 values(6,8);
--#
-- source: suite/group_replication/t/gr_multi_primary_foreign_key_conflict.test:165
UPDATE t1 SET a=9 WHERE a=7;
--#
-- source: suite/group_replication/t/gr_multi_primary_key_conflict.test:52
CREATE TABLE t1(a INT, b INT, PRIMARY KEY(a, b));
--#
-- source: suite/group_replication/t/gr_multi_primary_key_conflict.test:66
UPDATE t1 SET a=3 AND b=5 WHERE a=1;
--#
-- source: suite/group_replication/t/gr_multi_primary_key_conflict.test:84
UPDATE t1 SET a=4 AND b=5 WHERE b=2;
--#
-- source: suite/group_replication/t/gr_multi_primary_key_part_conflict.test:50
CREATE TABLE t1(a VARCHAR(64), b VARCHAR(64), PRIMARY KEY(a(4), b));
--#
-- source: suite/group_replication/t/gr_multi_primary_key_part_conflict.test:63
INSERT INTO t1 VALUES ('aaaazzzz', 'bbbbxxxx');
--#
-- source: suite/group_replication/t/gr_multi_primary_key_part_conflict.test:81
INSERT INTO t1 VALUES ('aaaaxxxx', 'bbbbxxxx');
--#
-- source: suite/group_replication/t/gr_multi_primary_key_part_conflict.test:136
INSERT INTO t1 VALUES ('ccccxxxx', 'bbbbxxxx');
--#
-- source: suite/group_replication/t/gr_multi_primary_key_part_conflict.test:154
INSERT INTO t1 VALUES ('ddddxxxx', 'bbbbxxxx');
--#
-- source: suite/group_replication/t/gr_multi_primary_unique_key_conflict.test:52
CREATE TABLE t1 (a INT, d INT, b INT UNIQUE KEY, c INT UNIQUE KEY, PRIMARY KEY(a, d));
--#
-- source: suite/group_replication/t/gr_multi_primary_unique_key_conflict.test:66
UPDATE t1 SET a=5 AND d=6 WHERE c=4;
