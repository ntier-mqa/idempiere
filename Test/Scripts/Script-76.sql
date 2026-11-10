update zz_monthly_levy_files zmlf 
set c_invoicebatchline_id = null
where c_invoicebatchline_id is not null

update c_charge cc 
set ad_org_id = 0
where cc.ad_org_id <> 0
and cc.ad_client_id = 1000000

create table t_c_charge as
select * from c_charge