select pt.*
from ZZ_Application_Form a 
Left outer join ZZ_Program_Master_Data p on a.ZZ_Program_Master_Data_ID = p.ZZ_Program_Master_Data_ID
Left Outer Join ZZ_FormContact fc on a.ZZ_Application_Form_ID = fc.ZZ_Application_Form_ID and fc.ZZ_ContactType  = 'Physical'
Left Outer Join ZZ_FormContact mc on a.ZZ_Application_Form_ID = mc.ZZ_Application_Form_ID and mc.ZZ_ContactType  = 'Main' 
                    and mc.ContactName is not null
Left Outer Join ZZLearnersApplied la on a.ZZ_Application_Form_ID = la.ZZ_Application_Form_ID 
                                                         and la.zznototallearners is not null and la.zznototallearners > 0
                                                         and la.zznounemployedlearners is not null and la.zznounemployedlearners > 0
                                                         and la.zznoemployedlearners is not null and la.zznoemployedlearners > 0
Left Outer Join ad_user u on a.username = u.name     AND u.isactive = 'Y'
left outer join ZZ_FormDiscipline fd on a.zz_application_form_id = fd.zz_application_form_id
left outer join ZZ_Program_Disciplines pdis on p.zz_program_master_data_id  = pdis.zz_program_master_data_id 
          and fd.zz_disciplines_id = pdis.zz_disciplines_id 
left outer join zz_disciplines dis on pdis.zz_disciplines_id  = dis.zz_disciplines_id
Left Outer Join ZZSubAnnex sa on a.ZZ_Application_Form_ID = sa.ZZ_Application_Form_ID
Left Outer Join ZZ_Program_Trade pt on p.zz_program_master_data_id  = pt.zz_program_master_data_id 
          and sa.ZZ_Trade_ID = pt.ZZ_Trade_ID