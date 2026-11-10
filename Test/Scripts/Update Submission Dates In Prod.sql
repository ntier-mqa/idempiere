-- WSP/ATR bulk date update for C_InvoiceBatch_ID = 1000072 (FY2026 submissions)
-- Run in production. Review the backup + preview counts before trusting the UPDATE.
--
-- Field-label -> column mapping (confirmed via AD_Field_Trl for this tab, en_ZA):
--   "Verified Date"   -> ZZ_SubmittedDate     (label is a display rename, NOT a ZZ_Verified* column)
--   "Recommended Date"-> ZZ_RecommendedDate
--   "Approved Date"   -> ZZ_ApprovedDate
--
-- Join chain: C_InvoiceBatchLine.C_BPartner_ID
--          -> ZZSdfOrganisation_v.C_BPartner_ID  (gives ZZSdfOrganisation_ID)
--          -> ZZ_WSP_ATR_Submitted.ZZSdfOrganisation_ID, filtered to FY2026 via ZZ_FinYear_ID -> C_Year.FiscalYear

BEGIN;

-- Step 1: full backup of the entire table, taken before any changes
DROP TABLE IF EXISTS adempiere.t_ZZ_WSP_ATR_Submitted_130826;

CREATE TABLE adempiere.t_ZZ_WSP_ATR_Submitted_130826 AS
SELECT * FROM adempiere.zz_wsp_atr_submitted;

-- sanity check: full backup row count should equal current table row count
SELECT count(*) AS backup_row_count FROM adempiere.t_ZZ_WSP_ATR_Submitted_130826;

-- Step 2: identify the target rows for this update (invoice batch 1000072, FY2026)
-- and preview the count before applying
SELECT count(DISTINCT s.zz_wsp_atr_submitted_id) AS rows_to_update
FROM adempiere.zz_wsp_atr_submitted s
JOIN adempiere.zzsdforganisation_v v ON v.zzsdforganisation_id = s.zzsdforganisation_id
JOIN adempiere.c_invoicebatchline ibl ON ibl.c_bpartner_id = v.c_bpartner_id
JOIN adempiere.c_year y ON y.c_year_id = s.zz_finyear_id
WHERE ibl.c_invoicebatch_id = 1000072
  AND y.fiscalyear = '2026';

-- Step 3: apply the date updates to just the target rows
UPDATE adempiere.zz_wsp_atr_submitted s
--SET zz_submitteddate    = TIMESTAMP '2026-06-30 09:00:00',  -- "Verified Date"
--    zz_recommendeddate  = TIMESTAMP '2026-06-30 10:00:00',  -- "Recommended Date"
 set   zz_approveddate     = TIMESTAMP '2026-06-30 00:00:00'   -- "Approved Date" (no time given, defaults to midnight)
WHERE s.zz_wsp_atr_submitted_id IN (
    SELECT DISTINCT s2.zz_wsp_atr_submitted_id
    FROM adempiere.zz_wsp_atr_submitted s2
    JOIN adempiere.zzsdforganisation_v v ON v.zzsdforganisation_id = s2.zzsdforganisation_id
    JOIN adempiere.c_invoicebatchline ibl ON ibl.c_bpartner_id = v.c_bpartner_id
    JOIN adempiere.c_year y ON y.c_year_id = s2.zz_finyear_id
    WHERE ibl.c_invoicebatch_id = 1000072
      AND y.fiscalyear = '2026'
);

-- Step 4: verify the update landed on the expected rows
SELECT s.zz_wsp_atr_submitted_id, s.documentno, s.zz_submitteddate, s.zz_recommendeddate, s.zz_approveddate
FROM adempiere.zz_wsp_atr_submitted s
JOIN adempiere.zzsdforganisation_v v ON v.zzsdforganisation_id = s.zzsdforganisation_id
JOIN adempiere.c_invoicebatchline ibl ON ibl.c_bpartner_id = v.c_bpartner_id
JOIN adempiere.c_year y ON y.c_year_id = s.zz_finyear_id
WHERE ibl.c_invoicebatch_id = 1000072
  AND y.fiscalyear = '2026';

-- Review the output above, then either:
COMMIT;
-- or, if anything looks wrong:
-- ROLLBACK;