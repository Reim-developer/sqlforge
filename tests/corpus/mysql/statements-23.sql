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
-- source: suite/gis/t/geojson_functions.test:1784
SELECT ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"name\", \"properties\":            "
"          { \"name\": \"EPS:1\" }                        "
"        }                                                "
"  }");
--#
-- source: suite/gis/t/geojson_functions.test:1793
SELECT ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"link\", \"properties\":            "
"          { \"href\": \"http://example.com/crs/42\",     "
"            \"type\": \"proj4\"                          "
"          }                                              "
"        }                                                "
"  }");
--#
-- source: suite/gis/t/geojson_functions.test:1803
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"name\", \"properties\":            "
"          { \"name\": \"EPS:1\" }                        "
"        }                                                "
"  } ", 1 , 4326 ));
--#
-- source: suite/gis/t/geojson_functions.test:1811
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],            "
"      \"crs\":                                                 "
"        { \"type\": \"name\", \"properties\":                  "
"          { \"name\": \"urn:ogc:def:crs:EPSG::1\" }            "
"        }                                                      "
"  }", 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:1819
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],            "
"      \"crs\":                                                 "
"        { \"type\": \"name\", \"properties\":                  "
"          { \"name\": \"urn:ogc:def:crs:EPSG::0\" }            "
"        }                                                      "
"  }", 1, 4326));
--#
-- source: suite/gis/t/geojson_functions.test:1828
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],               "
"      \"crs\":                                                    "
"        { \"type\": \"name\", \"properties\":                     "
"          { \"name\": \"urn:ogc:def:crs:OGC:1.3:CRS100\" }        "
"        }                                                         "
"  }", 1));
--#
-- source: suite/gis/t/geojson_functions.test:1837
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],               "
"      \"crs\":                                                    "
"        { \"type\": \"name\", \"properties\":                     "
"          { \"name\": \"urn:ogc:def:crs:OGC:1.30:CRS84\" }        "
"        }                                                         "
"  }", 1));
--#
-- source: suite/gis/t/geojson_functions.test:1846
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],               "
"      \"crs\":                                                    "
"        { \"type\": \"name\", \"properties\":                     "
"          { : \"urn:ogc:def:crs:OGC:1.3:CRS84\" }                 "
"        }                                                         "
"  }", 1));
--#
-- source: suite/gis/t/geojson_functions.test:1855
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],               "
"      \"crs\":                                                    "
"        { \"type\": \"name\", \"properties\":                     "
"          { \"name\": { \"urn:ogc:def:crs:OGC:1.3:CRS84\" } }     "
"        }                                                         "
"  }", 1));
--#
-- source: suite/gis/t/geojson_functions.test:1864
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],               "
"      \"crs\":                                                    "
"        { \"type\": \"name\":                                     "
"          { \"name\": \"urn:ogc:def:crs:OGC:1.3:CRS84\" }         "
"        }                                                         "
"  }", 1));
--#
-- source: suite/gis/t/geojson_functions.test:1873
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],               "
"      \"crs\":                                                    "
"        { \"type\": \"properties\":                               "
"          { \"name\": \"urn:ogc:def:crs:OGC:1.3:CRS84\" }         "
"        }                                                         "
"  }", 1));
--#
-- source: suite/gis/t/geojson_functions.test:1882
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],               "
"      \"crs\":                                                    "
"        { \"type\": \"name\", \"properties\":                     "
"          { \"name\": \" \" }                                     "
"        }                                                         "
"  }", 1));
--#
-- source: suite/gis/t/geojson_functions.test:1891
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],            "
"      \"crs\":                                                 "
"        [                                                      "
"          { \"type\": \"name\", \"properties\":                "
"            { \"name\": \"urn:ogc:def:crs:EPSG::1\" }          "
"          }                                                    "
"        ]                                                      "
"  }", 1));
--#
-- source: suite/gis/t/geojson_functions.test:1902
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],            "
"      \"crs\":                                                 "
"        { \"type\": \"name\", \"properties\":                  "
"          {  }                                                 "
"        }                                                      "
"  }", 1));
--#
-- source: suite/gis/t/geojson_functions.test:1911
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"GeometryCollection\", \"geometries\":    "
"    [                                                    "
"      { \"type\": \"LineString\", \"coordinates\":       "
"        [                                                "
"          [102.0, 0.0],                                  "
"          [103.0, 1.0],                                  "
"          [104.0, 0.0],                                  "
"          [105.0, 1.0]                                   "
"        ],                                               "
"        \"crs\":                                         "
"          { \"type\": \"name\", \"properties\":          "
"            { \"name\": \"urn:ogc:def:crs:EPSG::2000\" } "
"          }                                              "
"      },                                                 "
"      { \"type\": \"LineString\", \"coordinates\":       "
"        [                                                "
"          [102.0, 0.0],                                  "
"          [103.0, 1.0],                                  "
"          [104.0, 0.0],                                  "
"          [105.0, 1.0]                                   "
"        ],                                               "
"        \"crs\":                                         "
"          { \"type\": \"name\", \"properties\":          "
"            { \"name\": \"urn:ogc:def:crs:EPSG::4326\" } "
"          }                                              "
"      }                                                  "
"    ]                                                    "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:1942
SELECT ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 20], \"crs\": { } }");
--#
-- source: suite/gis/t/geojson_functions.test:1946
SELECT ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, \"20\"] } ");
--#
-- source: suite/gis/t/geojson_functions.test:1950
SELECT ST_GEOMFROMGEOJSON("", -9223372036854775808);
--#
-- source: suite/gis/t/geojson_functions.test:1953
SELECT ST_GEOMFROMGEOJSON("", 9223372036854775807);
--#
-- source: suite/gis/t/geojson_functions.test:1956
SELECT ST_GEOMFROMGEOJSON("", 9223372036854775808);
--#
-- source: suite/gis/t/geojson_functions.test:1959
SELECT ST_GEOMFROMGEOJSON("", 1, -9223372036854775808);
--#
-- source: suite/gis/t/geojson_functions.test:1962
SELECT ST_GEOMFROMGEOJSON("", 1, 9223372036854775807);
--#
-- source: suite/gis/t/geojson_functions.test:1965
SELECT ST_GEOMFROMGEOJSON("", 1, 9223372036854775808);
--#
-- source: suite/gis/t/geojson_functions.test:1969
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 0));
--#
-- source: suite/gis/t/geojson_functions.test:1973
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", -10));
--#
-- source: suite/gis/t/geojson_functions.test:1977
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", -1000));
--#
-- source: suite/gis/t/geojson_functions.test:1981
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 5));
--#
-- source: suite/gis/t/geojson_functions.test:1985
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 100));
--#
-- source: suite/gis/t/geojson_functions.test:1989
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 10000));
--#
-- source: suite/gis/t/geojson_functions.test:1993
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", "0"));
--#
-- source: suite/gis/t/geojson_functions.test:1997
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", "-10"));
--#
-- source: suite/gis/t/geojson_functions.test:2001
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", "-1000"));
--#
-- source: suite/gis/t/geojson_functions.test:2005
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", "5"));
--#
-- source: suite/gis/t/geojson_functions.test:2009
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", "100"));
--#
-- source: suite/gis/t/geojson_functions.test:2013
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", "10000"));
--#
-- source: suite/gis/t/geojson_functions.test:2017
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1.1));
--#
-- source: suite/gis/t/geojson_functions.test:2021
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", (CAST(1 AS DECIMAL))));
--#
-- source: suite/gis/t/geojson_functions.test:2025
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", (CAST(1 AS BINARY))));
--#
-- source: suite/gis/t/geojson_functions.test:2029
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", a));
--#
-- source: suite/gis/t/geojson_functions.test:2034
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1, -1));
--#
-- source: suite/gis/t/geojson_functions.test:2038
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1, -1000));
--#
-- source: suite/gis/t/geojson_functions.test:2042
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1, 4294967296));
--#
-- source: suite/gis/t/geojson_functions.test:2046
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1, 4294967295000));
--#
-- source: suite/gis/t/geojson_functions.test:2050
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1, "-1"));
--#
-- source: suite/gis/t/geojson_functions.test:2054
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1, "-1000"));
--#
-- source: suite/gis/t/geojson_functions.test:2058
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1, "4294967296"));
--#
-- source: suite/gis/t/geojson_functions.test:2062
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1, "4294967295000"));
--#
-- source: suite/gis/t/geojson_functions.test:2066
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1, 1.1));
--#
-- source: suite/gis/t/geojson_functions.test:2070
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1, (CAST(1 AS DECIMAL))));
--#
-- source: suite/gis/t/geojson_functions.test:2074
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1, (CAST(1 AS BINARY))));
--#
-- source: suite/gis/t/geojson_functions.test:2078
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1, a));
--#
-- source: suite/gis/t/geojson_functions.test:2083
SELECT ST_GEOMFROMGEOJSON("{ \"type\": \"Feature\", \"geometry\": [10, 20] }");
--#
-- source: suite/gis/t/geojson_functions.test:2086
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON());
--#
-- source: suite/gis/t/geojson_functions.test:2089
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 15] }", 1, 0, 2));
--#
-- source: suite/gis/t/geojson_functions.test:2093
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\":: \"Point\", \"coordinates\": [10, 15] }", 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:2097
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": [ \"Point\" ], \"coordinates\": [10, 15] }", 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:2101
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\":  }", 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:2105
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Geometry\", \"coordinates\": [10, 15] }", 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:2109
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": { \"Point\" }, \"coordinates\": [10, 15] }", 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:2113
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"LineString\", \"coordinates\": [[100.0, 0.0, 1.0, 2.0], [101.0, 0.0]] }"));
--#
-- source: suite/gis/t/geojson_functions.test:2117
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Polygon\", \"coordinates\":      "
"    [                                            "
"      [                                          "
"        [100.0, 0.0, 1.0],                       "
"        [101.0, 0.0],                            "
"        [101.0, 1.0],                            "
"        [100.0, 0.0]                             "
"      ]                                          "
"    ]                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2130
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  {                                                              "
"  \"type\": \"Feature\", \"Point\":                              "
"    { \"type\": \"Point\", \"coordinates\":                      "
"      [-104.99404, 39.75621]                                     "
"    },                                                           "
"  \"properties\":                                                "
"    {                                                            "
"      \"name\": \"Coors Field\",                                 "
"      \"amenity\": \"Baseball Stadium\",                         "
"      \"popupContent\": \"This is where the Rockies play!\"      "
"    }                                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2145
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  {                                                              "
"  \"type\": \"Feature\", \"name\": , \"geometry\":               "
"    { \"type\": \"Point\", \"coordinates\":                      "
"      [-104.99404, 39.75621]                                     "
"    },                                                           "
"  \"properties\":                                                "
"    {                                                            "
"      \"name\": \"Coors Field\",                                 "
"      \"amenity\": \"Baseball Stadium\",                         "
"      \"popupContent\": \"This is where the Rockies play!\"      "
"    }                                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2160
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  {                                                              "
"  \"type\": \"Feature\", \"geometry\":                           "
"    { \"type\": \"Point\", \"coordinates\":                      "
"      [-104.99404, 39.75621]                                     "
"    },                                                           "
"  \"properties\":                                                "
"    {                                                            "
"      \"name\": \"Coors Field\", \"abc\",                        "
"      \"amenity\": \"Baseball Stadium\",                         "
"      \"popupContent\": \"This is where the Rockies play!\"      "
"    }                                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2175
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  {                                                              "
"  \"type\": \"Feature\", \"geometry\":                           "
"    { \"type\": \"Point\", \"coordinates\":                      "
"      [-104.99404, 39.75621]                                     "
"    },                                                           "
"  \"properties\":                                                "
"    {                                                            "
"      \"name\": \"Coors Field\",                                 "
"      \"amenity\": \"Baseball Stadium\",                         "
"      \"type\": \"Point\", \"coordinates\":                      "
"    }                                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2190
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  {                                                              "
"  \"type\": \"Feature\", \"geometry\":                           "
"    { \"type\": \"Point\", \"coordinates\":                      "
"      [-104.99404, 39.75621]                                     "
"    },                                                           "
"  \"properties\":                                                "
"    {                                                            "
"      \"name\": \"Coors Field\",                                 "
"      \"amenity\": \"Baseball Stadium\",                         "
"      { \"type\": \"Point\", \"coordinates\":                    "
"        [-104.99404, 39.75621]                                   "
"      },                                                         "
"    }                                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2207
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Polygon\", \"coordinates\":      "
"    [                                            "
"      [                                          "
"        [1, 1]                                   "
"      ]                                          "
"    ]                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2217
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Polygon\", \"coordinates\":      "
"    [                                            "
"      [                                          "
"        [1, 1],                                  "
"        [2, 2]                                   "
"      ]                                          "
"    ]                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2228
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Polygon\", \"coordinates\":      "
"    [                                            "
"      [                                          "
"        [1, 1],                                  "
"        [2, 2],                                  "
"        [3, 3]                                   "
"      ]                                          "
"    ]                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2240
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Polygon\", \"coordinates\":      "
"    [                                            "
"      [                                          "
"        [1, 1],                                  "
"        [1, 4],                                  "
"        [4, 4],                                  "
"        [1, 1]                                   "
"      ],                                         "
"      [                                          "
"        [2, 2]                                   "
"      ]                                          "
"    ]                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2256
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Polygon\", \"coordinates\":      "
"    [                                            "
"      [                                          "
"        [1, 1],                                  "
"        [1, 4],                                  "
"        [4, 4],                                  "
"        [1, 1]                                   "
"      ],                                         "
"      [                                          "
"        [2, 2],                                  "
"        [2, 3]                                   "
"      ]                                          "
"    ]                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2273
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Polygon\", \"coordinates\":      "
"    [                                            "
"      [                                          "
"        [1, 1],                                  "
"        [1, 4],                                  "
"        [4, 4],                                  "
"        [1, 1]                                   "
"      ],                                         "
"      [                                          "
"        [2, 2],                                  "
"        [2, 3],                                  "
"        [3, 3]                                   "
"      ]                                          "
"    ]                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2291
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Polygon\", \"coordinates\":      "
"    [                                            "
"      [                                          "
"        [1, 1],                                  "
"        1,                                       "
"        [4, 4],                                  "
"        [1, 1]                                   "
"      ],                                         "
"      [                                          "
"        [2, 2],                                  "
"        [2, 3],                                  "
"        [3, 3]                                   "
"      ]                                          "
"    ]                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2309
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Polygon\", \"coordinates\":      "
"    [                                            "
"      [                                          "
"        [1, 1],                                  "
"        [1, 4],                                  "
"        [4, 4],                                  "
"        [1, 1]                                   "
"      ],                                         "
"      [                                          "
"        [2, 2],                                  "
"        0,                                       "
"        [3, 3]                                   "
"      ]                                          "
"    ]                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2327
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Polygon\", \"coordinates\":      "
"    [                                            "
"      [                                          "
"        [1, 1],                                  "
"        [2, 2, 2],                               "
"        [3, 3, 3, 3],                            "
"        [1, 1]                                   "
"      ]                                          "
"    ]                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:2340
SELECT ST_GEOMFROMGEOJSON(
"{                                      "
"  \"type\" : \"firstName\": \"John\"   "
"}                                      "
);
--#
-- source: suite/gis/t/geojson_functions.test:2355
SELECT ST_GEOMFROMGEOJSON("{}foo");
--#
-- source: suite/gis/t/geojson_functions.test:2358
SELECT ST_GEOMFROMGEOJSON("[12 foo 13]");
--#
-- source: suite/gis/t/geojson_functions.test:2361
SELECT ST_GEOMFROMGEOJSON("{ \"type\": nul123 } ");
--#
-- source: suite/gis/t/geojson_functions.test:2364
SELECT ST_GEOMFROMGEOJSON("{ \"true\": true, \"false\": false } ");
--#
-- source: suite/gis/t/geojson_functions.test:2367
SELECT ST_GEOMFROMGEOJSON("{ \"true\": tru123 } ");
--#
-- source: suite/gis/t/geojson_functions.test:2370
SELECT ST_GEOMFROMGEOJSON("{ \"false\": fals123 } ");
--#
-- source: suite/gis/t/geojson_functions.test:2373
SELECT ST_GEOMFROMGEOJSON("{ \"hex\": \"\\u0Aa\" } ");
--#
-- source: suite/gis/t/geojson_functions.test:2376
SELECT ST_GEOMFROMGEOJSON("{ \"hex\": \"\\\\0000b\" } ");
--#
-- source: suite/gis/t/geojson_functions.test:2379
SELECT ST_GEOMFROMGEOJSON("{ \"hex\": \"\\uD811b\" } ");
--#
-- source: suite/gis/t/geojson_functions.test:2382
SELECT ST_GEOMFROMGEOJSON("{ \"hex\": \"\\uD811\\uDB99\" } ");
--#
-- source: suite/gis/t/geojson_functions.test:2385
SELECT ST_GEOMFROMGEOJSON("{ \"hex\": \"\\uD811\\uDC01\" } ");
--#
-- source: suite/gis/t/geojson_functions.test:2388
SELECT ST_GEOMFROMGEOJSON("{ \"hex\": \"\\e000G\" } ");
--#
-- source: suite/gis/t/geojson_functions.test:2391
SELECT ST_GEOMFROMGEOJSON("{ \"test ");
--#
-- source: suite/gis/t/geojson_functions.test:2394
SELECT ST_GEOMFROMGEOJSON("{ \"\nabel\": 123 ");
--#
-- source: suite/gis/t/geojson_functions.test:2397
SELECT ST_GEOMFROMGEOJSON("[ -2147483651, 4294967395 ] ");
--#
-- source: suite/gis/t/geojson_functions.test:2400
SELECT ST_GEOMFROMGEOJSON("[ -9223372036854775900, 184467440737095516700] ");
--#
-- source: suite/gis/t/geojson_functions.test:2403
SELECT ST_GEOMFROMGEOJSON("["
  "900000000000000000000000000000000000000000000000000000000000000000000000000000"
  "000000000000000000000000000000000000000000000000000000000000000000000000000000"
  "000000000000000000000000000000000000000000000000000000000000000000000000000000"
  "000000000000000000000000000000000000000000000000000000000000000000000000000"
"]");
--#
-- source: suite/gis/t/geojson_functions.test:2411
SELECT ST_GEOMFROMGEOJSON("[ 1. ] ");
--#
-- source: suite/gis/t/geojson_functions.test:2414
SELECT ST_GEOMFROMGEOJSON("[ 1e1000 ] ");
--#
-- source: suite/gis/t/geojson_functions.test:2417
SELECT ST_GEOMFROMGEOJSON("[ 1e ] ");
--#
-- source: suite/gis/t/geojson_functions.test:2420
SELECT ST_GEOMFROMGEOJSON("[ -92233720368547759, 1844674407370955167] ");
--#
-- source: suite/gis/t/geojson_functions.test:2423
SELECT ST_GEOMFROMGEOJSON("[ -214748365, 429496739 ] ");
--#
-- source: suite/gis/t/geojson_functions.test:2426
SELECT ST_GEOMFROMGEOJSON("[ -0 ]");
--#
-- source: suite/gis/t/geojson_functions.test:2429
SELECT ST_GEOMFROMGEOJSON("{ \"\\u0000\" }");
--#
-- source: suite/gis/t/geojson_functions.test:2432
SELECT ST_GEOMFROMGEOJSON("{ \"\\u06FF\" }");
--#
-- source: suite/gis/t/geojson_functions.test:2435
SELECT ST_GEOMFROMGEOJSON("{ \"\\uFFFF\" }");
--#
-- source: suite/gis/t/geojson_functions.test:2438
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON("{ \"type\": \"Point\", \"coordinates\": [4294967295, 9223372036854775807] }", 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:2441
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON("{ \"type\": \"Point\", \"coordinates\": [18446744073709551615, 9223372036854775807] }", 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:2444
SELECT ST_AsGeoJSON(ST_GeomFromGeoJSON('{"type":"Point","coordinates":[2e308,-0]}'));
--#
-- source: suite/gis/t/geojson_functions.test:2452
SELECT ST_GEOMFROMGEOJSON(
"{                      "
"  \"type\": \"Point\", "
"  \"coordinates\": [ ] "
"}                      "
);
--#
-- source: suite/gis/t/geojson_functions.test:2460
SELECT ST_GEOMFROMGEOJSON(
"{                                "
"  \"type\": \"Point\",           "
"  \"coordinates\": [ [ 1, 2 ] ]  "
"}                                "
);
--#
-- source: suite/gis/t/geojson_functions.test:2468
SELECT ST_GEOMFROMGEOJSON(
"{                            "
"  \"type\": \"Point\",       "
"  \"coordinates\": [ [ ] ]   "
"}                            "
);
--#
-- source: suite/gis/t/geojson_functions.test:2476
SELECT ST_GEOMFROMGEOJSON(
"{                              "
"  \"type\": \"Point\",         "
"  \"coordinates\": [ [ [ ] ] ] "
"}                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2486
SELECT ST_GEOMFROMGEOJSON(
"{                            "
"  \"type\": \"LineString\",  "
"  \"coordinates\": [ ]       "
"}                            "
);
--#
-- source: suite/gis/t/geojson_functions.test:2494
SELECT ST_GEOMFROMGEOJSON(
"{                            "
"  \"type\": \"LineString\",  "
"  \"coordinates\": [ [ ] ]   "
"}                            "
);
--#
-- source: suite/gis/t/geojson_functions.test:2502
SELECT ST_GEOMFROMGEOJSON(
"{                                    "
"  \"type\": \"LineString\",          "
"  \"coordinates\": [ 101.0, 1.0 ]    "
"}                                    "
);
--#
-- source: suite/gis/t/geojson_functions.test:2510
SELECT ST_GEOMFROMGEOJSON(
"{                                          "
"  \"type\": \"LineString\",                "
"  \"coordinates\": [ [ [ 101.0, 1.0 ] ] ]  "
"}                                          "
);
--#
-- source: suite/gis/t/geojson_functions.test:2520
SELECT ST_GEOMFROMGEOJSON(
"{                          "
"  \"type\": \"Polygon\",   "
"  \"coordinates\": [ ]     "
"}                          "
);
--#
-- source: suite/gis/t/geojson_functions.test:2528
SELECT ST_GEOMFROMGEOJSON(
"{                          "
"  \"type\": \"Polygon\",   "
"  \"coordinates\": [ [ ] ] "
"}                          "
);
--#
-- source: suite/gis/t/geojson_functions.test:2536
SELECT ST_GEOMFROMGEOJSON(
"{                                "
"  \"type\": \"Polygon\",         "
"  \"coordinates\": [ [ [ ] ] ]   "
"}                                "
);
--#
-- source: suite/gis/t/geojson_functions.test:2544
SELECT ST_GEOMFROMGEOJSON(
"{                                    "
"  \"type\": \"Polygon\",             "
"  \"coordinates\": [ [ [ [ ] ] ] ]   "
"}                                    "
);
--#
-- source: suite/gis/t/geojson_functions.test:2552
SELECT ST_GEOMFROMGEOJSON(
"{                                    "
"  \"type\": \"Polygon\",             "
"  \"coordinates\": [ 100.0, 0.0 ]    "
"}                                    "
);
--#
-- source: suite/gis/t/geojson_functions.test:2560
SELECT ST_GEOMFROMGEOJSON(
"{                                      "
"  \"type\": \"Polygon\",               "
"  \"coordinates\": [ [ 100.0, 0.0 ] ]  "
"}                                      "
);
--#
-- source: suite/gis/t/geojson_functions.test:2568
SELECT ST_GEOMFROMGEOJSON(
"{                                              "
"  \"type\": \"Polygon\",                       "
"  \"coordinates\": [ [ [ [ 100.0, 0.0 ] ] ] ]  "
"}                                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2585
SELECT ST_GEOMFROMGEOJSON(
"{                                              "
"  \"type\": \"Polygon\",                       "
"  \"coordinates\": [ [ [ 100.0, 0.0 ] ] ]      "
"}                                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2593
SELECT ST_GEOMFROMGEOJSON(
"{                        "
"  \"type\": \"Polygon\", "
"  \"coordinates\":       "
"  [ [                    "
"    [ 100.0, 0.0 ],      "
"    [ 100.0, 0.0 ]       "
"  ] ]                    "
"}                        "
);
--#
-- source: suite/gis/t/geojson_functions.test:2605
SELECT ST_GEOMFROMGEOJSON(
"{                          "
"  \"type\": \"Polygon\",   "
"  \"coordinates\":         "
"  [ [                      "
"    [ 100.0, 0.0 ],        "
"    [ 100.0, 0.0 ],        "
"    [ 100.0, 0.0 ]         "
"  ] ]                      "
"}                          "
);
--#
-- source: suite/gis/t/geojson_functions.test:2619
SELECT ST_GEOMFROMGEOJSON(
"{                          "
"  \"type\": \"Polygon\",   "
"  \"coordinates\":         "
"  [ [                      "
"    [ 100.0, 0.0 ],        "
"    [ 101.0, 0.0 ],        "
"    [ 102.0, 0.0 ],        "
"    [ 100.1, 0.0 ]         "
"  ] ]                      "
"}                          "
);
--#
-- source: suite/gis/t/geojson_functions.test:2633
SELECT ST_GEOMFROMGEOJSON(
"{                        "
"  \"type\": \"Polygon\", "
"  \"coordinates\":       "
"  [ [                    "
"    [ 100.0, 0.0 ],      "
"    [ 101.0, 0.0 ],      "
"    [ 102.0, 0.0 ],      "
"    [ 100.0, 0.1 ]       "
"  ] ]                    "
"}                        "
);
--#
-- source: suite/gis/t/geojson_functions.test:2647
SELECT ST_GEOMFROMGEOJSON(
"{                          "
"  \"type\": \"Polygon\",   "
"  \"coordinates\":         "
"  [                        "
"    [                      "
"      [ 100.0, 0.0 ],      "
"      [ 101.0, 0.0 ],      "
"      [ 102.0, 0.0 ],      "
"      [ 100.0, 0.0 ]       "
"    ],                     "
"    [                      "
"      [ 10.0, 2.0 ],       "
"      [ 11.0, 2.2 ],       "
"      [ 12.0, 2.3 ],       "
"      [ 10.0, 2.1 ]        "
"    ]                      "
"  ]                        "
"}                          "
);
--#
-- source: suite/gis/t/geojson_functions.test:2669
SELECT ST_GEOMFROMGEOJSON(
"{                        "
"  \"type\": \"Polygon\", "
"  \"coordinates\":       "
"  [                      "
"    [                    "
"      [ 100.0, 0.0 ],    "
"      [ 101.0, 0.0 ],    "
"      [ 102.0, 0.0 ],    "
"      [ 100.0, 0.0 ]     "
"    ],                   "
"    [                    "
"      [ 10.0, 2.0 ],     "
"      [ 11.0, 2.2 ],     "
"      [ 12.0, 2.3 ],     "
"      [ 10.1, 2.0 ]      "
"    ]                    "
"  ]                      "
"}                        "
);
--#
-- source: suite/gis/t/geojson_functions.test:2693
SELECT ST_GEOMFROMGEOJSON(
"{                            "
"  \"type\": \"MultiPoint\",  "
"  \"coordinates\": [ ]       "
"}                            "
);
--#
-- source: suite/gis/t/geojson_functions.test:2701
SELECT ST_GEOMFROMGEOJSON(
"{                            "
"  \"type\": \"MultiPoint\",  "
"  \"coordinates\": [ [ ] ]   "
"}                            "
);
--#
-- source: suite/gis/t/geojson_functions.test:2709
SELECT ST_GEOMFROMGEOJSON(
"{                                "
"  \"type\": \"MultiPoint\",      "
"  \"coordinates\": [ [ [ ] ] ]   "
"}                                "
);
--#
-- source: suite/gis/t/geojson_functions.test:2717
SELECT ST_GEOMFROMGEOJSON(
"{                                  "
"  \"type\": \"MultiPoint\",        "
"  \"coordinates\": [ 100.0, 0.0 ]  "
"}                                  "
);
--#
-- source: suite/gis/t/geojson_functions.test:2725
SELECT ST_GEOMFROMGEOJSON(
"{                                          "
"  \"type\": \"MultiPoint\",                "
"  \"coordinates\": [ [ [ 100.0, 0.0 ] ] ]  "
"}                                          "
);
--#
-- source: suite/gis/t/geojson_functions.test:2735
SELECT ST_GEOMFROMGEOJSON(
"{                                "
"  \"type\": \"MultiLineString\", "
"  \"coordinates\": [ ]           "
"}                                "
);
--#
-- source: suite/gis/t/geojson_functions.test:2743
SELECT ST_GEOMFROMGEOJSON(
"{                                  "
"  \"type\": \"MultiLineString\",   "
"  \"coordinates\": [ [ ] ]         "
"}                                  "
);
--#
-- source: suite/gis/t/geojson_functions.test:2751
SELECT ST_GEOMFROMGEOJSON(
"{                                  "
"  \"type\": \"MultiLineString\",   "
"  \"coordinates\": [ [ [ ] ] ]     "
"}                                  "
);
--#
-- source: suite/gis/t/geojson_functions.test:2759
SELECT ST_GEOMFROMGEOJSON(
"{                                    "
"  \"type\": \"MultiLineString\",     "
"  \"coordinates\": [ [ [ [ ] ] ] ]   "
"}                                    "
);
--#
-- source: suite/gis/t/geojson_functions.test:2767
SELECT ST_GEOMFROMGEOJSON(
"{                                  "
"  \"type\": \"MultiLineString\",   "
"  \"coordinates\": [ 100.0, 0.0 ]  "
"}                                  "
);
--#
-- source: suite/gis/t/geojson_functions.test:2775
SELECT ST_GEOMFROMGEOJSON(
"{                                      "
"  \"type\": \"MultiLineString\",       "
"  \"coordinates\": [ [ 100.0, 0.0 ] ]  "
"}                                      "
);
--#
-- source: suite/gis/t/geojson_functions.test:2783
SELECT ST_GEOMFROMGEOJSON(
"{                                              "
"  \"type\": \"MultiLineString\",               "
"  \"coordinates\": [ [ [ [ 100.0, 0.0 ] ] ] ]  "
"}                                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2793
SELECT ST_GEOMFROMGEOJSON(
"{                              "
"  \"type\": \"MultiPolygon\",  "
"  \"coordinates\": [ ]         "
"}                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2801
SELECT ST_GEOMFROMGEOJSON(
"{                              "
"  \"type\": \"MultiPolygon\",  "
"  \"coordinates\": [ [ ] ]     "
"}                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2809
SELECT ST_GEOMFROMGEOJSON(
"{                              "
"  \"type\": \"MultiPolygon\",  "
"  \"coordinates\": [ [ [ ] ] ] "
"}                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2817
SELECT ST_GEOMFROMGEOJSON(
"{                                  "
"  \"type\": \"MultiPolygon\",      "
"  \"coordinates\": [ [ [ [ ] ] ] ] "
"}                                  "
);
--#
-- source: suite/gis/t/geojson_functions.test:2825
SELECT ST_GEOMFROMGEOJSON(
"{                                  "
"  \"type\": \"MultiPolygon\",      "
"  \"coordinates\": [ 102.0, 2.0 ]  "
"}                                  "
);
--#
-- source: suite/gis/t/geojson_functions.test:2833
SELECT ST_GEOMFROMGEOJSON(
"{                              "
"  \"type\": \"MultiPolygon\",  "
"  \"coordinates\":             "
"  [                            "
"    [ 102.0, 2.0 ],            "
"    [ 103.0, 2.0 ],            "
"    [ 103.0, 3.0 ],            "
"    [ 102.0, 3.0 ],            "
"    [ 102.0, 2.0 ],            "
"    [ 100.0, 0.0 ],            "
"    [ 101.0, 0.0 ],            "
"    [ 101.0, 1.0 ],            "
"    [ 100.0, 1.0 ],            "
"    [ 100.0, 0.0 ]             "
"  ]                            "
"}                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2853
SELECT ST_GEOMFROMGEOJSON(
"{                              "
"  \"type\": \"MultiPolygon\",  "
"  \"coordinates\":             "
"  [                            "
"    [                          "
"      [ 102.0, 2.0 ],          "
"      [ 103.0, 2.0 ],          "
"      [ 103.0, 3.0 ],          "
"      [ 102.0, 3.0 ],          "
"      [ 102.0, 2.0 ]           "
"    ],                         "
"    [                          "
"      [ 100.0, 0.0 ],          "
"      [ 101.0, 0.0 ],          "
"      [ 101.0, 1.0 ],          "
"      [ 100.0, 1.0 ],          "
"      [ 100.0, 0.0 ]           "
"    ]                          "
"  ]                            "
"}                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2877
SELECT ST_GEOMFROMGEOJSON(
"{                              "
"  \"type\": \"MultiPolygon\",  "
"  \"coordinates\":             "
"  [                            "
"    [                          "
"      [                        "
"        [                      "
"          [ 102.0, 2.0 ],      "
"          [ 103.0, 2.0 ],      "
"          [ 103.0, 3.0 ],      "
"          [ 102.0, 3.0 ],      "
"          [ 102.0, 2.0 ]       "
"        ]                      "
"      ]                        "
"    ],                         "
"    [                          "
"      [ 100.0, 0.0 ],          "
"      [ 101.0, 0.0 ],          "
"      [ 101.0, 1.0 ],          "
"      [ 100.0, 1.0 ],          "
"      [ 100.0, 0.0 ]           "
"    ]                          "
"  ]                            "
"}                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2907
SELECT ST_GEOMFROMGEOJSON(
"{                                              "
"  \"type\": \"MultiPolygon\",                  "
"  \"coordinates\": [ [ [ [ 102.0, 2.0 ] ] ] ]  "
"}                                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2915
SELECT ST_GEOMFROMGEOJSON(
"{                              "
"  \"type\": \"MultiPolygon\",  "
"  \"coordinates\":             "
"  [                            "
"    [                          "
"      [                        "
"        [ 103.0, 3.0 ],        "
"        [ 102.0, 2.0 ]         "
"      ]                        "
"    ]                          "
"  ]                            "
"}                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2931
SELECT ST_GEOMFROMGEOJSON(
"{                              "
"  \"type\": \"MultiPolygon\",  "
"  \"coordinates\":             "
"  [                            "
"    [                          "
"      [                        "
"        [ 102.0, 2.0 ],        "
"        [ 103.0, 3.0 ],        "
"        [ 102.0, 2.0 ]         "
"      ]                        "
"    ]                          "
"  ]                            "
"}                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2949
SELECT ST_GEOMFROMGEOJSON(
"{                              "
"  \"type\": \"MultiPolygon\",  "
"  \"coordinates\":             "
"  [                            "
"    [                          "
"      [                        "
"        [ 102.0, 2.0 ],        "
"        [ 103.0, 2.0 ],        "
"        [ 103.0, 3.0 ],        "
"        [ 102.1, 2.0 ]         "
"      ]                        "
"    ]                          "
"  ]                            "
"}                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2967
SELECT ST_GEOMFROMGEOJSON(
"{                              "
"  \"type\": \"MultiPolygon\",  "
"  \"coordinates\":             "
"  [                            "
"    [                          "
"      [                        "
"        [ 102.0, 2.0 ],        "
"        [ 103.0, 2.0 ],        "
"        [ 103.0, 3.0 ],        "
"        [ 102.0, 2.1 ]         "
"      ]                        "
"    ]                          "
"  ]                            "
"}                              "
);
--#
-- source: suite/gis/t/geojson_functions.test:2991
SELECT ST_GEOMFROMGEOJSON(
"{                                    "
"  \"type\": \"GeometryCollection\",  "
"  \"geometries\": [ [ ] ]            "
"}                                    "
);
--#
-- source: suite/gis/t/geojson_functions.test:2999
SELECT ST_GEOMFROMGEOJSON(
"{                                    "
"  \"type\": \"GeometryCollection\",  "
"  \"geometries\": [10, 20]           "
"}                                    "
);
--#
-- source: suite/gis/t/geojson_functions.test:3007
SELECT ST_GEOMFROMGEOJSON(
"{                                      "
"  \"type\": \"GeometryCollection\",    "
"  \"geometries\": [\"foo\", \"bar\"]   "
"}                                      "
);
--#
-- source: suite/gis/t/geojson_functions.test:3015
SELECT ST_GEOMFROMGEOJSON(
"{                                    "
"  \"type\": \"GeometryCollection\",  "
"  \"geometries\": [ foo ]            "
"}                                    "
);
--#
-- source: suite/gis/t/geojson_functions.test:3023
SELECT ST_GEOMFROMGEOJSON(
"{                                    "
"  \"type\": \"GeometryCollection\",  "
"  \"geometries\": [ null ]           "
"}                                    "
);
--#
-- source: suite/gis/t/geojson_functions.test:3031
SELECT ST_GEOMFROMGEOJSON(
"{                                                          "
"  \"type\": \"GeometryCollection\",                        "
"  \"geometries\":                                          "
"  [                                                        "
"    {   \"type\": \"Point\",   \"coordinates\": [1, 2] },  "
"    [ ]                                                    "
"  ]                                                        "
"}                                                          "
);
--#
-- source: suite/gis/t/geojson_functions.test:3043
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(10 11)"), 5, 0)));
--#
-- source: suite/gis/t/geojson_functions.test:3045
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(-10 -11)"), 5, 1)));
--#
-- source: suite/gis/t/geojson_functions.test:3048
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(1.7976931348623157E+308 1.7976931348623157E+308)"), 100, 2), 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:3051
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("POINT(1.7976931348623157E-308 1.7976931348623157E-308)"), 100, 3), 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:3053
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("LINESTRING(30 10, 10 30, 40 40)"), 10, 4)));
--#
-- source: suite/gis/t/geojson_functions.test:3055
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("LINESTRING(0 0, 0 10, 10 10, 10 0)"), 10, 5)));
--#
-- source: suite/gis/t/geojson_functions.test:3057
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("POLYGON((30 10, 40 40, 20 40, 10 20,30 10))"), 20, 6)));
--#
-- source: suite/gis/t/geojson_functions.test:3059
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("POLYGON((35 10, 45 45, 15 40, 10 20, 35 10),"
                                    "(20 30, 35 35, 30 20,20 30))"), 20, 7)));
--#
-- source: suite/gis/t/geojson_functions.test:3062
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("MULTIPOINT(10 40, 40 30, 20 20, 30 10)"))));
--#
-- source: suite/gis/t/geojson_functions.test:3064
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("MULTIPOINT(0 0, 10 10, 20 20, 30 30, 40 40)"))));
--#
-- source: suite/gis/t/geojson_functions.test:3066
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("MULTILINESTRING((10 10, 20 20, 10 40),"
                                    "(40 40, 30 30, 40 20, 30 10))"))));
--#
-- source: suite/gis/t/geojson_functions.test:3070
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("MULTILINESTRING((10 10, 20 20, 10 40),"
                                    "(40 40, 30 30, 40 20, 30 10),"
                                    "(10 10, 20 20, 50 50, 100 100))")), 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:3074
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("MULTIPOLYGON(((40 40, 20 45, 45 30, 40 40)),"
                                    "((20 35, 10 30, 10 10, 30 5, 45 20, 20 35)))"))));
--#
-- source: suite/gis/t/geojson_functions.test:3077
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("MULTIPOLYGON(((40 40, 20 45, 45 30, 40 40)),"
                                    "((20 35, 10 30, 10 10, 30 5, 45 20, 20 35),"
                                    "(30 20, 20 15, 20 25, 30 20)))"))));
--#
-- source: suite/gis/t/geojson_functions.test:3081
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("GEOMETRYCOLLECTION()"))));
--#
-- source: suite/gis/t/geojson_functions.test:3083
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 20)))"))));
--#
-- source: suite/gis/t/geojson_functions.test:3085
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))"))));
--#
-- source: suite/gis/t/geojson_functions.test:3088
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("GEOMETRYCOLLECTION( "
                                    "GEOMETRYCOLLECTION(POINT(10 20)),"
                                    "GEOMETRYCOLLECTION(LINESTRING(0 0, 100 100)),"
                                    "GEOMETRYCOLLECTION(POLYGON((0 0, 0 10, 10 10, 0 0)))"
                                    ")"
                                  )), 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:3095
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("GEOMETRYCOLLECTION( "
                                    "POINT(4 6),"
                                    "LINESTRING(4 6,7 10),"
                                    "POLYGON ((30 10, 40 40, 20 40, 10 20, 30 10)),"
                                    "MULTIPOINT (10 40, 40 30, 20 20, 30 10),"
                                    "MULTILINESTRING ((10 10, 20 20, 10 40),"
                                      "(40 40, 30 30, 40 20, 30 10)),"
                                    "MULTIPOLYGON (((30 20, 45 40, 10 40, 30 20)),"
                                      "((15 5, 40 10, 10 20, 5 10, 15 5)))"
                                    ")"
                                  ))));
--#
-- source: suite/gis/t/geojson_functions.test:3107
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(ST_ASGEOJSON(ST_GEOMFROMTEXT("GEOMETRYCOLLECTION( "
                                    "POINT(4 6),"
                                    "GEOMETRYCOLLECTION("
                                      "POLYGON ((30 10, 40 40, 20 40, 10 20, 30 10)),"
                                      "MULTIPOINT (10 40, 40 30, 20 20, 30 10),"
                                      "MULTILINESTRING ((10 10, 20 20, 10 40),"
                                        "(40 40, 30 30, 40 20, 30 10)),"
                                      "MULTIPOLYGON (((30 20, 45 40, 10 40, 30 20)),"
                                        "((15 5, 40 10, 10 20, 5 10, 15 5)))"
                                      "),"
                                    "POINT(6 4)"
                                    ")"
                                  ))));
--#
-- source: suite/gis/t/geojson_functions.test:3121
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [102.0, 0.0]}"));
--#
-- source: suite/gis/t/geojson_functions.test:3124
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"LineString\", \"coordinates\": "
  "[ [102.0, 0.0], [103.0, 1.0], [104.0, 0.0], [105.0, 1.0] ] }"));
--#
-- source: suite/gis/t/geojson_functions.test:3128
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"MultiPoint\", \"coordinates\": "
  "[ [-105.01, 39.57],[-80.66, 35.0] ] }"));
--#
-- source: suite/gis/t/geojson_functions.test:3132
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"MultiLineString\", \"coordinates\":      "
"  [                                                      "
"    [                                                    "
"      [-101.5, 39.662],                                  "
"      [-101.75, 39.2415],                                "
"      [-101.23, 39.2415],                                "
"      [-101.749, 39.7984],                               "
"      [-101.5, 39.011]                                   "
"    ],                                                   "
"    [                                                    "
"      [-99.23, 38.6605],                                 "
"      [-99.56, 38.727],                                  "
"      [-99.25, 38.018]                                   "
"    ],                                                   "
"    [                                                    "
"      [-98.499, 38.913],                                 "
"      [-98.499, 38.913],                                 "
"      [-98.38, 38.15],                                   "
"      [-97.5, 38.629]                                    "
"    ]                                                    "
"  ]                                                      "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3156
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Polygon\", \"coordinates\":      "
"  [                                              "
"    [                                            "
"      [41.83, 71.01],                            "
"      [56.95, 33.75],                            "
"      [21.79, 36.56],                            "
"      [41.83, 71.01]                             "
"    ]                                            "
"  ]                                              "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3168
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Polygon\", \"coordinates\":      "
"  [                                              "
"    [                                            "
"      [41.83, 71.01],                            "
"      [56.95, 33.75],                            "
"      [21.79, 36.56],                            "
"      [41.83, 71.01]                             "
"    ],                                           "
"    [                                            "
"      [15.40, 15.40],                            "
"      [15.40, 25.40],                            "
"      [25.40, 25.40],                            "
"      [15.40, 15.40]                             "
"    ]                                            "
"  ]                                              "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3186
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"MultiPolygon\", \"coordinates\":     "
"  [                                                  "
"    [                                                "
"      [                                              "
"        [102.0, 2.0],                                "
"        [103.0, 2.0],                                "
"        [103.0, 3.0],                                "
"        [102.0, 3.0],                                "
"        [102.0, 2.0]                                 "
"      ]                                              "
"    ],                                               "
"    [                                                "
"      [                                              "
"        [100.0, 0.0],                                "
"        [101.0, 0.0],                                "
"        [101.0, 1.0],                                "
"        [100.0, 1.0],                                "
"        [100.0, 0.0]                                 "
"      ]                                              "
"    ]                                                "
"  ]                                                  "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3210
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"MultiPolygon\", \"coordinates\":     "
"  [                                                  "
"    [                                                "
"      [                                              "
"        [102.0, 2.0],                                "
"        [103.0, 2.0],                                "
"        [103.0, 3.0],                                "
"        [102.0, 3.0],                                "
"        [102.0, 2.0]                                 "
"      ],                                             "
"      [                                              "
"        [1.0, 0.0],                                  "
"        [0.0, 0.0],                                  "
"        [0.0, 1.0],                                  "
"        [1.0, 0.0]                                   "
"      ]                                              "
"    ],                                               "
"    [                                                "
"      [                                              "
"        [100.0, 0.0],                                "
"        [101.0, 0.0],                                "
"        [101.0, 1.0],                                "
"        [100.0, 1.0],                                "
"        [100.0, 0.0]                                 "
"      ]                                              "
"    ]                                                "
"  ]                                                  "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3240
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"GeometryCollection\", \"geometries\":    "
"    [ ]                                                  "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3245
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"GeometryCollection\", \"geometries\":          "
"    [                                                          "
"      { \"type\": \"GeometryCollection\", \"geometries\":      "
"        [                                                      "
"          { \"type\": \"GeometryCollection\", \"geometries\":  "
"            [ ]                                                "
"          }                                                    "
"        ]                                                      "
"      }                                                        "
"    ]                                                          "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3258
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"GeometryCollection\", \"geometries\":    "
"    [                                                    "
"      { \"type\": \"LineString\", \"coordinates\":       "
"        [                                                "
"          [102.0, 0.0],                                  "
"          [103.0, 1.0],                                  "
"          [104.0, 0.0],                                  "
"          [105.0, 1.0]                                   "
"        ]                                                "
"      },                                                 "
"      { \"type\": \"LineString\", \"coordinates\":       "
"        [                                                "
"          [102.0, 0.0],                                  "
"          [103.0, 1.0],                                  "
"          [104.0, 0.0],                                  "
"          [105.0, 1.0]                                   "
"        ]                                                "
"      }                                                  "
"    ]                                                    "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3280
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"GeometryCollection\", \"geometries\":    "
"    [                                                    "
"      { \"type\": \"LineString\", \"coordinates\":       "
"        [                                                "
"          [102.0, 0.0],                                  "
"          [103.0, 1.0],                                  "
"          [104.0, 0.0],                                  "
"          [105.0, 1.0]                                   "
"        ]                                                "
"      },                                                 "
"      { \"type\": \"LineString\", \"coordinates\":       "
"        [                                                "
"          [102.0, 0.0],                                  "
"          [103.0, 1.0],                                  "
"          [104.0, 0.0],                                  "
"          [105.0, 1.0]                                   "
"        ]                                                "
"      },                                                 "
"      { \"type\": \"Point\", \"coordinates\":            "
"        [102.0, 0.0]                                     "
"      }                                                  "
"    ]                                                    "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3305
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"GeometryCollection\", \"geometries\":      "
"    [                                                      "
"      { \"type\": \"Point\", \"coordinates\":              "
"        [102.0, 0.5]                                       "
"      },                                                   "
"      { \"type\": \"Point\", \"coordinates\":              "
"        [102.0, 0.5]                                       "
"      },                                                   "
"      { \"type\": \"GeometryCollection\", \"geometries\":  "
"        [                                                  "
"          { \"type\": \"Point\", \"coordinates\":          "
"            [102.0, 0.5]                                   "
"          },                                               "
"          { \"type\": \"Point\", \"coordinates\":          "
"            [102.0, 0.5]                                   "
"          }                                                "
"        ]                                                  "
"      },                                                   "
"      { \"type\": \"Point\", \"coordinates\":              "
"        [102.0, 0.5]                                       "
"      }                                                    "
"    ]                                                      "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3330
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"GeometryCollection\", \"geometries\":      "
"    [                                                      "
"      { \"type\": \"MultiPoint\", \"coordinates\":         "
"        [                                                  "
"          [-105.01, 39.57],                                "
"          [-80.66, 35.0]                                   "
"        ]                                                  "
"      },                                                   "
"      { \"type\": \"Point\", \"coordinates\":              "
"        [102.0, 0.5]                                       "
"      },                                                   "
"      { \"type\": \"Point\", \"coordinates\":              "
"        [102.0, 0.5]                                       "
"      },                                                   "
"      { \"type\": \"GeometryCollection\", \"geometries\":  "
"        [                                                  "
"          { \"type\": \"Point\", \"coordinates\":          "
"            [102.0, 0.5]                                   "
"          },                                               "
"          { \"type\": \"Point\", \"coordinates\":          "
"            [102.0, 0.5]                                   "
"          }                                                "
"        ]                                                  "
"      },                                                   "
"      { \"type\": \"Point\", \"coordinates\":              "
"        [102.0, 0.5]                                       "
"      }                                                    "
"    ]                                                      "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3361
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"GeometryCollection\", \"geometries\":      "
"  [                                                        "
"    { \"type\": \"Point\", \"coordinates\":                "
"      [-105.01621, 39.57422]                               "
"    },                                                     "
"    { \"type\": \"MultiPoint\", \"coordinates\":           "
"      [                                                    "
"        [-105.01, 39.57],                                  "
"        [-80.66, 35.05]                                    "
"      ]                                                    "
"    },                                                     "
"    { \"type\": \"LineString\", \"coordinates\":           "
"      [                                                    "
"        [-101.5, 39.662],                                  "
"        [-101.75, 39.2415],                                "
"        [-101.64, 39.2415]                                 "
"      ]                                                    "
"    },                                                     "
"    { \"type\": \"MultiLineString\", \"coordinates\":      "
"      [                                                    "
"        [                                                  "
"          [-101.5, 39.662],                                "
"          [-101.75, 39.2415],                              "
"          [-101.23, 39.2415],                              "
"          [-101.749, 39.7984],                             "
"          [-101.5, 39.011]                                 "
"        ],                                                 "
"        [                                                  "
"          [-99.23, 38.6605],                               "
"          [-99.56, 38.727],                                "
"          [-99.25, 38.018]                                 "
"        ],                                                 "
"        [                                                  "
"          [-98.499, 38.913],                               "
"          [-98.499, 38.913],                               "
"          [-98.38, 38.15],                                 "
"          [-97.5, 38.629]                                  "
"        ]                                                  "
"      ]                                                    "
"    },                                                     "
"    { \"type\": \"Polygon\", \"coordinates\":              "
"      [                                                    "
"        [                                                  "
"          [41.83,71.01],                                   "
"          [56.95,33.75],                                   "
"          [21.79,36.56],                                   "
"          [41.83,71.01]                                    "
"        ]                                                  "
"      ]                                                    "
"    },                                                     "
"    {   \"type\": \"MultiPolygon\", \"coordinates\":       "
"      [                                                    "
"        [                                                  "
"          [                                                "
"            [102.0, 2.0],                                  "
"            [103.0, 2.0],                                  "
"            [103.0, 3.0],                                  "
"            [102.0, 3.0],                                  "
"            [102.0, 2.0]                                   "
"          ]                                                "
"        ],                                                 "
"        [                                                  "
"          [                                                "
"            [100.0, 0.0],                                  "
"            [101.0, 0.0],                                  "
"            [101.0, 1.0],                                  "
"            [100.0, 1.0],                                  "
"            [100.0, 0.0]                                   "
"          ]                                                "
"        ]                                                  "
"      ]                                                    "
"    }                                                      "
"  ]                                                        "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3437
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  {                                                              "
"  \"type\": \"Feature\", \"id\": \"stadium\", \"geometry\":      "
"    { \"type\": \"Point\", \"coordinates\":                      "
"      [-104.99404, 39.75621]                                     "
"    },                                                           "
"  \"properties\":                                                "
"    {                                                            "
"      \"name\": \"Coors Field\",                                 "
"      \"amenity\": \"Baseball Stadium\",                         "
"      \"popupContent\": \"This is where the Rockies play!\"      "
"    }                                                            "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3451
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"FeatureCollection\", \"features\":     "
"    [                                                  "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\", \"coordinates\":        "
"          [-80.83775386582222, 35.24980190252168]      "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS CENTER\",            "
"          \"address\": \"1326 WOODWARD AV\"            "
"        }                                              "
"      },                                               "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\", \"coordinates\":        "
"          [-80.83827000459532, 35.25674709224663]      "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS NEIGHBORHOOD PARK\", "
"          \"address\": \"2605  DOUBLE OAKS RD\"        "
"        }                                              "
"      }                                                "
"    ]                                                  "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3477
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  {   \"type\": \"FeatureCollection\", \"features\":   "
"    [                                                  "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\", \"coordinates\":        "
"          [-80.83775386582222, 35.24980190252168]      "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS CENTER\",            "
"          \"address\": \"1326 WOODWARD AV\"            "
"        }                                              "
"      },                                               "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\", \"coordinates\":        "
"          [-80.83827000459532, 35.25674709224663]      "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS NEIGHBORHOOD PARK\", "
"          \"address\": \"2605  DOUBLE OAKS RD\"        "
"        }                                              "
"      },                                               "
"      { \"type\": \"Feature\", \"geometry\":           "
"        null,                                          "
"      \"properties\":                                  "
"        {                                              "
"          \"descr\": \"A NULL/EMPTY POINT\"            "
"        }                                              "
"      },                                               "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\", \"coordinates\":        "
"          [-87.83827000459532, 42.0]                   "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS NEIGHBORHOOD PARK\", "
"          \"address\": \"2605  DOUBLE OAKS RD\"        "
"        }                                              "
"      }                                                "
"    ]                                                  "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3521
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [1.23e3, 2.2e-1]}", 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:3525
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [1e-300, 1e300]}", 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:3529
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [1.7976931348623157E+308, -1.7976931348623157E+308]}", 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:3532
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
  "{ \"type\": \"Point\", \"coordinates\": [10, 20] }"));
--#
-- source: suite/gis/t/geojson_functions.test:3536
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"name\", \"properties\":            "
"          { \"name\": \"urn:ogc:def:crs:EPSG::1234\" }   "
"        }                                                "
"  }"), 5, 0);
--#
-- source: suite/gis/t/geojson_functions.test:3545
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"name\", \"properties\":            "
"          { \"name\": \"urn:ogc:def:crs:EPSG::1\" }      "
"        }                                                "
"  }"), 5, 1);
--#
-- source: suite/gis/t/geojson_functions.test:3554
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],            "
"      \"crs\":                                                 "
"        { \"type\": \"name\", \"properties\":                  "
"          { \"name\": \"urn:ogc:def:crs:EPSG::4294967295\" }   "
"        }                                                      "
"  }"), 5, 2);
--#
-- source: suite/gis/t/geojson_functions.test:3563
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"name\", \"properties\":            "
"          { \"name\": \"EPSG:234\" }                     "
"        }                                                "
"  }"), 5, 3);
--#
-- source: suite/gis/t/geojson_functions.test:3572
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"name\", \"properties\":            "
"          { \"name\": \"EPSG:1\" }                       "
"        }                                                "
"  }"), 5, 5);
--#
-- source: suite/gis/t/geojson_functions.test:3581
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\":                                           "
"        { \"type\": \"name\", \"properties\":            "
"          { \"name\": \"EPSG:4294967295\" }              "
"        }                                                "
"  }"), 5, 7);
--#
-- source: suite/gis/t/geojson_functions.test:3589
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],      "
"      \"crs\": null                                      "
"  }"));
--#
-- source: suite/gis/t/geojson_functions.test:3596
CREATE TABLE json_tbl
(
  id INT NOT NULL AUTO_INCREMENT,
  json_value JSON,
  PRIMARY KEY (id)
);
--#
-- source: suite/gis/t/geojson_functions.test:3603
INSERT INTO json_tbl (json_value) VALUES
('{ "type": "Point", "coordinates": [100.0, 0.0] }'),
('{
  "type": "LineString",
  "coordinates":
    [ [100.0, 0.0], [101.0, 1.0] ]
}'),
('{
  "type": "Polygon",
  "coordinates":
    [ [ [100.0, 0.0], [101.0, 0.0], [101.0, 1.0], [100.0, 1.0], [100.0, 0.0] ] ]
}'),
('{
  "type": "Polygon",
  "coordinates": [
    [ [100.0, 0.0], [101.0, 0.0], [101.0, 1.0], [100.0, 1.0], [100.0, 0.0] ],
    [ [100.2, 0.2], [100.8, 0.2], [100.8, 0.8], [100.2, 0.8], [100.2, 0.2] ]
  ]
}'),
('{
  "type": "MultiPoint",
  "coordinates": [ [100.0, 0.0], [101.0, 1.0] ]
}'),
('{ "type": "Point", "coordinates": [-12.144, 13.736489] }');
--#
-- source: suite/gis/t/geojson_functions.test:3628
SELECT ST_AsText(ST_GeomFromGeoJSON(json_value)) FROM json_tbl;
--#
-- source: suite/gis/t/geojson_functions.test:3629
DROP TABLE json_tbl;
--#
-- source: suite/gis/t/geojson_functions.test:3638
SELECT ST_GEOMFROMGEOJSON(
"{                                "
"  \"type1234567890\": \"Point\", "
"  \"coordinates\": [102, 11]     "
"}                                "
);
--#
-- source: suite/gis/t/geojson_functions.test:3646
SELECT ST_GEOMFROMGEOJSON(
"{                                "
"  \"type \": \"Point\",          "
"  \"coordinates\": [102, 11]     "
"}                                "
);
--#
-- source: suite/gis/t/geojson_functions.test:3654
SELECT ST_GEOMFROMGEOJSON(
"{                                "
"  \"type\": \"Point \",          "
"  \"coordinates\": [102, 11]     "
"}                                "
);
--#
-- source: suite/gis/t/geojson_functions.test:3662
SELECT ST_GEOMFROMGEOJSON(
"{                                "
"  \"type\": \"Pointt\",          "
"  \"coordinates\": [102, 11]     "
"}                                "
);
--#
-- source: suite/gis/t/geojson_functions.test:3670
SELECT ST_GEOMFROMGEOJSON(
"{                                "
"  \"type\": \"Point\",           "
"  \"coordinates \": [102, 11]    "
"}                                "
);
--#
-- source: suite/gis/t/geojson_functions.test:3678
SELECT ST_GEOMFROMGEOJSON(
"{                                "
"  \"type\": \"Point\",           "
"  \"coordinatess\": [102, 11]    "
"}                                "
);
--#
-- source: suite/gis/t/geojson_functions.test:3691
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"{                                  "
"  \"type\": \"Point\",             "
"  \"coordinates\": [102.0000, 11]  "
"}                                  "
));
--#
-- source: suite/gis/t/geojson_functions.test:3698
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"{                                    "
"  \"type\": \"Point\",               "
"  \"coordinates\": [102.00000, 11]   "
"}                                    "
));
--#
-- source: suite/gis/t/geojson_functions.test:3705
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"{                                    "
"  \"type\": \"Point\",               "
"  \"coordinates\": [102.000000, 11]  "
"}                                    "
));
--#
-- source: suite/gis/t/geojson_functions.test:3712
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"{                                  "
"  \"type\": \"Point\",             "
"  \"coordinates\": [10.0000, 11]  "
"}                                  "
));
--#
-- source: suite/gis/t/geojson_functions.test:3719
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"{                                    "
"  \"type\": \"Point\",               "
"  \"coordinates\": [10.00000, 11]   "
"}                                    "
));
--#
-- source: suite/gis/t/geojson_functions.test:3726
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"{                                    "
"  \"type\": \"Point\",               "
"  \"coordinates\": [10.000000, 11]  "
"}                                    "
));
--#
-- source: suite/gis/t/geojson_functions.test:3733
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"{                                                                "
"  \"type\": \"Point\",                                           "
"  \"coordinates\": [10.00000000000000000000000000000000000, 11]  "
"}                                                                "
));
--#
-- source: suite/gis/t/geojson_functions.test:3740
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"{                                  "
"  \"type\": \"Point\",             "
"  \"coordinates\": [102, 11.0000]  "
"}                                  "
));
--#
-- source: suite/gis/t/geojson_functions.test:3747
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"{                                   "
"  \"type\": \"Point\",              "
"  \"coordinates\": [102, 11.00000]  "
"}                                   "
));
--#
-- source: suite/gis/t/geojson_functions.test:3754
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
"{                                    "
"  \"type\": \"Point\",               "
"  \"coordinates\": [102, 11.000000]  "
"}                                    "
));
--#
-- source: suite/gis/t/geojson_functions.test:3765
SELECT ST_ASGEOJSON(POINT(1, 1), -9223372036854775808);
--#
-- source: suite/gis/t/geojson_functions.test:3768
SELECT ST_ASGEOJSON(POINT(1, 1), 10, -9223372036854775808);
--#
-- source: suite/gis/t/geojson_functions.test:3771
SELECT ST_ASGEOJSON(POINT(1, 1), 18446744073709551615);
--#
-- source: suite/gis/t/geojson_functions.test:3774
SELECT ST_ASGEOJSON(POINT(1, 1), 10, 18446744073709551615);
--#
-- source: suite/gis/t/geojson_functions.test:3777
SELECT ST_GEOMFROMGEOJSON('{"type":"Point", "coordinates":[10, 20]}', 1, -9223372036854775808);
--#
-- source: suite/gis/t/geojson_functions.test:3780
SELECT ST_GEOMFROMGEOJSON('{"type":"Point", "coordinates":[10, 20]}', -9223372036854775808);
--#
-- source: suite/gis/t/geojson_functions.test:3783
SELECT ST_GEOMFROMGEOJSON('{"type":"Point", "coordinates":[10, 20]}', 1, 18446744073709551615);
--#
-- source: suite/gis/t/geojson_functions.test:3786
SELECT ST_GEOMFROMGEOJSON('{"type":"Point", "coordinates":[10, 20]}', 18446744073709551615);
--#
-- source: suite/gis/t/geojson_functions.test:3790
SELECT ST_ASGEOJSON(POINT(1, 1), -9223372036854775809);
--#
-- source: suite/gis/t/geojson_functions.test:3793
SELECT ST_ASGEOJSON(POINT(1, 1), 10, -9223372036854775809);
--#
-- source: suite/gis/t/geojson_functions.test:3796
SELECT ST_ASGEOJSON(POINT(1, 1), 18446744073709551616);
--#
-- source: suite/gis/t/geojson_functions.test:3799
SELECT ST_ASGEOJSON(POINT(1, 1), 10, 18446744073709551616);
--#
-- source: suite/gis/t/geojson_functions.test:3802
SELECT ST_GEOMFROMGEOJSON('{"type":"Point", "coordinates":[10, 20]}', 1, -9223372036854775809);
--#
-- source: suite/gis/t/geojson_functions.test:3805
SELECT ST_GEOMFROMGEOJSON('{"type":"Point", "coordinates":[10, 20]}', -9223372036854775809);
--#
-- source: suite/gis/t/geojson_functions.test:3808
SELECT ST_GEOMFROMGEOJSON('{"type":"Point", "coordinates":[10, 20]}', 1, 18446744073709551616);
--#
-- source: suite/gis/t/geojson_functions.test:3811
SELECT ST_GEOMFROMGEOJSON('{"type":"Point", "coordinates":[10, 20]}', 18446744073709551616);
--#
-- source: suite/gis/t/geojson_functions.test:3816
CREATE TABLE geojson(
  gid INT NOT NULL AUTO_INCREMENT,
  geojson_value TEXT,
  PRIMARY KEY (`gid`)
);
--#
-- source: suite/gis/t/geojson_functions.test:3822
INSERT INTO geojson (geojson_value) VALUES
(ST_AsGeoJSON(ST_GeomFromText('POINT(10 11)', 4326), 100, 2)),
(ST_AsGeoJSON(ST_GeomFromText('POINT(-1.324 66.231)', 0), 100, 2)),
(ST_AsGeoJSON(ST_GeomFromText('POINT(98.344 -23.001)', 0), 100, 2)),
(ST_AsGeoJSON(ST_GeomFromText('POINT(0.0 0.0)', 0), 100, 2));
--#
-- source: suite/gis/t/geojson_functions.test:3828
SELECT ST_AsText(ST_GeomFromGeoJSON(geojson_value)) FROM geojson;
--#
-- source: suite/gis/t/geojson_functions.test:3830
SELECT ST_SRID(ST_GeomFromGeoJSON(geojson_value)) FROM geojson;
--#
-- source: suite/gis/t/geojson_functions.test:3832
DROP TABLE geojson;
--#
-- source: suite/gis/t/geojson_functions.test:3839
SELECT ST_GEOMFROMGEOJSON('1E-36181012216111515851075235238');
--#
-- source: suite/gis/t/geojson_functions.test:3841
SELECT ST_GEOMFROMGEOJSON('-1E-36181012216111515851075235238');
--#
-- source: suite/gis/t/geojson_functions.test:3843
SELECT ST_GEOMFROMGEOJSON('1E+36181012216111515851075235238');
--#
-- source: suite/gis/t/geojson_functions.test:3845
SELECT ST_GEOMFROMGEOJSON('-1E+36181012216111515851075235238');
--#
-- source: suite/gis/t/geojson_functions.test:3854
SELECT ST_GeomFromGeoJSON(REPEAT('[', 1000));
--#
-- source: suite/gis/t/geojson_functions.test:3857
SELECT ST_GeomFromGeoJSON(REPEAT('{"foo":', 1000));
--#
-- source: suite/gis/t/geojson_functions.test:3865
CREATE TABLE t (a INT) ENGINE=InnoDB;
--#
-- source: suite/gis/t/geojson_functions.test:3866
INSERT INTO t (a) VALUES (0), (1);
--#
-- source: suite/gis/t/geojson_functions.test:3867
SELECT 1 FROM t GROUP BY ST_AsGeoJSON(NULL, "1", NULL);
--#
-- source: suite/gis/t/geojson_functions.test:3868
SELECT 1 FROM t GROUP BY ST_AsGeoJSON(NULL, 5, 0);
--#
-- source: suite/gis/t/geojson_functions.test:3878
SELECT DISTINCT SQL_BIG_RESULT ST_GeomFromGeoJSON('1', 1, ST_SRID(a)) FROM t;
--#
-- source: suite/gis/t/geojson_functions.test:3886
SELECT ST_AsGeoJSON(@geometry);
--#
-- source: suite/gis/t/geojson_functions.test:3892
CREATE TABLE t1 (col1 JSON);
--#
-- source: suite/gis/t/geojson_functions.test:3894
INSERT INTO t1 (col1) VALUES
  ('{ "type": "Feature", "geometry": null, "properties": {} }');
--#
-- source: suite/gis/t/geojson_functions.test:3897
ALTER TABLE t1 ADD COLUMN `col2` geometry
  GENERATED ALWAYS AS (ST_GeomFromGeoJSON(col1->'$.geometry')) VIRTUAL;
--#
-- source: suite/gis/t/geojson_functions.test:3902
SELECT ST_GeomFromGeoJSON(CAST('null' AS JSON));
--#
-- source: suite/gis/t/geojson_functions.test:3903
SELECT ST_GeomFromGeoJSON('null');
--#
-- source: suite/gis/t/geojson_functions.test:3905
SELECT ST_GeomFromGeoJSON('Null');
--#
-- source: suite/gis/t/geojson_functions.test:3914
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT('POINT(0 0)', 0));
--#
-- source: suite/gis/t/geojson_functions.test:3915
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],               "
"      \"crs\":                                                    "
"        { \"type\": \"name\", \"properties\":                     "
"          { \"name\": \"urn:ogc:def:crs:OGC:1.3:crs84\" }         "
"        }                                                         "
"  }", 1, 0));
--#
-- source: suite/gis/t/geojson_functions.test:3924
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT('POINT(0 0)', 2000));
--#
-- source: suite/gis/t/geojson_functions.test:3925
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],               "
"      \"crs\":                                                    "
"        { \"type\": \"name\", \"properties\":                     "
"          { \"name\": \"urn:ogc:def:crs:OGC:1.3:crs84\" }         "
"        }                                                         "
"  }", 1, 2000));
--#
-- source: suite/gis/t/geojson_functions.test:3934
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT('POINT(0 0)', 4326));
--#
-- source: suite/gis/t/geojson_functions.test:3935
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  { \"type\": \"Point\", \"coordinates\": [10, 20],               "
"      \"crs\":                                                    "
"        { \"type\": \"name\", \"properties\":                     "
"          { \"name\": \"urn:ogc:def:crs:OGC:1.3:crs84\" }         "
"        }                                                         "
"  }", 1, 4326));
--#
-- source: suite/gis/t/geojson_functions.test:3948
SELECT ST_AsText(
  ST_GeomFromGeoJSON('{"type": "Point", "coordinates":[-180.0, 0.0]}')
);
--#
-- source: suite/gis/t/geojson_functions.test:3952
SELECT ST_AsText(
  ST_GeomFromGeoJSON('{"type": "Point", "coordinates":[-179.99999999999, 0.0]}')
);
--#
-- source: suite/gis/t/geojson_functions.test:3956
SELECT ST_AsText(
  ST_GeomFromGeoJSON('{"type": "Point", "coordinates":[180.0, 0.0]}')
);
--#
-- source: suite/gis/t/geojson_functions.test:3961
SELECT ST_AsText(
  ST_GeomFromGeoJSON('{"type": "Point", "coordinates":[180.000000000001, 0.0]}')
);
--#
-- source: suite/gis/t/geojson_functions.test:3966
SELECT ST_AsText(
  ST_GeomFromGeoJSON('{"type": "Point", "coordinates":[0.0, -90.000000000001]}')
);
--#
-- source: suite/gis/t/geojson_functions.test:3970
SELECT ST_AsText(
  ST_GeomFromGeoJSON('{"type": "Point", "coordinates":[0.0, -90.0]}')
);
--#
-- source: suite/gis/t/geojson_functions.test:3974
SELECT ST_AsText(
  ST_GeomFromGeoJSON('{"type": "Point", "coordinates":[0.0, 90.0]}')
);
--#
-- source: suite/gis/t/geojson_functions.test:3979
SELECT ST_AsText(
  ST_GeomFromGeoJSON('{"type": "Point", "coordinates":[0.0, 90.0000000000001]}')
);
--#
-- source: suite/gis/t/geojson_functions.test:3983
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  {   \"type\": \"FeatureCollection\",                 "
"      \"features\":                                    "
"    [                                                  "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\", \"coordinates\":        "
"          [-80.83775386582222, 35.24980190252168]      "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS CENTER\",            "
"          \"address\": \"1326 WOODWARD AV\"            "
"        }                                              "
"      },                                               "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\", \"coordinates\":        "
"          [-80.83827000459532, 35.25674709224663]      "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS NEIGHBORHOOD PARK\", "
"          \"address\": \"2605  DOUBLE OAKS RD\"        "
"        }                                              "
"      },                                               "
"      { \"type\": \"Feature\", \"geometry\":           "
"        null,                                          "
"      \"properties\":                                  "
"        {                                              "
"          \"descr\": \"A NULL/EMPTY POINT\"            "
"        }                                              "
"      },                                               "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\",                         "
"          \"crs\":                                     "
"            { \"type\": \"name\", \"properties\":      "
"              { \"name\": \"EPSG:4326\" }              "
"            },                                         "
"          \"coordinates\":                             "
"          [-87.83827000459532, 42.0]                   "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS NEIGHBORHOOD PARK\", "
"          \"address\": \"2605  DOUBLE OAKS RD\"        "
"        }                                              "
"      }                                                "
"    ]                                                  "
"  }")) AS srid;
--#
-- source: suite/gis/t/geojson_functions.test:4033
SELECT ST_SRID(ST_GEOMFROMGEOJSON(
"  {   \"type\": \"FeatureCollection\",                 "
"      \"features\":                                    "
"    [                                                  "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\", \"coordinates\":        "
"          [-80.83775386582222, 35.24980190252168]      "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS CENTER\",            "
"          \"address\": \"1326 WOODWARD AV\"            "
"        }                                              "
"      },                                               "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\", \"coordinates\":        "
"          [-80.83827000459532, 35.25674709224663]      "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS NEIGHBORHOOD PARK\", "
"          \"address\": \"2605  DOUBLE OAKS RD\"        "
"        }                                              "
"      },                                               "
"      { \"type\": \"Feature\", \"geometry\":           "
"        null,                                          "
"      \"properties\":                                  "
"        {                                              "
"          \"descr\": \"A NULL/EMPTY POINT\"            "
"        }                                              "
"      },                                               "
"      { \"type\": \"Feature\", \"geometry\":           "
"        { \"type\": \"Point\",                         "
"          \"crs\":                                     "
"            { \"type\": \"name\", \"properties\":      "
"              { \"name\": \"EPSG:2000\" }              "
"            },                                         "
"          \"coordinates\":                             "
"          [-87.83827000459532, 42.0]                   "
"        },                                             "
"      \"properties\":                                  "
"        {                                              "
"          \"name\": \"DOUBLE OAKS NEIGHBORHOOD PARK\", "
"          \"address\": \"2605  DOUBLE OAKS RD\"        "
"        }                                              "
"      }                                                "
"    ]                                                  "
"  }")) AS srid;
--#
-- source: suite/gis/t/geojson_functions.test:4088
SELECT JSON_ARRAY(ST_ASGEOJSON(ST_GEOMFROMTEXT('')), 1);
--#
-- source: suite/gis/t/geojson_functions.test:4092
SELECT JSON_ARRAY(ST_ASGEOJSON(0x00), 1);
--#
-- source: suite/gis/t/geojson_functions.test:4101
SELECT JSON_OBJECT('geom', ST_GeomFromText('POINT(1 2)'));
--#
-- source: suite/gis/t/geojson_functions.test:4102
SELECT CAST(ST_GeomFromText('POINT(1 2)') AS JSON);
--#
-- source: suite/gis/t/geojson_functions.test:4103
SELECT JSON_SET('{}', '$.geom', ST_GeomFromText('POINT(1 2)'));
--#
-- source: suite/gis/t/geojson_functions.test:4104
SELECT JSON_INSERT('{}', '$.geom', ST_GeomFromText('POINT(1 2)'));
--#
-- source: suite/gis/t/geojson_functions.test:4105
SELECT JSON_ARRAY_APPEND('[]', '$', ST_GeomFromText('POINT(1 2)'));
--#
-- source: suite/gis/t/geojson_functions.test:4108
SELECT JSON_OBJECT('geom', ST_GeomFromText('POINT(1 2)', 0));
--#
-- source: suite/gis/t/geojson_functions.test:4109
SELECT CAST(ST_GeomFromText('POINT(1 2)', 0) AS JSON);
--#
-- source: suite/gis/t/geojson_functions.test:4110
SELECT JSON_SET('{}', '$.geom', ST_GeomFromText('POINT(1 2)', 0));
--#
-- source: suite/gis/t/geojson_functions.test:4111
SELECT JSON_INSERT('{}', '$.geom', ST_GeomFromText('POINT(1 2)', 0));
--#
-- source: suite/gis/t/geojson_functions.test:4112
SELECT JSON_ARRAY_APPEND('[]', '$', ST_GeomFromText('POINT(1 2)', 0));
--#
-- source: suite/gis/t/geojson_functions.test:4115
SELECT JSON_OBJECT('geom', ST_GeomFromText('POINT(1 2)', 3857));
--#
-- source: suite/gis/t/geojson_functions.test:4116
SELECT CAST(ST_GeomFromText('POINT(1 2)', 3857) AS JSON);
--#
-- source: suite/gis/t/geojson_functions.test:4117
SELECT JSON_SET('{}', '$.geom', ST_GeomFromText('POINT(1 2)', 3857));
--#
-- source: suite/gis/t/geojson_functions.test:4118
SELECT JSON_INSERT('{}', '$.geom', ST_GeomFromText('POINT(1 2)', 3857));
--#
-- source: suite/gis/t/geojson_functions.test:4119
SELECT JSON_ARRAY_APPEND('[]', '$', ST_GeomFromText('POINT(1 2)', 3857));
--#
-- source: suite/gis/t/geojson_functions.test:4125
SELECT ST_AsGeoJSON(ST_GeomFromText('POINT(1 2)'), 0, 2);
--#
-- source: suite/gis/t/geojson_functions.test:4126
SELECT ST_AsGeoJSON(ST_GeomFromText('POINT(1 2)', 0), 0, 2);
--#
-- source: suite/gis/t/geojson_functions.test:4129
SELECT ST_AsGeoJSON(ST_GeomFromText('POINT(1 2)'), 0, 4);
--#
-- source: suite/gis/t/geojson_functions.test:4130
SELECT ST_AsGeoJSON(ST_GeomFromText('POINT(1 2)', 0), 0, 4);
--#
-- source: suite/gis/t/geojson_functions.test:4133
SELECT ST_SRID(ST_GeomFromGeoJSON('{"type": "Point", "coordinates": [1, 2]}'));
--#
-- source: suite/gis/t/geojson_functions.test:4137
SELECT ST_SRID(ST_GeomFromGeoJSON(
                 '{"crs": {"type": "name", "properties": '
                 '{"name": "MySQL:0"}}, '
                 '"type": "Point", "coordinates": [1, 2]}'));
--#
-- source: suite/gis/t/geojson_functions.test:4141
SELECT ST_SRID(ST_GeomFromGeoJSON(
                 '{"crs": {"type": "name", "properties": '
                 '{"name": "urn:ogc:def:crs:MySQL::0"}}, '
                 '"type": "Point", "coordinates": [1, 2]}'));
--#
-- source: suite/gis/t/geojson_functions.test:4148
SELECT ST_GeomFromGeoJSON(
                 '{"crs": {"type": "name", "properties": '
                 '{"name": "MySQL:1"}}, '
                 '"type": "Point", "coordinates": [1, 2]}');
--#
-- source: suite/gis/t/geojson_functions.test:4153
SELECT ST_GeomFromGeoJSON(
                 '{"crs": {"type": "name", "properties": '
                 '{"name": "urn:ogc:def:crs:MySQL::1"}}, '
                 '"type": "Point", "coordinates": [1, 2]}');
--#
-- source: suite/gis/t/geojson_functions.test:4161
SELECT ST_SRID(ST_GeomFromGeoJSON(ST_AsGeoJSON(ST_GeomFromText('POINT(1 2)'), 0, 2)));
--#
-- source: suite/gis/t/geojson_functions.test:4162
SELECT ST_SRID(ST_GeomFromGeoJSON(ST_AsGeoJSON(ST_GeomFromText('POINT(1 2)'), 0, 4)));
--#
-- source: suite/gis/t/geojson_functions.test:4163
SELECT ST_SRID(ST_GeomFromGeoJSON(ST_AsGeoJSON(ST_GeomFromText('POINT(1 2)', 0), 0, 2)));
--#
-- source: suite/gis/t/geojson_functions.test:4164
SELECT ST_SRID(ST_GeomFromGeoJSON(ST_AsGeoJSON(ST_GeomFromText('POINT(1 2)', 0), 0, 4)));
--#
-- source: suite/gis/t/geojson_functions.test:4165
SELECT ST_SRID(ST_GeomFromGeoJSON(ST_AsGeoJSON(ST_GeomFromText('POINT(1 2)', 3857), 0, 2)));
--#
-- source: suite/gis/t/geojson_functions.test:4166
SELECT ST_SRID(ST_GeomFromGeoJSON(ST_AsGeoJSON(ST_GeomFromText('POINT(1 2)', 3857), 0, 4)));
--#
-- source: suite/gis/t/geojson_functions.test:4167
SELECT ST_SRID(ST_GeomFromGeoJSON(ST_AsGeoJSON(ST_GeomFromText('POINT(1 2)', 4326), 0, 2)));
--#
-- source: suite/gis/t/geojson_functions.test:4168
SELECT ST_SRID(ST_GeomFromGeoJSON(ST_AsGeoJSON(ST_GeomFromText('POINT(1 2)', 4326), 0, 4)));
--#
-- source: suite/gis/t/geojson_functions.test:4170
SELECT ST_SRID(ST_GeomFromGeoJSON(CAST(ST_GeomFromText('POINT(1 2)') AS JSON)));
--#
-- source: suite/gis/t/geojson_functions.test:4171
SELECT ST_SRID(ST_GeomFromGeoJSON(CAST(ST_GeomFromText('POINT(1 2)', 0) AS JSON)));
--#
-- source: suite/gis/t/geojson_functions.test:4172
SELECT ST_SRID(ST_GeomFromGeoJSON(CAST(ST_GeomFromText('POINT(1 2)', 3857) AS JSON)));
--#
-- source: suite/gis/t/geojson_functions.test:4173
SELECT ST_SRID(ST_GeomFromGeoJSON(CAST(ST_GeomFromText('POINT(1 2)', 4326) AS JSON)));
--#
-- source: suite/gis/t/geojson_functions.test:4213
SELECT CAST(g AS JSON) FROM t1;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:45
INSERT INTO gis_point VALUES
    (106, ST_POINTFROMWKB(ST_ASWKB(POINT(0,0)))),
    (107, ST_POINTFROMWKB(ST_ASWKB(POINT(10,0)))),
    (108, ST_POINTFROMWKB(ST_ASWKB(POINT(0,10)))),
    (109, ST_POINTFROMWKB(ST_ASWKB(POINT(-10,0)))),
    (110, ST_POINTFROMWKB(ST_ASWKB(POINT(0,-10))));
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:52
INSERT INTO gis_point VALUES
    (111, ST_POINTFROMWKB(ST_ASWKB(ST_POINTFROMTEXT('POINT(1 1)')))),
    (112, ST_POINTFROMWKB(ST_ASWKB(ST_POINTFROMTEXT('POINT(1000 1000)')))),
    (113, ST_POINTFROMWKB(ST_ASWKB(ST_POINTFROMTEXT('POINT(1000 -1000)')))),
    (114, ST_POINTFROMWKB(ST_ASWKB(ST_POINTFROMTEXT('POINT(-1000 1000)')))),
    (115, ST_POINTFROMWKB(ST_ASWKB(ST_POINTFROMTEXT('POINT(-1000 -1000)'))));
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:75
INSERT INTO gis_linestring VALUES
    (210, ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5))))),
    (211, ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(-50,-50), POINT(10,-10))))),
    (212, ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(1000,1000), POINT(1000,-1000)))));
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:80
INSERT INTO gis_linestring VALUES
    (213, ST_LINEFROMWKB(ST_ASWKB(ST_LINEFROMTEXT('LINESTRING(1000 1000,1000 -1000)')))),
    (214, ST_LINEFROMWKB(ST_ASWKB(ST_LINEFROMTEXT('LINESTRING(1 1,2 2,3 3,4 4,5 5,6 6,7 7,8 8,9 9)')))),
    (215, ST_LINESTRINGFROMWKB(ST_ASWKB(ST_LINESTRINGFROMTEXT('LINESTRING(10 10,10 -10,-10 -10,-10 10,10 10)'))));
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:119
INSERT INTO gis_multi_point VALUES
    (404, ST_MULTIPOINTFROMTEXT('MULTIPOINT(0 0,100 100)')),
    (405, ST_MULTIPOINTFROMTEXT('MULTIPOINT(0 0,1000 1000)')),
    (406, ST_MULTIPOINTFROMTEXT('MULTIPOINT(1000 1000,1000 -1000,-1000 1000,-1000 -1000)'));
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:129
INSERT INTO gis_multi_point VALUES
    (410, ST_MULTIPOINTFROMWKB(ST_ASWKB(MULTIPOINT(POINT(0,0))))),
    (411, ST_MULTIPOINTFROMWKB(ST_ASWKB(MULTIPOINT(POINT(0,0), POINT(1000,1000))))),
    (412, ST_MULTIPOINTFROMWKB(ST_ASWKB(MULTIPOINT(POINT(1000,1000), POINT(-1000,1000), POINT(1000,-1000), POINT(-1000,-1000)))));
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:134
INSERT INTO gis_multi_point VALUES
    (413, ST_MPOINTFROMWKB(ST_ASWKB(ST_MPOINTFROMTEXT('MULTIPOINT(0 0)')))),
    (414, ST_MPOINTFROMWKB(ST_ASWKB(ST_MPOINTFROMTEXT('MULTIPOINT(0 0,1000 1000,-1000 -1000)')))),
    (415, ST_MPOINTFROMWKB(ST_ASWKB(ST_MPOINTFROMTEXT('MULTIPOINT(1000 1000,1000 -1000,-1000 1000,-1000 -1000,1000 1000)'))));
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:145
INSERT INTO gis_multi_linestring VALUES
    (504, ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((0 0,100 100,-100 -100))')),
    (505, ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((1000 1000,-1000 -1000))')),
    (506, ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((1000 1000,-1000 -1000),(1000 -1000,-1000 1000))'));
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:310
SELECT fid, ST_ASTEXT(g) FROM gis_point;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:312
SELECT fid, ST_ASTEXT(g) FROM gis_linestring;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:314
SELECT fid, ST_ASTEXT(g) FROM gis_polygon;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:316
SELECT fid, ST_ASTEXT(g) FROM gis_multi_point;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:318
SELECT fid, ST_ASTEXT(g) FROM gis_multi_linestring;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:320
SELECT fid, ST_ASTEXT(g) FROM gis_multi_polygon;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:322
SELECT fid, ST_ASTEXT(g) FROM gis_geometrycollection;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:324
SELECT fid, ST_ASTEXT(g) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:331
SELECT fid, ST_GEOMETRYTYPE(g) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:333
SELECT COUNT(ST_GEOMETRYTYPE(g)) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:335
SELECT COUNT(DISTINCT(ST_GEOMETRYTYPE(g))) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:342
SELECT fid, ST_SRID(g) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:344
SELECT COUNT(ST_SRID(g)) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:346
SELECT COUNT(DISTINCT(ST_SRID(g))) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:353
SELECT fid, ST_DIMENSION(g) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:355
SELECT COUNT(ST_DIMENSION(g)) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:357
SELECT COUNT(DISTINCT(ST_DIMENSION(g))) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:364
SELECT fid, ST_ISSIMPLE(g) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:366
SELECT COUNT(ST_ISSIMPLE(g)) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:368
SELECT COUNT(DISTINCT(ST_ISSIMPLE(g))) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:375
SELECT fid, ST_ASTEXT(ST_ENVELOPE(g)) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:377
SELECT COUNT(ST_ENVELOPE(g)) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:379
SELECT COUNT(DISTINCT(ST_ENVELOPE(g))) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:387
SELECT fid, ST_ASTEXT(ST_CENTROID(g)) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:389
SELECT COUNT(ST_CENTROID(g)) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:391
SELECT COUNT(DISTINCT(ST_CENTROID(g))) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:398
SELECT fid, ST_ASTEXT(ST_CONVEXHULL(g)) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:400
SELECT COUNT(ST_CONVEXHULL(g)) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:402
SELECT COUNT(DISTINCT(ST_CONVEXHULL(g))) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:409
SELECT fid, ST_ISEMPTY(g) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:411
SELECT COUNT(ST_ISEMPTY(g)) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:413
SELECT COUNT(DISTINCT(ST_ISEMPTY(g))) FROM gis_geometry;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:422
CREATE PROCEDURE geom_attri()
BEGIN
    SELECT fid, ST_GEOMETRYTYPE(g) FROM gis_geometry; 
    SELECT fid, ST_SRID(g) FROM gis_geometry;
    SELECT fid, ST_DIMENSION(g) FROM gis_geometry;
    SELECT fid, ST_ISSIMPLE(g) FROM gis_geometry;
    SELECT fid, ST_ASTEXT(ST_ENVELOPE(g)) FROM gis_geometry;
    SELECT fid, ST_ASTEXT(ST_CENTROID(g)) FROM gis_geometry;
    SELECT fid, ST_ASTEXT(ST_CONVEXHULL(g)) FROM gis_geometry;
    SELECT fid, ST_ISEMPTY(g) FROM gis_geometry;
END |
DELIMITER ;|

--echo 
--replace_numeric_round 10
CALL geom_attri;

--echo 
DROP PROCEDURE geom_attri;





--echo 
CREATE TABLE gis_geometry_1 AS SELECT * FROM gis_geometry;
TRUNCATE TABLE gis_geometry_1;

--echo 
DELIMITER;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:452
CREATE TRIGGER geom_trigger AFTER UPDATE ON gis_geometry
FOR EACH ROW
BEGIN
    INSERT INTO gis_geometry_1 SELECT * FROM gis_geometry;
END|
DELIMITER ;|

--echo 
UPDATE gis_geometry SET fid = 999 where fid = 111;

--echo 
SELECT fid, ST_GEOMETRYTYPE(g) FROM gis_geometry_1;
SELECT fid, ST_SRID(g) FROM gis_geometry_1;
SELECT fid, ST_DIMENSION(g) FROM gis_geometry_1;
SELECT fid, ST_ISSIMPLE(g) FROM gis_geometry_1;
SELECT fid, ST_ASTEXT(ST_ENVELOPE(g)) FROM gis_geometry_1;
--replace_numeric_round 10
SELECT fid, ST_ASTEXT(ST_CENTROID(g)) FROM gis_geometry_1;
SELECT fid, ST_ASTEXT(ST_CONVEXHULL(g)) FROM gis_geometry_1;
SELECT fid, ST_ISEMPTY(g) FROM gis_geometry_1;

--echo 
DROP TRIGGER geom_trigger;





--echo 

DELIMITER;
--#
-- source: suite/gis/t/geometry_class_attri_prop.test:483
CREATE PROCEDURE geom_cursor()
BEGIN
    DECLARE v GEOMETRY;
    DECLARE c CURSOR FOR SELECT g FROM gis_geometry;
    OPEN c;
    FETCH c INTO v;
    CLOSE c;
    SELECT ST_GEOMETRYTYPE(v);
    SELECT ST_SRID(v);
    SELECT ST_DIMENSION(v);
    SELECT ST_ASTEXT(ST_ENVELOPE(v));
    SELECT ST_ISSIMPLE(v);
    SELECT ST_ASTEXT(ST_CENTROID(v));
    SELECT ST_ASTEXT(ST_CONVEXHULL(v));
    SELECT ST_ISEMPTY(v);
END|
DELIMITER ;|

--echo 
CALL geom_cursor();

--echo 
DROP PROCEDURE geom_cursor;





--echo 

SELECT
    ST_GEOMETRYTYPE(tableX.g), ST_GEOMETRYTYPE(tableY.g),
    ST_SRID(tableX.g), ST_SRID(tableX.g),
    ST_DIMENSION(tableX.g), ST_DIMENSION(tableX.g),
    ST_ISSIMPLE(tableX.g), ST_ISSIMPLE(tableX.g),
    ST_ISEMPTY(tableX.g), ST_ISEMPTY(tableX.g)
FROM gis_geometry AS tableX, gis_geometry AS tableY
WHERE
    ST_GEOMETRYTYPE(tableX.g) = ST_GEOMETRYTYPE(tableY.g) AND
    ST_SRID(tableX.g) = ST_SRID(tableY.g) AND
    ST_DIMENSION(tableX.g) = ST_DIMENSION(tableY.g) AND
    ST_ISSIMPLE(tableX.g) = ST_ISSIMPLE(tableY.g) AND
    ST_ISEMPTY(tableX.g) = ST_ISEMPTY(tableY.g);





--echo 

--echo 
SELECT SUM(ST_GEOMETRYTYPE(g)) FROM gis_geometry WHERE fid % 100 = 1;

SELECT SUM(ST_SRID(g)) FROM gis_geometry;

SELECT SUM(ST_DIMENSION(g)) FROM gis_geometry;

SELECT SUM(ST_ISSIMPLE(g)) FROM gis_geometry;

SELECT SUM(ST_ISEMPTY(g)) FROM gis_geometry;

--echo 
SELECT MAX(ST_GEOMETRYTYPE(g)) FROM gis_geometry;

SELECT MAX(ST_SRID(g)) FROM gis_geometry;

SELECT MAX(ST_DIMENSION(g)) FROM gis_geometry;

SELECT MAX(ST_ISSIMPLE(g)) FROM gis_geometry;

SELECT MAX(ST_ISEMPTY(g)) FROM gis_geometry;

--echo 
SELECT MIN(ST_GEOMETRYTYPE(g)) FROM gis_geometry;

SELECT MIN(ST_SRID(g)) FROM gis_geometry;

SELECT MIN(ST_DIMENSION(g)) FROM gis_geometry;

SELECT MIN(ST_ISSIMPLE(g)) FROM gis_geometry;

SELECT MIN(ST_ISEMPTY(g)) FROM gis_geometry;

--echo 
SELECT STD(ST_GEOMETRYTYPE(g)) FROM gis_geometry WHERE fid % 100 = 1;

SELECT STD(ST_SRID(g)) FROM gis_geometry;

--replace_numeric_round 10
SELECT STD(ST_DIMENSION(g)) FROM gis_geometry;

SELECT STD(ST_ISSIMPLE(g)) FROM gis_geometry;

SELECT STD(ST_ISEMPTY(g)) FROM gis_geometry;

--echo 
SELECT AVG(ST_GEOMETRYTYPE(g)) FROM gis_geometry WHERE fid % 100 = 1;

SELECT AVG(ST_SRID(g)) FROM gis_geometry;

SELECT AVG(ST_DIMENSION(g)) FROM gis_geometry;

SELECT AVG(ST_ISSIMPLE(g)) FROM gis_geometry;

SELECT AVG(ST_ISEMPTY(g)) FROM gis_geometry;

--echo 
SELECT COUNT(DISTINCT(ST_GEOMETRYTYPE(g))) FROM gis_geometry;

SELECT COUNT(DISTINCT(ST_SRID(g))) FROM gis_geometry;

SELECT COUNT(DISTINCT(ST_DIMENSION(g))) FROM gis_geometry;

SELECT COUNT(DISTINCT(ST_ENVELOPE(g))) FROM gis_geometry;

SELECT COUNT(DISTINCT(ST_ISSIMPLE(g))) FROM gis_geometry;

SELECT COUNT(DISTINCT(ST_CENTROID(g))) FROM gis_geometry;

SELECT COUNT(DISTINCT(ST_CONVEXHULL(g))) FROM gis_geometry;

SELECT COUNT(DISTINCT(ST_ISEMPTY(g))) FROM gis_geometry;

--echo 
DROP TABLE gis_point;
DROP TABLE gis_linestring;
DROP TABLE gis_polygon;
DROP TABLE gis_multi_point;
DROP TABLE gis_multi_linestring;
DROP TABLE gis_multi_polygon;
DROP TABLE gis_geometrycollection;
DROP TABLE gis_geometry;
DROP TABLE gis_geometry_1;
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:20
SELECT ST_ISSIMPLE(NULL);
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:23
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:24
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOINT((0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:25
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:26
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 0 1))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:27
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 0, 0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:28
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 0, 0 0)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:29
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), POINT(0 1))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:32
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POINT(0 0)', 4326));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:33
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 4326));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:34
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)', 4326));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:35
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 0 1))', 4326));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:36
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 0, 0 0))', 4326));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:37
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 0, 0 0)))', 4326));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:38
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), POINT(0 1))', 4326));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:41
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POINT(0 0)', 3857));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:42
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOINT((0 0))', 3857));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:43
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING(0 0, 0 1)', 3857));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:44
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0, 0 1))', 3857));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:45
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 0, 0 0))', 3857));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:46
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 0, 0 0)))', 3857));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:47
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), POINT(0 1))', 3857));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:56
CREATE TABLE gis_geometrycollection (fid INTEGER NOT NULL PRIMARY KEY, g GEOMETRY);
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:87
INSERT INTO gis_geometrycollection VALUES
 (100,ST_GEOMFROMTEXT(@star)),
 (101,ST_GEOMFROMTEXT(@star_elem_vertical)),
 (102,ST_GEOMFROMTEXT(@star_elem_horizontal)),
 (103,ST_GEOMFROMTEXT(@star_of_elems)),
 (104,ST_GEOMFROMTEXT(@star_top)),
 (105,ST_GEOMFROMTEXT(@star_center)),
 (106,ST_GEOMFROMTEXT(@star_bottom_left)),
 (107,ST_GEOMFROMTEXT(@star_bottom_right)),
 (108,ST_GEOMFROMTEXT(@star_bottom_points)),
 (109,ST_GEOMFROMTEXT(@star_all_points)),
 (110,ST_GEOMFROMTEXT(@star_line_horizontal)),
 (111,ST_GEOMFROMTEXT(@star_line_vertical)),
 (112,ST_GEOMFROMTEXT(@star_top_to_center)),
 (113,ST_GEOMFROMTEXT(@star_lines_near_horizontal)),
 (114,ST_GEOMFROMTEXT(@star_lines_near_vertical)),
 (115,ST_GEOMFROMTEXT(@star_collection_elems)),
 (116,ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:110
SELECT count(ST_ASTEXT(g) != 'NULL') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:119
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:121
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:123
SELECT ST_ISSIMPLE(g) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:127
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POINT(2.34 -2.34)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:129
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POINT(1e100 -1e100)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:134
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_all_points));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:136
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:138
SELECT ST_ISSIMPLE(g) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:140
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,1 1,-0 +0)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:142
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0.0 -0,-0.0 0.000)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:144
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 5,5 5,5 0)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:146
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 5,5 5,5 0,0 0)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:148
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOINT(1 -1,1e100 -1e100,0.0001 0.000)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:150
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOINT(1 -1,1e100 1e100,1 1,1e100 1e100)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:155
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:157
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_line_horizontal));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:159
SELECT ST_ISSIMPLE(g) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:162
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING(0 0)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:164
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING(0 0,-0.00 0)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:166
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,1 1)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:168
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,0 0)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:170
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:172
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING(0 0,10 10,10 0,0 10)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:174
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING(0 0,10 10,10 0,0 10,0 0)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:176
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING(0 0,1e100 1e100,0.0001 0.000)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:184
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:186
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_lines_near_horizontal));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:188
SELECT ST_ISSIMPLE(g) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:191
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:193
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,1 1,1 1))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:195
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 0),(1 1,3 3))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:197
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,-0.00 0),(0.0 0,0 +0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:199
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 5,5 5,5 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:201
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 10,10 0,0 10))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:203
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 10),(10 0,0 10))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:205
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 10,0 0),(10 10,20 20))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:207
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((0 10,10 0),(10 0,0 0),(0 0,10 10))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:209
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((1 -1,1e100 -1e100,0.0001 0.000),(2 2,4 -9.002))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:214
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:216
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:218
SELECT ST_ISSIMPLE(g) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:220
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:222
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0,0 0,0 5,5 5,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:224
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 5,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:226
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:228
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,5 10,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:230
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0,10 10,-10 10,0 0,10 -10,-10 -10,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:232
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,-10 0,-10 -10,0 -10,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:234
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:236
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:238
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((4 4,4 6,6 6,6 4,4 4),(0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:240
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((4 4,4 6,6 6,6 4,4 4),(8 8,8 10,10 10,10 8,8 8))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:242
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,6 4,6 6,4 6,4 4),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:244
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,6 4,6 6,4 6,4 4),(6 6,6 8,8 8,8 6,6 6))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:249
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:251
SELECT ST_ISSIMPLE(g) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:253
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,0 0)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:255
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 0,0 5,5 5,0 0)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:257
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,0 5,5 5,0 0)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:259
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,5 10,0 0)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:261
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((3 3,3 6,6 6,6 3,3 3)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:263
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 10,10 0,0 0,0 10)),((0 0,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:265
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,-10 0,-10 -10,0 -10,0 0)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:267
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,0 0)),((10 10,10 15,15 15,10 10)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:269
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:271
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:273
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:275
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 6,6 6,6 4,4 4),(0 0,0 10,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:277
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 6,6 6,6 4,4 4),(8 8,8 10,10 10,10 8,8 8)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:279
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((10 10,10 0,5 10,10 10)),((0 10,0 20,5 10,0 10)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:281
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),((4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:283
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)),((0 0,0 10,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:285
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)),((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,4 4)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:290
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:292
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_collection_multilinestr));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:294
SELECT ST_ISSIMPLE(g) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:296
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:299
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:301
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:303
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),MULTIPOINT(0 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:305
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),LINESTRING(0 0,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:307
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),LINESTRING(0 0,10 10,10 0,0 10))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:309
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),MULTILINESTRING((0 0,10 10),(10 10,20 20)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:311
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),MULTILINESTRING((0 0,10 10),(0 0,10 10,20 20)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:313
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(10 10),POINT(10 10))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:315
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(10 10),MULTIPOINT(0 0,10 10))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:317
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),POINT(10 10)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:319
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,10 10),POINT(5 5))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:321
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(5 0,5 10),POLYGON((0 0,0 10,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:323
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,0 10,10 10,10 0),POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:325
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                      'MULTILINESTRING((0 0,0 10,10 10,10 0),(10 10,10 15,15 15,10 10)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:328
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(10 10),'
                                                      'MULTIPOINT(0 0,10 10),'
                                                      'LINESTRING(1 1,2 2,3 3),'
                                                      'MULTILINESTRING((0 0,0 10,10 10,10 0),(10 10,10 15,15 15,10 10)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:333
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:335
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION('
                                                      'GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)))))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:338
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                      'MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((10 10,10 15,15 15,15 10,10 10))))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:341
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                         'MULTIPOINT(0 0,10 10)),'
                                                      'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                         'MULTILINESTRING((0 0,0 10,10 10),(10 10,10 15,15 15))))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:346
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                         'MULTIPOINT(0 0,10 10)),'
                                                      'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                         'MULTILINESTRING((0 0,0 10,10 10),(10 10,10 15,15 15))),'
                                                      'GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                                         'MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((10 10,10 15,15 15,15 10,10 10)))))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:353
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                         'MULTIPOINT(0 0,10 10)),'
                                                      'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                         'MULTILINESTRING((0 0,0 10,10 10),(10 10,10 15,15 15))),'
                                                      'GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:359
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),'
                                                      'LINESTRING(0 0,0 1,1 1,1 0,0 0),'
                                                      'POLYGON((0 0,0 10,10 10,10 0,0 0)),'
                                                      'MULTIPOINT(0 0,1 1,2 2,3 3),'
                                                      'MULTILINESTRING((0 0,0 10),(10 10,10 0)),'
                                                      'MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((10 10,10 15,15 15,15 10,10 10))))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:366
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),'
                                                      'LINESTRING(0 0,1 1,1 0,0 1),'
                                                      'POLYGON((0 0,0 10,10 10,10 0,0 0)),'
                                                      'MULTIPOINT(0 0,1 1,2 2,3 3),'
                                                      'MULTILINESTRING((0 0,0 10),(10 10,10 0)),'
                                                      'MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((10 10,10 15,15 15,15 10,10 10))))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:373
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),'
                                                      'LINESTRING(0 0,0 1,1 1,1 0,0 0),'
                                                      'POLYGON((0 0,0 10,10 10,10 0,0 0)),'
                                                      'MULTIPOINT(0 0,1 1,2 2,3 3,0 0),'
                                                      'MULTILINESTRING((0 0,0 10),(10 10,10 0)),'
                                                      'MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((10 10,10 15,15 15,15 10,10 10))))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:380
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),'
                                                      'LINESTRING(0 0,0 1,1 1,1 0,0 0),'
                                                      'POLYGON((0 0,0 10,10 10,10 0,0 0)),'
                                                      'MULTIPOINT(0 0,1 1,2 2,3 3),'
                                                      'MULTILINESTRING((0 0,10 10),(0 10,10 0)),'
                                                      'MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((10 10,10 15,15 15,15 10,10 10))))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:387
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0),'
                                                      'LINESTRING(0 0,0 1,1 1,1 0,0 0),'
                                                      'POLYGON((0 0,0 10,10 10,10 0,0 0,0 0)),'
                                                      'MULTIPOINT(0 0,1 1,2 2,3 3),'
                                                      'MULTILINESTRING((0 0,10 0),(0 10,10 10)),'
                                                      'MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((10 10,10 15,15 15,15 10,10 10))))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:399
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_center,-1024));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:402
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_all_points,-1));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:404
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_top_to_center,0));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:406
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_lines_near_vertical,4326));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:409
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_of_elems,4294967296));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:412
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT(@star_collection_elems,4294967295000));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:419
SELECT ST_ISSIMPLE();
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:424
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POINT()'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:427
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING()'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:430
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON(())'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:433
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOINT()'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:436
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING(())'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:439
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON((()))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:442
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POINT(a 0)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:445
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POINT(! 0)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:448
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POINT('!' 0)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:451
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POINT(12,34 0)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:454
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:457
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:460
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:463
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:466
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:469
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:472
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0,2 2,4 4))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:475
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0,2 2,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:478
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:481
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:484
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:487
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5)),((0 0)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:490
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5)),((0 0,2 2,3 3)))'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:493
SELECT ST_ISSIMPLE(0x000000000200000000000000000000000000000000);
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:496
SELECT ST_ISSIMPLE(0x000000000600000001000000000200000002000000);
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:499
SELECT ST_ISSIMPLE(0x000000000200000001000000050000000000000000);
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:502
DROP TABLE gis_geometrycollection;
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:509
CREATE TABLE t1 (id INT, g GEOMETRY);
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:510
INSERT INTO t1 VALUES (2, ST_GeomFromText('POINT(0 0)'));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:530
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POINT(0 0)', 0));
--#
-- source: suite/gis/t/geometry_property_function_issimple.test:533
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('POINT(0 0)', 2000));
--#
-- source: suite/gis/t/geometry_property_functions.test:66
SELECT COUNT(g) FROM gis_point;
--#
-- source: suite/gis/t/geometry_property_functions.test:68
SELECT COUNT(ST_ASTEXT(g)) FROM gis_point;
--#
-- source: suite/gis/t/geometry_property_functions.test:70
SELECT COUNT(DISTINCT(g)) FROM gis_point;
--#
-- source: suite/gis/t/geometry_property_functions.test:72
SELECT COUNT(DISTINCT(ST_ASTEXT(g))) FROM gis_point;
--#
-- source: suite/gis/t/geometry_property_functions.test:109
SELECT COUNT(g) FROM gis_linestring;
--#
-- source: suite/gis/t/geometry_property_functions.test:111
SELECT COUNT(ST_ASTEXT(g)) FROM gis_linestring;
--#
-- source: suite/gis/t/geometry_property_functions.test:113
SELECT COUNT(DISTINCT(g)) FROM gis_linestring;
--#
-- source: suite/gis/t/geometry_property_functions.test:115
SELECT COUNT(DISTINCT(ST_ASTEXT(g))) FROM gis_linestring;
--#
-- source: suite/gis/t/geometry_property_functions.test:154
SELECT COUNT(g) FROM gis_polygon;
--#
-- source: suite/gis/t/geometry_property_functions.test:156
SELECT COUNT(ST_ASTEXT(g)) FROM gis_polygon;
--#
-- source: suite/gis/t/geometry_property_functions.test:158
SELECT COUNT(DISTINCT(g)) FROM gis_polygon;
--#
-- source: suite/gis/t/geometry_property_functions.test:160
SELECT COUNT(DISTINCT(ST_ASTEXT(g))) FROM gis_polygon;
--#
-- source: suite/gis/t/geometry_property_functions.test:197
SELECT COUNT(g) FROM gis_multi_point;
--#
-- source: suite/gis/t/geometry_property_functions.test:199
SELECT COUNT(ST_ASTEXT(g)) FROM gis_multi_point;
--#
-- source: suite/gis/t/geometry_property_functions.test:201
SELECT COUNT(DISTINCT(g)) FROM gis_multi_point;
--#
-- source: suite/gis/t/geometry_property_functions.test:203
SELECT COUNT(DISTINCT(ST_ASTEXT(g))) FROM gis_multi_point;
--#
-- source: suite/gis/t/geometry_property_functions.test:242
SELECT COUNT(g) FROM gis_multi_linestring;
--#
-- source: suite/gis/t/geometry_property_functions.test:244
SELECT COUNT(ST_ASTEXT(g)) FROM gis_multi_linestring;
--#
-- source: suite/gis/t/geometry_property_functions.test:246
SELECT COUNT(DISTINCT(g)) FROM gis_multi_linestring;
--#
-- source: suite/gis/t/geometry_property_functions.test:248
SELECT COUNT(DISTINCT(ST_ASTEXT(g))) FROM gis_multi_linestring;
--#
-- source: suite/gis/t/geometry_property_functions.test:290
SELECT COUNT(g) FROM gis_multi_polygon;
--#
-- source: suite/gis/t/geometry_property_functions.test:292
SELECT COUNT(ST_ASTEXT(g)) FROM gis_multi_polygon;
--#
-- source: suite/gis/t/geometry_property_functions.test:294
SELECT COUNT(DISTINCT(g)) FROM gis_multi_polygon;
--#
-- source: suite/gis/t/geometry_property_functions.test:296
SELECT COUNT(DISTINCT(ST_ASTEXT(g))) FROM gis_multi_polygon;
--#
-- source: suite/gis/t/geometry_property_functions.test:386
SELECT COUNT(g) FROM gis_geometrycollection;
--#
-- source: suite/gis/t/geometry_property_functions.test:388
SELECT COUNT(ST_ASTEXT(g)) FROM gis_geometrycollection;
--#
-- source: suite/gis/t/geometry_property_functions.test:390
SELECT COUNT(DISTINCT(g)) FROM gis_geometrycollection;
--#
-- source: suite/gis/t/geometry_property_functions.test:392
SELECT COUNT(DISTINCT(ST_ASTEXT(g))) FROM gis_geometrycollection;
--#
-- source: suite/gis/t/geometry_property_functions.test:402
SELECT ST_X(ST_POINTFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:404
SELECT ST_X(ST_POINTFROMTEXT('POINT(10 10)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:406
SELECT ST_X(ST_POINTFROMTEXT('POINT(1e308 1e308)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:408
SELECT ST_X(ST_POINTFROMWKB(ST_ASWKB(POINT(1.1111,-1.1111))));
--#
-- source: suite/gis/t/geometry_property_functions.test:410
SELECT ST_X(ST_POINTFROMWKB(ST_ASWKB(POINT(10.0000,10.0000))));
--#
-- source: suite/gis/t/geometry_property_functions.test:412
SELECT ST_X(ST_POINTFROMWKB(ST_ASWKB(POINT(-1e308,-1e308))));
--#
-- source: suite/gis/t/geometry_property_functions.test:418
SELECT ST_Y(ST_POINTFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:420
SELECT ST_Y(ST_POINTFROMTEXT('POINT(10 10)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:422
SELECT ST_Y(ST_POINTFROMTEXT('POINT(1e308 1e308)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:424
SELECT ST_Y(ST_POINTFROMWKB(ST_ASWKB(POINT(1.1111,-1.1111))));
--#
-- source: suite/gis/t/geometry_property_functions.test:426
SELECT ST_Y(ST_POINTFROMWKB(ST_ASWKB(POINT(10.0000,10.0000))));
--#
-- source: suite/gis/t/geometry_property_functions.test:428
SELECT ST_Y(ST_POINTFROMWKB(ST_ASWKB(POINT(-1e308,-1e308))));
--#
-- source: suite/gis/t/geometry_property_functions.test:438
SELECT ST_ISCLOSED(ST_LINEFROMTEXT('LINESTRING(0 0,2 2)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:440
SELECT ST_ISCLOSED(ST_LINEFROMTEXT('LINESTRING(0 0,2 2,0 0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:442
SELECT ST_ISCLOSED(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:444
SELECT ST_ISCLOSED(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:446
SELECT ST_ISCLOSED(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5), POINT(10,10)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:448
SELECT ST_ISCLOSED(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5), POINT(10,10), POINT(0,0)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:450
SELECT ST_ISCLOSED(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(10,10), POINT(10,0), POINT(0,10)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:452
SELECT ST_ISCLOSED(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(10,10), POINT(10,0), POINT(0,10), POINT(0,0)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:458
SELECT ST_LENGTH(ST_LINEFROMTEXT('LINESTRING(0 0,2 2)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:460
SELECT ST_LENGTH(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:462
SELECT ST_LENGTH(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5), POINT(-10,-10)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:464
SELECT ST_LENGTH(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5), POINT(-5,5), POINT(0,0)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:466
SELECT ST_LENGTH(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(10,10), POINT(10,0), POINT(0,10)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:468
SELECT ST_LENGTH(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(10,10), POINT(10,0), POINT(0,10), POINT(0,0)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:471
SELECT ST_LENGTH(ST_GEOMFROMTEXT('LINESTRING(0 0,2 2,4 4,6 6,8 8, 10 10, 10 10)', 2000));
--#
-- source: suite/gis/t/geometry_property_functions.test:475
SELECT ROUND(ST_LENGTH(ST_GEOMFROMTEXT('LINESTRING(0 0,2 2,4 4,6 6,8 8, 10 10, 10 10)', 4326)),7);
--#
-- source: suite/gis/t/geometry_property_functions.test:479
SELECT ST_LENGTH(ST_GEOMFROMTEXT('LINESTRING(1e-300 0,1e300 0,1e-300 0,1e300 0,1e-300 0, 1e300 0, 1e-300 0)', 0));
--#
-- source: suite/gis/t/geometry_property_functions.test:485
SELECT ST_NUMPOINTS(ST_LINEFROMTEXT('LINESTRING(0 0,2 2)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:487
SELECT ST_NUMPOINTS(ST_LINEFROMTEXT('LINESTRING(0 0,1e308 1e308)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:489
SELECT ST_NUMPOINTS(ST_LINESTRINGFROMTEXT('LINESTRING(1e308 1e308,-1e308 -1e308)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:491
SELECT ST_NUMPOINTS(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:493
SELECT ST_NUMPOINTS(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5), POINT(-10,-10)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:495
SELECT ST_NUMPOINTS(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5), POINT(-5,5), POINT(0,0)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:497
SELECT ST_NUMPOINTS(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(10,10), POINT(10,0), POINT(0,10)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:499
SELECT ST_NUMPOINTS(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(10,10), POINT(10,0), POINT(0,10), POINT(0,0)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:505
SELECT ST_ASTEXT(ST_STARTPOINT(ST_LINEFROMTEXT('LINESTRING(0 0,2 2)')));
--#
-- source: suite/gis/t/geometry_property_functions.test:507
SELECT ST_ASTEXT(ST_STARTPOINT(ST_LINEFROMTEXT('LINESTRING(0 0,1e308 1e308)')));
--#
-- source: suite/gis/t/geometry_property_functions.test:509
SELECT ST_ASTEXT(ST_STARTPOINT(ST_LINESTRINGFROMTEXT('LINESTRING(1e308 1e308,-1e308 -1e308)')));
--#
-- source: suite/gis/t/geometry_property_functions.test:511
SELECT ST_ASTEXT(ST_STARTPOINT(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)')));
--#
-- source: suite/gis/t/geometry_property_functions.test:513
SELECT ST_ASTEXT(ST_STARTPOINT(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5), POINT(-10,-10))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:515
SELECT ST_ASTEXT(ST_STARTPOINT(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5), POINT(-5,5), POINT(0,0))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:517
SELECT ST_ASTEXT(ST_STARTPOINT(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(10,10), POINT(10,0), POINT(0,10))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:519
SELECT ST_ASTEXT(ST_STARTPOINT(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(10,10), POINT(10,0), POINT(0,10), POINT(0,0))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:525
SELECT ST_ASTEXT(ST_ENDPOINT(ST_LINEFROMTEXT('LINESTRING(0 0,2 2)')));
--#
-- source: suite/gis/t/geometry_property_functions.test:527
SELECT ST_ASTEXT(ST_ENDPOINT(ST_LINEFROMTEXT('LINESTRING(0 0,1e308 1e308)')));
--#
-- source: suite/gis/t/geometry_property_functions.test:529
SELECT ST_ASTEXT(ST_ENDPOINT(ST_LINESTRINGFROMTEXT('LINESTRING(1e308 1e308,-1e308 -1e308)')));
--#
-- source: suite/gis/t/geometry_property_functions.test:531
SELECT ST_ASTEXT(ST_ENDPOINT(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)')));
--#
-- source: suite/gis/t/geometry_property_functions.test:533
SELECT ST_ASTEXT(ST_ENDPOINT(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5), POINT(-10,-10))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:535
SELECT ST_ASTEXT(ST_ENDPOINT(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5), POINT(-5,5), POINT(0,0))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:537
SELECT ST_ASTEXT(ST_ENDPOINT(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(10,10), POINT(10,0), POINT(0,10))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:539
SELECT ST_ASTEXT(ST_ENDPOINT(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(10,10), POINT(10,0), POINT(0,10), POINT(0,0))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:545
SELECT ST_ASTEXT(ST_POINTN(ST_LINEFROMTEXT('LINESTRING(0 0,2 2)'), 1));
--#
-- source: suite/gis/t/geometry_property_functions.test:547
SELECT ST_ASTEXT(ST_POINTN(ST_LINEFROMTEXT('LINESTRING(0 0,1e308 1e308)'), 2));
--#
-- source: suite/gis/t/geometry_property_functions.test:549
SELECT ST_ASTEXT(ST_POINTN(ST_LINESTRINGFROMTEXT('LINESTRING(1e308 1e308,-1e308 -1e308)'), 2));
--#
-- source: suite/gis/t/geometry_property_functions.test:551
SELECT ST_ASTEXT(ST_POINTN(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)'), 3));
--#
-- source: suite/gis/t/geometry_property_functions.test:553
SELECT ST_ASTEXT(ST_POINTN(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5), POINT(-10,-10)))), 3));
--#
-- source: suite/gis/t/geometry_property_functions.test:555
SELECT ST_ASTEXT(ST_POINTN(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(5,5), POINT(-5,5), POINT(0,0)))), 4));
--#
-- source: suite/gis/t/geometry_property_functions.test:557
SELECT ST_ASTEXT(ST_POINTN(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(10,10), POINT(10,0), POINT(0,10)))), 4));
--#
-- source: suite/gis/t/geometry_property_functions.test:559
SELECT ST_ASTEXT(ST_POINTN(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(10,10), POINT(10,0), POINT(0,10), POINT(0,0)))), 4));
--#
-- source: suite/gis/t/geometry_property_functions.test:569
SELECT ST_NUMINTERIORRINGS(ST_POLYFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:571
SELECT ST_NUMINTERIORRINGS(ST_POLYFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:573
SELECT ST_NUMINTERIORRINGS(ST_POLYGONFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:575
SELECT ST_NUMINTERIORRINGS(ST_POLYGONFROMTEXT('POLYGON((0 0,0 -115,-115 -115,-115 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:577
SELECT ST_NUMINTERIORRINGS(ST_POLYFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(0,5), POINT(5,5), POINT(0,0))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:579
SELECT ST_NUMINTERIORRINGS(ST_POLYFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(0,15), POINT(15,15), POINT(15,0), POINT(0,0)),
                                                  LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:582
SELECT ST_NUMINTERIORRINGS(ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(0,15), POINT(15,15), POINT(15,0), POINT(0,0)),
                                                     LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4)),
                                                     LINESTRING(POINT(8,8), POINT(8,10), POINT(10,10), POINT(10,8), POINT(8,8))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:586
SELECT ST_NUMINTERIORRINGS(ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(110,110), POINT(110,5), POINT(5,5), POINT(110,110))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:592
SELECT ST_ASTEXT(ST_EXTERIORRING(ST_POLYFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))')));
--#
-- source: suite/gis/t/geometry_property_functions.test:594
SELECT ST_ASTEXT(ST_EXTERIORRING(ST_POLYFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))')));
--#
-- source: suite/gis/t/geometry_property_functions.test:596
SELECT ST_ASTEXT(ST_EXTERIORRING(ST_POLYGONFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))')));
--#
-- source: suite/gis/t/geometry_property_functions.test:598
SELECT ST_ASTEXT(ST_EXTERIORRING(ST_POLYGONFROMTEXT('POLYGON((0 0,0 -115,-115 -115,-115 0,0 0))')));
--#
-- source: suite/gis/t/geometry_property_functions.test:600
SELECT ST_ASTEXT(ST_EXTERIORRING(ST_POLYFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(0,5), POINT(5,5), POINT(0,0)))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:602
SELECT ST_ASTEXT(ST_EXTERIORRING(ST_POLYFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(0,15), POINT(15,15), POINT(15,0), POINT(0,0)),
                                                        LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4)))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:605
SELECT ST_ASTEXT(ST_EXTERIORRING(ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(0,15), POINT(15,15), POINT(15,0), POINT(0,0)),
                                                           LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4)),
                                                           LINESTRING(POINT(8,8), POINT(8,10), POINT(10,10), POINT(10,8), POINT(8,8)))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:609
SELECT ST_ASTEXT(ST_EXTERIORRING(ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(110,110), POINT(110,5), POINT(5,5), POINT(110,110)))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:615
SELECT ST_ASTEXT(ST_INTERIORRINGN(ST_POLYFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))'), 1));
--#
-- source: suite/gis/t/geometry_property_functions.test:617
SELECT ST_ASTEXT(ST_INTERIORRINGN(ST_POLYFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))'), 1));
--#
-- source: suite/gis/t/geometry_property_functions.test:619
SELECT ST_ASTEXT(ST_INTERIORRINGN(ST_POLYGONFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))'), 2));
--#
-- source: suite/gis/t/geometry_property_functions.test:621
SELECT ST_ASTEXT(ST_INTERIORRINGN(ST_POLYGONFROMTEXT('POLYGON((0 0,0 -115,-115 -115,-115 0,0 0))'), 1));
--#
-- source: suite/gis/t/geometry_property_functions.test:623
SELECT ST_ASTEXT(ST_INTERIORRINGN(ST_POLYFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(0,5), POINT(5,5), POINT(0,0))))), 1));
--#
-- source: suite/gis/t/geometry_property_functions.test:625
SELECT ST_ASTEXT(ST_INTERIORRINGN(ST_POLYFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(0,15), POINT(15,15), POINT(15,0), POINT(0,0)),
                                                         LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))))), 1));
--#
-- source: suite/gis/t/geometry_property_functions.test:628
SELECT ST_ASTEXT(ST_INTERIORRINGN(ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(0,15), POINT(15,15), POINT(15,0), POINT(0,0)),
                                                            LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4)),
                                                            LINESTRING(POINT(8,8), POINT(8,10), POINT(10,10), POINT(10,8), POINT(8,8))))), 2));
--#
-- source: suite/gis/t/geometry_property_functions.test:632
SELECT ST_ASTEXT(ST_INTERIORRINGN(ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(110,110), POINT(110,5), POINT(5,5), POINT(110,110))))), 2));
--#
-- source: suite/gis/t/geometry_property_functions.test:642
SELECT ST_ISCLOSED(ST_MLINEFROMTEXT('MULTILINESTRING((0 0,10 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:644
SELECT ST_ISCLOSED(ST_MLINEFROMTEXT('MULTILINESTRING((0 0,10 0),(0 0,-10 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:646
SELECT ST_ISCLOSED(ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((0 0,10 10,0 0),(0 0,-10 -10,0 0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:648
SELECT ST_ISCLOSED(ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((0 0,5 0,0 0),(0 0,0 5),(0 0,-5 0),(0 0,0 -5))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:650
SELECT ST_ISCLOSED(ST_MLINEFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(0,0), POINT(0,0))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:652
SELECT ST_ISCLOSED(ST_MLINEFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(0,0), POINT(1e308,1e308))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:654
SELECT ST_ISCLOSED(ST_MLINEFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(0,0), POINT(10,10), POINT(0,0)),
                                                   LINESTRING(POINT(1e308,1e308), POINT(-1e308,-1e308), POINT(1e308,1e308))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:657
SELECT ST_ISCLOSED(ST_MLINEFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(0,0), POINT(1e10,1e10))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:663
SELECT ST_LENGTH(ST_MLINEFROMTEXT('MULTILINESTRING((0 0,10 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:665
SELECT ST_LENGTH(ST_MLINEFROMTEXT('MULTILINESTRING((0 0,10 0,0 0),(0 0,-10 0,0 0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:667
SELECT ST_LENGTH(ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((0 0,10 10,0 0),(0 0,-10 -10,0 0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:669
SELECT ST_LENGTH(ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((0 0,5 0),(0 0,0 5),(0 0,-5 0),(0 0,0 -5))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:671
SELECT ST_LENGTH(ST_MLINEFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(0,0), POINT(0,0))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:673
SELECT ST_LENGTH(ST_MLINEFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(0,0), POINT(1e10,1e10))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:676
SELECT ST_LENGTH(ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((0 0,5 0),(0 0,0 5),(0 0,-5 0),(0 0,0 -5))', 2000));
--#
-- source: suite/gis/t/geometry_property_functions.test:679
SELECT ROUND(ST_LENGTH(ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((0 0,5 0),(0 0,0 5),(0 0,-5 0),(0 0,0 -5))', 4326)), 7);
--#
-- source: suite/gis/t/geometry_property_functions.test:688
SELECT ST_NUMGEOMETRIES(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:690
SELECT ST_NUMGEOMETRIES(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION('
                                                  'POINT(0 0),'
                                                  'LINESTRING(0 0,2 2,4 4,6 6,8 8,10 10),'
                                                  'POLYGON((0 0,0 5,5 5,5 0,0 0)))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:695
SELECT ST_NUMGEOMETRIES(ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION('
                                                            'MULTIPOINT(0 0),'
                                                            'MULTILINESTRING((0 0,5 5,10 10),'
                                                                            '(0 0,-5 -5,-10 -10)),'
                                                            'MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),'
                                                                         '((5 5,5 10,10 10,10 5,5 5))))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:702
SELECT ST_NUMGEOMETRIES(ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION('
                                                            'POINT(0 0),'
                                                            'GEOMETRYCOLLECTION(),'
                                                            'GEOMETRYCOLLECTION('
                                                                  'GEOMETRYCOLLECTION()),'
                                                            'LINESTRING(0 0,2 2,4 4,6 6,8 8,10 10))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:709
SELECT ST_NUMGEOMETRIES(ST_GEOMCOLLFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(
                                                 POINT(10,10),
                                                 LINESTRING(POINT(0,0), POINT(2,2), POINT(4,4), POINT(6,6), POINT(8,8)),
                                                 POLYGON(LINESTRING(POINT(0,0), POINT(10,0), POINT(10,10), POINT(0,10), POINT(0,0)),
                                                         LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4)))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:715
SELECT ST_NUMGEOMETRIES(ST_GEOMCOLLFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(
                                                 MULTIPOINT(POINT(1e308,1e308), POINT(-1e308,1e308), POINT(1e308,-1e308)),
                                                 MULTILINESTRING(LINESTRING(POINT(0,0), POINT(5,5), POINT(10,10)),
                                                                 LINESTRING(POINT(0,0), POINT(-5,-5), POINT(-10,-10))),
                                                 MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0), POINT(0,1), POINT(1,1), POINT(1,0), POINT(0,0))),
                                                              POLYGON(LINESTRING(POINT(2,2), POINT(2,13), POINT(13,13), POINT(13,2), POINT(2,2)),
                                                                      LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:723
SELECT ST_NUMGEOMETRIES(ST_GEOMETRYCOLLECTIONFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(
                                                           POINT(0,0),
                                                           LINESTRING(POINT(0,0), POINT(2,2), POINT(4,4), POINT(6,6)),
                                                           POLYGON(LINESTRING(POINT(0,0), POINT(10,0), POINT(10,10), POINT(0,10), POINT(0,0)),
                                                                   LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))),
                                                           MULTIPOINT(POINT(1e308,1e308), POINT(-1e308,1e308), POINT(1e308,-1e308)),
                                                           MULTILINESTRING(LINESTRING(POINT(0,0), POINT(5,5), POINT(10,10)),
                                                                           LINESTRING(POINT(0,0), POINT(-5,-5), POINT(-10,-10))),
                                                           MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0), POINT(0,1), POINT(1,1), POINT(1,0), POINT(0,0))),
                                                                        POLYGON(LINESTRING(POINT(2,2), POINT(2,3), POINT(3,3), POINT(3,2), POINT(2,2))))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:737
SELECT ST_ASTEXT(ST_GEOMETRYN(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))'), 1));
--#
-- source: suite/gis/t/geometry_property_functions.test:739
SELECT ST_ASTEXT(ST_GEOMETRYN(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION('
                                                  'POINT(0 0),'
                                                  'LINESTRING(0 0,2 2,4 4,6 6,8 8,10 10),'
                                                  'POLYGON((0 0,0 5,5 5,5 0,0 0)))'), 2));
--#
-- source: suite/gis/t/geometry_property_functions.test:744
SELECT ST_ASTEXT(ST_GEOMETRYN(ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION('
                                                            'MULTIPOINT(0 0),'
                                                            'MULTILINESTRING((0 0,5 5,10 10),'
                                                                            '(0 0,-5 -5,-10 -10)),'
                                                            'MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),'
                                                                         '((5 5,5 10,10 10,10 5,5 5))))'), 3));
--#
-- source: suite/gis/t/geometry_property_functions.test:751
SELECT ST_ASTEXT(ST_GEOMETRYN(ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION('
                                                            'POINT(0 0),'
                                                            'GEOMETRYCOLLECTION(),'
                                                            'GEOMETRYCOLLECTION('
                                                                  'GEOMETRYCOLLECTION()),'
                                                            'LINESTRING(0 0,2 2,4 4,6 6,8 8,10 10))'), 2));
--#
-- source: suite/gis/t/geometry_property_functions.test:758
SELECT ST_ASTEXT(ST_GEOMETRYN(ST_GEOMCOLLFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(
                                                 POINT(10,10),
                                                 LINESTRING(POINT(0,0), POINT(2,2), POINT(4,4), POINT(6,6), POINT(8,8)),
                                                 POLYGON(LINESTRING(POINT(0,0), POINT(10,0), POINT(10,10), POINT(0,10), POINT(0,0)),
                                                         LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4)))))), 2));
--#
-- source: suite/gis/t/geometry_property_functions.test:763
SELECT ST_ASTEXT(ST_GEOMETRYN(ST_GEOMCOLLFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(
                                                 MULTIPOINT(POINT(1e308,1e308), POINT(-1e308,1e308), POINT(1e308,-1e308)),
                                                 MULTILINESTRING(LINESTRING(POINT(0,0), POINT(5,5), POINT(10,10)),
                                                                 LINESTRING(POINT(0,0), POINT(-5,-5), POINT(-10,-10))),
                                                 MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0), POINT(0,1), POINT(1,1), POINT(1,0), POINT(0,0))),
                                                              POLYGON(LINESTRING(POINT(2,2), POINT(2,13), POINT(13,13), POINT(13,2), POINT(2,2)),
                                                                      LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))))))), 3));
--#
-- source: suite/gis/t/geometry_property_functions.test:771
SELECT ST_ASTEXT(ST_GEOMETRYN(ST_GEOMETRYCOLLECTIONFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(
                                                           POINT(0,0),
                                                           LINESTRING(POINT(0,0), POINT(2,2), POINT(4,4), POINT(6,6)),
                                                           POLYGON(LINESTRING(POINT(0,0), POINT(10,0), POINT(10,10), POINT(0,10), POINT(0,0)),
                                                                   LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))),
                                                           MULTIPOINT(POINT(1e308,1e308), POINT(-1e308,1e308), POINT(1e308,-1e308)),
                                                           MULTILINESTRING(LINESTRING(POINT(0,0), POINT(5,5), POINT(10,10)),
                                                                           LINESTRING(POINT(0,0), POINT(-5,-5), POINT(-10,-10))),
                                                           MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0), POINT(0,1), POINT(1,1), POINT(1,0), POINT(0,0))),
                                                                        POLYGON(LINESTRING(POINT(2,2), POINT(2,3), POINT(3,3), POINT(3,2), POINT(2,2))))))), 2));
--#
-- source: suite/gis/t/geometry_property_functions.test:782
SELECT ST_ASTEXT(ST_GEOMETRYN(ST_GEOMETRYCOLLECTIONFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(
                                                           POINT(0,0),
                                                           LINESTRING(POINT(0,0), POINT(2,2), POINT(4,4), POINT(6,6)),
                                                           POLYGON(LINESTRING(POINT(0,0), POINT(10,0), POINT(10,10), POINT(0,10), POINT(0,0)),
                                                                   LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))),
                                                           MULTIPOINT(POINT(1e308,1e308), POINT(-1e308,1e308), POINT(1e308,-1e308)),
                                                           MULTILINESTRING(LINESTRING(POINT(0,0), POINT(5,5), POINT(10,10)),
                                                                           LINESTRING(POINT(0,0), POINT(-5,-5), POINT(-10,-10))),
                                                           MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0), POINT(0,1), POINT(1,1), POINT(1,0), POINT(0,0))),
                                                                        POLYGON(LINESTRING(POINT(2,2), POINT(2,3), POINT(3,3), POINT(3,2), POINT(2,2))))))), 5));
--#
-- source: suite/gis/t/geometry_property_functions.test:793
SELECT ST_ASTEXT(ST_GEOMETRYN(ST_GEOMETRYCOLLECTIONFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(
                                                           POINT(0,0),
                                                           LINESTRING(POINT(0,0), POINT(2,2), POINT(4,4), POINT(6,6)),
                                                           POLYGON(LINESTRING(POINT(0,0), POINT(10,0), POINT(10,10), POINT(0,10), POINT(0,0)),
                                                                   LINESTRING(POINT(4,4), POINT(4,6), POINT(6,6), POINT(6,4), POINT(4,4))),
                                                           MULTIPOINT(POINT(1e308,1e308), POINT(-1e308,1e308), POINT(1e308,-1e308)),
                                                           MULTILINESTRING(LINESTRING(POINT(0,0), POINT(5,5), POINT(10,10)),
                                                                           LINESTRING(POINT(0,0), POINT(-5,-5), POINT(-10,-10))),
                                                           MULTIPOLYGON(POLYGON(LINESTRING(POINT(0,0), POINT(0,1), POINT(1,1), POINT(1,0), POINT(0,0))),
                                                                        POLYGON(LINESTRING(POINT(2,2), POINT(2,3), POINT(3,3), POINT(3,2), POINT(2,2))))))), 6));
--#
-- source: suite/gis/t/geometry_property_functions.test:813
SELECT ST_X();
--#
-- source: suite/gis/t/geometry_property_functions.test:815
SELECT ST_X(NULL);
--#
-- source: suite/gis/t/geometry_property_functions.test:818
SELECT ST_X(ST_POINTFROMWKB());
--#
-- source: suite/gis/t/geometry_property_functions.test:820
SELECT ST_X(ST_POINTFROMWKB(NULL));
--#
-- source: suite/gis/t/geometry_property_functions.test:826
SELECT ST_X(ST_POINTFROMWKB(ST_ASWKB(POINT(1,a))));
--#
-- source: suite/gis/t/geometry_property_functions.test:829
SELECT ST_X(ST_POINTFROMWKB(ST_ASWKB(POINT(a,b))));
--#
-- source: suite/gis/t/geometry_property_functions.test:832
SELECT ST_X(ST_POINTFROMTEXT());
--#
-- source: suite/gis/t/geometry_property_functions.test:835
SELECT ST_X(ST_POINTFROMTEXT('NULL'));
--#
-- source: suite/gis/t/geometry_property_functions.test:838
SELECT ST_X(ST_POINTFROMTEXT('POINT()'));
--#
-- source: suite/gis/t/geometry_property_functions.test:841
SELECT ST_X(ST_POINTFROMTEXT('POINT(1)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:844
SELECT ST_X(ST_POINTFROMTEXT('POINT(a 1)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:847
SELECT ST_X(ST_POINTFROMTEXT('POINT(1 1,2)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:850
SELECT ST_X(ST_POINTFROMTEXT('POINT('!' 0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:857
SELECT ST_Y();
--#
-- source: suite/gis/t/geometry_property_functions.test:859
SELECT ST_Y(NULL);
--#
-- source: suite/gis/t/geometry_property_functions.test:862
SELECT ST_Y(ST_POINTFROMWKB());
--#
-- source: suite/gis/t/geometry_property_functions.test:864
SELECT ST_Y(ST_POINTFROMWKB(NULL));
--#
-- source: suite/gis/t/geometry_property_functions.test:870
SELECT ST_Y(ST_POINTFROMWKB(ST_ASWKB(POINT(1,a))));
--#
-- source: suite/gis/t/geometry_property_functions.test:873
SELECT ST_Y(ST_POINTFROMWKB(ST_ASWKB(POINT(a,b))));
--#
-- source: suite/gis/t/geometry_property_functions.test:876
SELECT ST_Y(ST_POINTFROMTEXT());
--#
-- source: suite/gis/t/geometry_property_functions.test:879
SELECT ST_Y(ST_POINTFROMTEXT('NULL'));
--#
-- source: suite/gis/t/geometry_property_functions.test:882
SELECT ST_Y(ST_POINTFROMTEXT('POINT()'));
--#
-- source: suite/gis/t/geometry_property_functions.test:885
SELECT ST_Y(ST_POINTFROMTEXT('POINT(1)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:888
SELECT ST_Y(ST_POINTFROMTEXT('POINT(a 1)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:891
SELECT ST_Y(ST_POINTFROMTEXT('POINT(1 1,2)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:894
SELECT ST_Y(ST_POINTFROMTEXT('POINT('!' 0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:901
SELECT ST_ISCLOSED();
--#
-- source: suite/gis/t/geometry_property_functions.test:903
SELECT ST_ISCLOSED(NULL);
--#
-- source: suite/gis/t/geometry_property_functions.test:906
SELECT ST_ISCLOSED(ST_LINEFROMWKB());
--#
-- source: suite/gis/t/geometry_property_functions.test:909
SELECT ST_ISCLOSED(ST_LINEFROMWKB(LINESTRING(POINT(0,0), POINT(2,2))), 2);
--#
-- source: suite/gis/t/geometry_property_functions.test:912
SELECT ST_ISCLOSED(ST_LINESTRINGFROMWKB(LINESTRING(POINT(a,1), POINT(2,2))));
--#
-- source: suite/gis/t/geometry_property_functions.test:915
SELECT ST_ISCLOSED(ST_LINESTRINGFROMWKB(LINESTRING(POINT(a,1), POINT(2,b))));
--#
-- source: suite/gis/t/geometry_property_functions.test:918
SELECT ST_ISCLOSED(ST_LINEFROMTEXT());
--#
-- source: suite/gis/t/geometry_property_functions.test:921
SELECT ST_ISCLOSED(ST_LINEFROMTEXT('NULL'));
--#
-- source: suite/gis/t/geometry_property_functions.test:924
SELECT ST_ISCLOSED(ST_LINEFROMTEXT('LINESTRING()'));
--#
-- source: suite/gis/t/geometry_property_functions.test:927
SELECT ST_ISCLOSED(ST_LINEFROMTEXT('LINESTRING(0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:930
SELECT ST_ISCLOSED(ST_LINESTRINGFROMTEXT('LINESTRING(1 2,1'));
--#
-- source: suite/gis/t/geometry_property_functions.test:933
SELECT ST_ISCLOSED(ST_LINESTRINGFROMTEXT('LINESTRING(1 1,2 2,a 3)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:936
SELECT ST_ISCLOSED(ST_LINESTRINGFROMTEXT('LINESTRING('!' 0,1 1,2 2)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:944
SELECT ST_NUMPOINTS();
--#
-- source: suite/gis/t/geometry_property_functions.test:946
SELECT ST_NUMPOINTS(NULL);
--#
-- source: suite/gis/t/geometry_property_functions.test:949
SELECT ST_NUMPOINTS(ST_LINEFROMWKB());
--#
-- source: suite/gis/t/geometry_property_functions.test:952
SELECT ST_NUMPOINTS(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(2,2)))), 2);
--#
-- source: suite/gis/t/geometry_property_functions.test:955
SELECT ST_NUMPOINTS(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(a,1), POINT(2,2)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:958
SELECT ST_NUMPOINTS(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(a,1), POINT(2,b)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:961
SELECT ST_NUMPOINTS(ST_LINEFROMTEXT());
--#
-- source: suite/gis/t/geometry_property_functions.test:964
SELECT ST_NUMPOINTS(ST_LINEFROMTEXT('NULL'));
--#
-- source: suite/gis/t/geometry_property_functions.test:967
SELECT ST_NUMPOINTS(ST_LINEFROMTEXT('LINESTRING()'));
--#
-- source: suite/gis/t/geometry_property_functions.test:970
SELECT ST_NUMPOINTS(ST_LINEFROMTEXT('LINESTRING(0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:973
SELECT ST_NUMPOINTS(ST_LINESTRINGFROMTEXT('LINESTRING(1 2,1'));
--#
-- source: suite/gis/t/geometry_property_functions.test:976
SELECT ST_NUMPOINTS(ST_LINESTRINGFROMTEXT('LINESTRING(1 1,2 2,a 3)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:979
SELECT ST_NUMPOINTS(ST_LINESTRINGFROMTEXT('LINESTRING('!' 0,1 1,2 2)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:986
SELECT ST_STARTPOINT();
--#
-- source: suite/gis/t/geometry_property_functions.test:988
SELECT ST_STARTPOINT(NULL);
--#
-- source: suite/gis/t/geometry_property_functions.test:991
SELECT ST_STARTPOINT(ST_LINEFROMWKB());
--#
-- source: suite/gis/t/geometry_property_functions.test:994
SELECT ST_STARTPOINT(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(2,2)))), 2);
--#
-- source: suite/gis/t/geometry_property_functions.test:997
SELECT ST_STARTPOINT(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(a,1), POINT(2,2)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:1000
SELECT ST_STARTPOINT(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(a,1), POINT(2,b)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:1003
SELECT ST_STARTPOINT(ST_LINEFROMTEXT());
--#
-- source: suite/gis/t/geometry_property_functions.test:1006
SELECT ST_STARTPOINT(ST_LINEFROMTEXT('NULL'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1009
SELECT ST_STARTPOINT(ST_LINEFROMTEXT('LINESTRING()'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1012
SELECT ST_STARTPOINT(ST_LINEFROMTEXT('LINESTRING(0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1015
SELECT ST_STARTPOINT(ST_LINESTRINGFROMTEXT('LINESTRING(1 2,1'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1018
SELECT ST_STARTPOINT(ST_LINESTRINGFROMTEXT('LINESTRING(1 1,2 2,a 3)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1021
SELECT ST_STARTPOINT(ST_LINESTRINGFROMTEXT('LINESTRING('!' 0,1 1,2 2)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1028
SELECT ST_ENDPOINT();
--#
-- source: suite/gis/t/geometry_property_functions.test:1030
SELECT ST_ENDPOINT(NULL);
--#
-- source: suite/gis/t/geometry_property_functions.test:1033
SELECT ST_ENDPOINT(ST_LINEFROMWKB());
--#
-- source: suite/gis/t/geometry_property_functions.test:1036
SELECT ST_ENDPOINT(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(2,2)))), 2);
--#
-- source: suite/gis/t/geometry_property_functions.test:1039
SELECT ST_ENDPOINT(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(a,1), POINT(2,2)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:1042
SELECT ST_ENDPOINT(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(a,1), POINT(2,b)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:1045
SELECT ST_ENDPOINT(ST_LINEFROMTEXT());
--#
-- source: suite/gis/t/geometry_property_functions.test:1048
SELECT ST_ENDPOINT(ST_LINEFROMTEXT('NULL'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1051
SELECT ST_ENDPOINT(ST_LINEFROMTEXT('LINESTRING()'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1054
SELECT ST_ENDPOINT(ST_LINEFROMTEXT('LINESTRING(0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1057
SELECT ST_ENDPOINT(ST_LINESTRINGFROMTEXT('LINESTRING(1 2,1'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1060
SELECT ST_ENDPOINT(ST_LINESTRINGFROMTEXT('LINESTRING(1 1,2 2,a 3)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1063
SELECT ST_ENDPOINT(ST_LINESTRINGFROMTEXT('LINESTRING('!' 0,1 1,2 2)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1070
SELECT ST_POINTN();
--#
-- source: suite/gis/t/geometry_property_functions.test:1073
SELECT ST_POINTN(NULL);
--#
-- source: suite/gis/t/geometry_property_functions.test:1075
SELECT ST_POINTN(NULL, 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1078
SELECT ST_POINTN(ST_LINEFROMWKB());
--#
-- source: suite/gis/t/geometry_property_functions.test:1081
SELECT ST_POINTN(ST_LINEFROMWKB(ST_ASWKB(LINESTRING(POINT(0,0), POINT(2,2)))));
--#
-- source: suite/gis/t/geometry_property_functions.test:1084
SELECT ST_POINTN(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(a,1), POINT(2,2)))), 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1087
SELECT ST_POINTN(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(a,1), POINT(2,b)))), 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1090
SELECT ST_POINTN(ST_LINESTRINGFROMWKB(ST_ASWKB(LINESTRING(POINT(1,1), POINT(2,2)))), a);
--#
-- source: suite/gis/t/geometry_property_functions.test:1093
SELECT ST_POINTN(ST_LINEFROMTEXT());
--#
-- source: suite/gis/t/geometry_property_functions.test:1096
SELECT ST_POINTN(ST_LINEFROMTEXT('NULL'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1099
SELECT ST_POINTN(ST_LINEFROMTEXT('NULL'), 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1102
SELECT ST_POINTN(ST_LINEFROMTEXT('LINESTRING()'), 2);
--#
-- source: suite/gis/t/geometry_property_functions.test:1105
SELECT ST_POINTN(ST_LINEFROMTEXT('LINESTRING(0)'), 3);
--#
-- source: suite/gis/t/geometry_property_functions.test:1108
SELECT ST_POINTN(ST_LINESTRINGFROMTEXT('LINESTRING(1 2,1'), 4);
--#
-- source: suite/gis/t/geometry_property_functions.test:1111
SELECT ST_POINTN(ST_LINESTRINGFROMTEXT('LINESTRING(1 1,2 2,a 3)'), 5);
--#
-- source: suite/gis/t/geometry_property_functions.test:1114
SELECT ST_POINTN(ST_LINESTRINGFROMTEXT('LINESTRING('!' 0,1 1,2 2)'), 6);
--#
-- source: suite/gis/t/geometry_property_functions.test:1116
SELECT ST_POINTN(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,1 1,2 2)'), 0);
--#
-- source: suite/gis/t/geometry_property_functions.test:1118
SELECT ST_POINTN(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,1 1,2 2)'), -1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1120
SELECT ST_POINTN(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,1 1,2 2)'), -1024);
--#
-- source: suite/gis/t/geometry_property_functions.test:1122
SELECT ST_POINTN(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,1 1,2 2)'), 10000);
--#
-- source: suite/gis/t/geometry_property_functions.test:1124
SELECT ST_POINTN(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,1 1,2 2)'), 1234567890);
--#
-- source: suite/gis/t/geometry_property_functions.test:1126
SELECT ST_POINTN(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,1 1,2 2)'), 'a');
--#
-- source: suite/gis/t/geometry_property_functions.test:1133
SELECT ST_NUMINTERIORRINGS();
--#
-- source: suite/gis/t/geometry_property_functions.test:1135
SELECT ST_NUMINTERIORRINGS(NULL);
--#
-- source: suite/gis/t/geometry_property_functions.test:1138
SELECT ST_NUMINTERIORRINGS(ST_POLYFROMWKB());
--#
-- source: suite/gis/t/geometry_property_functions.test:1141
SELECT ST_NUMINTERIORRINGS(ST_POLYFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(0,1), POINT(1,1), POINT(0,0))))), 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1144
SELECT ST_NUMINTERIORRINGS(ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(a,0), POINT(0,1), POINT(1,1), POINT(0,0))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:1147
SELECT ST_NUMINTERIORRINGS(ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(a,0), POINT(b,1), POINT(1,1), POINT(0,0))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:1150
SELECT ST_NUMINTERIORRINGS(ST_POLYFROMTEXT());
--#
-- source: suite/gis/t/geometry_property_functions.test:1153
SELECT ST_NUMINTERIORRINGS(ST_POLYFROMTEXT('NULL'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1156
SELECT ST_NUMINTERIORRINGS(ST_POLYFROMTEXT('POLYGON(())'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1159
SELECT ST_NUMINTERIORRINGS(ST_POLYFROMTEXT('POLYGON((0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1162
SELECT ST_NUMINTERIORRINGS(ST_POLYGONFROMTEXT('POLYGON((0 0,0 4,4 4,0 0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1165
SELECT ST_NUMINTERIORRINGS(ST_POLYGONFROMTEXT('POLYGON((0 0,2 0,2))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1168
SELECT ST_NUMINTERIORRINGS(ST_POLYGONFROMTEXT('POLYGON((0 0,0 5,5 a,0 0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1171
SELECT ST_NUMINTERIORRINGS(ST_POLYGONFROMTEXT('POLYGON(('!' 0,2 0,2 4,0 0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1178
SELECT ST_EXTERIORRING();
--#
-- source: suite/gis/t/geometry_property_functions.test:1180
SELECT ST_EXTERIORRING(NULL);
--#
-- source: suite/gis/t/geometry_property_functions.test:1183
SELECT ST_EXTERIORRING(ST_POLYFROMWKB());
--#
-- source: suite/gis/t/geometry_property_functions.test:1186
SELECT ST_EXTERIORRING(ST_POLYFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(0,1), POINT(1,1), POINT(0,0))))), 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1189
SELECT ST_EXTERIORRING(ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(a,0), POINT(0,1), POINT(1,1), POINT(0,0))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:1192
SELECT ST_EXTERIORRING(ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(a,0), POINT(b,1), POINT(1,1), POINT(0,0))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:1195
SELECT ST_EXTERIORRING(ST_POLYFROMTEXT());
--#
-- source: suite/gis/t/geometry_property_functions.test:1198
SELECT ST_EXTERIORRING(ST_POLYFROMTEXT('NULL'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1201
SELECT ST_EXTERIORRING(ST_POLYFROMTEXT('POLYGON(())'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1204
SELECT ST_EXTERIORRING(ST_POLYFROMTEXT('POLYGON((0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1207
SELECT ST_EXTERIORRING(ST_POLYGONFROMTEXT('POLYGON((0 0,0 4,4 4,0 0)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1210
SELECT ST_EXTERIORRING(ST_POLYGONFROMTEXT('POLYGON((0 0,2 0,2))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1213
SELECT ST_EXTERIORRING(ST_POLYGONFROMTEXT('POLYGON((0 0,0 5,5 a,0 0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1216
SELECT ST_EXTERIORRING(ST_POLYGONFROMTEXT('POLYGON(('!' 0,2 0,2 4,0 0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1223
SELECT ST_INTERIORRINGN();
--#
-- source: suite/gis/t/geometry_property_functions.test:1226
SELECT ST_INTERIORRINGN(NULL);
--#
-- source: suite/gis/t/geometry_property_functions.test:1228
SELECT ST_INTERIORRINGN(NULL, 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1231
SELECT ST_INTERIORRINGN(ST_POLYFROMWKB());
--#
-- source: suite/gis/t/geometry_property_functions.test:1234
SELECT ST_INTERIORRINGN(ST_POLYFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(0,1), POINT(1,1), POINT(0,0))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:1237
SELECT ST_INTERIORRINGN(ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(a,0), POINT(0,1), POINT(1,1), POINT(0,0))))), 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1240
SELECT ST_INTERIORRINGN(ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(a,0), POINT(b,1), POINT(1,1), POINT(0,0))))), 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1243
SELECT ST_INTERIORRINGN(ST_POLYGONFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(0,0), POINT(0,1), POINT(1,1), POINT(0,0))))), a);
--#
-- source: suite/gis/t/geometry_property_functions.test:1246
SELECT ST_INTERIORRINGN(ST_POLYFROMTEXT());
--#
-- source: suite/gis/t/geometry_property_functions.test:1249
SELECT ST_INTERIORRINGN(ST_POLYFROMTEXT('NULL'), 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1252
SELECT ST_INTERIORRINGN(ST_POLYFROMTEXT('POLYGON(())'), 2);
--#
-- source: suite/gis/t/geometry_property_functions.test:1255
SELECT ST_INTERIORRINGN(ST_POLYFROMTEXT('POLYGON((0))'), 3);
--#
-- source: suite/gis/t/geometry_property_functions.test:1258
SELECT ST_INTERIORRINGN(ST_POLYGONFROMTEXT('POLYGON((0 0,0 4,4 4,0 0)'), 4);
--#
-- source: suite/gis/t/geometry_property_functions.test:1261
SELECT ST_INTERIORRINGN(ST_POLYGONFROMTEXT('POLYGON((0 0,2 0,2))'), 5);
--#
-- source: suite/gis/t/geometry_property_functions.test:1264
SELECT ST_INTERIORRINGN(ST_POLYGONFROMTEXT('POLYGON((0 0,0 5,5 a,0 0))'), 6);
--#
-- source: suite/gis/t/geometry_property_functions.test:1267
SELECT ST_INTERIORRINGN(ST_POLYGONFROMTEXT('POLYGON(('!' 0,2 0,2 4,0 0))'), 7);
--#
-- source: suite/gis/t/geometry_property_functions.test:1269
SELECT ST_INTERIORRINGN(ST_POLYGONFROMTEXT('POLYGON((0 0,0 2,2 2,0 0))'), 0);
--#
-- source: suite/gis/t/geometry_property_functions.test:1271
SELECT ST_INTERIORRINGN(ST_POLYGONFROMTEXT('POLYGON((0 0,0 2,2 2,0 0))'), -1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1273
SELECT ST_INTERIORRINGN(ST_POLYGONFROMTEXT('POLYGON((0 0,0 2,2 2,0 0))'), -1024);
--#
-- source: suite/gis/t/geometry_property_functions.test:1275
SELECT ST_INTERIORRINGN(ST_POLYGONFROMTEXT('POLYGON((0 0,0 2,2 2,0 0))'), 10000);
--#
-- source: suite/gis/t/geometry_property_functions.test:1277
SELECT ST_INTERIORRINGN(ST_POLYGONFROMTEXT('POLYGON((0 0,0 2,2 2,0 0))'), 123456789);
--#
-- source: suite/gis/t/geometry_property_functions.test:1289
SELECT ST_ISCLOSED(ST_MLINEFROMWKB());
--#
-- source: suite/gis/t/geometry_property_functions.test:1292
SELECT ST_ISCLOSED(ST_MLINEFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(1,1), POINT(2,2))))), 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1295
SELECT ST_ISCLOSED(ST_MULTILINESTRINGFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(1,1), POINT(2,2), POINT(3,3), POINT(a,4))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:1298
SELECT ST_ISCLOSED(ST_MULTILINESTRINGFROMWKB(ST_ASWKB(MULTILINESTRING(LINESTRING(POINT(1,1), POINT(2,2)), LINESTRING(POINT(3,3), POINT(a,4))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:1301
SELECT ST_ISCLOSED(ST_POLYFROMTEXT());
--#
-- source: suite/gis/t/geometry_property_functions.test:1304
SELECT ST_ISCLOSED(ST_MLINEFROMTEXT('NULL'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1307
SELECT ST_ISCLOSED(ST_MLINEFROMTEXT('MULTILINESTRING(())'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1310
SELECT ST_ISCLOSED(ST_MLINEFROMTEXT('MULTILINESTRING((1 1,2 2),()'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1313
SELECT ST_ISCLOSED(ST_MLINEFROMTEXT('MULTILINESTRING((1 1,2 2,3 3)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1316
SELECT ST_ISCLOSED(ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((1 1,2 3,3 3,4))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1319
SELECT ST_ISCLOSED(ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING((1 1,2 2,3 3,4 a))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1322
SELECT ST_ISCLOSED(ST_MULTILINESTRINGFROMTEXT('MULTILINESTRING(('!' 1,2 2,3 3,4 4'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1329
SELECT ST_LENGTH();
--#
-- source: suite/gis/t/geometry_property_functions.test:1331
SELECT ST_LENGTH(NULL);
--#
-- source: suite/gis/t/geometry_property_functions.test:1338
SELECT ST_NUMGEOMETRIES();
--#
-- source: suite/gis/t/geometry_property_functions.test:1340
SELECT ST_NUMGEOMETRIES(NULL);
--#
-- source: suite/gis/t/geometry_property_functions.test:1343
SELECT ST_NUMGEOMETRIES(ST_GEOMCOLLFROMWKB());
--#
-- source: suite/gis/t/geometry_property_functions.test:1346
SELECT ST_NUMGEOMETRIES(ST_GEOMCOLLFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(POINT(0,0), LINESTRING(POINT(1,1), POINT(2,2))))), 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1349
SELECT ST_NUMGEOMETRIES(ST_GEOMETRYCOLLECTIONFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(POINT(0,0), LINESTRING(POINT(a,1), POINT(2,2))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:1352
SELECT ST_NUMGEOMETRIES(ST_GEOMETRYCOLLECTIONFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(POINT(0,b), LINESTRING(POINT(a,1), POINT(2,2))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:1355
SELECT ST_NUMGEOMETRIES(ST_GEOMCOLLFROMTEXT());
--#
-- source: suite/gis/t/geometry_property_functions.test:1358
SELECT ST_NUMGEOMETRIES(ST_GEOMCOLLFROMTEXT('NULL'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1361
SELECT ST_NUMGEOMETRIES(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(1)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1364
SELECT ST_NUMGEOMETRIES(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(0))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1367
SELECT ST_NUMGEOMETRIES(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(1 1,2 2)'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1370
SELECT ST_NUMGEOMETRIES(ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(1 1,2))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1373
SELECT ST_NUMGEOMETRIES(ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(1 1,2 a))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1376
SELECT ST_NUMGEOMETRIES(ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(1 1,2 '!'))'));
--#
-- source: suite/gis/t/geometry_property_functions.test:1383
SELECT ST_GEOMETRYN();
--#
-- source: suite/gis/t/geometry_property_functions.test:1386
SELECT ST_GEOMETRYN(NULL);
--#
-- source: suite/gis/t/geometry_property_functions.test:1388
SELECT ST_GEOMETRYN(NULL, 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1391
SELECT ST_GEOMETRYN(ST_GEOMCOLLFROMWKB());
--#
-- source: suite/gis/t/geometry_property_functions.test:1394
SELECT ST_GEOMETRYN(ST_GEOMCOLLFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(POINT(0,0), LINESTRING(POINT(1,1), POINT(2,2))))));
--#
-- source: suite/gis/t/geometry_property_functions.test:1397
SELECT ST_GEOMETRYN(ST_GEOMETRYCOLLECTIONFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(POINT(0,0), LINESTRING(POINT(a,1), POINT(2,2))))), 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1400
SELECT ST_GEOMETRYN(ST_GEOMETRYCOLLECTIONFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(POINT(0,b), LINESTRING(POINT(a,1), POINT(2,2))))), 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1403
SELECT ST_GEOMETRYN(ST_GEOMETRYCOLLECTIONFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(POINT(0,0), LINESTRING(POINT(1,1), POINT(2,2))))), A);
--#
-- source: suite/gis/t/geometry_property_functions.test:1406
SELECT ST_GEOMETRYN(ST_GEOMCOLLFROMTEXT());
--#
-- source: suite/gis/t/geometry_property_functions.test:1409
SELECT ST_GEOMETRYN(ST_GEOMCOLLFROMTEXT('NULL'), 1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1412
SELECT ST_GEOMETRYN(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(1)'), 2);
--#
-- source: suite/gis/t/geometry_property_functions.test:1415
SELECT ST_GEOMETRYN(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(0))'), 3);
--#
-- source: suite/gis/t/geometry_property_functions.test:1418
SELECT ST_GEOMETRYN(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(1 1,2 2)'), 4);
--#
-- source: suite/gis/t/geometry_property_functions.test:1421
SELECT ST_GEOMETRYN(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(1 1,2))'), 5);
--#
-- source: suite/gis/t/geometry_property_functions.test:1424
SELECT ST_GEOMETRYN(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(1 1,2 a))'), 6);
--#
-- source: suite/gis/t/geometry_property_functions.test:1427
SELECT ST_GEOMETRYN(ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(1 1,2 '!'))'), 7);
--#
-- source: suite/gis/t/geometry_property_functions.test:1429
SELECT ST_GEOMETRYN(ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(1 1,2 2))'), 0);
--#
-- source: suite/gis/t/geometry_property_functions.test:1431
SELECT ST_GEOMETRYN(ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(1 1,2 2))'), -1);
--#
-- source: suite/gis/t/geometry_property_functions.test:1433
SELECT ST_GEOMETRYN(ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(1 1,2 2))'), -1024);
--#
-- source: suite/gis/t/geometry_property_functions.test:1435
SELECT ST_GEOMETRYN(ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(1 1,2 2))'), 10000);
--#
-- source: suite/gis/t/geometry_property_functions.test:1437
SELECT ST_GEOMETRYN(ST_GEOMETRYCOLLECTIONFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(1 1,2 2))'), 123456789);
--#
-- source: suite/gis/t/geometry_property_functions.test:1446
CREATE PROCEDURE point_attri()
BEGIN
    SELECT ST_X(ST_POINTFROMTEXT('POINT(0 0)'));
    SELECT ST_X(ST_POINTFROMTEXT('POINT(1.1111 -1.1111)'));
    SELECT ST_X(ST_POINTFROMTEXT('POINT(1e308 1e308)'));
    SELECT ST_Y(ST_POINTFROMTEXT('POINT(0 0)'));
    SELECT ST_Y(ST_POINTFROMTEXT('POINT(1.1111 -1.1111)'));
    SELECT ST_Y(ST_POINTFROMTEXT('POINT(1e308 1e308)'));
END |
DELIMITER ;|

--echo 
CALL point_attri;

--echo 
DROP PROCEDURE point_attri;





--echo 

DELIMITER;
--#
-- source: suite/gis/t/geometry_property_functions.test:1470
CREATE PROCEDURE line_attri()
BEGIN
    SELECT ST_ISCLOSED(ST_LINEFROMTEXT('LINESTRING(0 0,1 1,2 2,0 0)'));
    SELECT ST_NUMPOINTS(ST_LINEFROMTEXT('LINESTRING(0 0,1 1,2 2,0 0)'));
    SELECT ST_LENGTH(ST_LINEFROMTEXT('LINESTRING(0 0,10 0,0 0,-10 0,0 0,0 10,0 0,0 -10,0 0)'));
    SELECT ST_ASTEXT(ST_STARTPOINT(ST_LINEFROMTEXT('LINESTRING(0 0,1 1,2 2,0 0)')));
    SELECT ST_ASTEXT(ST_ENDPOINT(ST_LINEFROMTEXT('LINESTRING(0 0,1 1,2 2,3 3,0 0)')));
    SELECT ST_ASTEXT(ST_POINTN(ST_LINEFROMTEXT('LINESTRING(0 0,1 1,2 2,3 3,4 4,5 5,6 6,7 7,8 8,9 9)'), 8));
    SELECT ST_ISCLOSED(ST_MLINEFROMTEXT('MULTILINESTRING((0 0,1 1,2 2,0 0),(0 0,-1 -1,-2 -2,0 0))'));
    SELECT ST_LENGTH(ST_MLINEFROMTEXT('MULTILINESTRING((0 0,10 0),(0 0,0 10),(0 0,-10 0),(0 0,0 -10))'));
END |
DELIMITER ;|

--echo 
CALL line_attri;

--echo 
DROP PROCEDURE line_attri;





DELIMITER;
--#
-- source: suite/gis/t/geometry_property_functions.test:1494
CREATE PROCEDURE poly_attri()
BEGIN
    SELECT ST_NUMINTERIORRINGS(ST_POLYFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'));
    SELECT ST_NUMINTERIORRINGS(ST_POLYFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))'));
    SELECT ST_ASTEXT(ST_EXTERIORRING(ST_POLYFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))')));
    SELECT ST_ASTEXT(ST_EXTERIORRING(ST_POLYFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))')));
    SELECT ST_ASTEXT(ST_INTERIORRINGN(ST_POLYFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'), 1));
    SELECT ST_ASTEXT(ST_INTERIORRINGN(ST_POLYFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))'), 2));
END |
DELIMITER ;|

--echo 
CALL poly_attri;

--echo 
DROP PROCEDURE poly_attri;





DELIMITER;
--#
-- source: suite/gis/t/geometry_property_functions.test:1516
CREATE PROCEDURE geom_coll_attri()
BEGIN
    SELECT ST_NUMGEOMETRIES(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION('
                                                      'POINT(0 0),'
                                                      'LINESTRING(0 0,2 2,4 4,6 6,8 8,10 10),'
                                                      'POLYGON((0 0,0 5,5 5,5 0,0 0)))'));
    SELECT ST_NUMGEOMETRIES(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION('
                                                      'POINT(0 0),'
                                                      'LINESTRING(0 0,2 2,4 4,6 6,8 8,10 10),'
                                                      'GEOMETRYCOLLECTION('
                                                            'GEOMETRYCOLLECTION()),'
                                                      'POLYGON((0 0,0 5,5 5,5 0,0 0)))'));
    SELECT ST_ASTEXT(ST_GEOMETRYN(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION('
                                                            'POINT(0 0),'
                                                            'LINESTRING(0 0,2 2,4 4,6 6,8 8,10 10),'
                                                            'POLYGON((0 0,0 5,5 5,5 0,0 0)))'), 3));
    SELECT ST_ASTEXT(ST_GEOMETRYN(ST_GEOMCOLLFROMTEXT('GEOMETRYCOLLECTION('
                                                            'POINT(0 0),'
                                                            'LINESTRING(0 0,2 2,4 4,6 6,8 8,10 10),'
                                                            'GEOMETRYCOLLECTION('
                                                                  'GEOMETRYCOLLECTION()),'
                                                            'POLYGON((0 0,0 5,5 5,5 0,0 0)))'), 3));
END |
DELIMITER ;|

--echo 
CALL geom_coll_attri;

--echo 
DROP PROCEDURE geom_coll_attri;

--echo 
DROP TABLE gis_point;
DROP TABLE gis_linestring;
DROP TABLE gis_polygon;
DROP TABLE gis_multi_point;
DROP TABLE gis_multi_linestring;
DROP TABLE gis_multi_polygon;
DROP TABLE gis_geometrycollection;

--echo 
--echo 
--echo 

--echo 
SELECT ST_LENGTH(ST_GEOMFROMTEXT('POINT(0 0)', 0));

--echo 
SELECT ST_LENGTH(ST_GEOMFROMTEXT('POINT(0 0)', 2000));

--echo 
SELECT ST_LENGTH(ST_GEOMFROMTEXT('POINT(0 0)', 4326));

--echo 
--echo 
--echo 
--echo 

DELIMITER;
--#
-- source: suite/gis/t/geometry_property_functions.test:1575
CREATE PROCEDURE geom_prop_func(IN srid INT)
BEGIN
    SET @pt_geom = ST_GEOMFROMTEXT('POINT(10 20)', srid);
    SET @ln_geom = ST_GEOMFROMTEXT('LINESTRING(0 0,2 2,4 4,6 6,8 8, 10 10)', srid);
    SET @py_geom = ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))', srid);
    SET @gc_geom = ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                       'POINT(0 0),'
                                       'LINESTRING(0 0,10 10),'
                                       'POLYGON((0 0,0 10,10 10,10 0, 0 0)),'
                                       'MULTIPOINT(0 0,2 2,4 4,6 6,8 8,10 10),'
                                       'MULTILINESTRING((0 0,10 10),(0 10,10 0)),'
                                       'MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((5 5,5 10,10 10,10 5,5 5))))', srid);

    
    DO ST_SRID(@pt_geom);
    DO ST_ISEMPTY(@pt_geom);
    DO ST_DIMENSION(@pt_geom);
    DO ST_GEOMETRYTYPE(@pt_geom);

    DO ST_X(@pt_geom);
    DO ST_Y(@pt_geom);

    DO ST_ISCLOSED(@ln_geom);
    DO ST_NUMPOINTS(@ln_geom);
    DO ST_ENDPOINT(@ln_geom);
    DO ST_POINTN(@ln_geom, 2);
    DO ST_STARTPOINT(@ln_geom);

    DO ST_NUMINTERIORRING(@py_geom);
    DO ST_NUMINTERIORRINGS(@py_geom);
    DO ST_EXTERIORRING(@py_geom);
    DO ST_INTERIORRINGN(@py_geom, 1);

    DO ST_NUMGEOMETRIES(@gc_geom);
    DO ST_GEOMETRYN(@gc_geom, 1);
END |
DELIMITER ;|

--echo 
CALL geom_prop_func(0);

--echo 
CALL geom_prop_func(2000);

--echo 
--error ER_NOT_IMPLEMENTED_FOR_GEOGRAPHIC_SRS
CALL geom_prop_func(4326);



DROP PROCEDURE geom_prop_func;

--echo 
--echo 
--echo 

--echo 
--error ER_SRS_NOT_FOUND
DO ST_ISCLOSED(x'0A0000000102000000020000000000000000000000000000000000000000000000000000000000000000000000');
--error ER_SRS_NOT_FOUND
DO ST_LENGTH(x'0A0000000102000000020000000000000000000000000000000000000000000000000000000000000000000000');
--error ER_SRS_NOT_FOUND
DO ST_SRID(ST_GEOMFROMTEXT('LINESTRING(0 0, 10 10)'), 10);
--error ER_SRS_NOT_FOUND
DO ST_DIMENSION(x'0A000000010100000000000000000000000000000000000000');
--error ER_SRS_NOT_FOUND
DO ST_ENDPOINT(x'0A0000000102000000020000000000000000000000000000000000000000000000000000000000000000000000');
--error ER_SRS_NOT_FOUND
DO ST_EXTERIORRING(x'0A0000000103000000010000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000');
--error ER_SRS_NOT_FOUND
DO ST_GEOMETRYN(x'0A000000010700000001000000010100000000000000000000000000000000000000', 1);
--error ER_SRS_NOT_FOUND
DO ST_INTERIORRINGN(x'0A0000000103000000010000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000', 1);
--error ER_SRS_NOT_FOUND
DO ST_ISEMPTY(x'0A000000010100000000000000000000000000000000000000');
--error ER_SRS_NOT_FOUND
DO ST_NUMGEOMETRIES(x'0A000000010700000001000000010100000000000000000000000000000000000000');
--error ER_SRS_NOT_FOUND
DO ST_NUMINTERIORRING(x'0A0000000103000000010000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000');
--error ER_SRS_NOT_FOUND
DO ST_NUMINTERIORRINGS(x'0A0000000103000000010000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000');
--error ER_SRS_NOT_FOUND
DO ST_NUMPOINTS(x'0A000000010400000001000000010100000000000000000000000000000000000000');
--error ER_SRS_NOT_FOUND
DO ST_NUMPOINTS(x'0A000000010400000001000000010100000000000000000000000000000000000000');
--error ER_SRS_NOT_FOUND
DO ST_POINTN(x'0A000000010400000001000000010100000000000000000000000000000000000000', 1);
--error ER_SRS_NOT_FOUND
DO ST_STARTPOINT(x'0A0000000102000000020000000000000000000000000000000000000000000000000000000000000000000000');
--error ER_SRS_NOT_FOUND
DO ST_X(x'0A000000010100000000000000000000000000000000000000');
--error ER_SRS_NOT_FOUND
DO ST_Y(x'0A000000010100000000000000000000000000000000000000');


SET @LINE = ST_GEOMFROMTEXT( 'LINESTRING(0 0 , 1 1 )', 4326);
SET @MLINE = ST_GEOMFROMTEXT( 'MULTILINESTRING((0 0 , 1 1 ))', 4326);
--replace_numeric_round 5
SELECT ST_LENGTH( @LINE, 'METRE');
--replace_numeric_round 5
SELECT ST_LENGTH( @MLINE, 'METRE');
--error ER_UNIT_NOT_FOUND
SELECT ST_LENGTH( @LINE, 'METER');
SELECT ST_LENGTH( @LINE, NULL);
SELECT ST_LENGTH( NULL, 'FOOT');
SET @LINE = ST_GEOMFROMTEXT( 'LINESTRING(0 0 , 1 1 )', 32167);
SELECT ST_LENGTH( @LINE);
--replace_numeric_round 5
SELECT ST_LENGTH( @LINE, 'METRE');
--#
-- source: suite/gis/t/gis_bugs_crashes.test:19
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((0 0,5 5, 0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:25
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 10)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:27
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:29
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(0 0,10 10))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:31
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:37
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOINT(5 0,25 0,15 10,15 25)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:39
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((5 0,15 25,25 0,15 5,5 0))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:41
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0)),((4 4,4 6,6 6,6 4,4 4,4 4)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:47
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:49
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:51
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:53
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:55
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'),ST_GEOMFROMTEXT('POINT(10 10)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:57
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(10 10)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:63
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOINT(5 -3,0 2,5 7,10 2,10 0,10 -2)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:65
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOINT(5 0,0 5,5 10,10 5,10 -5)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:67
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOINT(2 -5,2 5,8 5,8 2,8 0)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:73
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,0 10,10 10,10 0),LINESTRING(0 0,10 0,10 -10,0 -10))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:75
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,10 0,10 10,0 10),LINESTRING(0 0,10 0,10 -10,0 -10))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:77
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0)),POLYGON((0 0,10 0,10 -10,0 -10,0 0)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:79
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,0 10,10 10,10 0,0 0),LINESTRING(0 0,10 0,10 -10,0 -10,0 0))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:92
SELECT ST_LONGFROMGEOHASH(1);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:98
SELECT ST_LONGFROMGEOHASH("GZZZZZZZZZZZZZZZZZZZ");
--#
-- source: suite/gis/t/gis_bugs_crashes.test:100
SELECT ST_LONGFROMGEOHASH("7ZZZZZZZZZZZZZZZZZZZ");
--#
-- source: suite/gis/t/gis_bugs_crashes.test:102
SELECT ST_LATFROMGEOHASH("7ZZZZZZZZZZZZZZZZZZZ");
--#
-- source: suite/gis/t/gis_bugs_crashes.test:104
SELECT ST_LATFROMGEOHASH("RZZZZZZZZZZZZZZZZZZZ");
--#
-- source: suite/gis/t/gis_bugs_crashes.test:111
SELECT ST_GEOHASH(180,90,10.1);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:123
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POINT(-0 0)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:125
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POINT(0 -0)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:127
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POINT(0 -0)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:129
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POINT(-0 0)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:136
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POLYGON((0 0))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:139
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POLYGON((0 0,5 5))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:141
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POLYGON((0 0,5 5,10 10, 0 0))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:144
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,5 5)),((1 1,1 1,1 1,1 1)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:160
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,10 10,20 20))'),ST_GEOMFROMTEXT('LINESTRING(5 0,10 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:162
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,10 10,20 20),GEOMETRYCOLLECTION())'),ST_GEOMFROMTEXT('LINESTRING(5 0,10 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:164
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,0 10,10 10))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:166
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,0 10,10 10),GEOMETRYCOLLECTION())')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:173
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT('POINT(10.12345678901234567890 10)'),-1);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:176
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT('POINT(10.12345678901234567890 10)'),-1000);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:179
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT('POINT(10.12345678901234567890 10)'),2147483648);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:182
SELECT ST_ASGEOJSON(ST_GEOMFROMTEXT('POINT(10.12345678901234567890 10)'),1000000000000000000000000);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:190
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:192
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:194
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:200
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
     "{ \"type\": \"Point\", \"coordinates\": [10, 15] }"));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:203
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
     "{ \"type\": \"LineString\", \"coordinates\": [ [102.0, 0.0], [103.0, 1.0], [104.0, 0.0], [105.0, 1.0] ]}"));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:206
SELECT ST_ASGEOJSON(ST_GEOMFROMGEOJSON(
     "{ \"type\": \"MultiPoint\", \"coordinates\": [ [-105.01, 39.57],[-80.66, 35.0] ] }"));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:209
SELECT CHARSET(ST_GEOMFROMGEOJSON(
     "{ \"type\": \"MultiPoint\", \"coordinates\": [ [-105.01, 39.57],[-80.66, 35.0] ] }"));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:212
SELECT CHARSET(ST_GEOMFROMGEOJSON(
     "{ \"type\": \"LineString\", \"coordinates\": [ [102.0, 0.0], [103.0, 1.0], [104.0, 0.0], [105.0, 1.0] ]}"));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:220
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
     "{ \"type\": \"Polygon\", \"coordinates\": [[1, 1], [1, 10], [10, 10], [1, 1]] }"));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:228
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
     "{ \"type\": \"GeometryCollection\", \"geometries\": [[]] }"));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:236
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:239
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,5 5,10 10)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:246
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
     "{ \"type1234567890\": \"Point\", \"coordinates\": [102, 11]}"));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:250
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
     "{ \"typeabcdefghijkl\": \"Point\", \"coordinates\": [102, 11]}"));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:257
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
     "{ \"type\": \"Point\", \"coordinates\": [102.0000, 11]}"));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:260
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
     "{ \"type\": \"Point\", \"coordinates\": [102.00000, 11]}"));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:263
SELECT ST_ASTEXT(ST_GEOMFROMGEOJSON(
     "{ \"type\": \"Point\", \"coordinates\": [102.000000, 11]}"));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:271
SELECT MBRCOVERS(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POINT(1 1)',4326));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:280
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(5 0,5 10),GEOMETRYCOLLECTION())'), ST_GEOMFROMTEXT('LINESTRING(5 0,5 10)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:282
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(5 0,5 10),GEOMETRYCOLLECTION())'), ST_GEOMFROMTEXT('MULTIPOINT(5 0,5 10)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:355
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'), 
                                 ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:362
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('MULTIPOINT(0 0,100 100)'),
                          ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),GEOMETRYCOLLECTION())')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:420
SELECT ST_ASTEXT(ST_UNION(
                       ST_ENVELOPE(
                             ST_GEOMFROMTEXT(
                                   'LINESTRING(5 9,-1 10,-2 -6,2 9,2 0,3 6,-3 3,9 -2,-3 -10,-7 -4,1 4)')),
                       ST_UNION(
                             ST_GEOMFROMTEXT(
                                   'MULTILINESTRING((6 -8,10 -8,3 0,-6 1,0 8,-1 8,-3 -3,6 -6,0 6,1 -6,-1 7,8 3),'
                                                   '(-9 -10,-4 0,0 1,-9 1,6 9,-8 7,-2 -6,2 10,-1 -5,3 -5,-1 -10))'),
                             ST_GEOMFROMTEXT(
                                    'MULTILINESTRING((8 7,2 6,-6 -8,-2 10,4 1,9 7,5 9,4 1,8 2,-2 10,8 -5))'))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:447
SELECT ST_CONTAINS(ST_UNION(
                         ST_INTERSECTION(
                               ST_GEOMFROMTEXT(
                                     'POINT(-3 3)'),
                               ST_GEOMFROMTEXT(
                                      'POLYGON((8 3,-2 9,-10 2,-10 -9,7 -1,4 1,7 6,5 -10,5 3,2 1,-10 0, 8 3))')),
                         ST_CONVEXHULL(
                               ST_GEOMFROMTEXT(
                                      'MULTIPOINT(8 -8,-7 5)'))),
                   ST_UNION(
                         ST_GEOMFROMTEXT('POINT(4 1)'),
                         ST_GEOMFROMTEXT('MULTIPOINT(-10 -10,5 -2,-6 -7,1 5,-3 0)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:494
SELECT ST_ISEMPTY(ST_UNION(
                      ST_INTERSECTION(
                          ST_UNION(
                              ST_GEOMFROMTEXT('LINESTRING(7 -3,-1 6,1 3,4 2,-1 7,3 -4,1 10,-2 3,4 9,6 -2)'),
                              ST_GEOMFROMTEXT('MULTIPOLYGON(((-4 3,1 -6,5 -4,-3 1,-7 -6,4 4,4 -2,0 4,-7 -1,1 -2, -4 3)))')),
                          ST_UNION(
                              ST_GEOMFROMTEXT('MULTIPOINT(8 9,9 -1,0 3,10 6,-3 0,9 7,-10 -10,-8 -8,1 -3,-2 3,0 3,7 9,-4 7,-6 -6,6 6)'),
                              ST_GEOMFROMTEXT('MULTILINESTRING((-8 6,-4 0,-3 -8,-9 -4,-4 -10,-2 6,-4 6,4 10,0 1,2 3,-8 6,7 5,-1 7),'
                                                              '(2 7,4 7,6 -1,7 4,-9 3,3 7,-9 -7))'))),
                      ST_UNION(
                          ST_GEOMFROMTEXT('LINESTRING(-6 -6,-7 1,5 5,-1 0,5 5,-8 -6,10 -9,7 9,-2 -7,10 -1,-3 10)'),
                          ST_GEOMFROMTEXT('MULTILINESTRING((10 10,2 -9,-8 2,9 -2,-10 -4,10 7,-10 8,-4 7,-9 3,8 8))'))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:593
SELECT ST_CONTAINS(
    ST_GEOMFROMTEXT(
        'GEOMETRYCOLLECTION('
            'GEOMETRYCOLLECTION('
                'GEOMETRYCOLLECTION('
                    'MULTILINESTRING((8 1,5 6)),'
                    'GEOMETRYCOLLECTION('
                        'LINESTRING(6 0,5 5,0 7,2 9,2 1,8 7,5 0,4 0,4 0),'
                        'POLYGON((1 4,2 9,7 1,1 4)),'
                        'GEOMETRYCOLLECTION('
                            'GEOMETRYCOLLECTION('
                                'MULTILINESTRING((6 2,2 6),(7 1,4 6)),'
                                'MULTIPOLYGON(((0 0,5 8,6 1,6 3,8 1,5 4,9 6,2 5,7 4,1 7,0 0))),'
                                'LINESTRING(6 2,3 1,0 4,4 6,5 2,0 5,9 0,1 7,4 2)))),'
                    'POLYGON((2 5,6 6,5 1,2 2,4 0,3 3,1 4,9 1,4 5,0 7,2 5))),'
                'MULTIPOLYGON(((9 0,5 2,5 6,9 3,1 8,7 6,8 2,4 8,3 3,9 7,9 0))),'
                'POLYGON((8 7,5 3,9 4,0 9,8 1,5 3,7 5,1 0,1 4,3 2,8 7)),'
                'POLYGON((6 4,3 9,8 0,6 4)),'
                'MULTIPOINT(6 0,9 1,4 1,2 2,6 9,4 8,9 6,9 1,5 0),'
                'LINESTRING(2 9,3 7,2 2,0 1,0 7,9 8,6 8,9 5,7 6),'
                'MULTIPOINT(9 9,1 6,6 8,5 0,6 7,3 7,8 4,6 7,9 9),'
                'MULTIPOINT(5 0,2 7,1 1,5 0,4 5,9 9,8 9,8 9,1 4),'
                'POINT(2 1)))'),
    ST_GEOMFROMTEXT(
        'GEOMETRYCOLLECTION('
            'GEOMETRYCOLLECTION('
                'GEOMETRYCOLLECTION('
                    'GEOMETRYCOLLECTION('
                        'GEOMETRYCOLLECTION('
                            'LINESTRING(6 3,9 0),'
                            'MULTILINESTRING((5 8,2 1),(2 6,9 7)),'
                            'LINESTRING(1 2,1 7,1 3,0 5,9 0,6 3,4 2,0 5,7 2)))),'
                'GEOMETRYCOLLECTION('
                    'GEOMETRYCOLLECTION('
                        'POINT(3 0),'
                        'MULTIPOINT(3 6,9 3),'
                        'MULTIPOINT(7 0,3 7,6 6,9 8,1 6,9 6,2 5,0 0,3 4))),'
                'LINESTRING(7 0,3 6,5 0,3 3,1 6,5 6,8 0,9 3,2 9),'
                'POINT(8 2),'
                'LINESTRING(8 1,1 1),'
                'LINESTRING(5 7,3 9),'
                'POINT(1 6),'
                'MULTIPOINT(0 1,0 1),'
                'MULTILINESTRING((3 8,5 3,1 0,8 4,2 7,8 2,2 6,9 1,9 1))))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:642
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'), ST_GEOMFROMTEXT('POLYGON((0 0,0 -10,10 -10,10 0,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:644
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'), ST_GEOMFROMTEXT('POLYGON((0 0,0 -10,10 -10,10 0,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:650
SELECT ST_CROSSES(ST_GEOMFROMTEXT('MULTIPOINT(0 0,3 3)'), ST_GEOMFROMTEXT('LINESTRING(1 1,10 10)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:652
SELECT ST_CROSSES(ST_GEOMFROMTEXT('MULTIPOINT(1 0,15 0,10 10)'), ST_GEOMFROMTEXT('MULTILINESTRING((15 0,20 0,20 20),(10 10,20 20,15 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:654
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('LINESTRING(15 10,10 0)'), ST_GEOMFROMTEXT('POINT(15 10)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:656
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('LINESTRING(15 5,15 25)'), ST_GEOMFROMTEXT('LINESTRING(15 5,15 25)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:658
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POLYGON((0 0,5 0,5 5,0 5,0 0),(1 1,3 1,3 3,1 3,1 1))'), ST_GEOMFROMTEXT('LINESTRING(3 3,10 10)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:660
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POLYGON((0 0,5 0,5 5,0 5,0 0))'), ST_GEOMFROMTEXT('LINESTRING(1 2,5 5)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:662
SELECT ST_CROSSES(ST_GEOMFROMTEXT('MULTIPOINT(1 0,15 0,10 10)'), ST_GEOMFROMTEXT('LINESTRING(15 0,20 0,10 10,20 20)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:666
SELECT ST_CROSSES(ST_GEOMFROMTEXT('MULTIPOINT(1 0,15 0,10 10)'), ST_GEOMFROMTEXT('MULTILINESTRING((15 0,20 0,20 20,15 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:672
SELECT ST_CROSSES(ST_GEOMFROMTEXT('MULTIPOINT(5 0,10 10)'), ST_GEOMFROMTEXT('POLYGON((0 0,5 0,5 5,0 5, 0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:674
SELECT ST_CROSSES(ST_GEOMFROMTEXT('MULTIPOINT(5 0,10 10,20 20)'), ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:690
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'),
                                 ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((4 4,4 6,6 6,6 4,4 4,4 4)),POLYGON((5 5,5 7,7 7,7 5,5 5)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:697
SELECT ST_WITHIN(ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 5,10 10)'), ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:699
SELECT ST_WITHIN(ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,3 3)'), ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:705
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'), ST_GEOMFROMTEXT('MULTIPOINT(3 3,13 13)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:715
SELECT ST_EQUALS(ST_GEOMFROMTEXT('MULTIPOINT(2 2,3 3)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(2 2),POINT(3 3))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:721
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'), ST_GEOMFROMTEXT('MULTIPOINT(0 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:723
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'), ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 10)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:725
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'), ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 10,10 10)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:731
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'), ST_GEOMFROMTEXT('POLYGON((0 0,0 -10,10 10,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:733
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0)))'), ST_GEOMFROMTEXT('POLYGON((0 0,0 -10,10 10,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:735
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 -10,10 10,0 0)))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:737
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0)))'),
                   ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 -10,10 10,0 0)))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:744
SELECT ST_CROSSES(ST_GEOMFROMTEXT('MULTIPOINT(2 2,14 14)'), ST_GEOMFROMTEXT('LINESTRING(0 0,4 4)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:746
SELECT ST_CROSSES(ST_GEOMFROMTEXT('MULTIPOINT(2 2,14 14)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,4 4))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:748
SELECT ST_CROSSES(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(2 2,14 14))'), ST_GEOMFROMTEXT('LINESTRING(0 0,4 4)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:750
SELECT ST_CROSSES(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(2 2,14 14))'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,4 4))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:756
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('LINESTRING(0 0,2 2)'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:758
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,2 2))'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:760
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('LINESTRING(0 0,2 2)'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:762
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,2 2))'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:768
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:770
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:772
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:774
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:776
SELECT ST_EQUALS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:778
SELECT ST_WITHIN(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:780
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:782
SELECT ST_CROSSES(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:784
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:786
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),GEOMETRYCOLLECTION())'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:788
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))'), ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:794
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOLYGON(((5 0,0 10,10 10,5 0,5 0,5 0,5 0)),((5 0,0 -10,10 -10,5 0,5 0,5 0,5 0)))'), ST_GEOMFROMTEXT('MULTIPOINT(5 2,5 -2)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:796
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((0 0,0 -5,-5 -5,-5 0,0 0)))'), ST_GEOMFROMTEXT('MULTIPOINT(4 2,-4 -2)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:798
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 5,5 5,5 0,0 0)),POLYGON((0 0,0 -5,-5 -5,-5 0,0 0)))'),
                   ST_GEOMFROMTEXT('MULTIPOINT(4 2,-4 -2)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:801
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,0 10,10 10,5 0,5 0,5 0,5 0)),POLYGON((5 0,0 -10,10 -10,5 0,5 0,5 0,5 0)))'),
                   ST_GEOMFROMTEXT('MULTIPOINT(5 2,5 -2)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:808
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('LINESTRING(0 0,5 0,10 0)'), ST_GEOMFROMTEXT('MULTIPOINT(10 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:810
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('LINESTRING(0 0,5 0,10 0)'), ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:816
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0),(2 2,2 4,4 4,4 2,2 2))'),
                   ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:819
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0),(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))'),
                   ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:826
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'),
                 ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4)),POLYGON((4 4,4 6,6 6,4 4)))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:829
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'),
                 ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4)),POLYGON((4 4,6 4,6 6,4 4)))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:836
SELECT ST_WITHIN(ST_GEOMFROMTEXT('MULTIPOINT(4 4,5 5)'),
                 ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4)),POLYGON((4 4,4 6,6 6,6 4,4 4,4 4)))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:839
SELECT ST_WITHIN(ST_GEOMFROMTEXT('MULTIPOINT(4 4,3 3)'),
                 ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4)),POLYGON((4 4,4 6,6 6,6 4,4 4,4 4)))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:846
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))'),
                 ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0),(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:849
SELECT ST_WITHIN(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'),
                 ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0),(2 2,2 4,4 4,4 2,2 2))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:856
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOLYGON(((5 0,0 5,10 5,5 0)),((5 0,0 -5,10 -5,5 0)))'), ST_GEOMFROMTEXT('LINESTRING(5 -2,5 2)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:858
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOLYGON(((5 0,0 5,10 5,5 0)),((5 0,0 -5,10 -5,5 0)))'), ST_GEOMFROMTEXT('LINESTRING(5 -2,5 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:860
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOLYGON(((5 0,0 5,10 5,5 0)),((5 0,0 -5,10 -5,5 0)))'), ST_GEOMFROMTEXT('LINESTRING(5 -2,5 5)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:866
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0)),((0 0,0 -10,-10 -10,-10 0,0 0)))'),
                   ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:869
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0)),((0 0,0 -10,-10 -10,-10 0,0 0)))'),
                   ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:876
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0)),((0 0,0 -10,-10 -10,-10 0,0 0)))'),
                   ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:879
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0)),((0 0,0 -10,-10 -10,-10 0,0 0)))'),
                   ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:886
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0),(2 2,2 4,4 4,4 2,2 2))'), ST_GEOMFROMTEXT('MULTILINESTRING((11 11,20 20),(5 7, 4 1))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:888
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('POLYGON((5 0,0 5,-5 0,0 -5,5 0))'), ST_GEOMFROMTEXT('MULTILINESTRING((10 0, 18 12),(2 2, 2 1))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:894
SELECT ST_CROSSES(ST_GEOMFROMTEXT('MULTILINESTRING((6 6,15 15),(0 0,7 7))'), ST_GEOMFROMTEXT('POLYGON((5 5,5 15,15 15,15 5,5 5))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:896
SELECT ST_CROSSES(ST_GEOMFROMTEXT('MULTILINESTRING((15 15,6 6),(0 0,7 7))'), ST_GEOMFROMTEXT('POLYGON((5 5,5 15,15 15,15 5,5 5))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:902
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,5 5,0 0))'), ST_GEOMFROMTEXT('LINESTRING(3 7, 9 1)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:908
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,5 5,0 0)))'), ST_GEOMFROMTEXT('MULTIPOINT(2 9, 1 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:910
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,5 5,0 0)))'), ST_GEOMFROMTEXT('MULTIPOINT(7 4, 8 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:916
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('LINESTRING(5 5,10 10)'), ST_GEOMFROMTEXT('LINESTRING(6 6,3 3)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:918
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('LINESTRING(5 5,2 8)'), ST_GEOMFROMTEXT('LINESTRING(4 6,7 3)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:924
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0)),((0 0,0 -10,-10 -10,-10 0,0 0)))'),
                  ST_GEOMFROMTEXT('LINESTRING(5 5,0 0,10 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:927
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0)),((0 0,0 -10,-10 -10,-10 0,0 0)))'),
                  ST_GEOMFROMTEXT('LINESTRING(5 5,0 0,0 10)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:934
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0)),((0 0,0 -10,-10 -10,-10 0,0 0)))'),
                   ST_GEOMFROMTEXT('LINESTRING(5 5,0 0,10 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:937
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0)),((0 0,0 -10,-10 -10,-10 0,0 0)))'),
                   ST_GEOMFROMTEXT('LINESTRING(5 5,0 0,0 10)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:944
SELECT ST_WITHIN(ST_GEOMFROMTEXT('MULTILINESTRING((4 10, 3 10, 10 6),(5 0, 7 5, 9 10))'), ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,5 5,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:950
SELECT ST_CROSSES(ST_GEOMFROMTEXT('LINESTRING(3 10, 1 5, 1 10, 3 4, 7 8, 6 10, 10 2)'), ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:956
SELECT ST_WITHIN(ST_GEOMFROMTEXT('LINESTRING(2 9, 1 1, 10 1, 10 10, 1 10, 0 6, 5 6)'), ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:957
SELECT ST_WITHIN(ST_GEOMFROMTEXT('LINESTRING(2 3, 4 5, 0 6, 5 6)'), ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:963
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTILINESTRING((2 5, 7 5, 8 3, 6 3, 4 0),(0 0,10 10))'), ST_GEOMFROMTEXT('LINESTRING(1 1, 5 5, 4 4)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:964
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTILINESTRING((2 5, 7 5, 8 3, 6 3, 4 0),(4 0, 4 8, 0 4))'), ST_GEOMFROMTEXT('LINESTRING(4 1, 4 5, 4 4)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:965
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTILINESTRING((5 0,5 5,5 10),(0 0,10 10))'), ST_GEOMFROMTEXT('LINESTRING(1 1,5 5,4 4)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:972
SELECT ST_INTERSECTS(ST_SYMDIFFERENCE(
                         ST_GEOMFROMTEXT(
                             'MULTIPOINT(1 0,8.5 0,5 1,8.3 4,7 -5.0)'),
                         ST_GEOMFROMTEXT(
                             'MULTIPOLYGON(((3 8,6 1,9.5 4,5 2,9 2,-1032.34324 -1032.34324,4 -4.6,4 2,3 8),'
                                           '(5 9,2 4,6 -.8,4 +.0,-0 1,8 9.6,5 9),'
                                           '(8 5,3 4,3 1,0 1,6 -.5,8 -7.0,8 5),'
                                           '(8 6,0 1,9 5,7 5,5 3,2.232432 0,8 6)),'
                                          '((5 1,7 7,-1032.34324 7,8 -1,5 0,5 1),'
                                           '(2 9,2.232432 +.6,2 8,4 -4.4,-1032.34324 9,9 +.6,8 1,-.0 1,1 2,7 2,6 -5,2 1,-2 9,2 9),'
                                           '(7 8,0 4,7 8)),'
                                          '((5 0,7 1,5 0)),'
                                          '((3 9,8 5,0 -1032.34324,7 +.9,3 9),'
                                           '(9 9,7 2,0.4 7,9 9),'
                                           '(1 4,4 0,0 2,6.9 6,2.232432 -.8,7 3,1 4)))')),
                     ST_UNION(ST_GEOMFROMTEXT('MULTILINESTRING((-.5 9,1 1,1 6,6 6),(6 -.5,6 -.2,6 9,2 4),(4 7),(8 7,5 5,9 3,8 -.3))'),
                              ST_GEOMFROMTEXT('POINT()')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:991
SELECT ST_TOUCHES(ST_INTERSECTION(
                      ST_GEOMFROMTEXT(
                          'POLYGON((6 9,0 0,10.0002 -6,6 9),'
                                  '(5 7,2 7,9 6,9 9,2 0,3 7,+.7 1,2.232432 9,8 +.3,5 7),'
                                  '(0 6,5 9,-.0 0,7 4,2 -3,2 7,9 2,0 6))'),
                      ST_GEOMFROMTEXT('POINT(7 8)',0)),
                  ST_DIFFERENCE(
                      ST_GEOMFROMWKB(
                          ST_ASWKB(MULTIPOINT(POINT(-3.4,2),POINT(9,5),POINT(8,9),POINT(-.0,-.7),POINT(8,1.8),POINT(-5.0,9),POINT(4,3),
                                     POINT(8,-9.9),POINT(1,9),POINT(+.7,3),POINT(1,1),POINT(1,0),POINT(+.3,.7),POINT(4,7),POINT(2,-.0)))),
                      ST_GEOMFROMWKB(ST_ASWKB(POINT(0,2)))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1004
SELECT ST_CONTAINS(ST_UNION(
                       ST_GEOMFROMWKB(ST_ASWKB(
                           GEOMETRYCOLLECTION(
                               POINT(1,6),
                               MULTIPOLYGON(
                                   POLYGON(LINESTRING(POINT(6,3),POINT(3,0),POINT(2.7,2),POINT(2,8),POINT(1,5.8),POINT(6,3))),
                                   POLYGON(LINESTRING(POINT(2,4),POINT(0,9),POINT(2,4)),
                                           LINESTRING(POINT(5,4),POINT(5,1),POINT(5,4)))),
                               MULTIPOLYGON(
                                   POLYGON(LINESTRING(POINT(1,9),POINT(-.9,.3),POINT(1,9)),
                                           LINESTRING(POINT(1,9),POINT(1,1.6),POINT(8,5),POINT(7,2),POINT(6,9.9),POINT(1,2),
                                                      POINT(0,0),POINT(7,3),POINT(2,6),POINT(8,3),POINT(4,-.8),POINT(1,9)),
                                           LINESTRING(POINT(1,8),POINT(3,3),POINT(+.5,9),POINT(-9.3,0),POINT(8,5),POINT(+.4,+.2),
                                                      POINT(7,+.6),POINT(7,7),POINT(2,4),POINT(2,2),POINT(6,0),POINT(1,8)),
                                           LINESTRING(POINT(6,0),POINT(8,2),POINT(0,1),POINT(-.9,.9),POINT(6,0)),
                                           LINESTRING(POINT(0,8),POINT(1,9),POINT(2,3),POINT(3,2),POINT(4,-3.2),POINT(7,6),POINT(4,9),
                                                      POINT(3,5),POINT(7,-.0),POINT(1,2),POINT(4,-.8),POINT(-2.3,7),POINT(9,4),POINT(0,8)),
                                           LINESTRING(POINT(3,6),POINT(5,7),POINT(2,2),POINT(3,2),POINT(7,1),POINT(2,2),
                                                      POINT(3,9),POINT(5,7),POINT(8,2),POINT(5,6),POINT(3,6))),
                                   POLYGON(LINESTRING(POINT(0,3),POINT(3,-.4),POINT(-.2,3),POINT(5,4.6),POINT(-2.7,8),POINT(0,3))))))),
                       ST_GEOMFROMTEXT('POINT(-1032.34324 -.9)')),
                   ST_UNION(
                       ST_GEOMFROMWKB(
                           ST_ASWKB(
                               ST_GEOMFROMTEXT(
                                   'GEOMETRYCOLLECTION('
                                       'MULTILINESTRING((5 5,6 3,+.8 -8,8 3),(2 2,1 3,8 4)),'
                                       'MULTIPOINT(2 3,9 3,9 7,+.2 0,1 2),'
                                       'MULTIPOLYGON(((2 1,2.232432 7.2,-0.7654 2,3 9,9 9,1 0,-0.7654 5,2 1),'
                                                     '(8 2,2 1,8 2),'
                                                     '(3 2,8.5 3,+.7 2,7 5,2 1,1 6,1 7,-9.4 6,3 2),'
                                                     '(5 9,7 +.5,5 9),'
                                                     '(6 8,-0.7654 1,6 8),'
                                                     '(0 9,9 0,5 4,6 -0.7654,-5 1,0 9))))'))),
                       ST_GEOMFROMTEXT('MULTIPOLYGON(((5 2,1 -0.7654,-6.3 9,6 3,2 6,7 6,4 -0.7654,2 +.2,-0.7654 9,5 2)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1042
SELECT MBROVERLAPS(ST_INTERSECTION(
                       ST_GEOMFROMWKB(ST_ASWKB(
                           GEOMETRYCOLLECTION(
                               MULTILINESTRING(
                                   LINESTRING(POINT(3,3)),
                                   LINESTRING(POINT(3,5)),
                                   LINESTRING(POINT(8,0),POINT(6,0),POINT(9,7),POINT(5,6),POINT(7,5),POINT(-5.6,4)),
                                   LINESTRING(POINT(7,1),POINT(5,9),POINT(5,0),POINT(2,1),POINT(1,5),POINT(5,+.8),POINT(-.8,9),POINT(0,3),POINT(2.0,3)),
                                   LINESTRING(POINT(2,8),POINT(0,2),POINT(.5,-.2),POINT(2,1)),
                                   LINESTRING(POINT(9,8.8),POINT(-.3,.1),POINT(2,2),POINT(2,8))),
                               POLYGON(
                                   LINESTRING(POINT(6,8),POINT(4,1),POINT(6,8),POINT(-.2,2),POINT(6,6.3),POINT(3,7),POINT(4,7.1),POINT(6,8))),
                               MULTILINESTRING(
                                   LINESTRING(POINT(9,9)))))),
                       ST_GEOMFROMWKB(
                           ST_ASWKB(
                               ST_GEOMFROMTEXT(
                                   'MULTIPOLYGON(((6 4,3 3,-8.4 6,-.0 4,6 4)))')))),
                   ST_DIFFERENCE(
                       ST_GEOMFROMTEXT('LINESTRING(3.2 2)'),
                       ST_GEOMFROMTEXT('LINESTRING(7 3,-2 10.0002,1 6,3 7)',0)));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1071
SELECT ST_DISJOINT(ST_GEOMFROMTEXT(
                       'MULTIPOINT(189.7654 2)'),
                   ST_GEOMFROMWKB(ST_ASWKB(
                       GEOMETRYCOLLECTION(
                           MULTIPOINT(POINT(7,5),POINT(5,-.5),POINT(0,2),POINT(6.9,0)),
                           POLYGON(
                               LINESTRING(POINT(4,0),POINT(5,8),POINT(6.3,7),POINT(5,-.4),POINT(4,0))),
                           POLYGON(
                               LINESTRING(POINT(7,6),POINT(2,8),POINT(7,3),POINT(1,3),POINT(0,4),POINT(7,+.0),POINT(4,5),POINT(3,6),POINT(7,6)),
                               LINESTRING(POINT(2,5),POINT(4,7),POINT(6,5),POINT(4,-1.0),POINT(9,0),POINT(-1.9,-.6),POINT(9,0),POINT(2,5))),
                           MULTIPOINT(POINT(9,5),POINT(2,-0.7),POINT(6,1),POINT(1,1)),
                           LINESTRING(POINT(-.3,4),POINT(4,9),POINT(0,+.9),POINT(6.8,3),POINT(4,3),POINT(1,0.3)),
                           MULTIPOLYGON(
                               POLYGON(
                                   LINESTRING(POINT(7,2),POINT(0,5),POINT(7,2))),
                               POLYGON(
                                   LINESTRING(POINT(9,5),POINT(2,0),POINT(9,5)),
                                   LINESTRING(POINT(8,9),POINT(0,-6.9),POINT(5,3),POINT(0,1),POINT(7,0.9),POINT(3,0),POINT(+.4,0),POINT(3,6),POINT(8,9))),
                               POLYGON(
                                   LINESTRING(POINT(0,2),POINT(7,3),POINT(5,0),POINT(0,1),POINT(1,0),POINT(7,3),POINT(6,3),POINT(2,5),POINT(0,2))),
                               POLYGON(
                                   LINESTRING(POINT(8,9),POINT(8,1),POINT(-.9,-.8),POINT(4,6),POINT(8,9)),
                                   LINESTRING(POINT(2,8),POINT(6,7),POINT(8,+.2),POINT(5,-6.1),POINT(4,5),POINT(4,-.2),
                                              POINT(1,5),POINT(-3.6,5),POINT(6,3),POINT(2,8),POINT(7,1.2),POINT(2,8))))))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1118
SELECT MBREQUALS(ST_SYMDIFFERENCE(
                     ST_GEOMFROMTEXT(
                         'POINT(5 0)'),
                     ST_GEOMFROMTEXT(
                          'MULTIPOLYGON(((8 1,5 8,5 -5.7,9 8,5 9,8 1),'
                                        '(7 5,5 7.6,0 2,3 7,0 5,2 9,7 5)),'
                                       '((2 4,6 0,+.8 7,3 2,-4 8,2 -0,+.2 1,2 4)))')),
                 ST_UNION(ST_GEOMFROMWKB(
                              ST_ASWKB(
                                  ST_GEOMFROMTEXT(
                                      'POLYGON((7 3,2 7,7 3),'
                                              '(2 4,6 2,1 7,-2.7 5,0 4,-3.4 3,3 8,2 4),'
                                              '(8 0,189.7654 10.0002,9 1.1,1 0,6 -2.6,4 10.0002,1 8,8 0))'))),
                          ST_GEOMFROMTEXT('LINESTRING(6 1)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1135
SELECT ST_INTERSECTS(ST_SYMDIFFERENCE(
                         ST_GEOMFROMTEXT(
                             'MULTIPOINT(1 0,8.5 0,5 1,8.3 4,7 -5.0)'),
                         ST_GEOMFROMTEXT('MULTIPOLYGON(((3 8,6 1,9.5 4,5 2,9 2,-1032.34324 -1032.34324,4 -4.6,4 2,3 8),'
                                                       '(5 9,2 4,6 -.8,4 +.0,-0 1,8 9.6,5 9),'
                                                       '(8 5,3 4,3 1,0 1,6 -.5,8 -7.0,8 5),'
                                                       '(8 6,0 1,9 5,7 5,5 3,2.232432 0,8 6)),'
                                                      '((5 1,7 7,-1032.34324 7,8 -1,5 0,5 1),'
                                                       '(2 9,2.232432 +.6,2 8,4 -4.4,-1032.34324 9,9 +.6,8 1,-.0 1,1 2,7 2,6 -5,2 1,-2 9,2 9),'
                                                       '(7 8,0 4,7 8)),'
                                                      '((5 0,7 1,5 0)),'
                                                      '((3 9,8 5,0 -1032.34324,7 +.9,3 9),(9 9,7 2,0.4 7,9 9),(1 4,4 0,0 2,6.9 6,2.232432 -.8,7 3,1 4)))')),
                     ST_UNION(
                         ST_GEOMFROMTEXT(
                             'MULTILINESTRING((-.5 9,1 1,1 6,6 6),(6 -.5,6 -.2,6 9,2 4),(4 7),(8 7,5 5,9 3,8 -.3))'),
                         ST_GEOMFROMTEXT('POINT()')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1154
SELECT ST_INTERSECTS(ST_GEOMFROMWKB(ST_ASWKB(ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,9 10.0002,4 4),(5 0,2 6,5 0)))'))),
                     ST_GEOMFROMWKB(ST_ASWKB(MULTIPOINT(POINT(8,9)))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1158
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POINT(10 10)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1164
SELECT ST_ASTEXT(ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1165
SELECT ST_AREA(ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1166
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT(@star_of_elems)));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1167
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_of_elems)));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1168
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_of_elems)));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1171
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT(@star_of_elems), 1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1176
SELECT st_area(@buf);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1179
SELECT ST_ASTEXT(ST_BUFFER(@buf, 1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1182
SELECT ST_ASTEXT(ST_CENTROID(@buf));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1185
SELECT ST_ASTEXT(ST_CONVEXHULL(@buf));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1187
SELECT ST_ASTEXT(ST_ENVELOPE(@buf));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1189
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_of_elems),ST_GEOMFROMTEXT(@star_top)) as result;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1191
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_of_elems)) as result;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1206
SELECT ST_SYMDIFFERENCE(
      MULTIPOLYGON(
            POLYGON(
                  LINESTRING(POINT(61, 58), POINT(53, -3), POINT(-91, -19), POINT(61, 58)),
                  LINESTRING(POINT(-70, -6), POINT(-70, -6)))),
      LINESTRING(POINT(27, 6), POINT(19, 15), POINT(78, -36)));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1218
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(
      LINESTRING(POINT(0,0), POINT(POW(2,32),POW(2,32)), POINT(POW(2,32),70)),
      ST_ENVELOPE(
            LINESTRING(POINT(POW(2,64),POWER(2,64)), POINT(4294967211,0)))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1237
SELECT ST_ISSIMPLE(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,1 0,2 0,2 0, 2 1, 1.5 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1239
SELECT ST_ISSIMPLE(ST_LINESTRINGFROMTEXT('LINESTRING(0 0,1 0,2 0,2 0,2 0, 2 1, 1.5 0)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1245
SELECT ST_ISSIMPLE(ST_MPOINTFROMWKB(ST_ASWKB(ST_MULTIPOINTFROMTEXT('MULTIPOINT(0 0, 0 0, 1 1, 2 2, 1 1)'))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1253
SELECT ST_EQUALS(ST_SYMDIFFERENCE(
ST_GEOMFROMTEXT('LINESTRING(-10 -9,-4 -4)'),
ST_GEOMFROMTEXT('MULTIPOINT(2 6,2 6,8 0,6 4,5 9,0 -9,0 -10,9 1,10 8,5 -9)')),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(-10 -9,-4 -4),POINT(0 -10),POINT(0 -9),POINT(2 6),POINT(5 -9),POINT(5 9),POINT(6 4),POINT(8 0),POINT(9 1),POINT(10 8))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1258
SELECT ST_EQUALS(ST_SYMDIFFERENCE(
ST_GEOMFROMTEXT('MULTIPOINT(2 6,2 6,8 0,6 4,5 9,0 -9,0 -10,9 1,10 8,5 -9)'),
ST_GEOMFROMTEXT('LINESTRING(-10 -9,-4 -4)')),
ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(-10 -9,-4 -4),POINT(0 -10),POINT(0 -9),POINT(2 6),POINT(5 -9),POINT(5 9),POINT(6 4),POINT(8 0),POINT(9 1),POINT(10 8))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1288
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POLYGON((0 0))'), ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1291
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POINT(0 0)'), ST_GEOMFROMTEXT('POLYGON((0 0))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1294
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POLYGON((0 0))'), ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1297
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))'), ST_GEOMFROMTEXT('POLYGON((0 0))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1382
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMWKB(ST_ASWKB(ST_GEOMFROMTEXT('MULTIPOLYGON(((7 0,-0.7654 0,-.3 -0.7654,-3 -2,0 7,8 3,7 0)))'))),
                                 ST_GEOMFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(4,9), POINT(0,2), POINT(-9.9,5), POINT(2.3,6), POINT(5,4), POINT(4,9)),
                                                        LINESTRING(POINT(3,2), POINT(5,-.3), POINT(3,2)),
                                                        LINESTRING(POINT(9,2), POINT(2.0,6), POINT(9,2)))))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1388
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(4,9), POINT(0,2), POINT(-9.9,5), POINT(2.3,6), POINT(5,4), POINT(4,9)),
                                                        LINESTRING(POINT(3,2), POINT(5,-.3), POINT(3,2)),
                                                        LINESTRING(POINT(9,2), POINT(2.0,6), POINT(9,2))))),
                                 ST_GEOMFROMWKB(ST_ASWKB(ST_GEOMFROMTEXT('MULTIPOLYGON(((7 0,-0.7654 0,-.3 -0.7654,-3 -2,0 7,8 3,7 0)))')))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1394
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMWKB(ST_ASWKB(ST_GEOMFROMTEXT('MULTIPOLYGON(((7 0,-0.7654 0,-.3 -0.7654,-3 -2,0 7,8 3,7 0)))'))),
                                 ST_GEOMFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(
                                                      POLYGON(LINESTRING(POINT(4,9), POINT(0,2), POINT(-9.9,5), POINT(2.3,6), POINT(5,4), POINT(4,9)),
                                                              LINESTRING(POINT(3,2), POINT(5,-.3), POINT(3,2)),
                                                              LINESTRING(POINT(9,2), POINT(2.0,6), POINT(9,2))))))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1401
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(
                                                      POLYGON(LINESTRING(POINT(4,9), POINT(0,2), POINT(-9.9,5), POINT(2.3,6), POINT(5,4), POINT(4,9)),
                                                              LINESTRING(POINT(3,2), POINT(5,-.3), POINT(3,2)),
                                                              LINESTRING(POINT(9,2), POINT(2.0,6), POINT(9,2)))))),
                                 ST_GEOMFROMWKB(ST_ASWKB(ST_GEOMFROMTEXT('MULTIPOLYGON(((7 0,-0.7654 0,-.3 -0.7654,-3 -2,0 7,8 3,7 0))))')))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1408
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMWKB(ST_ASWKB(MULTIPOLYGON(
                                                      POLYGON(LINESTRING(POINT(5,3), POINT(+.5,7), POINT(5,3))),
                                                      POLYGON(LINESTRING(POINT(2,4), POINT(-.0,0), POINT(1,2), POINT(2,+.2),POINT(1,4),POINT(2,4)))),0)),
                                 ST_GEOMFROMWKB(ST_ASWKB(POINT(5,8),0))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1414
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMWKB(ST_ASWKB(POINT(5,8)),0),
                                 ST_GEOMFROMWKB(ST_ASWKB(MULTIPOLYGON(
                                                      POLYGON(LINESTRING(POINT(5,3), POINT(+.5,7), POINT(5,3))),
                                                      POLYGON(LINESTRING(POINT(2,4),POINT(-.0,0), POINT(1,2), POINT(2,+.2), POINT(1,4), POINT(2,4)))),0))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1420
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMWKB(ST_ASWKB(MULTIPOLYGON(
                                                      POLYGON(LINESTRING(POINT(5,3), POINT(+.5,7), POINT(5,3))),
                                                      POLYGON(LINESTRING(POINT(2,4), POINT(-.0,0), POINT(1,2), POINT(2,+.2),POINT(1,4),POINT(2,4)))),0)),
                                 ST_GEOMFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(POINT(5,8),0)))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1426
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(POINT(5,8),0))),
                                 ST_GEOMFROMWKB(ST_ASWKB(MULTIPOLYGON(
                                                      POLYGON(LINESTRING(POINT(5,3), POINT(+.5,7), POINT(5,3))),
                                                      POLYGON(LINESTRING(POINT(2,4), POINT(-.0,0), POINT(1,2), POINT(2,+.2),POINT(1,4),POINT(2,4)))),0))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1431
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('MULTILINESTRING((9 2,8 -7,1 -7))'), ST_GEOMFROMTEXT('POINT(-6 8)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1433
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POINT(-6 8)'), ST_GEOMFROMTEXT('MULTILINESTRING((9 2,8 -7,1 -7))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1435
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('POINT(7 10)'), ST_GEOMFROMTEXT('MULTILINESTRING((7 6,3 -4))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1437
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('MULTILINESTRING((7 6,3 -4))'), ST_GEOMFROMTEXT('POINT(7 10)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1490
SELECT ST_ASTEXT(
      ST_INTERSECTION(
            ST_GEOMFROMWKB(ST_ASWKB(
                  POLYGON(LINESTRING(POINT(3,4),POINT(1,9),POINT(3,4)),
                          LINESTRING(POINT(5,1),POINT(1,6),POINT(2,3),POINT(2,3),POINT(2,9),POINT(0,1),POINT(4,4),POINT(5,1)),
                          LINESTRING(POINT(7,3),POINT(8,3),POINT(4,4),POINT(3,8),POINT(4.2,9),POINT(6,4),POINT(8,8),POINT(-.7,1),POINT(7,3))))),
            ST_GEOMFROMWKB(ST_ASWKB(POINT(5,+.1)))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1509
SELECT ST_ASTEXT(
      ST_INTERSECTION(
            ST_GEOMFROMWKB(ST_ASWKB(
                  MULTIPOLYGON(
                        POLYGON(LINESTRING(POINT(2,2),POINT(6,0),POINT(2,2)),
                                LINESTRING(POINT(4,8),POINT(9,4),POINT(7,-.7),POINT(4,7),POINT(4,8)))))),
            ST_GEOMFROMWKB(
                  ST_ASWKB(
                        ST_GEOMFROMTEXT('MULTIPOINT(1 189.7654,41,-1032.34324 9,6.4 1,4 9)')))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1535
SELECT ST_ASTEXT(
      ST_INTERSECTION(
            ST_GEOMFROMTEXT('MULTIPOLYGON(((2 9,-2 9,-3 -5)),((-10 6,1 6,3 -4,-1 6)))'),
            ST_GEOMFROMTEXT('MULTIPOINT(8 -2,-2 -5,9 -9,-4 -10,-9 -4,10 -3,9 10,-1 -5,-3 3)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1556
SELECT ST_ASTEXT(
      ST_INTERSECTION(
            ST_GEOMFROMTEXT('MULTILINESTRING((3 -.7),(4 -1032.34324),(2 1,8 7),(7 5,-4 8,2.2 8,2 8,6 7))'),
            ST_GEOMFROMTEXT('POLYGON((5 2,+.1 0,5 2))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1562
SELECT ST_ASTEXT(
      ST_INTERSECTION(
            ST_GEOMFROMTEXT('POLYGON((5 3,6 7,-2.0 4,0 1,7 -0,5 3),(5 6,9 5,5 6))',0),ST_GEOMFROMTEXT('POINT(8 9)',0)));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1567
SELECT ST_ASTEXT(
      ST_UNION(
            ST_GEOMFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(9,0),POINT(7,1),POINT(9,0))))),
            ST_GEOMFROMWKB(ST_ASWKB(ST_GEOMFROMTEXT('MULTIPOINT(8 9,-9.9 6,7 8,7 5,1 -4)')))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1578
SELECT ST_ASTEXT(ST_INTERSECTION(
    ST_GEOMFROMWKB(ST_ASWKB(
        MULTIPOLYGON(
            POLYGON(
                LINESTRING(POINT(1,5),POINT(-.1,6),POINT(6.9,2),POINT(1,5),POINT(9,-8.8),POINT(4,9),POINT(7,8),POINT(1,5)),
                LINESTRING(POINT(2,2),POINT(0,-.3),POINT(2,2)),
                LINESTRING(POINT(6,1),POINT(4,0.4),POINT(4,9),POINT(2,8),POINT(8,4),POINT(-9.8,-2.4),POINT(9.9,6),
                           POINT(1,7),POINT(7,6),POINT(6,0),POINT(6,1))))),0),
    ST_GEOMFROMWKB(ST_ASWKB(
        MULTILINESTRING(
            LINESTRING(POINT(1,2),POINT(3,8),POINT(2,9),POINT(7,+.5)),
            LINESTRING(POINT(2,0),POINT(9,6),POINT(7,4),POINT(.1,7),POINT(3,2),POINT(2.4,2),POINT(-1.1,5)),
            LINESTRING(POINT(8,5.1),POINT(-7.2,5),POINT(-.6,-.7),POINT(5,8),POINT(-4.0,4),POINT(9,4),POINT(2,7),POINT(7,7),POINT(3,8),POINT(2,3),
                       POINT(8.8,7),POINT(.9,8),POINT(3,1),POINT(1,9),POINT(5,4),POINT(4,0),POINT(4,9),POINT(2,0),POINT(6,6)),
            LINESTRING(POINT(8,8),POINT(+.8,+.1),POINT(+.6,-3.1),POINT(8,0),POINT(5,8),POINT(4,9),POINT(9,6)),
            LINESTRING(POINT(1,7),POINT(7,7),POINT(0,4),POINT(5,8)),
            LINESTRING(POINT(-.6,6)),
            LINESTRING(POINT(7,3),POINT(3,0),POINT(2,8),POINT(7,3),POINT(7,2),POINT(0,5),POINT(9,0)))),0)));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1598
SELECT ST_ASTEXT(ST_INTERSECTION(
    ST_GEOMFROMWKB(ST_ASWKB(
        POLYGON(
            LINESTRING(POINT(6,3),POINT(6,8),POINT(6,3)),
            LINESTRING(POINT(9,3),POINT(0,-.1),POINT(8,2),POINT(2.4,1),POINT(9,2),POINT(8,1.9),POINT(1,0),
                       POINT(5,9),POINT(8.1,-.5),POINT(0,-4.3),POINT(8,3),POINT(9,3))))),
    ST_GEOMFROMTEXT('POINT(0 +.3)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1607
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMWKB(ST_ASWKB(POLYGON(LINESTRING(POINT(2,8),POINT(2,5),POINT(2,8))),0)),
                                 ST_GEOMFROMTEXT('LINESTRING(6 6,-8 9,-4 4,1 2)',0)));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1611
SELECT ST_ASTEXT(ST_INTERSECTION(
    ST_GEOMFROMWKB(ST_ASWKB(
        POLYGON(
            LINESTRING(POINT(6,7),POINT(+.3,1),POINT(6,7))))),
    ST_GEOMFROMWKB(ST_ASWKB(
        LINESTRING(POINT(3,5),POINT(3,9),POINT(-2.5,-3.9),POINT(9,8),POINT(5,0),POINT(3,1),POINT(+.3,1.9),POINT(-.3,9),POINT(0,-3.3))))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1619
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMWKB(ST_ASWKB(ST_GEOMFROMTEXT('MULTILINESTRING((5 7,0.8 2,9 3,5 7),(5 3,-3 1))'))),
                                 ST_GEOMFROMWKB(ST_ASWKB(ST_GEOMFROMTEXT('POLYGON((1 5,+.8 -0.7654,1 5))')))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1646
SELECT ST_ASTEXT(
      ST_INTERSECTION(
            ST_GEOMFROMWKB(ST_ASWKB(ST_GEOMFROMTEXT('POLYGON((1 3,+.5 -1032.34324,1 3))')),0),
            ST_GEOMFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(POINT(2,.1),
                                              LINESTRING(POINT(4,7),POINT(3,5),POINT(-5.1,7),POINT(5,-3.6)),
                                              LINESTRING(POINT(6,3),POINT(5,3),POINT(0,1),POINT(8,7))),0))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1654
SELECT ST_ASTEXT(
      ST_INTERSECTION(
            ST_GEOMFROMWKB(
                  POLYGON(
                        LINESTRING(POINT(4,6),POINT(9,9),POINT(2,0),POINT(4,4),POINT(4,6)),
                        LINESTRING(POINT(7,5),POINT(4,2),POINT(4,5),POINT(-.8,5),POINT(7,5)),
                        LINESTRING(POINT(4,1),POINT(6,0),POINT(3,3),POINT(-1.8,4),POINT(4,1)),
                        LINESTRING(POINT(6,7),POINT(2,7),POINT(2,-.0),POINT(.1,-.4),POINT(4,5),POINT(6,7)),
                        LINESTRING(POINT(2,5),POINT(2,.6),POINT(4,3),POINT(3,8),POINT(2,5))),0),
            ST_GEOMFROMTEXT('LINESTRING(-.7 -.3,0 5,8 0,9 7)',0)));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1666
SELECT ST_ASTEXT(
      ST_INTERSECTION(
            ST_GEOMFROMTEXT(
                  'GEOMETRYCOLLECTION('
                        'POLYGON((3 1,5 2,3 1),(8 5,4 9,-4.6 6,2.0 0,4 -1032.34324,8 5)),'
                        'LINESTRING(0 +.6),'
                        'LINESTRING(4 189.7654,9 5,0 +.8,3 9))',0),
            ST_GEOMFROMWKB(
                  MULTIPOLYGON(
                        POLYGON(
                              LINESTRING(POINT(6,3),POINT(4,-.3),POINT(9,2),POINT(5,9),POINT(0,8),POINT(6,3))),
                        POLYGON(
                              LINESTRING(POINT(1,6),POINT(3,8),POINT(9,1),POINT(7,6),POINT(6,1),POINT(0,-.4),POINT(6,2),
                                         POINT(0,4),POINT(0,9),POINT(3,4),POINT(4,+.0),POINT(4,2),POINT(4,7),POINT(1,6))),
                        POLYGON(
                              LINESTRING(POINT(3,1),POINT(2,3),POINT(3,1)),
                              LINESTRING(POINT(6,7),POINT(2,4),POINT(6,7))),
                        POLYGON(
                              LINESTRING(POINT(1,0),POINT(8,3),POINT(3,7),POINT(4,3),POINT(9,5),POINT(1,0))),
                        POLYGON(
                              LINESTRING(POINT(6,4),POINT(-3.0,1),POINT(5,8),POINT(8,4),POINT(3,7),POINT(8,9),POINT(5,6),POINT(6,4)),
                               LINESTRING(POINT(5,5),POINT(2,0),POINT(1.3,9),POINT(+.2,9),POINT(6,6),POINT(.5,9),POINT(7,0),
                                          POINT(9,-.9),POINT(9,4),POINT(3,1),POINT(4,7),POINT(9,0),POINT(-.5,4),POINT(3,1),POINT(5,5)))),0)));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1695
SELECT ST_ASTEXT(
      ST_UNION(
            ST_GEOMFROMWKB(
                  ST_ASWKB(
                        ST_GEOMFROMTEXT('MULTILINESTRING((3 189.7654, 0 0, 10.0002 1, -1.2 0),'
                                                        '(3 4, 10.0002 6,2.7 2.232432, 8 6, 0 3),'
                                                        '(7.1 9, -4 -.8, -0.7654 7, 1 5, -0.7654 5,-6.7 -0.7654, 6 2.232432, 0 2.232432),'
                                                        '(8 3.9, 2 3, 3 8, 0 7, 1 6),'
                                                        '(8 3, 5 3, 9 4.4, 4 2.4),'
                                                        '(9 2.232432, -1032.34324 2.232432, -1.9 9),'
                                                        '(2.232432 6, 9 189.7654, 8 7, 5 6, 10.0002 8),'
                                                        '(2.232432 -6.3, 189.7654 9,3 3, 10.0002 -8.7, 3 -0.7654),'
                                                        '(5 -.3, 5 1, 6 2, 2.232432 5, 1 1, 9 10.0002,9 3, -1032.34324 1),'
                                                        '(1 7, 4 -0.7654, 3 7, -0.7654 8))'))),
                        ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                              'MULTIPOINT(0.8 2.232432, 6 -2, 2 -5, -9.06),'
                                              'MULTIPOINT(5 8, 9.3 7),'
                                              'POLYGON((4 1, -3.9 2, 1 0.6, 1 1, 4 1)),'
                                              'POINT(9 +.7),'
                                              'LINESTRING(189.7654 2, 4 -1032.34324, 9 0, 9 8),'
                                              'POLYGON((1 1, 0 +.0, 2 4, 7 9,9 -3, 3 -0.7654, 10.0002 7, 8 -1032.34324, 1 1)))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1721
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT(
                                       'GEOMETRYCOLLECTION(LINESTRING(9 -0.7654,3 -1032.34324,6 0))'),
                                 ST_GEOMFROMTEXT(
                                        'LINESTRING(0 1,-.7 6,9 6,-8.0 -.0,4 7)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1780
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 0,10 10,0 10,0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1802
SELECT ST_ASTEXT(ST_DIFFERENCE(
    ST_GEOMFROMTEXT('LINESTRING(5 -8,-7 -6,-3 6,-3 1,-5 4,-1 0,8 5,5 1,-2 3, 1 10,8 5,6 2,7 4)'),
    ST_GEOMFROMTEXT('MULTILINESTRING((1.9375 1.875,1.7441860465116283 1.9302325581395348,-0.7692307692307692 2.6483516483516487,'
                                     '-2 3,-1.0071942446043165 5.316546762589928))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1811
SELECT ST_ISSIMPLE(ST_GEOMFROMTEXT('MULTILINESTRING((4 1,10 8,4 6,4 1,10 5,10 3))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1817
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(
    ST_GEOMFROMTEXT('MULTILINESTRING((2 5,-0.7654 2),'
                                    '(-1032.34324 4,1 5,9 7,3 9,0.2 5,1 -0.3),'
                                    '(1 0.9,1 6,1 -0.6,2.232432 -0.7654,0.9 3,1 5,-0.7654 9,3 0.1,9 0,-6 8,-0.7 8,0 1,-1032.34324 0))'),
    ST_GEOMFROMTEXT('LINESTRING(1 5,4 2,1 -1.1,1 6,1 189.7654,2 5,-0.7654 3)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1823
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(
    ST_GEOMFROMTEXT('LINESTRING(0 -3,5 4,6 6,-3 2,-3 0,-3 -10,9 -2,9 5,5 -5,-4 -8,9 0)'),
    ST_GEOMFROMTEXT('LINESTRING(-3 6,-3 0,-3 5,2 -3,-6 10,5 0,2 8,-6 1,10 -6)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1831
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(
    ST_GEOMFROMTEXT('LINESTRING(-2 -2,-4 0,1 -8,-2 6,8 5,-7 -8,3 0,4 -1,-7 10,-4 10)'),
    ST_GEOMFROMTEXT('LINESTRING(-5 -4,3 0,4 -1,7 -4,2 -1,-4 -1,-2 6)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:1904
SELECT ST_ASTEXT(ST_SYMDIFFERENCE(
    ST_GEOMFROMTEXT('MULTILINESTRING((-.4 2, 2.232432 3, 6 9, 8 189.7654, -1032.34324 5.4, 2.232432 9),'
                                    '(-1032.34324 3, 8 -1.6),'
                                    '(0 -.2, 8 1, -.5 7, 6 +.2))'),
    ST_GEOMFROMWKB(ST_ASWKB(MULTILINESTRING(
                       LINESTRING(POINT(-8,1), POINT(4.8,6), POINT(2,+.5)),
                       LINESTRING(POINT(10.0002,2), POINT(9,-1032.34324), POINT(.3,8), POINT(0,5), POINT(8,1), POINT(4,.4), POINT(2,8)),
                       LINESTRING(POINT(6,7), POINT(+.1,7), POINT(0,-.5)))))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2005
SELECT ST_ISVALID(
    ST_GEOMFROMWKB(ST_ASWKB(GEOMETRYCOLLECTION(
                       MULTIPOINT(POINT(8,-6.0), POINT(9,2), POINT(9,1), POINT(-0,6), POINT(8,6), POINT(4,3), POINT(.7,6)),
                       MULTIPOINT(POINT(8,-0.7654), POINT(2,7), POINT(8,-0.7654), POINT(-.0,7), POINT(.0,6), POINT(.9,+.4), POINT(6,2.232432)),
                       POLYGON(
                           LINESTRING(POINT(8,6), POINT(-.4,3), POINT(-9.8,2.232432), POINT(-1032.34324,8), POINT(2.232432,.8), POINT(8,6))),
                       POLYGON(
                           LINESTRING(POINT(0,9), POINT(3,1), POINT(3,0), POINT(3,2), POINT(0,9)))))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2018
SELECT ST_ASTEXT(ST_DIFFERENCE(
    ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                        'MULTIPOINT(-8 1,-8 1,-10 -3,-10 -1,-9 3),'
                        'POLYGON((8 -7,1 -7,-9 0,9 8,-9 7,-10 -2,5 3,8 -8,-10 0,-3 -8,2 9,-7 4,-2 -8,8 -7)))'),
    ST_GEOMFROMTEXT('LINESTRING(-7 4,-7 4,9 3,1 -2,-10 2)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2060
SELECT ST_ISVALID(
      ST_GEOMFROMTEXT(
            'GEOMETRYCOLLECTION('
                  'MULTILINESTRING((-7 -2,-9 3,-2 -8),(3 7,5 6,-7 -9,7 -1,-2 -8,2 9,4 6,-5 -5)),'
                  'MULTILINESTRING((2 -2,2 -3,2 -1,-10 7,1 -2,-2 0,-9 -2,10 5,-7 -8,-9 -1,1 -1,-2 3,5 -9,-8 -9,-10 -9)),'
                  'MULTIPOINT(-7 -5,6 9,7 4))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2071
SELECT ST_ISVALID(
      ST_CONVEXHULL(
            ST_UNION(
                  ST_GEOMFROMTEXT('MULTILINESTRING((1 -4,-4 9,-8 1,2 2,5 1,8 4,-8 3,3 10,-3 -2,0 9),'
                                                  '(-9 10,-10 -8,4 2,-3 -3,-2 3,10 4,2 -7,-1 0,5 6,-9 -10,-7 -6,8 -8,-10 1,8 5,-7 -6),'
                                                  '(2 -4,-5 10,3 -1,6 0))'),
                  ST_GEOMFROMTEXT('POINT(-8 -10)'))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2079
SELECT ST_ASTEXT(
      ST_UNION(
            ST_GEOMFROMTEXT('MULTILINESTRING((1 -4,-4 9,-8 1,2 2,5 1,8 4,-8 3,3 10,-3 -2,0 9),'
                                            '(-9 10,-10 -8,4 2,-3 -3,-2 3,10 4,2 -7,-1 0,5 6,-9 -10,-7 -6,8 -8,-10 1,8 5,-7 -6),'
                                            '(2 -4,-5 10,3 -1,6 0))'),
            ST_GEOMFROMTEXT('POINT(-8 -10)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2090
SELECT ST_ASTEXT(ST_VALIDATE(ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2092
SELECT ST_ASTEXT(ST_VALIDATE(ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2100
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2104
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0,0 0,0 0)),((14 14,14 16,16 16,16 14,14 14)))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2110
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0, 0 0))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2112
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0,0 0, 0 0)))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2170
SELECT ST_ASTEXT(ST_SIMPLIFY(0x000000000200000000000000000000000000000000, 1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2177
SELECT ST_ASTEXT(
      ST_VALIDATE(
            ST_UNION(
                  ST_GEOMFROMTEXT('MULTIPOLYGON(((-7 -9,-3 7,0 -10,-6 5,10 10,-3 -4,7 9,2 -9,-7 -9)),((1 -10,-3 10,-2 5,1 -10)))'),
                  ST_GEOMFROMTEXT('POLYGON((6 10,-7 10,-1 -6,0 5,5 4,1 -9,1 3,-10 -7,-10 8,6 10))'))));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2187
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOINT(19 -4,-2 -6,-8 2)'), 1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2195
SELECT ST_ASTEXT(
      ST_BUFFER(
            ST_GEOMFROMTEXT('MULTILINESTRING((15 0,1 -18,-17 -13),(-10 -1,-5 -4,-15 4,1 -9,-5 1))'),
            61958,
            ST_BUFFER_STRATEGY('join_miter', 199)));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2201
SELECT ST_ISVALID(
      ST_BUFFER(
            ST_GEOMFROMTEXT('MULTILINESTRING((15 0,1 -18,-17 -13),(-10 -1,-5 -4,-15 4,1 -9,-5 1))'),
            61958,
            ST_BUFFER_STRATEGY('join_miter', 199)));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2207
SELECT ST_ISVALID(
	ST_BUFFER(
		ST_SYMDIFFERENCE(
			ST_GEOMFROMTEXT('LINESTRING(-2 0,-17 -11,12 1,-19 -12,-1 0)'),
			ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,-7 -6,11 0,18 13,-14 11,0 0),(6 9,4 -2,-1 3,6 9)))')),
		41751));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2241
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,0 1)'), 1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2248
SELECT ST_AREA(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,0 1)'), 1)) > 0;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2254
SELECT ST_AREA(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1,1 1)'), 1)) > 0;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2257
SELECT ST_AREA(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON(1 1,1 1,1 1,1 1)'), 1)) > 0;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2260
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1,1 1)'), 1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2263
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON(1 1,1 1,1 1,1 1)'), 1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2266
SELECT ST_AREA(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0, 0 8, 8 8, 8 10, -10 10, -10 0, 0 0))'), 1)) > 0;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2269
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0, 0 8, 8 8, 8 10, -10 10, -10 0, 0 0))'), 1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2272
SELECT ST_AREA(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,10 10,0 8,0 0))'), 1)) > 0;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2274
SELECT ST_AREA(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((1 1,10 10,0 8,1 1))'), 1)) > 0;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2277
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,10 10,0 8,0 0))'), 1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2280
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((1 1,10 10,0 8,1 1))'), 1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2283
SELECT ST_AREA(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((2 2,2 8,8 8,8 2,2 2))'), 1)) > 0;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2285
SELECT ST_AREA(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((2 2,8 2,8 8,2 8,2 2))'), 1)) > 0;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2288
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((2 2,2 8,8 8,8 2,2 2))'), 1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2291
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((2 2,8 2,8 8,2 8,2 2))'), 1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2298
SELECT ST_ASTEXT(
    ST_BUFFER(
        ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                            'MULTILINESTRING((12 -12,-15 19),(2 -9,-4 -8,18 3,-9 -8),(13 11,-15 9,-16 6,-17 5)),'
                            'LINESTRING(14 -16,-3 18,-13 -7,-10 1))'), 6561));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2319
SELECT ST_ASTEXT(ST_BUFFER(0x000000000200000000000000000000000000000000, 1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2326
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,10 10,10 0,0 10)'), 20, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2329
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 10),(10 0,0 10))'), 50, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2335
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4))'), -5));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2337
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0),(4 4,4 6,6 6,6 4,4 4))'), -10));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2339
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,0 0,0 0))'), -10));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2358
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)), POLYGON((10 10,10 20,20 20,20 10,10 10)))'), -1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2360
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 5,5 5,5 0,0 0)), POLYGON((10 10,10 20,20 20,20 10,10 10)))'), -1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2367
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(5 13,9 -10,12 -7,-1 -16,-18 15,-13 -10,-1 5,12 -7)'), 1, ST_BUFFER_STRATEGY('point_circle',1)));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2374
SELECT ST_DISJOINT(
	ST_GEOMFROMTEXT('LINESTRING(-2305843009213693956 4611686018427387906, -33 -92, 78 83)'),
	ST_GEOMFROMTEXT('MULTILINESTRING((20 100, 31 -97, -46 57, -20 -4),(-71,-4))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:2378
SELECT ST_DISJOINT(
	ST_GEOMFROMTEXT('LINESTRING(-2305843009213693956 4611686018427387906, -33 -92, 78 83)'),
	ST_GEOMFROMTEXT('LINESTRING(20 100, 31 -97, -46 57, -20 -4)'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6189
select st_intersects(st_geomfromtext(@geom2), st_buffer(st_geomfromtext(@geom1),50)) as a;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6190
DROP TABLE IF EXISTS `t`;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6191
CREATE TABLE `t` (
  `geo` geometry DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6194
insert into t values (st_geomfromtext(@geom1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6197
CREATE TABLE `t1` (
  `geo` geometry DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6200
insert into t1 values (st_geomfromtext(@geom2));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6202
select t1.geo from t,t1 where st_intersects(t1.geo, st_buffer(t.geo,50));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6210
SELECT ST_IsValid(
	ST_Buffer(
		ST_GeomFromText('LINESTRING(-155.9300341531310000 4.1672727531600900, -14.0079144546799000 -12.2485554508160000, '
                                   '176.9503531590800000 -3.0930641354495000, 32.6863251871831000 -17.9691125862157000, '
                                   '-17.7739746299451000 41.3177973084700000, -36.0310834162082000 59.9486214620753000, '
                                   '153.1574937017440000 46.3007892930418000, 172.7795126069240000 19.5367061763707000, '
                                   '-85.6306040220105000 35.0128339347489000, -61.1404987988716000 0.3278080608359490, '
                                   '-127.5034592987520000 18.6202802642343000, 114.5567005754250000 -83.7227732658958000, '
                                   '-66.1134822881378000 -75.2141906159065000, -93.7363999307791000 49.3124773443269000, '
                                   '-8.7182702071584100 56.2071174970861000, 7.7959787229988800 60.8845281744769000, '
                                   '13.0420633931840000 58.8150539662759000, -89.9754374613871000 26.4546501154335000, '
                                   '-44.5746548960799000 -88.8122262334508000, -178.4807616092640000 10.7770331393820000, '
                                   '161.8238702890570000 -42.3894892597522000, 136.2382890452810000 28.6261570633511000, '
                                   '49.6788041059295000 61.7724885566963000, 52.7876201424690000 -61.9246644395984000, '
                                   '-162.7456296900030000 11.7183989853218000, 115.6208648232840000 51.0941612539320000, '
                                   '-48.7772321835054000 50.4339743128205000)'),
        5.9518403867035365));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6232
SELECT ST_IsValid(
    ST_GeomFromText('MULTIPOLYGON(((-40.314872143936725 -85.6567579487603,-53.1473643859603 -98.48925019078388, '
                                   '-41.29168745244485 -90.56754012573627,-40.314872143936725 -85.6567579487603)), '
                                   '((-186.91433298215597 -88.80210078879976,-192.54783347494038 -75.53420159905284, '
                                     '-192.7944062150986 -78.03769664281869,-186.91433298215597 -88.80210078879976)), '
                                   '((170.89089207158912 -44.35600339378721,191.8949969913326 -31.3460752560506, '
                                     '169.32805525181837 -43.07341636227523,170.89089207158912 -44.35600339378721)), '
                                   '((-2.6035109435630504 -13.058121512403435,26.839412016794036 43.97610638055074, '
                                     '26.974733141577826 43.72289807427111,26.97470368529088 43.722907009738066, '
                                     '-2.6035109435630504 -13.058121512403435)))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6373
SELECT ST_MakeEnvelope(POINT(1, 1), CONCAT((POINT(1, 1)), '1'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6375
SELECT ST_MakeEnvelope(POINT(2, -2), CAST(POINT(-7, -7) AS BINARY(48)));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6377
SELECT ST_MakeEnvelope(Export_Set(1, POINT(1, 1), 1), POINT(1, 1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6379
SELECT ST_MakeEnvelope(Make_Set("38", 1, POINT(1, 1), 1, 1, 1), POINT(1,1));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6385
CREATE TABLE t(col_a INTEGER) ENGINE=InnoDB;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6386
INSERT INTO t VALUES (0), (0), (0);
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6387
SELECT ST_IsValid(NULL) NOT IN (SELECT col_a FROM t) FROM t;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6393
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('POLYGON((1 8,-17 -13,19
-9,1 8))'), ST_GEOMFROMTEXT('POLYGON((8 6,5 7,-1 4,-8 -7,0 -17,8 6),(3 6,5
5,0 -2,3 6))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6414
SELECT ST_OVERLAPS(
  ST_GEOMFROMTEXT('POLYGON((2 2,2 8,8 8,8 2,2 2))'),
  ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(8 8,4 4,4 6,8 8))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6418
SELECT ST_OVERLAPS(
  ST_GEOMFROMTEXT('POLYGON((2 2,2 8,8 8,8 2,2 2))'),
  ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(2 2,4 4,4 6,2 2))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6426
SELECT ST_TOUCHES(
  ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(0 8,8 8,8 5,0 8))'),
  ST_GEOMFROMTEXT('POLYGON((0 8,-8 8,-8 5,0 8))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6430
SELECT ST_TOUCHES(
  ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(0 6,6 6,6 3,0 6))'),
  ST_GEOMFROMTEXT('POLYGON((0 6,-6 6,-6 3,0 6))'));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6460
SELECT ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('POLYGON((7 3,0 10,0
-6,9 -5,7 7,7 3),(0 8,2 3,2 -2,0 8))'), ST_GEOMFROMTEXT('POLYGON((0 6,0 8,-14
13,0 6))'))) AS result;
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6473
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POLYGON((7 3,0 10,0 -6,9
-5,7 7,7 3),(0 8,2 3,2 -2,0 8))'), ST_GEOMFROMTEXT('POLYGON((0 8,-8 14,-11
18,-19 11,-3 1,0 8))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6477
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10
0,0 0),(0 8,4 4,4 6,0 8))'), ST_GEOMFROMTEXT('POLYGON((0 8,-8 8,-10 4,0
8))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6481
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POLYGON((5 0,15 18,-14 11,5
0),(0 3,-1 4,5 0,0 3))'), ST_GEOMFROMTEXT('POLYGON((6 0,-5 0,-1 -12,6 0))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6488
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('POLYGON((7 0,10 -3,7 1,7
0))'), ST_GEOMFROMTEXT('POLYGON((7 4,-14 10,7 -17,7 4),(7 1,0 3,-2 4,7
1))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6492
SELECT ST_ISVALID(ST_UNION(ST_GEOMFROMTEXT('POLYGON((7 0,10 -3,7 1,7
0))'), ST_GEOMFROMTEXT('POLYGON((7 4,-14 10,7 -17,7 4),(7 1,0 3,-2 4,7
1))')));
--#
-- source: suite/gis/t/gis_bugs_crashes.test:6500
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10
10,10 0,0 0 ),(0 8,4 4,4 6,0 8))'), ST_GEOMFROMTEXT('POLYGON((0 8,-8 8,-2 2,0
8))')));
--#
-- source: suite/gis/t/knn_neighbors.test:9
CREATE TABLE cafe(
     location point NOT NULL srid 0, SPATIAL INDEX(location),
     id int PRIMARY KEY AUTO_INCREMENT
     );
--#
-- source: suite/gis/t/knn_neighbors.test:14
insert into cafe (location) values (point(50,35));
--#
-- source: suite/gis/t/knn_neighbors.test:15
insert into cafe (location) values (point(50,34));
--#
-- source: suite/gis/t/knn_neighbors.test:16
insert into cafe (location) values (point(50,33));
--#
-- source: suite/gis/t/knn_neighbors.test:17
insert into cafe (location) values (point(50,32));
--#
-- source: suite/gis/t/knn_neighbors.test:18
insert into cafe (location) values (point(50,31));
--#
-- source: suite/gis/t/knn_neighbors.test:19
insert into cafe (location) values (point(50,30));
--#
-- source: suite/gis/t/knn_neighbors.test:20
insert into cafe (location) values (point(50,29));
--#
-- source: suite/gis/t/knn_neighbors.test:21
insert into cafe (location) values (point(50,28));
--#
-- source: suite/gis/t/knn_neighbors.test:22
insert into cafe (location) values (point(50,27));
--#
-- source: suite/gis/t/knn_neighbors.test:23
insert into cafe (location) values (point(49,27));
--#
-- source: suite/gis/t/knn_neighbors.test:24
insert into cafe (location) values (point(48,27));
--#
-- source: suite/gis/t/knn_neighbors.test:25
insert into cafe (location) values (point(47,27));
--#
-- source: suite/gis/t/knn_neighbors.test:26
insert into cafe (location) values (point(46,27));
--#
-- source: suite/gis/t/knn_neighbors.test:27
insert into cafe (location) values (point(45,27));
--#
-- source: suite/gis/t/knn_neighbors.test:35
SELECT ST_Distance(location, POINT(0,0)) as d FROM cafe ORDER BY d ASC;
--#
-- source: suite/gis/t/knn_neighbors.test:36
SELECT ST_Distance(POINT(0,0), location) as d FROM cafe ORDER BY d ASC;
--#
-- source: suite/gis/t/knn_neighbors.test:48
SELECT ST_Distance(location, ST_GEOMFROMTEXT('Point(0 0)', 4326)) as d FROM cafe ORDER BY d ASC;
--#
-- source: suite/gis/t/knn_neighbors.test:50
SELECT ST_Distance(location, ST_GEOMFROMTEXT('Point(0,0)')) as d FROM cafe ORDER BY d ASC;
--#
-- source: suite/gis/t/knn_neighbors.test:52
SELECT ST_Distance(location, ST_GEOMFROMTEXT('POINT(0 0)',1)) as d FROM cafe ORDER BY d ASC;
--#
-- source: suite/gis/t/knn_neighbors.test:54
SELECT ST_Distance(ST_GEOMFROMTEXT('POINT(0 0)',1), location) as d FROM cafe ORDER BY d ASC;
--#
-- source: suite/gis/t/knn_neighbors.test:57
SELECT RANK() OVER (ORDER BY ST_DISTANCE(location, POINT(0, 0)))
          AS nearness_to_home,
       RANK() OVER (ORDER BY ST_DISTANCE(location, POINT(5, 5)))
          AS nearness_to_work,
       ROW_NUMBER() OVER (ORDER BY ST_DISTANCE(location, POINT(5, 5)))
          AS num_in_sequence
FROM cafe;
--#
-- source: suite/gis/t/knn_neighbors.test:67
CREATE TABLE cafe2(
     location1 point NOT NULL srid 0, SPATIAL INDEX(location1),
     location2 point NOT NULL srid 0, SPATIAL INDEX(location2),
     id int PRIMARY KEY AUTO_INCREMENT
     );
--#
-- source: suite/gis/t/knn_neighbors.test:73
insert into cafe2 (location1, location2) values (point(50,35), point(50,0));
--#
-- source: suite/gis/t/knn_neighbors.test:74
insert into cafe2 (location1, location2) values (point(50,34), point(50,1));
--#
-- source: suite/gis/t/knn_neighbors.test:75
insert into cafe2 (location1, location2) values (point(50,33), point(50,2));
--#
-- source: suite/gis/t/knn_neighbors.test:76
insert into cafe2 (location1, location2) values (point(50,32), point(50,3));
--#
-- source: suite/gis/t/knn_neighbors.test:77
insert into cafe2 (location1, location2) values (point(50,31), point(50,4));
--#
-- source: suite/gis/t/knn_neighbors.test:78
insert into cafe2 (location1, location2) values (point(50,30), point(50,5));
--#
-- source: suite/gis/t/knn_neighbors.test:79
insert into cafe2 (location1, location2) values (point(50,29), point(50,6));
--#
-- source: suite/gis/t/knn_neighbors.test:80
insert into cafe2 (location1, location2) values (point(50,28), point(50,7));
--#
-- source: suite/gis/t/knn_neighbors.test:81
insert into cafe2 (location1, location2) values (point(50,27), point(50,8));
--#
-- source: suite/gis/t/knn_neighbors.test:82
insert into cafe2 (location1, location2) values (point(49,27), point(50,9));
--#
-- source: suite/gis/t/knn_neighbors.test:83
insert into cafe2 (location1, location2) values (point(48,27), point(50,10));
--#
-- source: suite/gis/t/knn_neighbors.test:84
insert into cafe2 (location1, location2) values (point(47,27), point(50,11));
--#
-- source: suite/gis/t/knn_neighbors.test:85
insert into cafe2 (location1, location2) values (point(46,27), point(50,12));
--#
-- source: suite/gis/t/knn_neighbors.test:86
insert into cafe2 (location1, location2) values (point(45,27), point(50,13));
--#
-- source: suite/gis/t/knn_neighbors.test:104
DROP TABLE cafe;
--#
-- source: suite/gis/t/knn_neighbors.test:105
DROP TABLE cafe2;
--#
-- source: suite/gis/t/knn_neighbors.test:108
CREATE TABLE cafe(
     location point NOT NULL srid 4326, SPATIAL INDEX(location),
     id int PRIMARY KEY AUTO_INCREMENT
     );
--#
-- source: suite/gis/t/knn_neighbors.test:113
insert into cafe (location) values (ST_GeomFromText('POINT(50 35)',4326));
--#
-- source: suite/gis/t/knn_neighbors.test:114
insert into cafe (location) values (ST_GeomFromText('POINT(50 34)',4326));
--#
-- source: suite/gis/t/knn_neighbors.test:115
insert into cafe (location) values (ST_GeomFromText('POINT(50 33)',4326));
--#
-- source: suite/gis/t/knn_neighbors.test:116
insert into cafe (location) values (ST_GeomFromText('POINT(50 32)',4326));
--#
-- source: suite/gis/t/knn_neighbors.test:117
insert into cafe (location) values (ST_GeomFromText('POINT(50 31)',4326));
--#
-- source: suite/gis/t/knn_neighbors.test:118
insert into cafe (location) values (ST_GeomFromText('POINT(50 30)',4326));
--#
-- source: suite/gis/t/knn_neighbors.test:119
insert into cafe (location) values (ST_GeomFromText('POINT(50 29)',4326));
--#
-- source: suite/gis/t/knn_neighbors.test:120
insert into cafe (location) values (ST_GeomFromText('POINT(50 28)',4326));
--#
-- source: suite/gis/t/knn_neighbors.test:121
insert into cafe (location) values (ST_GeomFromText('POINT(50 27)',4326));
--#
-- source: suite/gis/t/knn_neighbors.test:122
insert into cafe (location) values (ST_GeomFromText('POINT(49 27)',4326));
--#
-- source: suite/gis/t/knn_neighbors.test:123
insert into cafe (location) values (ST_GeomFromText('POINT(48 27)',4326));
--#
-- source: suite/gis/t/knn_neighbors.test:124
insert into cafe (location) values (ST_GeomFromText('POINT(47 27)',4326));
--#
-- source: suite/gis/t/knn_neighbors.test:125
insert into cafe (location) values (ST_GeomFromText('POINT(46 27)',4326));
--#
-- source: suite/gis/t/knn_neighbors.test:126
insert into cafe (location) values (ST_GeomFromText('POINT(45 27)',4326));
--#
-- source: suite/gis/t/knn_neighbors.test:138
CREATE TABLE cafe(
     location linestring NOT NULL srid 0, SPATIAL INDEX(location),
     id int PRIMARY KEY AUTO_INCREMENT
     );
--#
-- source: suite/gis/t/knn_neighbors.test:143
insert into cafe (location) values (ST_GeomFromText('LINESTRING(50 35,40 12)'));
--#
-- source: suite/gis/t/knn_neighbors.test:144
insert into cafe (location) values (ST_GeomFromText('LINESTRING(50 34,40 12)'));
--#
-- source: suite/gis/t/knn_neighbors.test:145
insert into cafe (location) values (ST_GeomFromText('LINESTRING(50 33,40 12)'));
--#
-- source: suite/gis/t/knn_neighbors.test:146
insert into cafe (location) values (ST_GeomFromText('LINESTRING(50 32,40 12)'));
--#
-- source: suite/gis/t/knn_neighbors.test:147
insert into cafe (location) values (ST_GeomFromText('LINESTRING(50 31,40 12)'));
--#
-- source: suite/gis/t/knn_neighbors.test:148
insert into cafe (location) values (ST_GeomFromText('LINESTRING(50 30,40 12)'));
--#
-- source: suite/gis/t/knn_neighbors.test:149
insert into cafe (location) values (ST_GeomFromText('LINESTRING(50 29,40 12)'));
--#
-- source: suite/gis/t/knn_neighbors.test:150
insert into cafe (location) values (ST_GeomFromText('LINESTRING(50 28,40 12)'));
--#
-- source: suite/gis/t/knn_neighbors.test:151
insert into cafe (location) values (ST_GeomFromText('LINESTRING(50 27,40 12)'));
--#
-- source: suite/gis/t/knn_neighbors.test:152
insert into cafe (location) values (ST_GeomFromText('LINESTRING(49 27,40 12)'));
--#
-- source: suite/gis/t/knn_neighbors.test:153
insert into cafe (location) values (ST_GeomFromText('LINESTRING(48 27,40 12)'));
--#
-- source: suite/gis/t/knn_neighbors.test:154
insert into cafe (location) values (ST_GeomFromText('LINESTRING(47 27,40 12)'));
--#
-- source: suite/gis/t/knn_neighbors.test:155
insert into cafe (location) values (ST_GeomFromText('LINESTRING(46 27,40 12)'));
--#
-- source: suite/gis/t/knn_neighbors.test:156
insert into cafe (location) values (ST_GeomFromText('LINESTRING(45 27,40 12)'));
--#
-- source: suite/gis/t/knn_neighbors.test:166
CREATE TABLE cafe(
     location polygon NOT NULL srid 0, SPATIAL INDEX(location),
     id int PRIMARY KEY AUTO_INCREMENT
     );
--#
-- source: suite/gis/t/knn_neighbors.test:171
insert into cafe (location) values (ST_GeomFromText('POLYGON((0 10,50 35,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:172
insert into cafe (location) values (ST_GeomFromText('POLYGON((0 10,50 34,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:173
insert into cafe (location) values (ST_GeomFromText('POLYGON((0 10,50 33,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:174
insert into cafe (location) values (ST_GeomFromText('POLYGON((0 10,50 32,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:175
insert into cafe (location) values (ST_GeomFromText('POLYGON((0 10,50 31,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:176
insert into cafe (location) values (ST_GeomFromText('POLYGON((0 10,50 30,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:177
insert into cafe (location) values (ST_GeomFromText('POLYGON((0 10,50 29,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:178
insert into cafe (location) values (ST_GeomFromText('POLYGON((0 10,50 28,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:179
insert into cafe (location) values (ST_GeomFromText('POLYGON((0 10,50 27,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:180
insert into cafe (location) values (ST_GeomFromText('POLYGON((0 10,49 27,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:181
insert into cafe (location) values (ST_GeomFromText('POLYGON((0 10,48 27,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:182
insert into cafe (location) values (ST_GeomFromText('POLYGON((0 10,47 27,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:183
insert into cafe (location) values (ST_GeomFromText('POLYGON((0 10,46 27,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:184
insert into cafe (location) values (ST_GeomFromText('POLYGON((0 10,45 27,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:194
CREATE TABLE cafe(
     location multipoint NOT NULL srid 0, SPATIAL INDEX(location),
     id int PRIMARY KEY AUTO_INCREMENT
     );
--#
-- source: suite/gis/t/knn_neighbors.test:199
insert into cafe (location) values (ST_GeomFromText('MULTIPOINT(0 10,50 35,40 12,0 10)'));
--#
-- source: suite/gis/t/knn_neighbors.test:200
insert into cafe (location) values (ST_GeomFromText('MULTIPOINT(0 10,50 34,40 12,0 10)'));
--#
-- source: suite/gis/t/knn_neighbors.test:201
insert into cafe (location) values (ST_GeomFromText('MULTIPOINT(0 10,50 33,40 12,0 10)'));
--#
-- source: suite/gis/t/knn_neighbors.test:202
insert into cafe (location) values (ST_GeomFromText('MULTIPOINT(0 10,50 32,40 12,0 10)'));
--#
-- source: suite/gis/t/knn_neighbors.test:203
insert into cafe (location) values (ST_GeomFromText('MULTIPOINT(0 10,50 31,40 12,0 10)'));
--#
-- source: suite/gis/t/knn_neighbors.test:204
insert into cafe (location) values (ST_GeomFromText('MULTIPOINT(0 10,50 30,40 12,0 10)'));
--#
-- source: suite/gis/t/knn_neighbors.test:205
insert into cafe (location) values (ST_GeomFromText('MULTIPOINT(0 10,50 29,40 12,0 10)'));
--#
-- source: suite/gis/t/knn_neighbors.test:206
insert into cafe (location) values (ST_GeomFromText('MULTIPOINT(0 10,50 28,40 12,0 10)'));
--#
-- source: suite/gis/t/knn_neighbors.test:207
insert into cafe (location) values (ST_GeomFromText('MULTIPOINT(0 10,50 27,40 12,0 10)'));
--#
-- source: suite/gis/t/knn_neighbors.test:208
insert into cafe (location) values (ST_GeomFromText('MULTIPOINT(0 10,49 27,40 12,0 10)'));
--#
-- source: suite/gis/t/knn_neighbors.test:209
insert into cafe (location) values (ST_GeomFromText('MULTIPOINT(0 10,48 27,40 12,0 10)'));
--#
-- source: suite/gis/t/knn_neighbors.test:210
insert into cafe (location) values (ST_GeomFromText('MULTIPOINT(0 10,47 27,40 12,0 10)'));
--#
-- source: suite/gis/t/knn_neighbors.test:211
insert into cafe (location) values (ST_GeomFromText('MULTIPOINT(0 10,46 27,40 12,0 10)'));
--#
-- source: suite/gis/t/knn_neighbors.test:212
insert into cafe (location) values (ST_GeomFromText('MULTIPOINT(0 10,45 27,40 12,0 10)'));
--#
-- source: suite/gis/t/knn_neighbors.test:222
CREATE TABLE cafe(
     location multilinestring NOT NULL srid 0, SPATIAL INDEX(location),
     id int PRIMARY KEY AUTO_INCREMENT
     );
--#
-- source: suite/gis/t/knn_neighbors.test:227
insert into cafe (location) values (ST_GeomFromText('MULTILINESTRING((0 10,50 35,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:228
insert into cafe (location) values (ST_GeomFromText('MULTILINESTRING((0 10,50 34,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:229
insert into cafe (location) values (ST_GeomFromText('MULTILINESTRING((0 10,50 33,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:230
insert into cafe (location) values (ST_GeomFromText('MULTILINESTRING((0 10,50 32,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:231
insert into cafe (location) values (ST_GeomFromText('MULTILINESTRING((0 10,50 31,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:232
insert into cafe (location) values (ST_GeomFromText('MULTILINESTRING((0 10,50 30,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:233
insert into cafe (location) values (ST_GeomFromText('MULTILINESTRING((0 10,50 29,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:234
insert into cafe (location) values (ST_GeomFromText('MULTILINESTRING((0 10,50 28,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:235
insert into cafe (location) values (ST_GeomFromText('MULTILINESTRING((0 10,50 27,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:236
insert into cafe (location) values (ST_GeomFromText('MULTILINESTRING((0 10,49 27,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:237
insert into cafe (location) values (ST_GeomFromText('MULTILINESTRING((0 10,48 27,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:238
insert into cafe (location) values (ST_GeomFromText('MULTILINESTRING((0 10,47 27,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:239
insert into cafe (location) values (ST_GeomFromText('MULTILINESTRING((0 10,46 27,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:240
insert into cafe (location) values (ST_GeomFromText('MULTILINESTRING((0 10,45 27,40 12,0 10))'));
--#
-- source: suite/gis/t/knn_neighbors.test:250
CREATE TABLE cafe(
     location multipolygon NOT NULL srid 0, SPATIAL INDEX(location),
     id int PRIMARY KEY AUTO_INCREMENT
     );
--#
-- source: suite/gis/t/knn_neighbors.test:255
insert into cafe (location) values (ST_GeomFromText('MULTIPOLYGON(((0 10,50 35,40 12,0 10)))'));
--#
-- source: suite/gis/t/knn_neighbors.test:256
insert into cafe (location) values (ST_GeomFromText('MULTIPOLYGON(((0 10,50 34,40 12,0 10)))'));
--#
-- source: suite/gis/t/knn_neighbors.test:257
insert into cafe (location) values (ST_GeomFromText('MULTIPOLYGON(((0 10,50 33,40 12,0 10)))'));
--#
-- source: suite/gis/t/knn_neighbors.test:258
insert into cafe (location) values (ST_GeomFromText('MULTIPOLYGON(((0 10,50 32,40 12,0 10)))'));
--#
-- source: suite/gis/t/knn_neighbors.test:259
insert into cafe (location) values (ST_GeomFromText('MULTIPOLYGON(((0 10,50 31,40 12,0 10)))'));
--#
-- source: suite/gis/t/knn_neighbors.test:260
insert into cafe (location) values (ST_GeomFromText('MULTIPOLYGON(((0 10,50 30,40 12,0 10)))'));
--#
-- source: suite/gis/t/knn_neighbors.test:261
insert into cafe (location) values (ST_GeomFromText('MULTIPOLYGON(((0 10,50 29,40 12,0 10)))'));
--#
-- source: suite/gis/t/knn_neighbors.test:262
insert into cafe (location) values (ST_GeomFromText('MULTIPOLYGON(((0 10,50 28,40 12,0 10)))'));
--#
-- source: suite/gis/t/knn_neighbors.test:263
insert into cafe (location) values (ST_GeomFromText('MULTIPOLYGON(((0 10,50 27,40 12,0 10)))'));
--#
-- source: suite/gis/t/knn_neighbors.test:264
insert into cafe (location) values (ST_GeomFromText('MULTIPOLYGON(((0 10,49 27,40 12,0 10)))'));
--#
-- source: suite/gis/t/knn_neighbors.test:265
insert into cafe (location) values (ST_GeomFromText('MULTIPOLYGON(((0 10,48 27,40 12,0 10)))'));
--#
-- source: suite/gis/t/knn_neighbors.test:266
insert into cafe (location) values (ST_GeomFromText('MULTIPOLYGON(((0 10,47 27,40 12,0 10)))'));
--#
-- source: suite/gis/t/knn_neighbors.test:267
insert into cafe (location) values (ST_GeomFromText('MULTIPOLYGON(((0 10,46 27,40 12,0 10)))'));
--#
-- source: suite/gis/t/knn_neighbors.test:268
insert into cafe (location) values (ST_GeomFromText('MULTIPOLYGON(((0 10,45 27,40 12,0 10)))'));
--#
-- source: suite/gis/t/knn_neighbors.test:278
CREATE TABLE cafe(
     location geometrycollection NOT NULL srid 0, SPATIAL INDEX(location),
     id int PRIMARY KEY AUTO_INCREMENT
     );
--#
-- source: suite/gis/t/knn_neighbors.test:283
insert into cafe (location) values (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(40 10),MULTIPOLYGON(((0 10,50 35,40 12,0 10))))'));
--#
-- source: suite/gis/t/knn_neighbors.test:284
insert into cafe (location) values (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(40 10),MULTIPOLYGON(((0 10,50 34,40 12,0 10))))'));
--#
-- source: suite/gis/t/knn_neighbors.test:285
insert into cafe (location) values (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(40 10),MULTIPOLYGON(((0 10,50 33,40 12,0 10))))'));
--#
-- source: suite/gis/t/knn_neighbors.test:286
insert into cafe (location) values (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(40 10),MULTIPOLYGON(((0 10,50 32,40 12,0 10))))'));
--#
-- source: suite/gis/t/knn_neighbors.test:287
insert into cafe (location) values (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(40 10),MULTIPOLYGON(((0 10,50 31,40 12,0 10))))'));
--#
-- source: suite/gis/t/knn_neighbors.test:288
insert into cafe (location) values (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(40 10),MULTIPOLYGON(((0 10,50 30,40 12,0 10))))'));
--#
-- source: suite/gis/t/knn_neighbors.test:289
insert into cafe (location) values (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(40 10),MULTIPOLYGON(((0 10,50 29,40 12,0 10))))'));
--#
-- source: suite/gis/t/knn_neighbors.test:290
insert into cafe (location) values (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(40 10),MULTIPOLYGON(((0 10,50 28,40 12,0 10))))'));
--#
-- source: suite/gis/t/knn_neighbors.test:291
insert into cafe (location) values (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(40 10),MULTIPOLYGON(((0 10,50 27,40 12,0 10))))'));
--#
-- source: suite/gis/t/knn_neighbors.test:292
insert into cafe (location) values (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(40 10),MULTIPOLYGON(((0 10,49 27,40 12,0 10))))'));
--#
-- source: suite/gis/t/knn_neighbors.test:293
insert into cafe (location) values (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(40 10),MULTIPOLYGON(((0 10,48 27,40 12,0 10))))'));
--#
-- source: suite/gis/t/knn_neighbors.test:294
insert into cafe (location) values (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(40 10),MULTIPOLYGON(((0 10,47 27,40 12,0 10))))'));
--#
-- source: suite/gis/t/knn_neighbors.test:295
insert into cafe (location) values (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(40 10),MULTIPOLYGON(((0 10,46 27,40 12,0 10))))'));
--#
-- source: suite/gis/t/knn_neighbors.test:296
insert into cafe (location) values (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(40 10),MULTIPOLYGON(((0 10,45 27,40 12,0 10))))'));
--#
-- source: suite/gis/t/knn_neighbors.test:310
SELECT HOST FROM performance_schema.setup_actors WHERE HOST = '%' AND USER = '%';
--#
-- source: suite/gis/t/knn_procedure_partition.test:13
CREATE TABLE cafe(
     location point NOT NULL srid 4326, SPATIAL INDEX(location),
     id int PRIMARY KEY AUTO_INCREMENT
     ) ENGINE=InnoDB;
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:4
SELECT ST_AREA(NULL);
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:29
SELECT
  ROUND(
    ST_AREA(ST_GEOMFROMTEXT('POLYGON((0 0, 1 0, 1 1, 0 0))', 0)),
    2
  ) AS area;
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:34
SELECT
  ROUND(
    ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 1 0, 1 1, 0 0)))', 0)),
    2
  ) AS area;
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:40
SELECT
  ROUND(
    ST_AREA(ST_GEOMFROMTEXT('POLYGON((0 0, 0 1, 1 1, 0 0))', 4326)),
    2
  ) AS area;
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:45
SELECT
  ROUND(
    ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0, 0 1, 1 1, 0 0)))', 4326)),
    2
  ) AS area;
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:131
SELECT ST_AREA(ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:133
SELECT ST_AREA(ST_GEOMFROMTEXT(@star_elem_vertical));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:135
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5, 0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:137
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:139
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,-10 0,-10 -10,0 -10, 0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:141
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:143
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:145
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((4 4,4 6,6 6,6 4,4 4),(0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:147
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((4 4,4 6,6 6,6 4,4 4),(8 8,8 10,10 10,10 8,8 8))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:149
SELECT ST_AREA(g) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:157
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5, 0 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:159
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 10,10 0,0 0, 0 10)),((0 0,10 10,10 0, 0 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:161
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10, 0 0)),((10 10,10 15,15 15,10 10)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:163
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((4 4,4 6,6 6,6 4, 4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:165
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4, 4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:167
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:169
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 6,6 6,6 4,4 4),(0 0,0 10,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:171
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 6,6 6,6 4,4 4),(8 8,8 10,10 10,10 8,8 8)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:173
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((10 10,10 0,5 10,10 10)),((0 10,0 20,5 10,0 10)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:175
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)),((0 0,0 10,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:177
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)),((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6, 4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:179
SELECT ST_AREA(g) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:186
SELECT ST_AREA(ST_GEOMFROMTEXT(@star_center,-1024));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:189
SELECT ST_AREA(ST_GEOMFROMTEXT(@star_all_points,-1));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:192
SELECT ST_AREA(ST_GEOMFROMTEXT(@star_of_elems,4294967296));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:195
SELECT ST_AREA(ST_GEOMFROMTEXT(@star_collection_elems,4294967295000));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:202
SELECT ST_AREA();
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:207
SELECT ST_AREA(ST_GEOMFROMTEXT('POINT()'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:210
SELECT ST_AREA(ST_GEOMFROMTEXT('LINESTRING()'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:213
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON(())'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:216
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOINT()'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:219
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTILINESTRING(())'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:222
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON((()))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:225
SELECT ST_AREA(ST_GEOMFROMTEXT('POINT(a 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:228
SELECT ST_AREA(ST_GEOMFROMTEXT('POINT(! 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:231
SELECT ST_AREA(ST_GEOMFROMTEXT('POINT('!' 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:234
SELECT ST_AREA(ST_GEOMFROMTEXT('POINT(12,34 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:237
SELECT ST_AREA(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:240
SELECT ST_AREA(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:243
SELECT ST_AREA(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:246
SELECT ST_AREA(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:249
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:252
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:255
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:258
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:261
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:264
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((0 0,5 5))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:267
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((0 0,5 5,10 10))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:270
SELECT ST_AREA(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,10 10),(0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:273
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,5 5,10 10)),((10 10)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_area.test:276
SELECT ST_AREA(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,5 5,10 10)),((10 10))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:79
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT(@star_center), 0));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:81
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT(@star_top), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:84
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(-0 0)'), 2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:87
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(2.34 -2.34)'), 3));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:89
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(1000 -1000)'), 5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:92
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(-0.0000 0.000001)'), 10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:95
SELECT ST_ASTEXT(ST_BUFFER(g, 100)) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:101
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT(@star_all_points), 0));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:104
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT(@star_bottom_points), 2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:107
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 0,0 0,0 0)'), 5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:110
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 5,5 5,5 0,0 0)'), 5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:113
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(1 -1,1000 -1000,0.0001 0.000)'), 100));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:116
SELECT ST_ASTEXT(ST_BUFFER(g, 20)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:122
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT(@star_top_to_center), 0));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:124
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT(@star_line_horizontal), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:127
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,-0.00 0,0.0 0)'), 5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:130
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(10 10,10 15,15 15,15 10,10 10)'), 10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:133
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 -1,1000 -1000,0.0001 0.000)'), 1000));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:136
SELECT ST_ASTEXT(ST_BUFFER(g, 20)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:142
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT(@star_lines_near_vertical), 0));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:145
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT(@star_lines_near_horizontal), 2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:148
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,-0.00 0),(0.0 0,0 -0))'), 10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:151
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 5,5 5,5 0,0 0))'), 50));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:154
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 10,10 0),(10 0,0 0),(0 0,10 10))'), 100));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:157
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((1 -1,1000 -1000,0.0001 0.000),(2 2,4 -9.002))'), 1000));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:160
SELECT ST_ASTEXT(ST_BUFFER(g, 20)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:166
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT(@star), 0));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:169
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT(@star_elem_vertical), 0.5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:172
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((3 3,5 5,7 3,3 3))'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:175
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'), 5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:178
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((10 10,10 20,20 20,20 10,10 10))'), 10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:181
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((10 0,0 10,-10 0,0 -10,10 0 ))'), 10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:184
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))'), 100));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:187
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0))'), 5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:190
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((4 4,4 6,6 6,6 4,4 4),(0 0,0 10,10 10,10 0,0 0))'), 10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:193
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((4 4,4 6,6 6,6 4,4 4),(8 8,8 10,10 10,10 8,8 8))'), 2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:196
SELECT ST_ASTEXT(ST_BUFFER(g, 20)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:199
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:201
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'), -5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:203
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'), -10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:206
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:208
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))'), -3));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:210
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))'), -5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:213
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))'), -1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:215
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:217
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))'), -3));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:219
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))'), -5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:225
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT(@star_of_elems), 0));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:228
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((3 3,5 5,7 3,3 3)))'), 0.5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:231
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 10,10 0,0 0,0 10)),((0 0,10 10,10 0,0 0)))'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:234
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,0 0)),((10 10,10 15,15 15,10 10)))'), 20));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:237
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((4 4,4 6,6 6,6 4, 4 4)))'), 4));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:240
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'), 4));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:243
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)))'), 5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:246
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 6,6 6,6 4,4 4),(8 8,8 10,10 10,10 8,8 8)))'), 2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:249
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((10 10,10 0,5 10,10 10)),((0 10,0 20,5 10,0 10)))'), 20));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:252
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)),((0 0,0 10,10 10,10 0,0 0)))'), 100));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:255
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)),'
                                                        '((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6, 4 4)))'), 1000));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:259
SELECT ST_ASTEXT(ST_BUFFER(g, 20)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:262
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:264
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)))'), -5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:267
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:269
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'), -3));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:271
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((14 14,14 16,16 16,16 14,14 14)))'), -1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:273
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((14 14,14 16,16 16,16 14,14 14)))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:275
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((14 14,14 16,16 16,16 14,14 14)))'), -4));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:277
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((14 14,14 16,16 16,16 14,14 14)))'), -5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:279
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((14 14,14 16,16 16,16 14,14 14)))'), -10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:281
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((10 10,10 20,20 20,20 10,10 10)))'), -1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:283
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((10 10,10 20,20 20,20 10,10 10)))'), -3));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:285
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((10 10,10 20,20 20,20 10,10 10)))'), -5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:287
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((10 10,10 20,20 20,20 10,10 10)))'), -10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:293
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT(@star_collection_elems), 0));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:296
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT(@star_collection_multilinestr), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:298
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'), 0));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:300
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'), 10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:302
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))'), 100));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:307
SELECT ST_AREA(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(10 10),MULTIPOINT(0 0,10 10))'), 10)) BETWEEN 568.21 AND 568.22;
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:310
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),MULTIPOINT(0 0,10 10)))'), 5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:313
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                              'MULTILINESTRING((0 0,0 10,10 10,10 0),(10 10,10 15,15 15,10 10)))'), 50));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:317
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,0 10,10 10))'), 20));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:320
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,0 10,10 10),GEOMETRYCOLLECTION())'), 10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:322
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(10 10),'
                                                              'MULTIPOINT(0 0,10 10),'
                                                              'LINESTRING(1 1,2 2,3 3),'
                                                              'MULTILINESTRING((0 0,0 10,10 10,10 0),(10 10,10 15,15 15,10 10)))'), 0));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:328
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0, 0 0)))'), 5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:331
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0, 0 0)))))'), 5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:334
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4, 4 4)),'
                                                              'MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0)),((10 10,10 15,15 15,15 10,10 10))))'), 10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:343
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                                 'MULTIPOINT(0 0,10 10)),'
                                                              'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                                 'MULTILINESTRING((0 0,0 10,10 10,10 0),(10 10,10 15,15 15,10 10))))'), 10)) as result;
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:349
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                                 'MULTIPOINT(0 0,10 10)),'
                                                              'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                                 'MULTILINESTRING((0 0,0 10,10 10,10 0),(10 10,10 15,15 15,10 10))),'
                                                              'GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4, 4 4)),'
                                                                                 'MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0)),'
                                                                                              '((10 10,10 15,15 15,15 10,10 10)))))'),1000));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:358
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                                 'MULTIPOINT(0 0,10 10)),'
                                                              'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                                 'MULTILINESTRING((0 0,0 10,10 10,10 0),(10 10,10 15,15 15,10 10))),'
                                                              'GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))'), 1000));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:365
SELECT ST_ASTEXT(ST_BUFFER(g, 20)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:368
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:370
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)))'), -5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:372
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((10 10,10 20,20 20,20 10,10 10))))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:374
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((10 10,10 20,20 20,20 10,10 10))))'), -10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:376
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)), POLYGON((10 10,10 20,20 20,20 10,10 10)))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:378
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)), POLYGON((10 10,10 20,20 20,20 10,10 10)))'), -5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:380
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)), MULTIPOLYGON(((10 10,10 20,20 20,20 10,10 10))))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:382
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)), MULTIPOLYGON(((10 10,10 20,20 20,20 10,10 10))))'), -10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:393
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 2, ST_BUFFER_STRATEGY('point_circle', 1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:396
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 2, ST_BUFFER_STRATEGY('point_circle', 2)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:399
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(2.34 -2.34)'), 3, ST_BUFFER_STRATEGY('point_circle', 3)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:401
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(1000 -1000)'), 5, ST_BUFFER_STRATEGY('point_circle', 5)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:404
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0.000001)'), 10, ST_BUFFER_STRATEGY('point_circle', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:407
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 0,0 0,0 0)'), 5, ST_BUFFER_STRATEGY('point_circle', 20)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:410
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(10 10,20 20,30 30)'), 5, ST_BUFFER_STRATEGY('point_circle', 4)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:413
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(10 15,15 15,15 10)'), 5, ST_BUFFER_STRATEGY('point_circle', 25)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:416
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(1 -1,1000 -1000,0.0001 0.000)'), 100, ST_BUFFER_STRATEGY('point_circle', 50)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:418
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5))'), 5, ST_BUFFER_STRATEGY('point_circle', 4)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:420
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(5 5,10 10))'), 5, ST_BUFFER_STRATEGY('point_circle', 4)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:422
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5),MULTIPOINT(5 5))'), 5, ST_BUFFER_STRATEGY('point_circle', 4)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:425
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5),MULTIPOINT(10 10,15 15))'), 5, ST_BUFFER_STRATEGY('point_circle', 20)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:431
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 2, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:433
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(2.34 -2.34)'), 3, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:435
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(1000 -1000)'), 5, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:437
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0.000001)'), 10, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:440
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 0,0 0,0 0)'), 5, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:442
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(10 10,20 20,30 30)'), 5, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:444
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(10 15,15 15,15 10)'), 5, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:446
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(1 -1,1000 -1000,0.0001 0.000)'), 100, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:448
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5))'), 5, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:450
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(5 5,10 10))'), 5, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:452
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5),MULTIPOINT(5 5))'), 5, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:454
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(5 5),MULTIPOINT(10 10,15 15))'), 5, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:461
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1,1 1)'), 5, ST_BUFFER_STRATEGY('end_round', 1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:464
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,-0.00 0,0.0 0)'), 5, ST_BUFFER_STRATEGY('end_round', 3)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:467
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)'), 10, ST_BUFFER_STRATEGY('end_round', 4)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:470
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 -1,1000 -1000,0.0001 0.000)'), 1000, ST_BUFFER_STRATEGY('end_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:473
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,-0.00 0),(0.0 0,0 -0))'), 10, ST_BUFFER_STRATEGY('end_round', 1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:476
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 5,5 5,5 0,0 0))'), 50, ST_BUFFER_STRATEGY('end_round', 5)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:479
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 10,10 0),(10 0,0 0),(0 0,10 10))'), 100, ST_BUFFER_STRATEGY('end_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:482
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((1 -1,1000 -1000,0.0001 0.000),(2 2,4 -9.002))'), 1000, ST_BUFFER_STRATEGY('end_round', 50)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:485
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 5,10 10))'), 10, ST_BUFFER_STRATEGY('end_round', 4)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:488
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 0,5 0),(0 0,0 5)))'), 10, ST_BUFFER_STRATEGY('end_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:491
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 5,10 10),'
                                                              'MULTILINESTRING((0 0,10 10)))'), 10, ST_BUFFER_STRATEGY('end_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:495
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 5,10 10),'
                                                              'LINESTRING(0 0,-5 -5,-10 -10),'
                                                              'MULTILINESTRING((0 0,5 5,10 10)),'
                                                              'MULTILINESTRING((0 0,10 0),(0 0,-10 0)))'), 10, ST_BUFFER_STRATEGY('end_round', 50)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:501
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)'), 1, ST_BUFFER_STRATEGY('end_round', 5)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:504
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)'), 2, ST_BUFFER_STRATEGY('end_round', 5)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:511
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1,1 1)'), 5, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:514
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,-0.00 0,0.0 0)'), 5, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:517
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)'), 10, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:520
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 -1,1000 -1000,0.0001 0.000)'), 1000, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:523
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,-0.00 0),(0.0 0,0 -0))'), 10, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:526
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 5,5 5,5 0,0 0))'), 50, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:529
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 10,10 0),(10 0,0 0),(0 0,10 10))'), 100, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:532
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((1 -1,1000 -1000,0.0001 0.000),(2 2,4 -9.002))'), 1000, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:535
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 5,10 10))'), 10, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:537
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 0,5 0),(0 0,0 5)))'), 10, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:540
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 5,10 10),'
                                                              'MULTILINESTRING((0 0,10 10)))'), 10, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:544
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 5,10 10),'
                                                              'LINESTRING(0 0,-5 -5,-10 -10),'
                                                              'MULTILINESTRING((0 0,5 5,10 10)),'
                                                              'MULTILINESTRING((0 0,10 0),(0 0,-10 0)))'), 10, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:554
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1,1 1)'), 5, ST_BUFFER_STRATEGY('join_round', 1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:557
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,-0.00 0,0.0 0)'), 5, ST_BUFFER_STRATEGY('join_round', 3)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:560
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(10 10,10 15,15 15,15 10,10 10)'), 10, ST_BUFFER_STRATEGY('join_round', 4)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:563
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 -1,1000 -1000,0.0001 0.000)'), 1000, ST_BUFFER_STRATEGY('join_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:566
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,-0.00 0),(0.0 0,0 -0))'), 10, ST_BUFFER_STRATEGY('join_round', 1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:569
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 5,5 5,5 0,0 0))'), 50, ST_BUFFER_STRATEGY('join_round', 5)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:572
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 10,10 0),(10 0,0 0),(0 0,10 10))'), 100, ST_BUFFER_STRATEGY('join_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:575
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((1 -1,1000 -1000,0.0001 0.000),(2 2,4 -9.002))'), 1000, ST_BUFFER_STRATEGY('join_round', 50)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:578
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,0 0))'), 1, ST_BUFFER_STRATEGY('join_round', 1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:581
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'), 5, ST_BUFFER_STRATEGY('join_round', 5)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:584
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((10 10,10 20,20 20,20 10,10 10))'), 10, ST_BUFFER_STRATEGY('join_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:587
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((10 0,0 10,-10 0,0 -10,10 0 ))'), 10, ST_BUFFER_STRATEGY('join_round', 50)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:590
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 8,8 8,8 0,0 0),(2 2,6 2,6 6,2 6,2 2))'), 1, ST_BUFFER_STRATEGY('join_round',60)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:593
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))'), 100, ST_BUFFER_STRATEGY('join_round', 60)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:596
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,0 0)))'), 0.5, ST_BUFFER_STRATEGY('join_round', 1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:599
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 10,10 0,0 0,0 10)),((0 0,10 10,10 0,0 0)))'), 1, ST_BUFFER_STRATEGY('join_round', 5)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:603
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,0 0)),((10 10,10 15,15 15,10 10)))'), 20, ST_BUFFER_STRATEGY('join_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:606
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((4 4,4 6,6 6,6 4, 4 4)))'), 4, ST_BUFFER_STRATEGY('join_round', 50)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:609
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'), 4, ST_BUFFER_STRATEGY('join_round', 60)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:612
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 5,10 10))'), 10, ST_BUFFER_STRATEGY('join_round', 4)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:615
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 0,5 0),(0 0,0 5)))'), 10, ST_BUFFER_STRATEGY('join_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:617
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 5,5 5,5 0,0 0)))'), 10, ST_BUFFER_STRATEGY('join_round', 4)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:620
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOLYGON(((0 0,2 2,4 0,0 0)),((3 3,3 5,5 5,5 3,3 3))))'), 10, ST_BUFFER_STRATEGY('join_round', 4)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:623
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 5,10 10),'
                                                              'MULTILINESTRING((0 0,10 10)))'), 10, ST_BUFFER_STRATEGY('join_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:627
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 5,10 10),'
                                                              'LINESTRING(0 0,-5 -5,-10 -10),'
                                                              'MULTILINESTRING((0 0,5 5,10 10)),'
                                                              'MULTILINESTRING((0 0,10 0),(0 0,-10 0)))'), 10, ST_BUFFER_STRATEGY('join_round', 50)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:633
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 5,5 5,5 0,0 0)),'
                                                              'MULTIPOLYGON(((0 0,2 2,4 0,0 0)),((3 3,3 5,5 5,5 3,3 3))))'), 10, ST_BUFFER_STRATEGY('join_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:637
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 5,10 10),'
                                                              'POLYGON((0 0,0 5,5 5,5 0,0 0)),'
                                                              'MULTILINESTRING((0 0,5 5,10 10)),'
                                                              'MULTIPOLYGON(((0 0,1 1,1 0,0 0)),((2 2,3 3,3 2,2 2))))'), 10, ST_BUFFER_STRATEGY('join_round', 50)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:647
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1,1 1)'), 5, ST_BUFFER_STRATEGY('join_miter', 1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:650
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,-0.00 0,0.0 0)'), 5, ST_BUFFER_STRATEGY('join_miter', 3)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:653
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)'), 10, ST_BUFFER_STRATEGY('join_miter', 4)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:656
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 -1,1000 -1000,0.0001 0.000)'), 1000, ST_BUFFER_STRATEGY('join_miter', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:659
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,-0.00 0),(0.0 0,0 -0))'), 10, ST_BUFFER_STRATEGY('join_miter', 1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:662
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 5,5 5,5 0,0 0))'), 50, ST_BUFFER_STRATEGY('join_miter', 5)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:665
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 10,10 0),(10 0,0 0),(0 0,10 10))'), 100, ST_BUFFER_STRATEGY('join_miter', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:668
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((1 -1,1000 -1000,0.0001 0.000),(2 2,4 -9.002))'), 1000, ST_BUFFER_STRATEGY('join_miter', 50)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:671
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,0 0))'), 1, ST_BUFFER_STRATEGY('join_miter', 1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:674
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'), 5, ST_BUFFER_STRATEGY('join_miter', 5)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:677
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((10 10,10 20,20 20,20 10,10 10))'), 10, ST_BUFFER_STRATEGY('join_miter', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:680
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((10 0,0 10,-10 0,0 -10,10 0 ))'), 10, ST_BUFFER_STRATEGY('join_miter', 50)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:683
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 8,8 8,8 0,0 0),(2 2,6 2,6 6,2 6,2 2))'), 1, ST_BUFFER_STRATEGY('join_miter',60)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:686
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))'), 100, ST_BUFFER_STRATEGY('join_miter', 60)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:689
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,0 0)))'), 0.5, ST_BUFFER_STRATEGY('join_miter', 1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:692
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 10,10 0,0 0,0 10)),((0 0,10 10,10 0,0 0)))'), 1, ST_BUFFER_STRATEGY('join_miter', 5)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:695
SELECT ST_AREA(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,0 0)),((10 10,10 15,15 15,10 10)))'), 20, ST_BUFFER_STRATEGY('join_miter', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:698
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((4 4,4 6,6 6,6 4, 4 4)))'), 4, ST_BUFFER_STRATEGY('join_miter', 50)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:700
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'), 4, ST_BUFFER_STRATEGY('join_miter', 60)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:703
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 5,10 10))'), 10, ST_BUFFER_STRATEGY('join_miter', 4)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:706
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 0,5 0),(0 0,0 5)))'), 10, ST_BUFFER_STRATEGY('join_miter', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:708
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 5,5 5,5 0,0 0)))'), 10, ST_BUFFER_STRATEGY('join_miter', 4)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:711
SELECT ST_AREA(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOLYGON(((0 0,2 2,4 0,0 0)),((3 3,3 5,5 5,5 3,3 3))))'), 10, ST_BUFFER_STRATEGY('join_miter', 4)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:714
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 5,10 10),'
                                                              'MULTILINESTRING((0 0,10 10)))'), 10, ST_BUFFER_STRATEGY('join_miter', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:718
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 5,10 10),'
                                                              'LINESTRING(0 0,-5 -5,-10 -10),'
                                                              'MULTILINESTRING((0 0,5 5,10 10)),'
                                                              'MULTILINESTRING((0 0,10 0),(0 0,-10 0)))'), 10, ST_BUFFER_STRATEGY('join_miter', 50)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:723
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 5,5 5,5 0,0 0)),'
                                                              'MULTIPOLYGON(((0 0,2 2,4 0,0 0)),((3 3,3 5,5 5,5 3,3 3))))'), 10, ST_BUFFER_STRATEGY('join_miter', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:727
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,5 5,10 10),'
                                                              'POLYGON((0 0,0 5,5 5,5 0,0 0)),'
                                                              'MULTILINESTRING((0 0,5 5,10 10)),'
                                                              'MULTIPOLYGON(((0 0,1 1,1 0,0 0)),((2 2,3 3,3 2,2 2))))'), 10, ST_BUFFER_STRATEGY('join_miter', 50)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:737
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(5 5,10 10)'), 5,
                           ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('join_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:741
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(5 5,10 10)'), 5, 
                           ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('join_miter', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:745
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(5 5,10 10)'), 5, 
                           ST_BUFFER_STRATEGY('end_round', 10), ST_BUFFER_STRATEGY('join_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:749
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(5 5,10 10)'), 5, 
                           ST_BUFFER_STRATEGY('end_round', 10), ST_BUFFER_STRATEGY('join_miter', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:753
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(5 5,10 10)'), 5, 
                           ST_BUFFER_STRATEGY('join_round', 10), ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:757
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(5 5,10 10)'), 5,
                           ST_BUFFER_STRATEGY('join_round', 10), ST_BUFFER_STRATEGY('end_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:761
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(5 5,10 10)'), 5,
                           ST_BUFFER_STRATEGY('join_miter', 10), ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:765
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(5 5,10 10)'), 5,
                           ST_BUFFER_STRATEGY('join_miter', 10), ST_BUFFER_STRATEGY('end_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:774
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1, 3 9, 4 6)'), 1,
                           ST_BUFFER_STRATEGY('End_Round', 18), ST_BUFFER_STRATEGY('JOIN_MITER', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:778
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1, 3 9, 4 6)'), 1,
                           ST_BUFFER_STRATEGY('END_flat'), ST_BUFFER_STRATEGY('Join_Round', 30)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:784
CREATE TABLE t0(geom GEOMETRY);
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:785
INSERT INTO t0 VALUES
    (ST_GEOMFROMTEXT('POINT(0 0)')),
    (ST_GEOMFROMTEXT('point(1 1)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:790
SELECT ST_ASTEXT(ST_BUFFER(geom, 1, @buf_strat)) FROM t0;
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:794
CREATE TABLE t1(geom GEOMETRY, strategy binary(12));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:796
INSERT INTO t1 VALUES
    (ST_GEOMFROMTEXT('POINT(0 0)'), ST_BUFFER_STRATEGY('point_circle', 10)),
    (ST_GEOMFROMTEXT('POINT(1 1)'), ST_BUFFER_STRATEGY('point_square'));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:801
SELECT ST_ASTEXT(ST_BUFFER(geom, 1, strategy)) FROM t1;
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:804
SELECT HEX(ST_BUFFER_STRATEGY('join_miter', 10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:810
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1, 3 9, 4 6)'), 1,
                           ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('join_miter', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:818
SELECT ST_ASTEXT(ST_BUFFER(NULL, 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:820
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), NULL));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:822
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, NULL));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:825
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT()'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:828
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING()'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:831
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON(())'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:834
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT()'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:837
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING(())'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:840
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON((()))'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:843
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(a 0)'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:846
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(! 0)'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:849
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT('!' 0)'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:852
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(12,34 0)'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:855
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:858
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:861
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:864
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:867
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:870
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:873
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:876
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:879
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0))'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:882
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,5 5))'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:885
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,5 5,10 10))'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:888
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,10 10),(0 0))'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:891
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,5 5)),((10 10)))'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:894
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,5 5)),((1 1,1 1,1 1,1 1)))'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:897
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,5 5,10 10)),((10 10))'), 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:901
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), -1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:904
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), -100));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:907
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(0 0)'), -10));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:910
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(0 0,1 1,2 2,3 3)'), -20));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:913
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,2 2,3 3)'), -20));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:916
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,2 0,3 1,4 0)'), -1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:919
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,1 1),(2 2,3 3))'), -5));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:922
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 10),(10 0,0 10))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:925
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:928
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,10 10))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:931
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0), MULTIPOINT(0 0,2 2,4 4))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:934
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,2 2), MULTILINESTRING((4 4,5 5),(6 6,7 7)))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:937
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                               'POINT(0 0),'
                                               'LINESTRING(0 0,2 2,4 4,6 6,8 8,10 10),'
                                               'MULTIPOINT(0 0,10 10,20 20,30 30,40 40),'
                                               'MULTILINESTRING((0 0,10 0),(0 0,0 10),(0 0,-10 0),(0 0,0 -10)))'), -2));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:945
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'), 1, ST_BUFFER_STRATEGY('point_circle', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:948
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 10,10 0),(10 0,0 0))'), 100, ST_BUFFER_STRATEGY('point_circle', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:951
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'), 1, ST_BUFFER_STRATEGY('point_circle', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:954
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,1 1,2 0,0 0)),((3 3,4 4,5 3,3 3)))'), 1, ST_BUFFER_STRATEGY('point_circle', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:957
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)'), 1, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:960
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,10 0),(0 0,-10 0))'), 1, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:963
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((5 5,5 10,10 10,10 5,5 5))'), 5, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:966
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,1 1,2 0,0 0)),((3 3,4 4,5 3,3 3)))'), 1, ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:970
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('end_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:973
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0,-10 0)'), 1, ST_BUFFER_STRATEGY('end_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:976
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'), 1, ST_BUFFER_STRATEGY('end_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:979
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,1 1,2 0,0 0)),((3 3,4 4,5 3,3 3)))'), 1, ST_BUFFER_STRATEGY('end_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:982
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:985
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0,-10 0)'), 1, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:988
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'), 1, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:991
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,1 1,2 0,0 0)),((3 3,4 4,5 3,3 3)))'), 1, ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:995
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('join_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:998
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0,-10 0)'), 1, ST_BUFFER_STRATEGY('join_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1001
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('join_miter', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1004
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0,-10 0)'), 1, ST_BUFFER_STRATEGY('join_miter', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1008
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(1 1)'), 1,
                           ST_BUFFER_STRATEGY('point_square'), ST_BUFFER_STRATEGY('end_round', 30)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1012
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(1 1)'), 1,
                           ST_BUFFER_STRATEGY('point_square'), ST_BUFFER_STRATEGY('end_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1016
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(1 1)'), 1,
                           ST_BUFFER_STRATEGY('point_square'), ST_BUFFER_STRATEGY('join_round', 30)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1020
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(1 1)'), 1,
                           ST_BUFFER_STRATEGY('point_square'), ST_BUFFER_STRATEGY('join_miter', 30)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1024
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(1 1)'), 1,
                           ST_BUFFER_STRATEGY('end_round', 10), ST_BUFFER_STRATEGY('join_round', 30)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1028
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(1 1)'), 1,
                           ST_BUFFER_STRATEGY('end_round', 10), ST_BUFFER_STRATEGY('join_miter', 30)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1032
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(1 1)'), 1,
                           ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('join_round', 30)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1036
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(1 1)'), 1,
                           ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('join_miter', 30)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1040
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(1 1)'), 1,
                           ST_BUFFER_STRATEGY('point_square'), ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('join_miter', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1044
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(1 1)'), 1,
                           ST_BUFFER_STRATEGY('point_square'), ST_BUFFER_STRATEGY('end_round', 20), ST_BUFFER_STRATEGY('join_miter', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1049
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 8,8 8,8 0,0 0),(2 2,6 2,6 6,2 6,2 2))'), 1,
                           ST_BUFFER_STRATEGY('end_round', 30), ST_BUFFER_STRATEGY('join_round',60)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1053
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 8,8 8,8 0,0 0),(2 2,6 2,6 6,2 6,2 2))'), 1,
                           ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('join_round',60)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1057
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 8,8 8,8 0,0 0),(2 2,6 2,6 6,2 6,2 2))'), 1,
                           ST_BUFFER_STRATEGY('point_circle', 30), ST_BUFFER_STRATEGY('join_round',60)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1061
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 8,8 8,8 0,0 0),(2 2,6 2,6 6,2 6,2 2))'), 1,
                           ST_BUFFER_STRATEGY('point_square'), ST_BUFFER_STRATEGY('join_round',60)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1065
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 8,8 8,8 0,0 0),(2 2,6 2,6 6,2 6,2 2))'), 1,
                           ST_BUFFER_STRATEGY('end_round', 30), ST_BUFFER_STRATEGY('point_circle',60)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1069
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 8,8 8,8 0,0 0),(2 2,6 2,6 6,2 6,2 2))'), 1,
                           ST_BUFFER_STRATEGY('end_round', 30), ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1073
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 8,8 8,8 0,0 0),(2 2,6 2,6 6,2 6,2 2))'), 1,
                           ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('point_circle',60)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1077
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 8,8 8,8 0,0 0),(2 2,6 2,6 6,2 6,2 2))'), 1,
                           ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1081
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 8,8 8,8 0,0 0),(2 2,6 2,6 6,2 6,2 2))'), 1,
                           ST_BUFFER_STRATEGY('join_round', 20), ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('point_circle',60)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1085
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 8,8 8,8 0,0 0),(2 2,6 2,6 6,2 6,2 2))'), 1,
                           ST_BUFFER_STRATEGY('join_round', 20), ST_BUFFER_STRATEGY('end_round', 30), ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1090
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1, 3 9, 4 6)'), 1,
                           ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('point_circle', 20)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1094
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1, 3 9, 4 6)'), 1,
                           ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1098
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1, 3 9, 4 6)'), 1,
                           ST_BUFFER_STRATEGY('join_miter',10), ST_BUFFER_STRATEGY('point_circle', 20)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1102
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1, 3 9, 4 6)'), 1,
                           ST_BUFFER_STRATEGY('join_miter',10), ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1106
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1, 3 9, 4 6)'), 1,
                           ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('join_miter',10), ST_BUFFER_STRATEGY('point_circle', 20)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1110
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1, 3 9, 4 6)'), 1,
                           ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('join_miter',10), ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1115
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(1 1)'), 1,
                           ST_BUFFER_STRATEGY('point_square', 20)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1119
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(1 1,2 2)'), 1,
                           ST_BUFFER_STRATEGY('end_flat', 20)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1124
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1,
                           ST_BUFFER_STRATEGY('point_circle')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1128
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,1 1)'), 1,
                           ST_BUFFER_STRATEGY('end_round')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1132
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 8,8 8,8 0,0 0),(2 2,6 2,6 6,2 6,2 2))'), 1,
                           ST_BUFFER_STRATEGY('join_round')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1136
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,0 8,8 8,8 0,0 0),(2 2,6 2,6 6,2 6,2 2))'), 1,
                           ST_BUFFER_STRATEGY('join_miter')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1141
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, 1));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1144
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1147
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('point_square'), ST_GEOMFROMTEXT('POINT(1 1)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1151
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('point_round')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1154
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('point_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1157
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('end_circle')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1160
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('end_miter')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1163
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('join_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1166
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('join_flat')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1169
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('joint_round')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1171
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('join_round2', 16)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1173
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('join_rou', 32)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1177
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('point_circle', 0)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1180
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('point_circle', -1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1183
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 1, ST_BUFFER_STRATEGY('point_circle', -1000)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1186
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,10 10)'), 1, ST_BUFFER_STRATEGY('end_round', 0)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1189
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,10 10)'), 1, ST_BUFFER_STRATEGY('end_round', -1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1192
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,10 10)'), 1, ST_BUFFER_STRATEGY('end_round', -1000)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1195
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,10 10)'), 1, ST_BUFFER_STRATEGY('join_round', 0)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1198
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,10 10)'), 1, ST_BUFFER_STRATEGY('join_round', -1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1201
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,10 10)'), 1, ST_BUFFER_STRATEGY('join_round', -1000)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1204
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,10 10)'), 1, ST_BUFFER_STRATEGY('join_miter', 0)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1207
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,10 10)'), 1, ST_BUFFER_STRATEGY('join_miter', -1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1210
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,10 10)'), 1, ST_BUFFER_STRATEGY('join_miter', -1000)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1214
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 5,
                           ST_BUFFER_STRATEGY('point_square'), ST_BUFFER_STRATEGY('point_circle', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1218
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POINT(0 0)'), 5,
                           ST_BUFFER_STRATEGY('point_cicle', 10), ST_BUFFER_STRATEGY('point_square')));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1222
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(5 5,10 10)'), 5,
                           ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('end_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1226
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('LINESTRING(5 5,10 10)'), 5,
                           ST_BUFFER_STRATEGY('join_miter', 10), ST_BUFFER_STRATEGY('join_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1230
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((5 5,5 10,10 10,10 5,5 5))'), 5,
                           ST_BUFFER_STRATEGY('join_miter', 10), ST_BUFFER_STRATEGY('join_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1234
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,1 1))'), 5,
                           ST_BUFFER_STRATEGY('end_flat'), ST_BUFFER_STRATEGY('end_round', 10)));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1239
SELECT ST_BUFFER_STRATEGY('end_round', 10, 100);
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1241
SELECT ST_BUFFER_STRATEGY();
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1243
SELECT ST_BUFFER();
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1245
SELECT ST_BUFFER(ST_GEOMFROMTEXT('point(0 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1259
CREATE TABLE t1 (id INT, a VARCHAR(20));
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1260
INSERT INTO t1 VALUES (2, 'point_square');
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1287
SELECT ST_ISVALID(
  ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 0,0 0,0 0)'), 5)
) AS result;
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1291
SELECT ST_ISVALID(
  ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 0,0 0,0 0)'),
  5,
  ST_BUFFER_STRATEGY('point_circle', 20))
) AS result;
--#
-- source: suite/gis/t/spatial_analysis_functions_buffer.test:1297
SELECT ST_ISVALID(
  ST_BUFFER(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 0,0 0,0 0)'),
  5,
  ST_BUFFER_STRATEGY('point_square'))
) AS result;
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:79
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_center)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:81
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_top)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:83
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POINT(2.34 -2.34)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:85
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POINT(1e308 -1e308)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:87
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POINT(-0.0000 0.000001)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:89
SELECT ST_ASTEXT(ST_CENTROID(g)) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:95
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_all_points)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:97
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_bottom_points)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:99
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 0,0 0,0 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:101
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 5,5 5,5 0,0 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:103
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOINT(1 -1,1e308 -1e308,0.0001 0.000)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:105
SELECT ST_ASTEXT(ST_CENTROID(g)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:111
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_top_to_center)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:113
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_line_horizontal)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:115
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('LINESTRING(0 0,-0.00 0,0.0 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:117
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:119
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('LINESTRING(1 -1,1e308 -1e308,0.0001 0.000)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:121
SELECT ST_ASTEXT(ST_CENTROID(g)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:127
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_lines_near_vertical)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:129
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_lines_near_horizontal)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:132
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,-0.00 0),(0.0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:134
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 5,5 5,5 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:136
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTILINESTRING((0 10,10 0),(10 0,0 0),(0 0,10 10))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:138
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTILINESTRING((1 -1,1e308 -1e308,0.0001 0.000),(2 2,4 -9.002))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:140
SELECT ST_ASTEXT(ST_CENTROID(g)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:146
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:148
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:150
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5, 0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:152
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:154
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,-10 0,-10 -10,0 -10, 0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:156
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:158
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:160
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((4 4,4 6,6 6,6 4,4 4),(0 0,0 10,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:162
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((4 4,4 6,6 6,6 4,4 4),(8 8,8 10,10 10,10 8,8 8))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:164
SELECT ST_ASTEXT(ST_CENTROID(g)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:172
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5, 0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:174
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 10,10 0,0 0, 0 10)),((0 0,10 10,10 0, 0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:176
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10, 0 0)),((10 10,10 15,15 15,10 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:178
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((4 4,4 6,6 6,6 4,4 4)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:180
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:182
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:184
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 6,6 6,6 4,4 4),(0 0,0 10,10 10,10 0,0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:186
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 6,6 6,6 4,4 4),(8 8,8 10,10 10,10 8,8 8)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:188
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOLYGON(((10 10,10 0,5 10,10 10)),((0 10,0 20,5 10,0 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:190
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)),'
                                                          '((0 0,0 10,10 10,10 0,0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:193
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)),'
                                                          '((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6, 4 4)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:196
SELECT ST_ASTEXT(ST_CENTROID(g)) FROM gis_geometrycollection WHERE fid=103;
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:202
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_collection_elems)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:204
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_collection_multilinestr)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:208
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:210
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:212
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(10 10),MULTIPOINT(0 0,10 10))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:214
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),MULTIPOINT(0 0,10 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:216
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                'MULTILINESTRING((0 0,0 10,10 10,10 0, 0 0),(10 10,10 15,15 15,10 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:219
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(10 10),'
                                                                'MULTIPOINT(0 0,10 10),'
                                                                'LINESTRING(1 1,2 2,3 3),'
                                                                'MULTILINESTRING((0 0,0 10,10 10,10 0, 0 0),(10 10,10 15,15 15,10 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:224
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0, 0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:226
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0, 0 0)))))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:232
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)),POLYGON((0 0,10 0,10 -10,0 -10,0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:234
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,-10 10,-10 0,0 0)),POLYGON((0 0,0 10,10 10,10 0,0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:238
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                                'MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0)),((10 10,10 15,15 15,15 10,10 10))))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:241
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),POLYGON((0 0,0 10,10 10,10 0,0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:243
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)),GEOMETRYCOLLECTION())')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:245
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                                   'MULTIPOINT(0 0,10 10)),'
                                                                'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                                   'MULTILINESTRING((0 0,0 10,10 10,10 0, 0 0),(10 10,10 15,15 15,10 10))))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:250
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                                   'MULTIPOINT(0 0,10 10)),'
                                                                'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                                   'MULTILINESTRING((0 0,0 10,10 10,10 0, 0 0),(10 10,10 15,15 15,10 10))),'
                                                                'GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                                                   'MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0)),'
                                                                                                '((10 10,10 15,15 15,15 10,10 10)))))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:258
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                                   'MULTIPOINT(0 0,10 10)),'
                                                                'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                                   'MULTILINESTRING((0 0,0 10,10 10,10 0, 0 0),(10 10,10 15,15 15,10 10))),'
                                             'GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:264
SELECT ST_ASTEXT(ST_CENTROID(g)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:271
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_center,-1024)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:274
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_all_points,-1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:276
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_top_to_center,0)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:278
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_lines_near_vertical,2000)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:280
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star,0)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:282
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_elem_vertical,0)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:285
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_of_elems,4294967296)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:288
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT(@star_collection_elems,4294967295000)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:295
SELECT ST_ASTEXT(ST_CENTROID());
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:297
SELECT ST_ASTEXT(ST_CENTROID(NULL));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:300
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POINT()')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:303
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('LINESTRING()')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:306
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON(())')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:309
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOINT()')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:312
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTILINESTRING(())')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:315
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOLYGON((()))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:318
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POINT(a 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:321
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POINT(! 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:324
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POINT('!' 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:327
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POINT(12,34 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:330
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:333
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:336
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:339
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:342
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:345
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:348
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:351
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:354
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:357
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((0 0,5 5))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:360
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((0 0,5 5,10 10))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:363
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,10 10),(0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:366
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,5 5,10 10)),((10 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:369
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,5 5,10 10)),((10 10))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:372
SELECT ST_ASTEXT(ST_CENTROID(0x000000000200000000000000000000000000000000));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:375
SELECT ST_ASTEXT(ST_CENTROID(0x010100000001000000010100000000000000000000));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:378
SELECT ST_ASTEXT(ST_CENTROID(0x010100000002000000000000000000000000000000));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:381
SELECT ST_ASTEXT(ST_CENTROID(0x000000000600000001000000000200000002000000));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:384
SELECT ST_ASTEXT(ST_CENTROID(0x000000000200000001000000050000000000000000));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:387
SELECT ST_ASTEXT(ST_CENTROID(0x010300000002000000010300000002000000050000));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:390
SELECT ST_ASTEXT(ST_CENTROID(0x010400000002000000010100000000000000000000));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:414
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POINT(0 0)', 0)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:417
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POINT(0 0)', 2000)));
--#
-- source: suite/gis/t/spatial_analysis_functions_centroid.test:421
SELECT ST_ASTEXT(ST_CENTROID(ST_GEOMFROMTEXT('POINT(0 0)', 4326)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:79
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_center)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:81
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_top)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:85
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POINT(2.34 -2.34)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:87
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POINT(1e308 -1e308)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:89
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POINT(-0.0000 0.000001)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:91
SELECT ST_ASTEXT(ST_CONVEXHULL(g)) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:97
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_all_points)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:99
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_bottom_points)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:101
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 0,0 0,0 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:103
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 5,5 5,5 0,0 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:105
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOINT(1 -1,1000 -1000,0.0001 0.000)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:113
Select ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOINT(5 0,25 0,15 10,15 25)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:115
SELECT ST_ASTEXT(ST_CONVEXHULL(g)) FROM gis_geometrycollection WHERE fid=108;
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:121
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_top_to_center)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:123
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_line_horizontal)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:125
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('LINESTRING(0 0,-0.00 0,0.0 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:127
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('LINESTRING(0 0,0 5,5 5,5 0,0 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:129
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('LINESTRING(1 -1,1000 -1000,0.0001 0.000)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:131
SELECT ST_ASTEXT(ST_CONVEXHULL(g)) FROM gis_geometrycollection WHERE fid=110;
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:137
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_lines_near_vertical)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:139
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_lines_near_horizontal)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:142
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,-0.00 0),(0.0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:144
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 5,5 5,5 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:146
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTILINESTRING((0 10,10 0),(10 0,0 0),(0 0,10 10))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:148
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTILINESTRING((1 -1,1000 -1000,0.0001 0.000))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:150
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTILINESTRING((4 7,1 0,1 7),(4 9,8 6,9 4))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:152
SELECT ST_ASTEXT(ST_CONVEXHULL(g)) FROM gis_geometrycollection WHERE fid=114;
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:158
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:160
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_elem_vertical)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:162
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5, 0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:164
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((5 2,5 5,2 8,5 2))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:166
Select ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((5 0,15 25,25 0,15 5,5 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:168
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:170
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((10 10,10 0,0 20,0 10,10 10))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:172
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0,-10 0,-10 -10,0 -10, 0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:174
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:176
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:178
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((4 4,4 6,6 6,6 4,4 4),(0 0,0 10,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:180
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((4 4,4 6,6 6,6 4,4 4),(8 8,8 10,10 10,10 8,8 8))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:182
SELECT ST_ASTEXT(ST_CONVEXHULL(g)) FROM gis_geometrycollection WHERE fid=100;
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:190
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5, 0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:192
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 10,10 0,0 0, 0 10)),((0 0,10 10,10 0, 0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:194
Select ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((4 4,4 6,6 6,6 4,4 4)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:196
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10, 0 0)),((10 10,10 15,15 15,10 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:198
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((4 4,4 6,6 6,6 4,4 4)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:200
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:202
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:204
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 6,6 6,6 4,4 4),(0 0,0 10,10 10,10 0,0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:206
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 6,6 6,6 4,4 4),(8 8,8 10,10 10,10 8,8 8)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:208
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((10 10,10 0,5 10,10 10)),((0 10,0 20,5 10,0 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:210
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)),'
                                                            '((0 0,0 10,10 10,10 0,0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:213
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(0 0,0 10,10 10,10 0,0 0)),'
                                                            '((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6, 4 4)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:220
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_collection_elems)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:222
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_collection_multilinestr)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:226
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:228
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:230
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(10 10),MULTIPOINT(0 0,10 10))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:232
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),MULTIPOINT(0 0,10 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:234
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                  'MULTILINESTRING((0 0,0 10,10 10,10 0, 0 0),(10 10,10 15,15 15,10 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:237
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(10 10),'
                                                                  'MULTIPOINT(0 0,10 10),'
                                                                  'LINESTRING(1 1,2 2,3 3),'
                                                                  'MULTILINESTRING((0 0,0 10,10 10,10 0, 0 0),(10 10,10 15,15 15,10 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:242
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0, 0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:244
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0, 0 0)))))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:246
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)),POLYGON((0 0,10 0,10 -10,0 -10,0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:248
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,0 10,10 10,10 0,0 0),LINESTRING(0 0,10 0,10 -10,0 -10,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:250
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                                  'MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0)),((10 10,10 15,15 15,15 10,10 10))))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:253
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),POLYGON((0 0,0 10,10 10,10 0,0 0)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:255
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)),GEOMETRYCOLLECTION())')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:257
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                                     'MULTIPOINT(0 0,10 10)),'
                                                                  'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                                     'MULTILINESTRING((0 0,0 10,10 10,10 0, 0 0),(10 10,10 15,15 15,10 10))))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:262
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                                     'MULTIPOINT(0 0,10 10)),'
                                                                  'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                                     'MULTILINESTRING((0 0,0 10,10 10,10 0, 0 0),(10 10,10 15,15 15,10 10))),'
                                                                  'GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                                                     'MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0)),'
                                                                                                  '((10 10,10 15,15 15,15 10,10 10)))))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:270
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10),'
                                                                                     'MULTIPOINT(0 0,10 10)),'
                                                                  'GEOMETRYCOLLECTION(LINESTRING(1 1,2 2,3 3),'
                                                                                     'MULTILINESTRING((0 0,0 10,10 10,10 0, 0 0),(10 10,10 15,15 15,10 10))),'
                                                                  'GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:276
SELECT ST_ASTEXT(ST_CONVEXHULL(g)) FROM gis_geometrycollection WHERE fid=115;
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:283
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_center,-1024)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:286
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_all_points,-1)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:288
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_top_to_center,0)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:290
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_lines_near_vertical,2000)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:292
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star,0)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:295
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_elem_vertical,4145)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:298
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_of_elems,4294967296)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:301
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT(@star_collection_elems,4294967295000)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:308
SELECT ST_ASTEXT(ST_CONVEXHULL());
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:310
SELECT ST_ASTEXT(ST_CONVEXHULL(NULL));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:313
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POINT()')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:316
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('LINESTRING()')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:319
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON(())')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:322
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOINT()')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:325
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTILINESTRING(())')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:328
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON((()))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:331
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POINT(a 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:334
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POINT(! 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:337
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POINT('!' 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:340
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POINT(12,34 0)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:343
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('LINESTRING(a 0,10 10)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:346
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('LINESTRING(0 0,! 10)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:349
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('LINESTRING('!' 0,10 10)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:352
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('LINESTRING(12,34 0,10 10)')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:355
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((a 0,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:358
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((0 0,! 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:361
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON(('!' 0,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:364
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((12,34 0,10 10,10 0,0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:367
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:370
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((0 0,5 5))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:373
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((0 0,5 5,10 10))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:376
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,10 10),(0 0))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:379
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,5 5,10 10)),((10 10)))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:382
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,5 5,10 10)),((10 10))')));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:385
SELECT ST_ASTEXT(ST_CONVEXHULL(0x000000000200000000000000000000000000000000));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:388
SELECT ST_ASTEXT(ST_CONVEXHULL(0x010100000001000000010100000000000000000000));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:391
SELECT ST_ASTEXT(ST_CONVEXHULL(0x010100000002000000000000000000000000000000));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:394
SELECT ST_ASTEXT(ST_CONVEXHULL(0x000000000600000001000000000200000002000000));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:397
SELECT ST_ASTEXT(ST_CONVEXHULL(0x000000000200000001000000050000000000000000));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:400
SELECT ST_ASTEXT(ST_CONVEXHULL(0x010300000002000000010300000002000000050000));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:403
SELECT ST_ASTEXT(ST_CONVEXHULL(0x010400000002000000010100000000000000000000));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:413
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POINT(0 0)', 0)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:416
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POINT(0 0)', 2000)));
--#
-- source: suite/gis/t/spatial_analysis_functions_convexhull.test:420
SELECT ST_ASTEXT(ST_CONVEXHULL(ST_GEOMFROMTEXT('POINT(0 0)', 4326)));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:113
INSERT INTO gis_geometrycollection VALUES
 (100,ST_GEOMFROMTEXT(@star)),
 (101,ST_GEOMFROMTEXT(@star_elem_vertical)),
 (102,ST_GEOMFROMTEXT(@star_elem_horizontal)),
 (103,ST_GEOMFROMTEXT(@star_of_elems)),
 (104,ST_GEOMFROMTEXT(@star_top)),
 (105,ST_GEOMFROMTEXT(@star_center)),
 (106,ST_GEOMFROMTEXT(@star_bottom_left)),
 (107,ST_GEOMFROMTEXT(@star_bottom_right)),
 (108,ST_GEOMFROMTEXT(@star_bottom_points)),
 (109,ST_GEOMFROMTEXT(@star_all_points)),
 (110,ST_GEOMFROMTEXT(@star_line_horizontal)),
 (111,ST_GEOMFROMTEXT(@star_line_vertical)),
 (112,ST_GEOMFROMTEXT(@star_top_to_center)),
 (113,ST_GEOMFROMTEXT(@star_lines_near_horizontal)),
 (114,ST_GEOMFROMTEXT(@star_lines_near_vertical)),
 (115,ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:134
INSERT INTO gis_geometrycollection VALUES
 (200,ST_GEOMFROMTEXT(@star_1)),
 (201,ST_GEOMFROMTEXT(@star_elem_vertical_1)),
 (202,ST_GEOMFROMTEXT(@star_elem_horizontal_1)),
 (203,ST_GEOMFROMTEXT(@star_of_elems_1)),
 (204,ST_GEOMFROMTEXT(@star_top_1)),
 (205,ST_GEOMFROMTEXT(@star_center_1)),
 (206,ST_GEOMFROMTEXT(@star_bottom_left_1)),
 (207,ST_GEOMFROMTEXT(@star_bottom_right_1)),
 (208,ST_GEOMFROMTEXT(@star_bottom_points_1)),
 (209,ST_GEOMFROMTEXT(@star_all_points_1)),
 (210,ST_GEOMFROMTEXT(@star_line_horizontal_1)),
 (211,ST_GEOMFROMTEXT(@star_line_vertical_1)),
 (212,ST_GEOMFROMTEXT(@star_top_to_center_1)),
 (213,ST_GEOMFROMTEXT(@star_lines_near_horizontal_1)),
 (214,ST_GEOMFROMTEXT(@star_lines_near_vertical_1)),
 (215,ST_GEOMFROMTEXT(@star_collection_elems_1));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:155
INSERT INTO gis_geometrycollection VALUES
 (300,ST_GEOMFROMTEXT(@star_2)),
 (301,ST_GEOMFROMTEXT(@star_elem_vertical_2)),
 (302,ST_GEOMFROMTEXT(@star_elem_horizontal_2)),
 (303,ST_GEOMFROMTEXT(@star_of_elems_2)),
 (304,ST_GEOMFROMTEXT(@star_top_2)),
 (305,ST_GEOMFROMTEXT(@star_center_2)),
 (306,ST_GEOMFROMTEXT(@star_bottom_left_2)),
 (307,ST_GEOMFROMTEXT(@star_bottom_right_2)),
 (308,ST_GEOMFROMTEXT(@star_bottom_points_2)),
 (309,ST_GEOMFROMTEXT(@star_all_points_2)),
 (310,ST_GEOMFROMTEXT(@star_line_horizontal_2)),
 (311,ST_GEOMFROMTEXT(@star_line_vertical_2)),
 (312,ST_GEOMFROMTEXT(@star_top_to_center_2)),
 (313,ST_GEOMFROMTEXT(@star_lines_near_horizontal_2)),
 (314,ST_GEOMFROMTEXT(@star_lines_near_vertical_2)),
 (315,ST_GEOMFROMTEXT(@star_collection_elems_2));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:176
INSERT INTO gis_geometrycollection VALUES
 (400,ST_GEOMFROMTEXT(@star_3)),
 (401,ST_GEOMFROMTEXT(@star_elem_vertical_3)),
 (402,ST_GEOMFROMTEXT(@star_elem_horizontal_3)),
 (403,ST_GEOMFROMTEXT(@star_of_elems_3)),
 (404,ST_GEOMFROMTEXT(@star_top_3)),
 (405,ST_GEOMFROMTEXT(@star_center_3)),
 (406,ST_GEOMFROMTEXT(@star_bottom_left_3)),
 (407,ST_GEOMFROMTEXT(@star_bottom_right_3)),
 (408,ST_GEOMFROMTEXT(@star_bottom_points_3)),
 (409,ST_GEOMFROMTEXT(@star_all_points_3)),
 (410,ST_GEOMFROMTEXT(@star_line_horizontal_3)),
 (411,ST_GEOMFROMTEXT(@star_line_vertical_3)),
 (412,ST_GEOMFROMTEXT(@star_top_to_center_3)),
 (413,ST_GEOMFROMTEXT(@star_lines_near_horizontal_3)),
 (414,ST_GEOMFROMTEXT(@star_lines_near_vertical_3)),
 (415,ST_GEOMFROMTEXT(@star_collection_elems_3));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:195
CREATE TABLE gis_geometrycollection_2 SELECT fid as fid2,g as g2 FROM gis_geometrycollection;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:200
SELECT count(ST_AsText(g) != 'NULL') FROM gis_geometrycollection;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:202
SELECT count(ST_AsText(g2) != 'NULL') FROM gis_geometrycollection_2;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:211
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_center),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:213
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:215
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(-0 0.00)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:217
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(1e154 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:219
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('POINT(-1e154 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:221
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_center)) FROM gis_geometrycollection WHERE fid=105;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:226
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_bottom_left),ST_GEOMFROMTEXT(@star_bottom_points));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:228
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(10 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:230
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(1e154 0)'),ST_GEOMFROMTEXT('MULTIPOINT(1e154 10)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:232
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTIPOINT(-0 0.000,-0.000 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:234
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_bottom_points)) FROM gis_geometrycollection WHERE fid=106;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:239
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_top_to_center));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:241
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('LINESTRING(10 10,10 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:243
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('LINESTRING(10 10,10 0,0.0000 -0.0000)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:245
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_top_to_center)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:250
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_lines_near_vertical));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:252
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((10 10,1 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:255
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(0 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((10 10,10 0),(0.0000 -0.0000))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:257
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(1e77 0)'),ST_GEOMFROMTEXT('MULTILINESTRING((0 0,0 1e154),(0 1e154,1e154 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:259
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_lines_near_vertical)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:264
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:266
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:268
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:270
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(20 20)'),ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:272
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:277
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_of_elems));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:279
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(1 1)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:281
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(15 15)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:283
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(4 4)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:285
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0, 0 0)),'
                                                                              '((3 3,3 7,7 7,7 3, 3 3),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:288
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                                              '((3 3,3 7,7 7,7 3,3 3),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:291
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_of_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:296
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_top),ST_GEOMFROMTEXT(@star_collection_elems));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:298
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(5 5)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:300
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                                     'LINESTRING(1 1,2 2,3 3,4 4,5 5),'
                                                                     'POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:304
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('POINT(5 5)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                                     'POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),'
                                                                     'POLYGON((3 3,3 7,7 7,7 3,3 3),(4 4,4 6,6 6,6 4,4 4)))'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:308
SELECT ST_DISTANCE(g,ST_GEOMFROMTEXT(@star_collection_elems)) FROM gis_geometrycollection WHERE fid=104;
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:313
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_all_points),ST_GEOMFROMTEXT(@star_top));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:315
SELECT ST_DISTANCE(ST_GEOMFROMTEXT(@star_bottom_points),ST_GEOMFROMTEXT(@star_center));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:317
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0)'),ST_GEOMFROMTEXT('POINT(5 0)'));
--#
-- source: suite/gis/t/spatial_analysis_functions_distance.test:319
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0)'),ST_GEOMFROMTEXT('POINT(5 5)'));
