
select (select MAX(AD_Package_Exp_Detail.updated) from AD_Package_Exp_Detail
where AD_Package_Exp_Detail.AD_Package_Exp_ID = AD_Package_Exp.AD_Package_Exp_ID) ,name
from 
AD_Package_Exp
where name like '%SYSTEM%'
order by  
(select MAX(AD_Package_Exp_Detail.updated) from AD_Package_Exp_Detail
where AD_Package_Exp_Detail.AD_Package_Exp_ID = AD_Package_Exp.AD_Package_Exp_ID) desc

select max(updated) from AD_Package_Exp