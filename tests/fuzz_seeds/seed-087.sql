select  
  subq_0.c6 as c0, 
  subq_0.c8 as c1
from 
  (select  
        ref_0.id as c0, 
        ref_0.balance as c1, 
        ref_0.owner as c2, 
        10 as c3, 
        (select id from main.posts limit 1 offset 3)
           as c4, 
        (select v from main.kv limit 1 offset 3)
           as c5, 
        ref_0.balance as c6, 
        ref_0.balance as c7, 
        ref_0.meta as c8
      from 
        main.accounts as ref_0
      where ref_0.meta is NULL
      limit 145) as subq_0
where (1) 
  or (subq_0.c7 is NULL)
limit 67select  
  subq_0.c6 as c0, 
  subq_0.c8 as c1
from 
  (select  
        ref_0.id as c0, 
        ref_0.balance as c1, 
        ref_0.owner as c2, 
        10 as c3, 
        (select id from main.posts limit 1 offset 3)
           as c4, 
        (select v from main.kv limit 1 offset 3)
           as c5, 
        ref_0.balance as c6, 
        ref_0.balance as c7, 
        ref_0.meta as c8
      from 
        main.accounts as ref_0
      where ref_0.meta is NULL
      limit 145) as subq_0
where (1) 
  or (subq_0.c7 is NULL)
limit 67;
