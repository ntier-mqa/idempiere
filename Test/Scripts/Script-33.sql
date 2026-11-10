create table t_C_InvoiceBatch2910 as
select * from C_InvoiceBatch

update C_InvoiceBatch
set zz_docaction = 'RE'
where zz_is_wsp_atr = 'Y'

select * from C_InvoiceBatch
where zz_is_wsp_atr = 'Y'

select name from ad_role where ad_role_id in (1000004,1000005)