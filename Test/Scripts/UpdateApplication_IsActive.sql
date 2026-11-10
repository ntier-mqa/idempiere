SELECT ZZ_Application_Form_ID, DocumentNo, ZZ_Org_Reg_No, C_BPartner_ID, IsActive
FROM ZZ_Application_Form
WHERE documentno  = '1000438';

create table t_zz_application_form_03092026 as
select * from zz_application_form

UPDATE ZZ_Application_Form
SET IsActive = 'N'
WHERE documentno  = '1000438';


