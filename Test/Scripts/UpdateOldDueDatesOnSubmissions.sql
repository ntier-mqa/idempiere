WITH latest_cfg AS (
    SELECT DISTINCT ON (c.ad_client_id)
           c.ad_client_id,
           c.zz_wsp_atr_sub_end_date AS sub_end
    FROM adempiere.zz_sdr_configuration c
    WHERE c.isactive = 'Y'
    ORDER BY c.ad_client_id, c.updated DESC, c.zz_sdr_configuration_id DESC
),
ext_due AS (
    SELECT
        e.zz_wsp_atr_submitted_id,
        MAX(b.zz_wsp_atr_ext_end_date) AS ext_end
    FROM adempiere.zz_wsp_atr_extension e
    JOIN adempiere.zz_wsp_atr_extension_batch b
      ON b.zz_wsp_atr_extension_batch_id = e.zz_wsp_atr_extension_batch_id
    WHERE e.isactive = 'Y'
      AND b.isactive = 'Y'
      AND b.zz_docstatus = 'AP'
      AND e.zz_wsp_atr_submitted_id IS NOT NULL
      AND e.zz_wsp_atr_submitted_id > 0
      AND b.zz_wsp_atr_ext_end_date IS NOT NULL
    GROUP BY e.zz_wsp_atr_submitted_id
),
calc AS (
    SELECT
        s.zz_wsp_atr_submitted_id,
        s.ad_client_id,
        s.ZZ_Submission_Due_Date AS current_due_date,
        cfg.sub_end,
        ext.ext_end,
        CASE
            WHEN cfg.sub_end IS NULL THEN ext.ext_end
            WHEN ext.ext_end IS NULL THEN cfg.sub_end
            WHEN ext.ext_end > cfg.sub_end THEN ext.ext_end
            ELSE cfg.sub_end
        END AS new_due_date
    FROM adempiere.zz_wsp_atr_submitted s
    LEFT JOIN latest_cfg cfg
           ON cfg.ad_client_id = s.ad_client_id
    LEFT JOIN ext_due ext
           ON ext.zz_wsp_atr_submitted_id = s.zz_wsp_atr_submitted_id
    WHERE s.isactive = 'Y'
)
SELECT *
FROM calc
WHERE new_due_date IS NOT NULL
ORDER BY zz_wsp_atr_submitted_id;


//Update

WITH latest_cfg AS (
    SELECT DISTINCT ON (c.ad_client_id)
           c.ad_client_id,
           c.zz_wsp_atr_sub_end_date AS sub_end
    FROM adempiere.zz_sdr_configuration c
    WHERE c.isactive = 'Y'
    ORDER BY c.ad_client_id, c.updated DESC, c.zz_sdr_configuration_id DESC
),
ext_due AS (
    SELECT
        e.zz_wsp_atr_submitted_id,
        MAX(b.zz_wsp_atr_ext_end_date) AS ext_end
    FROM adempiere.zz_wsp_atr_extension e
    JOIN adempiere.zz_wsp_atr_extension_batch b
      ON b.zz_wsp_atr_extension_batch_id = e.zz_wsp_atr_extension_batch_id
    WHERE e.isactive = 'Y'
      AND b.isactive = 'Y'
      AND b.zz_docstatus = 'AP'
      AND e.zz_wsp_atr_submitted_id IS NOT NULL
      AND e.zz_wsp_atr_submitted_id > 0
      AND b.zz_wsp_atr_ext_end_date IS NOT NULL
    GROUP BY e.zz_wsp_atr_submitted_id
),
calc AS (
    SELECT
        s.zz_wsp_atr_submitted_id,
        CASE
            WHEN cfg.sub_end IS NULL THEN ext.ext_end
            WHEN ext.ext_end IS NULL THEN cfg.sub_end
            WHEN ext.ext_end > cfg.sub_end THEN ext.ext_end
            ELSE cfg.sub_end
        END AS new_due_date
    FROM adempiere.zz_wsp_atr_submitted s
    LEFT JOIN latest_cfg cfg
           ON cfg.ad_client_id = s.ad_client_id
    LEFT JOIN ext_due ext
           ON ext.zz_wsp_atr_submitted_id = s.zz_wsp_atr_submitted_id
    WHERE s.isactive = 'Y'
)
UPDATE adempiere.zz_wsp_atr_submitted s
SET ZZ_Submission_Due_Date = calc.new_due_date,
    updated = statement_timestamp()
FROM calc
WHERE calc.zz_wsp_atr_submitted_id = s.zz_wsp_atr_submitted_id
  AND calc.new_due_date IS NOT NULL
  AND (
        s.ZZ_Submission_Due_Date IS NULL
        OR s.ZZ_Submission_Due_Date <> calc.new_due_date
      );

