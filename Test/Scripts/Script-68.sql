select fd.*
from ZZ_Application_Form a 
Left outer join ZZ_Program_Master_Data p on a.ZZ_Program_Master_Data_ID = p.ZZ_Program_Master_Data_ID
Left Outer Join ZZ_FormContact fc on a.ZZ_Application_Form_ID = fc.ZZ_Application_Form_ID and fc.ZZ_ContactType  = 'Physical'
Left Outer Join ZZ_FormContact mc on a.ZZ_Application_Form_ID = mc.ZZ_Application_Form_ID and mc.ZZ_ContactType  = 'Main' 
                    and mc.ContactName is not null
Left Outer Join ZZLearnersApplied la on a.ZZ_Application_Form_ID = la.ZZ_Application_Form_ID 
                                                         and la.zznototallearners is not null and la.zznototallearners > 0
                                                         and la.zznounemployedlearners is not null and la.zznounemployedlearners > 0
                                                         and la.zznoemployedlearners is not null and la.zznoemployedlearners > 0
left outer join ZZ_FormDiscipline fd on a.zz_application_form_id = fd.zz_application_form_id