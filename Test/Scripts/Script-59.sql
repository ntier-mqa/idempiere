select *
from ad_menu am 
join ad_process ap on am.ad_process_id = ap.ad_process_id
where ap.classname  like ('%CreateWindowFromTable%')

SELECT y.description AS year_desc,        oa.zz_menu_title,        
oa.startdate::date AS start_date,        oa.enddate::date   AS end_date ,       oa.ZZ_Window
FROM adempiere.zz_open_application oa JOIN adempiere.c_year y ON y.c_year_id = oa.c_year_id WHERE oa.isactive = 'Y'   AND oa.zz_docstatus = 'AP'  
AND now() BETWEEN oa.startdate AND oa.enddate ORDER BY oa.startdate DESC LIMIT 1