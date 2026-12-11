select  
  subq_0.c6 as c0, 
  59 as c1, 
  cast(nullif(subq_0.c9,
    subq_0.c9) as INTEGER) as c2, 
  44 as c3, 
  subq_0.c3 as c4
from 
  (select  
        ref_0.y as c0, 
        ref_0.y as c1, 
        case when 0 then ref_0.x else ref_0.x end
           as c2, 
        ref_0.x as c3, 
        ref_0.x as c4, 
        ref_0.y as c5, 
        ref_0.y as c6, 
        ref_0.x as c7, 
        ref_0.x as c8, 
        ref_0.x as c9, 
        ref_0.x as c10, 
        ref_0.x as c11, 
        ref_0.y as c12, 
        ref_0.x as c13, 
        ref_0.x as c14, 
        ref_0.y as c15
      from 
        main.u as ref_0
      where ((EXISTS (
            select  
                ref_1.a as c0
              from 
                main.t as ref_1
              where (ref_0.x is not NULL) 
                and (ref_0.y is not NULL)
              limit 81)) 
          and (ref_0.x is not NULL)) 
        and (0)) as subq_0
where 0select  
  subq_0.c6 as c0, 
  59 as c1, 
  cast(nullif(subq_0.c9,
    subq_0.c9) as INTEGER) as c2, 
  44 as c3, 
  subq_0.c3 as c4
from 
  (select  
        ref_0.y as c0, 
        ref_0.y as c1, 
        case when 0 then ref_0.x else ref_0.x end
           as c2, 
        ref_0.x as c3, 
        ref_0.x as c4, 
        ref_0.y as c5, 
        ref_0.y as c6, 
        ref_0.x as c7, 
        ref_0.x as c8, 
        ref_0.x as c9, 
        ref_0.x as c10, 
        ref_0.x as c11, 
        ref_0.y as c12, 
        ref_0.x as c13, 
        ref_0.x as c14, 
        ref_0.y as c15
      from 
        main.u as ref_0
      where ((EXISTS (
            select  
                ref_1.a as c0
              from 
                main.t as ref_1
              where (ref_0.x is not NULL) 
                and (ref_0.y is not NULL)
              limit 81)) 
          and (ref_0.x is not NULL)) 
        and (0)) as subq_0
where 0;
