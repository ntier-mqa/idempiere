select
	ZZ_Funding_Policy_ID
from
	adempiere.zz_funding_policy
where
	IsActive = 'Y'
	and now() between StartDate and EndDate
	and ZZ_DocStatus = 'CO'
order by
	StartDate desc,
	EndDate desc,
	ZZ_Funding_Policy_ID desc
limit 1