select  
  subq_0.c2 as c0
from 
  (select  
        ref_0.ts as c0, 
        ref_0.kind as c1, 
        ref_0.n as c2, 
        ref_0.kind as c3, 
        ref_0.kind as c4, 
        ref_0.kind as c5, 
        ref_0.id as c6
      from 
        main.events as ref_0
      where (1) 
        or (0)
      limit 77) as subq_0
where subq_0.c3 is NULL
limit 150select  
  subq_0.c2 as c0
from 
  (select  
        ref_0.ts as c0, 
        ref_0.kind as c1, 
        ref_0.n as c2, 
        ref_0.kind as c3, 
        ref_0.kind as c4, 
        ref_0.kind as c5, 
        ref_0.id as c6
      from 
        main.events as ref_0
      where (1) 
        or (0)
      limit 77) as subq_0
where subq_0.c3 is NULL
limit 150;
