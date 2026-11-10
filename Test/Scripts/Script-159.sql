SELECT a.ZZ_Application_Form_ID, a.DocumentNo AS DocumentNo, p.ZZ_Program_Master_Data_ID AS Title, a.ZZ_DocStatus AS ZZ_DocStatus, a.ZZTotalNumberApplied AS ZZTotalNumberApplied, (CASE  WHEN a.NumberEmployees BETWEEN 0 AND 49 THEN 'Small'  WHEN a.NumberEmployees BETWEEN 50 AND 149 THEN 'Medium'  WHEN a.NumberEmployees >= 150 THEN 'Large' ELSE 'Unknown' END) AS NumberEmployees, a.NumberEmployees AS NumberEmployees, a.ZZ_SDL_No AS ZZ_SDL_No, a.OrgName AS Name, (select max(fc.C_Region_ID) from ZZ_FormContact fc where a.ZZ_Application_Form_ID = fc.ZZ_Application_Form_ID and fc.ZZ_ContactType  = 'Physical') AS Name, p.C_Year_ID AS C_Year_ID, a.DateDoc AS DateDoc, u.name AS Name, u.email AS EMail, u.phone AS Phone, mc.ContactName AS ContactName, mc.ZZ_Designation AS ZZ_Designation, mc.Phone AS Phone, mc.Phone2 AS Phone2, mc.EMail AS EMail, la.ZZNoUnEmployedLearners AS ZZNoUnEmployedLearners, la.ZZNoEmployedLearners AS ZZNoEmployedLearners FROM ZZ_Application_Form a 
Left outer join ZZ_Program_Master_Data p on a.ZZ_Program_Master_Data_ID = p.ZZ_Program_Master_Data_ID
Left Outer Join ZZ_FormContact mc on a.ZZ_Application_Form_ID = mc.ZZ_Application_Form_ID and mc.ZZ_ContactType  = 'Main' 
                    and mc.ContactName is not null and mc.email is not null
LEFT OUTER JOIN v_zz_application_form_learners_totals la
  ON la.ZZ_Application_Form_ID = a.ZZ_Application_Form_ID
Left Outer Join ad_user u on a.createdby = u.ad_user_id   AND u.isactive = 'Y'
left outer join ZZ_FormDiscipline fd on a.zz_application_form_id = fd.zz_application_form_id
left outer join ZZ_Program_Disciplines pdis on p.zz_program_master_data_id  = pdis.zz_program_master_data_id 
          and fd.zz_disciplines_id = pdis.zz_disciplines_id and 0 > 0
left outer join zz_disciplines dis on pdis.zz_disciplines_id  = dis.zz_disciplines_id
Left Outer Join ZZSubAnnex sa on a.ZZ_Application_Form_ID = sa.ZZ_Application_Form_ID and 0 > 0
Left Outer Join ZZ_Program_Trade pt on p.zz_program_master_data_id  = pt.zz_program_master_data_id 
          and sa.ZZ_Trade_ID = pt.ZZ_Trade_ID where
          
          
          
          
          select * from ad_attachment