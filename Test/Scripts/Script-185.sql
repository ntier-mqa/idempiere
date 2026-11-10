select 
(CASE WHEN EXISTS (
    SELECT 1 FROM ZZ_Levy_Paying lp
    WHERE lp.C_BPartner_ID = a.C_BPartner_ID
    AND lp.C_Year_ID = (
        SELECT y2.C_Year_ID FROM C_Year y2
        WHERE y2.FiscalYear = (
            (SELECT y.FiscalYear::INTEGER 
             FROM C_Year y 
             WHERE y.C_Year_ID = 1000000
             AND y.AD_Client_ID = 1000000) - 1
        )::VARCHAR 
        AND y2.AD_Client_ID = 1000000
    )
) THEN 'Y' ELSE 'N' END)


select cy.fiscalyear 
from ZZ_Levy_Paying l
join c_year cy on l.c_year_id = cy.c_year_id 
group by cy.fiscalyear 


          
          