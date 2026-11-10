-- Must be created in the adempiere schema, NOT public. The adempiere role runs with
-- search_path = adempiere, pg_catalog, so an extension living in public is invisible to it
-- and iDempiere's generate_uuid() fails with "function uuid_generate_v4() does not exist".
-- Dev hit exactly this in Sept 2026; UAT and Prod have it in adempiere. Without the SCHEMA
-- clause it lands in whatever schema the running session points at.
CREATE EXTENSION IF NOT EXISTS "uuid-ossp" SCHEMA adempiere;

SELECT name,r.ad_role_id  from  AD_Role r where r.ad_role_id in (1000004,1000005)

SELECT lf.ZZ_Year || lf.ZZ_Month AS month_label,
       cy.FiscalYear            AS levy_year,
       lf.zz_Total              AS levy_amount_received,
       lf.ZZ_MG                 AS levy_amount,
       ibl.LineNetAmt           AS grant_amount,
       bp.value, bp.c_bpartner_id 
FROM ZZ_Monthly_Levy_Files lf
JOIN C_BPartner bp   ON bp.Value = lf.ZZ_SDL_No
LEFT JOIN C_InvoiceBatchLine ibl ON ibl.C_InvoiceBatchLine_ID = lf.C_InvoiceBatchLine_ID
LEFT JOIN C_Year cy  ON cy.C_Year_ID = lf.C_Year_ID
where  ibl.LineNetAmt > 0
ORDER BY lf.ZZ_Year, lf.ZZ_Month

