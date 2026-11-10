select * 
from ad_message am 
where am.ad_message_uu = '93bf539c-ca01-40d0-ab6c-a4c6eb86b906'


select
	*
from
	ZZ_Open_Application oa
where
	oa.IsActive = 'Y'
	and oa.C_Year_ID = 1000003
	and oa.ZZ_Open_Application_ID <> 1000023
	and (',' || coalesce(oa.ZZ_Programs,
	'') || ',') like '%,1000015,%'
	and oa.StartDate <= to_date('2026-01-31','yyyy-mm-dd')
	and oa.EndDate >= to_Date('2025-12-01','yyyy-mm-dd')