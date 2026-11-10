  UPDATE adempiere.zzorganisationlinkage
  SET    zz_parent_uploads = 'Y',
         updated           = now(),
         updatedby         = 0
  WHERE  zz_parent_uploads IS NULL
     OR  TRIM(zz_parent_uploads) = '';
  
  
  SELECT Value, MsgText FROM AD_Message 
  WHERE Value LIKE 'ZZMaintainOrg%' OR Value IN ('ZZOrgSavedSuccess',
  'ZZOrgMaintainNotFoundOrg','ZZValidateNotNull');
  
  
  SELECT * FROM 
  
  update  ZZ_WSP_ATR_Submitted
  SET zz_docstatus = 'IM'
  WHERE ZZ_WSP_ATR_Submitted_ID=1021036