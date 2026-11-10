update lkpnationality
set lkpnationality_id = 1000000 + id


UPDATE adempiere.lkpnationality
SET id=nextval('adempiere.lkpnationality_id_seq'::regclass),
description='', saqacode='', datecreated='', createdby=0, dateupdated='', updatedby=0, isdeleted=0, 
sysstarttime='', sysendtime='', ad_client_id=1000000, lkpnationality_id=NULL::numeric;