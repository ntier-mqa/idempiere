
select (select
	SUM(acctBalance(Account_ID, AmtAcctDr, AmtAcctCr))
from
	Fact_Acct fa
where
	TRUNC(DateAcct) between TO_TIMESTAMP('2025-02-01',
	'YYYY-MM-DD') and TO_TIMESTAMP('2025-03-31',
	'YYYY-MM-DD')
	and ( Account_ID = 1000373
		or Account_ID = 1000245 )
	and C_AcctSchema_ID = 1000000
	and PostingType = 'A'), 
	(
	select
		SUM(acctBalance(Account_ID, AmtAcctDr, AmtAcctCr))
	from
		Fact_Acct fa
	where
		TRUNC(DateAcct) between TO_TIMESTAMP('2025-02-01',
		'YYYY-MM-DD') and TO_TIMESTAMP('2025-03-31',
		'YYYY-MM-DD')
		and ( Account_ID = 1000373
			or Account_ID = 1000245 )
		and C_AcctSchema_ID = 1000000
		and PostingType = 'A'),
	(
	select
		SUM(acctBalance(Account_ID, AmtAcctDr, AmtAcctCr))
	from
		Fact_Acct fa
	where
		TRUNC(DateAcct) between TO_TIMESTAMP('2025-03-01',
		'YYYY-MM-DD') and TO_TIMESTAMP('2025-03-31',
		'YYYY-MM-DD')
			and ( Account_ID = 1000373
				or Account_ID = 1000245 )
			and C_AcctSchema_ID = 1000000
			and PostingType = 'B'),
	 (
	select
		SUM(acctBalance(Account_ID, AmtAcctDr, AmtAcctCr))
	from
		Fact_Acct fa
	where
		TRUNC(DateAcct) between TO_TIMESTAMP('2025-03-01',
		'YYYY-MM-DD') and TO_TIMESTAMP('2025-03-31',
		'YYYY-MM-DD')
			and ( Account_ID = 1000373
				or Account_ID = 1000245 )
			and C_AcctSchema_ID = 1000000
			and PostingType = 'A'),
	(
	select
		SUM(acctBalance(Account_ID, AmtAcctDr, AmtAcctCr))
	from
		Fact_Acct fa
	where
		TRUNC(DateAcct) between TO_TIMESTAMP('2025-03-01',
		'YYYY-MM-DD') and TO_TIMESTAMP('2025-03-31',
		'YYYY-MM-DD')
			and ( Account_ID = 1000373
				or Account_ID = 1000245 )
			and C_AcctSchema_ID = 1000000
			and PostingType = 'B'),
	(
	select
		SUM(acctBalance(Account_ID, AmtAcctDr, AmtAcctCr))
	from
		Fact_Acct fa
	where
		TRUNC(DateAcct) between TO_TIMESTAMP('2024-04-01',
		'YYYY-MM-DD') and TO_TIMESTAMP('2025-02-28',
		'YYYY-MM-DD')
			and ( Account_ID = 1000373
				or Account_ID = 1000245 )
			and C_AcctSchema_ID = 1000000
			and PostingType = 'A')
			
			
			
			
from 
where
	AD_PInstance_ID = 1012355
	and PA_ReportLine_ID = 1000002
	and ABS(LevelNo)<2
	
	
	select *
	from T_Report
	where AD_PInstance_ID = 1012355
	and PA_ReportLine_ID = 1000002
	
	select 100 / 10000
	
	
	
	
	
	
	
	