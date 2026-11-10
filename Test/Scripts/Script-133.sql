create table t_ZZ_WSP_ATR_Veri_Checklist as
select * from ZZ_WSP_ATR_Veri_Checklist

delete from ZZ_WSP_ATR_Veri_Checklist


create table t_ZZ_WSP_ATR_Checklist_Ref as
select * from  ZZ_WSP_ATR_Checklist_Ref

delete from ZZ_WSP_ATR_Checklist_Ref


ALTER TABLE ZZ_WSP_ATR_Checklist_Ref
ADD CONSTRAINT ZZ_WSP_ATR_Checklist_Ref_value_uk UNIQUE (value);

select * from zz_wsp_atr_veri_checklist zwavc where ZZ_WSP_ATR_Submitted_ID=1000006 AND zz_checklist_no=?

SELECT ZZ_WSP_ATR_Submitted_ID,zz_wsp_atr_checklist_ref_ID,ZZ_Information_Completed,Comments,Created,CreatedBy,Updated,UpdatedBy,IsActive,ZZ_WSP_ATR_Veri_Checklist_ID,ZZ_WSP_ATR_Veri_Checklist_UU,Value,Name,Description,Help,AD_Client_ID,AD_Org_ID,ZZ_Checklist_No,LineNo,ZZ_TotalNo,ZZ_ATRvsWSPPct 
FROM ZZ_WSP_ATR_Veri_Checklist WHERE (ZZ_WSP_ATR_Submitted_ID=1000006 AND zz_checklist_no='9') FETCH FIRST 1 ROWS only


select * from ZZ_WSP_ATR_Submitted where ZZ_WSP_ATR_Submitted_ID=1000006

update ZZ_WSP_ATR_Submitted 
set zzsdforganisation_id = null
where ZZ_WSP_ATR_Submitted_ID=1000006

