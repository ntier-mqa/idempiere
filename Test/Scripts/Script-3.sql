select *
from ZZ_Application_Form where ZZTotalNumberApplied > 0

select ad_user_id, name, ad_user.ad_client_id , email
from ad_user 
where upper(name) = upper('yogan')

where ad_user.ad_user_id = 1000007

select *
from ZZ_Application_Form
where createdby = 1000002
and zz_application_form.zzprogramtype  is null

select * from zz_program_master_data zpmd 
where zz_program_master_data_id = 1000033