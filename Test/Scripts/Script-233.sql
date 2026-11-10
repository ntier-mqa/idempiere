update zz_wsp_atr_submitted zwas 
set zz_docstatus = 'DR'
where documentno = '1019703'

where zwas.documentno  = 'L950779175'

select *
from zz_wsp_atr_submitted zwas 
where documentno  like 'L95%'

select password,email,ad_client_id 
from ad_user
where email = 'ynaidoo@ntier.co.za'