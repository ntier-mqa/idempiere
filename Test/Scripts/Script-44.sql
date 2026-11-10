select cb.value
from zz_levy_paying zlp 
join c_bpartner cb  on zlp.c_bpartner_id  = cb.c_bpartner_id
where zlp.c_year_id = 1000000

select * from c_year where ad_client_id = 1000000