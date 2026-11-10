select *
from ZZLearnersApplied a
where a.zz_application_form_id in (select f.zz_application_form_id from zz_application_form f where f.documentno = '1000227')

zznounemployedlearners
zznoemployedlearners
zznototallearners

select a.*
from ZZ_Application_Form a 
Left outer join ZZ_Program_Master_Data p on a.ZZ_Program_Master_Data_ID = p.ZZ_Program_Master_Data_ID
Left Outer Join ZZ_FormContact fc on a.ZZ_Application_Form_ID = fc.ZZ_Application_Form_ID and fc.ZZ_ContactType  = 'Physical'
Left Outer Join ZZ_FormContact mc on a.ZZ_Application_Form_ID = mc.ZZ_Application_Form_ID and mc.ZZ_ContactType  = 'Main' 
                    and mc.ContactName is not null
Left Outer Join ZZLearnersApplied la on a.ZZ_Application_Form_ID = la.ZZ_Application_Form_ID 
                                                         and la.ZZLearnersApplied is not null and la.ZZLearnersApplied > 0
                                                         and la.zznounemployedlearners is not null and la.zznounemployedlearners > 0
                                                         and la.zznoemployedlearners izznototallearnerss not null and la.zznoemployedlearners > 0