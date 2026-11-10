
SELECT * FROM AD_PInstance WHERE AD_process_id = 1000136


 delete from AD_PInstance WHERE AD_process_id = 1000136
  delete from AD_PInstance WHERE AD_printformat_id = 1000050 
  delete from AD_PInstance WHERE AD_printformat_id = 1000098
  
  select ad_process_id, name from ad_process 
  where AD_PrintFormat_ID=1000050 
  
delete FROM AD_PrintFormat WHERE AD_PrintFormat_ID=1000050


SELECT * FROM AD_PrintFormatItem WHERE AD_PrintFormatItem_ID=50607

select 

SELECT ap.name, i.*
FROM AD_PrintFormatItem i 
join ad_printformat ap on i.ad_printformat_id = ap.ad_printformat_id 
where i.printformattype  <> 'F'

drop view a_depreciation_exp_v 

select ad_table_id
from ad_table t
where t.tablename = 'A_Depreciation_Entry'

select * from A_Depreciation_Exp_v

CREATE OR REPLACE VIEW A_Depreciation_Exp_v AS
select
	de.A_Depreciation_Exp_ID as A_Depreciation_Exp_v_ID, 
    de.A_Depreciation_Exp_ID,
    de.A_Depreciation_Exp_UU,
    de.AD_Client_ID,
    de.AD_Org_ID,
    de.IsActive,
    de.Created,
    de.CreatedBy,
    de.Updated,
    de.UpdatedBy,
    de.A_Asset_ID,
    a.A_Asset_Group_ID,
    de.A_Asset_Addition_ID,
    de.A_Asset_Disposed_ID,
    de.A_Depreciation_Entry_ID,
    de.C_AcctSchema_ID,
    de.A_Period,
    de.DateAcct,
    de.PostingType,
    de.A_Entry_Type,
    de.Description,
    de.Help,
    de.DR_Account_ID,
    de.CR_Account_ID,
    de.A_Account_Number_Acct,
    de.A_Asset_Cost,
    de.A_Asset_Cost_Delta,
    de.A_Accumulated_Depr,
    de.A_Accumulated_Depr_Delta,
    de.A_Accumulated_Depr_F,
    de.A_Accumulated_Depr_F_Delta,
    de.A_Asset_Remaining,
    de.A_Asset_Remaining_F,
    de.Expense,
    de.Expense_F,
    de.UseLifeMonths,
    de.UseLifeMonths_F,
    de.IsDepreciated,
    de.Processed,
    de.Processing, 
   (fa.amtacctdr - fa.amtacctcr) as Gl_Amt,
    de.C_period_ID
FROM A_Depreciation_Exp de
JOIN A_Asset a ON a.A_Asset_ID = de.A_Asset_ID
--left outer join c_elementvalue ce on de.DR_Account_ID = ce.C_Elementvalue_ID
left outer join c_validcombination cv on de.DR_Account_ID = cv.c_validcombination_id
left outer join Fact_Acct fa on cv.account_id = fa.account_id and fa.ad_table_id = 53121 and fa.line_id  = de.a_depreciation_exp_id 

select fa.*
from fact_acct fa 
join c_elementvalue ce  on fa.account_id = ce.c_elementvalue_id 
where ce.value like ('4170')

select * from A_Depreciation_Exp where a_depreciation_exp_id = 1000060
1000287

select * from c_validcombination cv where cv.c_validcombination_id  = 1000108

