select * from zz_wsp_atr_submitted 
where zzsdforganisation_id = 1000936 and zz_finyear_id = 1000003



SELECT * FROM ZZ_WSP_ATR_Biodata_Detail 
where zz_wsp_atr_submitted_id = 1005630

SELECT COUNT(*)                                         AS total_rows,
       COUNT(c.Total_Training_Cost)                     AS rows_with_value,
       COUNT(*) - COUNT(c.Total_Training_Cost)          AS rows_null,
       COALESCE(SUM(c.Total_Training_Cost), 0)          AS db_sum
  FROM ZZ_WSP_ATR_ATR_Detail c
  JOIN ZZ_WSP_ATR_Submitted s   ON s.ZZ_WSP_ATR_Submitted_ID = c.ZZ_WSP_ATR_Submitted_ID
  JOIN ZZSdfOrganisation    org ON org.ZZSdfOrganisation_ID  = s.ZZSdfOrganisation_ID
  JOIN C_BPartner            bp ON bp.C_BPartner_ID           = org.C_BPartner_ID
 WHERE bp.Value = 'L010712109';

SELECT ColumnName, AD_Reference_ID, AD_Reference_Value_ID, FieldLength
  FROM AD_Column
 WHERE ColumnName = 'Total_Training_Cost';

select name from ad_reference where ad_reference_id  = 12