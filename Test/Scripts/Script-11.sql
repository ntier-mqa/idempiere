
select *
from zz_open_application zoa 
where documentno = '1000009'


update ZZ_Program_Master_Data
set zz_docaction = 'SL',
zz_docstatus = 'DR',
zz_date_submitted = null,
ZZ_Snr_Mgr_LP_ID = null,
zz_date_approved = null
where documentno = '1000009'


select password from ad_user au where email = 'smoodley@ntier.co.za'

select name from ad_role ar  where ar.ad_role_id  in (1000029)

select name from ad_org ao  where ad_org_id = 0