
 update ZZ_WSP_ATR_Submitted
 set documentno = '1000'
 where ZZ_WSP_ATR_Submitted_ID=1000000 and documentno is null
 
 
 update ZZ_WSP_ATR_Submitted
 set documentno = '1000',
 zz_docstatus = 'SU',
 zz_docaction = 'VE'
 where ZZ_WSP_ATR_Submitted_ID=1000000  1000027
 
 
  update ZZ_WSP_ATR_Submitted
 set  zz_docstatus = 'SU',
 zz_docaction = 'VE'
 where ZZ_WSP_ATR_Submitted_ID=1000024