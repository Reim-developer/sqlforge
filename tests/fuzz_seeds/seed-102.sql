select  
  sample_0.a as c0, 
  sample_0.a as c1, 
  sample_5.id as c2, 
  sample_0.c as c3, 
  subq_1.c1 as c4
from 
  main.gen as sample_0 tablesample bernoulli (1.4) 
        inner join main.accounts as sample_1 tablesample bernoulli (3) 
              inner join main.u as sample_2 tablesample system (8.8) 
              on (((sample_1.id is NULL) 
                    and (1)) 
                  or ((0) 
                    or ((EXISTS (
                        select  
                            sample_3.note as c0, 
                            44 as c1, 
                            sample_1.balance as c2, 
                            subq_0.c0 as c3, 
                            subq_0.c0 as c4, 
                            sample_2.x as c5, 
                            subq_0.c0 as c6, 
                            subq_0.c0 as c7, 
                            sample_2.y as c8, 
                            subq_0.c0 as c9, 
                            sample_1.balance as c10, 
                            sample_1.owner as c11
                          from 
                            main.fk_child as sample_3 tablesample system (4.1) ,
                            lateral (select  
                                  sample_1.meta as c0
                                from 
                                  main.gen as sample_4 tablesample system (3.1) 
                                where (select id from main.ft_content limit 1 offset 5)
                                     is not NULL) as subq_0
                          where 0
                          limit 154)) 
                      and (0))))
            inner join main.events as sample_5 tablesample system (5.4) 
            on (sample_5.n is not NULL)
          inner join main.gen as sample_6 tablesample system (8.3) 
          on (sample_1.owner is not NULL)
        on (EXISTS (
            select  
                sample_6.c as c0
              from 
                main.events as sample_7 tablesample bernoulli (6.7) 
              where (sample_1.balance is not NULL) 
                and (sample_2.y is not NULL)))
      inner join main.wr as sample_8 tablesample bernoulli (1.8) 
      on (sample_1.id = sample_8.b )
    right join main.kv as ref_0
        right join main.people as sample_9 tablesample system (2.1) 
        on (((0) 
              and (1)) 
            or ((((((1) 
                      or (1)) 
                    or (((((0) 
                            and (((select v from main.kv limit 1 offset 6)
                                   is NULL) 
                              or ((0) 
                                or (0)))) 
                          or (0)) 
                        or (66 is NULL)) 
                      or ((1) 
                        or (1)))) 
                  or (((1) 
                      and (sample_9.id is not NULL)) 
                    and (EXISTS (
                      select  
                          sample_9.id as c0, 
                          sample_9.name as c1, 
                          21 as c2
                        from 
                          main.gen as sample_10 tablesample system (3.2) 
                        where (sample_9.age is not NULL) 
                          or (0)
                        limit 41)))) 
                and ((ref_0.v is NULL) 
                  or ((1) 
                    or (0)))) 
              or (ref_0.k is not NULL)))
      left join (select  
            sample_11.id as c0, 
            sample_11.c0 as c1, 
            sample_11.c0 as c2
          from 
            main.ft_content as sample_11 tablesample bernoulli (6.4) 
          where sample_11.c0 is NULL
          limit 86) as subq_1
      on (sample_9.age = subq_1.c0 )
    on (0)
where sample_1.balance is NULL
limit 55select  
  sample_0.a as c0, 
  sample_0.a as c1, 
  sample_5.id as c2, 
  sample_0.c as c3, 
  subq_1.c1 as c4
from 
  main.gen as sample_0 tablesample bernoulli (1.4) 
        inner join main.accounts as sample_1 tablesample bernoulli (3) 
              inner join main.u as sample_2 tablesample system (8.8) 
              on (((sample_1.id is NULL) 
                    and (1)) 
                  or ((0) 
                    or ((EXISTS (
                        select  
                            sample_3.note as c0, 
                            44 as c1, 
                            sample_1.balance as c2, 
                            subq_0.c0 as c3, 
                            subq_0.c0 as c4, 
                            sample_2.x as c5, 
                            subq_0.c0 as c6, 
                            subq_0.c0 as c7, 
                            sample_2.y as c8, 
                            subq_0.c0 as c9, 
                            sample_1.balance as c10, 
                            sample_1.owner as c11
                          from 
                            main.fk_child as sample_3 tablesample system (4.1) ,
                            lateral (select  
                                  sample_1.meta as c0
                                from 
                                  main.gen as sample_4 tablesample system (3.1) 
                                where (select id from main.ft_content limit 1 offset 5)
                                     is not NULL) as subq_0
                          where 0
                          limit 154)) 
                      and (0))))
            inner join main.events as sample_5 tablesample system (5.4) 
            on (sample_5.n is not NULL)
          inner join main.gen as sample_6 tablesample system (8.3) 
          on (sample_1.owner is not NULL)
        on (EXISTS (
            select  
                sample_6.c as c0
              from 
                main.events as sample_7 tablesample bernoulli (6.7) 
              where (sample_1.balance is not NULL) 
                and (sample_2.y is not NULL)))
      inner join main.wr as sample_8 tablesample bernoulli (1.8) 
      on (sample_1.id = sample_8.b )
    right join main.kv as ref_0
        right join main.people as sample_9 tablesample system (2.1) 
        on (((0) 
              and (1)) 
            or ((((((1) 
                      or (1)) 
                    or (((((0) 
                            and (((select v from main.kv limit 1 offset 6)
                                   is NULL) 
                              or ((0) 
                                or (0)))) 
                          or (0)) 
                        or (66 is NULL)) 
                      or ((1) 
                        or (1)))) 
                  or (((1) 
                      and (sample_9.id is not NULL)) 
                    and (EXISTS (
                      select  
                          sample_9.id as c0, 
                          sample_9.name as c1, 
                          21 as c2
                        from 
                          main.gen as sample_10 tablesample system (3.2) 
                        where (sample_9.age is not NULL) 
                          or (0)
                        limit 41)))) 
                and ((ref_0.v is NULL) 
                  or ((1) 
                    or (0)))) 
              or (ref_0.k is not NULL)))
      left join (select  
            sample_11.id as c0, 
            sample_11.c0 as c1, 
            sample_11.c0 as c2
          from 
            main.ft_content as sample_11 tablesample bernoulli (6.4) 
          where sample_11.c0 is NULL
          limit 86) as subq_1
      on (sample_9.age = subq_1.c0 )
    on (0)
where sample_1.balance is NULL
limit 55;
