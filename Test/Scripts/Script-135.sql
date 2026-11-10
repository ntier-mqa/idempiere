select * from ZZ_WSP_ATR_Submitted

zz_wsp_atr_status

select
	s.ZZ_WSP_ATR_Submitted_ID,
	s.SubmittedDate,
	v.orgname,
	s.ZZ_WSP_ATR_Status
from
	ZZ_WSP_ATR_Submitted s
left join adempiere.zzsdforganisation_v v on
	v.zzsdforganisation_v_id = s.ZZSDFOrganisation_ID
where
	v.ad_user_id = 1000003
	--and s.zz_wsp_atr_status in ('IM''UP')
order by
	s.ZZ_WSP_ATR_Submitted_ID desc
	
	
delete from	ZZ_WSP_ATR_Non_Employees_Training where ZZ_WSP_ATR_Submitted_ID=1000004