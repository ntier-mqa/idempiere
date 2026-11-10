select mc.ContactName,fc.zz_contacttype
from ZZ_Application_Form a 
Left outer join ZZ_Program_Master_Data p on a.ZZ_Program_Master_Data_ID = p.ZZ_Program_Master_Data_ID
Left Outer Join ZZ_FormContact fc on a.ZZ_Application_Form_ID = fc.ZZ_Application_Form_ID and fc.ZZ_ContactType  = 'Physical'
Left Outer Join ZZ_FormContact mc on a.ZZ_Application_Form_ID = mc.ZZ_Application_Form_ID and mc.ZZ_ContactType  = 'Main' 
                    and mc.ContactName is not null
                    
                    select * from ZZ_Application_Form 