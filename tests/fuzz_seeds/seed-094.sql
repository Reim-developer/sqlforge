select  
  subq_0.c1 as c0, 
  sample_0.id as c1
from 
  main.ft_content as sample_0 tablesample bernoulli (1.6) ,
  lateral (select  
        sample_0.id as c0, 
        sample_0.id as c1, 
        sample_1.a as c2
      from 
        main.wr as sample_1 tablesample system (2.4) 
      where (sample_1.a is not NULL) 
        or (EXISTS (
          select  
              sample_1.a as c0, 
              49 as c1, 
              43 as c2, 
              sample_0.c0 as c3, 
              sample_1.a as c4, 
              sample_1.a as c5, 
              sample_1.a as c6, 
              sample_1.b as c7, 
              sample_0.c0 as c8, 
              sample_1.b as c9, 
              (select content from main.ft limit 1 offset 5)
                 as c10, 
              sample_1.a as c11, 
              ref_0.body as c12, 
              18 as c13, 
              ref_0.body as c14, 
              sample_1.a as c15, 
              ref_0.body as c16, 
              ref_0.id as c17, 
              sample_0.id as c18, 
              ref_0.author_id as c19
            from 
              main.posts as ref_0
            where ref_0.author_id is NULL))) as subq_0
where (0) 
  or ((subq_0.c2 is NULL) 
    and (1))
limit 39select  
  subq_0.c1 as c0, 
  sample_0.id as c1
from 
  main.ft_content as sample_0 tablesample bernoulli (1.6) ,
  lateral (select  
        sample_0.id as c0, 
        sample_0.id as c1, 
        sample_1.a as c2
      from 
        main.wr as sample_1 tablesample system (2.4) 
      where (sample_1.a is not NULL) 
        or (EXISTS (
          select  
              sample_1.a as c0, 
              49 as c1, 
              43 as c2, 
              sample_0.c0 as c3, 
              sample_1.a as c4, 
              sample_1.a as c5, 
              sample_1.a as c6, 
              sample_1.b as c7, 
              sample_0.c0 as c8, 
              sample_1.b as c9, 
              (select content from main.ft limit 1 offset 5)
                 as c10, 
              sample_1.a as c11, 
              ref_0.body as c12, 
              18 as c13, 
              ref_0.body as c14, 
              sample_1.a as c15, 
              ref_0.body as c16, 
              ref_0.id as c17, 
              sample_0.id as c18, 
              ref_0.author_id as c19
            from 
              main.posts as ref_0
            where ref_0.author_id is NULL))) as subq_0
where (0) 
  or ((subq_0.c2 is NULL) 
    and (1))
limit 39;
