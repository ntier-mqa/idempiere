select
	COUNT(1)
from
	ZZ_Open_Application oa
where
	oa.IsActive = 'Y'
	and oa.C_Year_ID = 1000003
	and oa.ZZ_Open_Application_ID <>1000016
	and (',' || coalesce(oa.ZZ_Programs,
	'') || ',') like '%,1000016,%'
	and oa.StartDate <= to_date('31122025','ddmmyyyy')
	and oa.EndDate >= to_date('21122025','ddmmyyyy')