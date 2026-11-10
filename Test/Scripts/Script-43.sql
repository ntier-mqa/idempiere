select cy.c_year_id
from c_period cp 
	inner join c_year cy on cp.c_year_id  = cy.c_year_id
group by cy.c_year_id, cp.c_period_id
having CURRENT_DATE >= min(cp.startdate) 
and CURRENT_DATE <= max(cp.enddate)
and cy.ad_client_id = 1000000
limit 1