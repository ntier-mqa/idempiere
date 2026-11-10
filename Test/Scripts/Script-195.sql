SELECT * FROM ZZ_WSP_ATR_ATR_Detail WHERE ZZ_WSP_ATR_ATR_Detail_ID=3984934

select * from ZZ_WSP_Employees where zz_wsp_employees_id = 1408282

SELECT ZZ_WSP_ATR_Submitted_ID,AD_Client_ID,AD_Org_ID,IsActive,Employee_Number_ID,Employee_Name,ZZ_WSP_ATR_ATR_Detail_ID,ZZ_WSP_ATR_ATR_Detail_UU,
ZZ_WSP_Employees_ID,Qualification_Type_ID,Learning_Programme_Detail_ID,Qualification,Field_of_Study_Specify_ID,Total_Training_Cost,Training_Status_ID,
Dropout_Reason_ID,Year_Enrolled,Year_Completed,Row_No,Created,CreatedBy,Updated,UpdatedBy 
FROM ZZ_WSP_ATR_ATR_Detail 
WHERE (((ZZ_WSP_ATR_ATR_Detail.ZZ_WSP_ATR_Submitted_ID=1005626)
OR (ZZ_WSP_ATR_ATR_Detail.ZZ_WSP_ATR_ATR_Detail_ID=3984934)) ) 
AND ZZ_WSP_ATR_ATR_Detail.AD_Client_ID IN (0,1000000) AND  
(ZZ_WSP_ATR_ATR_Detail.ZZ_WSP_ATR_ATR_Detail_ID IS NULL OR ZZ_WSP_ATR_ATR_Detail.ZZ_WSP_ATR_ATR_Detail_ID
NOT IN (SELECT Record_ID FROM AD_Private_Access WHERE AD_Table_ID=1000166 AND AD_User_ID<>1000003 AND IsActive='Y'))  ORDER BY ZZ_WSP_ATR_ATR_Detail.Row_No FETCH FIRST 100001 ROWS ONLY