select
	ZZ_WSP_ATR_Report_ID
from
	ZZ_WSP_ATR_Report
where
	ZZ_WSP_ATR_Submitted_ID =1000047
	and ZZ_ConsolidatedSubmission = 'Y'
	and ZZ_Only_Sub_Levy_Orgs = 'N'
	and isActive = 'Y'
order by
	Created desc,
	ZZ_WSP_ATR_Report_ID desc fetch first 1 rows only