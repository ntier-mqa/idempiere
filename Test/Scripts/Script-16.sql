select *
from AD_Reference_Value
where AD_Reference_Value_ID = 306

select *
from ad_reference ar 
where ar.ad_reference_id  = 306
and
AD_Reference.ValidationType in ('T','L')


select * from c_charge cc  where ad_client_id = 1000000


SELECT C_Charge_ID FROM C_Charge WHERE (UPPER(Name)=UPPER('charge1') ) AND IsActive='Y'