select t.tablename ,ac.columnname  
from ad_column ac  
join ad_table t on ac.ad_table_id  = t.ad_table_id 
where ac.ad_column_uu ='8fb88a1c-d4d8-4f91-95f9-29bfcf58ed4f'


SELECT name FROM AD_Role WHERE AD_Role_UU in ('d6fee49e-6681-4b9f-b6be-ab547514b68d' ,'63a71ba5-f054-4aa6-95c0-74271b584175') and AD_Role_ID = @#AD_Role_ID@

SELECT name FROM AD_Role WHERE AD_Role_UU = '092f5ce6-1c9f-4990-a470-a3a07525aa98' and AD_Role_ID = @#AD_Role_ID@


SELECT * FROM ZZ_Monthly_Levy_Files_Hdr WHERE ZZ_Monthly_Levy_Files_Hdr_ID=1000006

update ZZ_Monthly_Levy_Files_Hdr
set create_invoice_batch_lines  = 'N'
WHERE ZZ_Monthly_Levy_Files_Hdr_ID=1000006


SELECT count(*) AS loaded, min(u.created) AS started, max(u.created) AS last_row
FROM zz_wsp_atr_uploads u
JOIN zz_wsp_atr_submitted s ON s.zz_wsp_atr_submitted_id = u.zz_wsp_atr_submitted_id
JOIN c_year y ON y.c_year_id = s.zz_finyear_id
WHERE y.fiscalyear = '2026';

