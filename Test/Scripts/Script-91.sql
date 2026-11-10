truncate ZZ_WSP_ATR_ATR_Detail cascade;

truncate ZZ_WSP_ATR_Biodata_Detail cascade;

select * from ZZ_WSP_ATR_Biodata_Detail;

delete from  ZZ_WSP_Employees;

select * from  ZZ_WSP_ATR_Biodata_Detail
 where ZZ_WSP_ATR_Biodata_Detail_ID=1031362
 
 select * from ZZ_Qualification_Type_Details_ref
 
 
 update ZZ_WSPlearningProgramme
 set ZZ_WSPlearningProgramme_ID = id + 1000000
 
 update ZZ_WSPlearningProgramme
 set name = title,
     value = zz_wsplearningprogramme.id 
     
     
     select * from ZZ_Contractors_Learning_Programme_Ref
     
     
     
 SELECT DISTINCT t.tablename
FROM zz_wsp_atr_lookup_mapping m
JOIN ad_table t
  ON t.ad_table_id = m.ad_table_id
JOIN information_schema.columns c
  ON c.table_schema = 'adempiere'
 AND c.table_name   = lower(t.tablename)
 AND c.column_name  = lower('ZZ_WSP_ATR_Submitted_ID')
WHERE m.isactive = 'Y'
  AND t.isactive = 'Y'
  AND lower(t.tablename) NOT IN (lower('ZZ_WSP_ATR_Submitted'), lower('ZZ_WSP_ATR_Lookup_Mapping'))
ORDER BY 1;

    -- to get the truncate statements 
 SELECT string_agg(
  'TRUNCATE TABLE ' || tablename || ';',
  E'\n'
  ORDER BY tablename
) AS truncate_script
FROM (
  SELECT DISTINCT t.tablename
  FROM zz_wsp_atr_lookup_mapping m
  JOIN ad_table t ON t.ad_table_id = m.ad_table_id
  JOIN information_schema.columns c
    ON c.table_schema = 'adempiere'
   AND c.table_name   = lower(t.tablename)
   AND c.column_name  = lower('ZZ_WSP_ATR_Submitted_ID')
  WHERE m.isactive = 'Y'
    AND t.isactive = 'Y'
    AND lower(t.tablename) NOT IN (lower('ZZ_WSP_ATR_Submitted'), lower('ZZ_WSP_ATR_Lookup_Mapping'))
) x;


TRUNCATE TABLE ZZ_WSP_ATR_ATR_Detail;
TRUNCATE TABLE ZZ_WSP_ATR_Biodata_Detail;
TRUNCATE TABLE ZZ_WSP_ATR_Contractors;
TRUNCATE TABLE ZZ_WSP_ATR_Finance;
TRUNCATE TABLE ZZ_WSP_ATR_HTVF;
TRUNCATE TABLE ZZ_WSP_ATR_Non_Employees_Training;
TRUNCATE TABLE ZZ_WSP_ATR_TopUp_Skills;
TRUNCATE TABLE ZZ_WSP_ATR_WSP;


delete from  ZZ_WSP_Employees;
 
 