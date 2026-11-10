
 update C_InvoiceBatch
 set zz_docaction = 'S1'
 where zz_docaction = 'RE' and zz_docstatus = 'DR'