select  
  cast(nullif(ref_0.meta,
    ref_0.meta) as JSON) as c0, 
  ref_0.id as c1, 
  ref_0.balance as c2, 
  case when (select name from main.v_users limit 1 offset 4)
         is NULL then ref_0.owner else ref_0.owner end
     as c3, 
  ref_0.balance as c4, 
  ref_0.owner as c5, 
  ref_0.owner as c6, 
  (select b from main.strict_t limit 1 offset 48)
     as c7
from 
  main.accounts as ref_0
where 0
limit 83select  
  cast(nullif(ref_0.meta,
    ref_0.meta) as JSON) as c0, 
  ref_0.id as c1, 
  ref_0.balance as c2, 
  case when (select name from main.v_users limit 1 offset 4)
         is NULL then ref_0.owner else ref_0.owner end
     as c3, 
  ref_0.balance as c4, 
  ref_0.owner as c5, 
  ref_0.owner as c6, 
  (select b from main.strict_t limit 1 offset 48)
     as c7
from 
  main.accounts as ref_0
where 0
limit 83;
