select * 
from ZZ_Application_Form a
join ZZ_Levy_Paying lp
        WHERE lp.C_BPartner_ID = a.c_bpartner_id 
 