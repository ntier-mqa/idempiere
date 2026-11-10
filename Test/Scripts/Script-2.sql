select zz_docaction
from ZZ_Program_Master_Data

update ZZ_Program_Master_Data
set zz_docaction = 'SL',
zz_docstatus = 'DR'
where documentno = '1000021'

update ZZ_Program_Master_Data
set zz_docaction = 'SL',
zz_docstatus = 'DR',
zz_date_submitted = null
where documentno = '1000016'

select zpmd.documentno,zpmd.created, title,o.ad_org_id, o."name",zpmd.zz_docstatus ,zpmd.zz_docaction 
select zpmd.*
from zz_program_master_data zpmd 
join ad_org o on zpmd.ad_org_id  = o.ad_org_id
order by zpmd.documentno 

select *
from ad_note an 
where an.ad_user_id in (select u.ad_user_id from ad_user u where Upper(u.name) = upper('martin'))


update ZZ_Program_Master_Data
set zz_docaction = 'SL',
zz_docstatus = 'DR',
zz_date_submitted = null
where ad_org_id = 1000016

create table t_c_projects12092025 as
select *
from c_project cp 
where ad_client_id = 1000000

where cp.c_project_id  = 1000028

select name from ad_org where ad_org_id = 1000013

update c_project
set ad_org_id = 1000002
where ad_org_id != 1000002
and ad_client_id = 1000000




