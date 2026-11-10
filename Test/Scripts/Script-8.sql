update ZZ_Program_Master_Data
set zz_docaction = 'SL',
zz_docstatus = 'DR',
zz_date_submitted = null,
zz_date_approved = null,
zz_snr_mgr_lp_id = null
where documentno = '1000032'


select *
from zz_open_application zoa 
where documentno = '1000009'

select ad_org_id, name from ad_org where ad_org_id >= 1000000