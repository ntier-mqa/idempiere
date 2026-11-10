SELECT * 
FROM R_MailText WHERE R_MailText_UU = '1d732262-1ade-41b1-bf4f-20d4b5609c35'


select u.name , u.email ,ar.name , u.*
from ad_user u
join ad_user_roles aur  on u.ad_user_id = aur.ad_user_id 
join ad_role ar on aur.ad_role_id = ar.ad_role_id 
where u.email = 'superuser@idempiere.com'



SELECT u.ad_user_id, u.name, u.email 
FROM adempiere.zzsdforganisation orglink
JOIN adempiere.zzsdf sdf ON orglink.zzsdf_id = sdf.zzsdf_id
JOIN adempiere.ad_user u ON sdf.ad_user_id = u.ad_user_id
group by u.ad_user_id , u.name, u.email

select p.name, u.name, ap.created ,ap.record_id 
from ad_pinstance ap 
join ad_user u on ap.createdby = u.ad_user_id 
join ad_process p on ap.ad_process_id  = p.ad_process_id 
where ap.created > current_date - 1
order by  ap.created desc

select zwas.zz_docaction , zwas.zz_docstatus 
from zz_wsp_atr_submitted zwas 
where documentno = '1000078'

select name, password
from ad_user au 
where au.email = 'slindileluthuli@ymail.com'






