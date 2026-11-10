create table t_ZZ_WSP_ATR_Submitted as
select * from ZZ_WSP_ATR_Submitted


update ZZ_WSP_ATR_Submitted
set zz_docstatus = zz_wsp_atr_status
where zz_docstatus <> zz_wsp_atr_status


SELECT zz_docstatus FROM ZZSdfOrganisation 

WHERE ZZSdfOrganisation_ID=1000017
