sELECT AD_Org_ID,IsActive,AD_Client_ID,ZZ_WSP_ATR_OFO_Major_Group_Ref_ID,ZZ_WSP_ATR_OFO_Major_Group_Ref_UU,Value,Name,
ZZ_Year,Created,CreatedBy,Updated,UpdatedBy
FROM ZZ_WSP_ATR_OFO_Major_Group_Ref 
WHERE ZZ_WSP_ATR_OFO_Major_Group_Ref.AD_Client_ID IN (0,1000000) AND 
(ZZ_WSP_ATR_OFO_Major_Group_Ref.ZZ_WSP_ATR_OFO_Major_Group_Ref_ID IS NULL or
ZZ_WSP_ATR_OFO_Major_Group_Ref.ZZ_WSP_ATR_OFO_Major_Group_Ref_ID NOT IN (SELECT Record_ID FROM AD_Private_Access WHERE AD_Table_ID=1000194 AND AD_User_ID<>1000003 AND IsActive='Y')) 
ORDER BY ZZ_OFO_Major_Group_Ref.Value 
FETCH FIRST 100001 ROWS ONLY