ZZ_DocStatus@ = AP | 
('50f4859a-3cc1-4fa2-be62-ed492c9b2ec5' <> '50f4859a-3cc1-4fa2-be62-ed492c9b2ec5' and (ZZ_DocStatus = DR |  @ZZ_DocStatus@ = NR  |  @ZZ_DocStatus@ = NA)) |
(@#AD_Role_UU@ ! 'a92e7cae-c646-4172-831d-e5543a652ff3' &  @ZZ_DocStatus@ = SU) |
(@#AD_Role_UU@ ! '28746fc4-8ba8-4257-a200-e204df93865f' & @#AD_Role_UU@ ! '50f4859a-3cc1-4fa2-be62-ed492c9b2ec5' & @ZZ_DocStatus@ = RC) 


select ad_role_uu,name
from ad_role
where ad_role_id = 1000029

select ad_role_id
from ad_role where ad_role_uu = '50f4859a-3cc1-4fa2-be62-ed492c9b2ec5'

SELECT * FROM ZZ_Open_Application WHERE ZZ_Open_Application_ID=1000021