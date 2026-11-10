SELECT * FROM ZZ_Monthly_Levy_Files where zz_scheme_year_adjust is null

SELECT name FROM AD_Role WHERE AD_Role_UU in ('d6fee49e-6681-4b9f-b6be-ab547514b68d' ,'63a71ba5-f054-4aa6-95c0-74271b584175')

SELECT name FROM AD_Role WHERE AD_Role_UU = '092f5ce6-1c9f-4990-a470-a3a07525aa98'

create table t_zz_program_trade as
select * 
from zz_program_trade

update zz_program_trade zpt 
set ad_org_id = 0
where ad_org_id > 0

select *
from zz_program_trade
where ad_org_id  > 0

where zz_program_trade_id = 1000049

select name
from ad_org
where ad_org_id = 1000013