select  
  subq_0.c3 as c0, 
  case when subq_0.c6 is not NULL then subq_0.c3 else subq_0.c3 end
     as c1, 
  subq_0.c3 as c2
from 
  (select  
        (select content from main.ft limit 1 offset 6)
           as c0, 
        ref_0.id as c1, 
        ref_0.name as c2, 
        ref_0.id as c3, 
        ref_0.id as c4, 
        ref_0.id as c5, 
        ref_0.name as c6, 
        (select a from main.wr limit 1 offset 2)
           as c7
      from 
        main.v_users as ref_0
      where ref_0.id is NULL) as subq_0
where subq_0.c5 is NULL
limit 108select  
  subq_0.c3 as c0, 
  case when subq_0.c6 is not NULL then subq_0.c3 else subq_0.c3 end
     as c1, 
  subq_0.c3 as c2
from 
  (select  
        (select content from main.ft limit 1 offset 6)
           as c0, 
        ref_0.id as c1, 
        ref_0.name as c2, 
        ref_0.id as c3, 
        ref_0.id as c4, 
        ref_0.id as c5, 
        ref_0.name as c6, 
        (select a from main.wr limit 1 offset 2)
           as c7
      from 
        main.v_users as ref_0
      where ref_0.id is NULL) as subq_0
where subq_0.c5 is NULL
limit 108;
