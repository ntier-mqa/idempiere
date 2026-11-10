create table t_zz_learnerships_261125 as
select * from ZZ_Learnerships

update ZZ_Learnerships
set ad_org_id = 0
where ad_org_id <> 0


create table t_zz_program_gen_rules as
select *
from zz_program_gen_rules

update zz_program_gen_rules
set ad_org_id = 0
where ad_org_id <> 0


