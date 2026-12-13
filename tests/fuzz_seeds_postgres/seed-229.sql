EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t3.c, t5.f1 FROM prt4 t1 JOIN prt3 t2 ON t1.a = t2.a
  JOIN prt1 t3 ON t2.a = t3.a, int4_tbl t5
  WHERE t1.c = COALESCE(t3.c, t5.f1::text) AND t3.b = 0 ORDER BY t1.a, t5.f1;
