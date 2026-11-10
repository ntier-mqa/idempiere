SELECT count(*)
FROM adempiere.zz_wsp_atr_atr_detail zwaad 

select * from ZZ_WSP_ATR_Finance


SELECT f.zz_finance_value,cb.value
FROM zz_wsp_atr_finance f
join zz_wsp_atr_submitted zwas on f.zz_wsp_atr_submitted_id = zwas.zz_wsp_atr_submitted_id 
join ZZSdfOrganisation_v zo on zwas.zzsdforganisation_id = zo.zzsdforganisation_id  
join c_bpartner cb  on zo.c_bpartner_id  = cb.c_bpartner_id 
WHERE zz_finance_value ~ '[.,][0-9]{3,}$'
  AND zz_finance_value !~ '^[0-9]{1,3}(,[0-9]{3})+$'
  
  
  create table t_zz_finance_value24072026 as
  SELECT zz_finance_value,
       TO_CHAR(ROUND(zz_finance_value::NUMERIC, 2), 'FM999999999999990.00') AS rounded,
       f.zz_wsp_atr_finance_id 
FROM zz_wsp_atr_finance f
join zz_wsp_atr_submitted zwas on f.zz_wsp_atr_submitted_id = zwas.zz_wsp_atr_submitted_id 
join ZZSdfOrganisation_v zo on zwas.zzsdforganisation_id = zo.zzsdforganisation_id  
join c_bpartner cb  on zo.c_bpartner_id  = cb.c_bpartner_id 
WHERE zz_finance_value ~ '[.,][0-9]{3,}$'
  AND zz_finance_value !~ '^[0-9]{1,3}(,[0-9]{3})+$'
  
  
  UPDATE zz_wsp_atr_finance
SET zz_finance_value = TO_CHAR(ROUND(zz_finance_value::NUMERIC, 2), 'FM999999999999990.00')
WHERE zz_finance_value ~ '[.,][0-9]{3,}$'
  AND zz_finance_value !~ '^[0-9]{1,3}(,[0-9]{3})+$'
  
  