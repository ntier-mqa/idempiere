SELECT docaction ,docstatus  FROM C_BankStatement WHERE C_BankStatement_ID=1000006

update C_BankStatement 
set docstatus ='DR', docaction = 'CO'
WHERE C_BankStatement_ID=1000006

SELECT email,password FROM AD_User WHERE AD_User_ID=1000251

update ZZ_Petty_Cash_Application
set zz_docstatus = 'AP',
zz_docaction = 'CO'
WHERE ZZ_Petty_Cash_Application_ID=1000056

select name 
from ad_role
where ad_role_id  = 1000003