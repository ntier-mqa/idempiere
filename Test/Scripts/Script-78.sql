
 update C_InvoiceBatch
 set zz_docstatus = 'DR'
 where C_InvoiceBatch_ID=1000034
 
 select name,ad_role_id from ad_role
 order by name
 where ad_role_id = 1000038