select  
  case when (1) 
      or (subq_1.c0 is NULL) then subq_2.c0 else subq_1.c4 end
     as c0, 
  subq_1.c5 as c1, 
  subq_1.c6 as c2, 
  subq_2.c0 as c3, 
  subq_2.c0 as c4, 
  subq_1.c1 as c5
from 
  (select  
        ref_0.c as c0, 
        subq_0.c2 as c1, 
        subq_0.c0 as c2, 
        sample_0.id as c3, 
        sample_0.pid as c4, 
        sample_1.pgno as c5, 
        ref_0.a as c6
      from 
        main.t as ref_0
            left join main.fk_child as sample_0 tablesample system (1.7) 
            on (ref_0.a is not NULL)
          inner join main.ft_idx as sample_1 tablesample system (3.8) 
          on (0),
        lateral (select  
              ref_0.c as c0, 
              sample_0.pid as c1, 
              ref_0.d as c2
            from 
              main.ft_docsize as sample_2 tablesample bernoulli (6.2) 
                inner join main.people as ref_1
                  inner join main.ft_idx as sample_3 tablesample system (3.5) 
                  on (1)
                on (sample_2.id is not NULL)
            where ((1) 
                and (1)) 
              and (((1) 
                  or (ref_0.a is not NULL)) 
                or (sample_1.pgno is NULL))
            limit 83) as subq_0
      where (1) 
        and (EXISTS (
          select  
              ref_0.b as c0, 
              ref_2.name as c1, 
              subq_0.c0 as c2, 
              ref_0.c as c3, 
              sample_0.pid as c4, 
              sample_0.pid as c5, 
              ref_2.name as c6, 
              ref_2.salary as c7, 
              (select a from main.strict_t limit 1 offset 77)
                 as c8, 
              sample_0.pid as c9, 
              ref_2.name as c10, 
              ref_0.d as c11, 
              sample_1.segid as c12, 
              (select y from main.u limit 1 offset 2)
                 as c13, 
              ref_0.d as c14, 
              (select pid from main.fk_child limit 1 offset 88)
                 as c15, 
              subq_0.c2 as c16
            from 
              main.people as ref_2
            where ref_0.b is not NULL
            limit 144))
      limit 58) as subq_1,
  lateral (select  
        sample_4.pid as c0
      from 
        main.fk_child as sample_4 tablesample system (2.8) 
          inner join main.t as ref_3
          on (((((((1) 
                        and ((subq_1.c4 is not NULL) 
                          and (((0) 
                              and ((1) 
                                or (0))) 
                            or (subq_1.c5 is NULL)))) 
                      and (1)) 
                    and (sample_4.id is NULL)) 
                  and (1)) 
                and (0)) 
              or (0))
      where 0
      limit 148) as subq_2
where (EXISTS (
    select  
        subq_1.c1 as c0, 
        subq_2.c0 as c1, 
        sample_5.content as c2, 
        subq_2.c0 as c3, 
        subq_1.c5 as c4, 
        subq_2.c0 as c5, 
        subq_2.c0 as c6, 
        subq_1.c3 as c7, 
        subq_2.c0 as c8, 
        subq_2.c0 as c9
      from 
        main.ft as sample_5 tablesample system (9.5) 
      where sample_5.content is not NULL
      limit 63)) 
  or (subq_2.c0 is NULL)
limit 169select  
  case when (1) 
      or (subq_1.c0 is NULL) then subq_2.c0 else subq_1.c4 end
     as c0, 
  subq_1.c5 as c1, 
  subq_1.c6 as c2, 
  subq_2.c0 as c3, 
  subq_2.c0 as c4, 
  subq_1.c1 as c5
from 
  (select  
        ref_0.c as c0, 
        subq_0.c2 as c1, 
        subq_0.c0 as c2, 
        sample_0.id as c3, 
        sample_0.pid as c4, 
        sample_1.pgno as c5, 
        ref_0.a as c6
      from 
        main.t as ref_0
            left join main.fk_child as sample_0 tablesample system (1.7) 
            on (ref_0.a is not NULL)
          inner join main.ft_idx as sample_1 tablesample system (3.8) 
          on (0),
        lateral (select  
              ref_0.c as c0, 
              sample_0.pid as c1, 
              ref_0.d as c2
            from 
              main.ft_docsize as sample_2 tablesample bernoulli (6.2) 
                inner join main.people as ref_1
                  inner join main.ft_idx as sample_3 tablesample system (3.5) 
                  on (1)
                on (sample_2.id is not NULL)
            where ((1) 
                and (1)) 
              and (((1) 
                  or (ref_0.a is not NULL)) 
                or (sample_1.pgno is NULL))
            limit 83) as subq_0
      where (1) 
        and (EXISTS (
          select  
              ref_0.b as c0, 
              ref_2.name as c1, 
              subq_0.c0 as c2, 
              ref_0.c as c3, 
              sample_0.pid as c4, 
              sample_0.pid as c5, 
              ref_2.name as c6, 
              ref_2.salary as c7, 
              (select a from main.strict_t limit 1 offset 77)
                 as c8, 
              sample_0.pid as c9, 
              ref_2.name as c10, 
              ref_0.d as c11, 
              sample_1.segid as c12, 
              (select y from main.u limit 1 offset 2)
                 as c13, 
              ref_0.d as c14, 
              (select pid from main.fk_child limit 1 offset 88)
                 as c15, 
              subq_0.c2 as c16
            from 
              main.people as ref_2
            where ref_0.b is not NULL
            limit 144))
      limit 58) as subq_1,
  lateral (select  
        sample_4.pid as c0
      from 
        main.fk_child as sample_4 tablesample system (2.8) 
          inner join main.t as ref_3
          on (((((((1) 
                        and ((subq_1.c4 is not NULL) 
                          and (((0) 
                              and ((1) 
                                or (0))) 
                            or (subq_1.c5 is NULL)))) 
                      and (1)) 
                    and (sample_4.id is NULL)) 
                  and (1)) 
                and (0)) 
              or (0))
      where 0
      limit 148) as subq_2
where (EXISTS (
    select  
        subq_1.c1 as c0, 
        subq_2.c0 as c1, 
        sample_5.content as c2, 
        subq_2.c0 as c3, 
        subq_1.c5 as c4, 
        subq_2.c0 as c5, 
        subq_2.c0 as c6, 
        subq_1.c3 as c7, 
        subq_2.c0 as c8, 
        subq_2.c0 as c9
      from 
        main.ft as sample_5 tablesample system (9.5) 
      where sample_5.content is not NULL
      limit 63)) 
  or (subq_2.c0 is NULL)
limit 169;
