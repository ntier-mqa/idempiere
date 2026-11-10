select * from zz_monthly_levy_files

select value from c_bpartner cb where cb.c_bpartner_id  = 1051746

update zz_monthly_levy_files zmlf 
set c_invoicebatchline_id = null
where c_invoicebatchline_id is not null

select * from C_InvoiceBatch
where C_InvoiceBatch_ID=1000109

update C_InvoiceBatch
set processed = 'N'
where C_InvoiceBatch_ID=1000109


select * from t_27025_26

select * from  C_InvoiceBatchLine 


WITH file_side AS (
  SELECT
      t."L_number"              AS l_number,
      t."Year"                  AS fin_year,
      /* turn 'DHET' text to numeric: remove anything not digit, dot, or minus */
      NULLIF(
        regexp_replace(t."DHET", '[^0-9\.\-]', '', 'g'),
        ''
      )::numeric                AS dhet_amt
  FROM adempiere.t_27025_26 t
),
erp_side AS (
  SELECT
      bp.value                  AS l_number,
      EXTRACT(YEAR FROM ibl.dateinvoiced)::int AS fin_year,
      SUM(ibl.linenetamt)::numeric             AS ibl_amt
  FROM adempiere.c_invoicebatchline ibl
  JOIN adempiere.c_bpartner bp
    ON bp.c_bpartner_id = ibl.c_bpartner_id
  WHERE ibl.isactive = 'Y'
    AND ibl.zz_monthly_levy_files_hdr_id = 1000058
  GROUP BY bp.value, EXTRACT(YEAR FROM ibl.dateinvoiced)
),
joined AS (
  SELECT
      COALESCE(f.l_number, e.l_number) AS l_number,
      COALESCE(f.fin_year, e.fin_year) AS fin_year,
      f.dhet_amt,
      e.ibl_amt,
      (COALESCE(e.ibl_amt, 0) - COALESCE(f.dhet_amt, 0)) AS diff_amt
  FROM file_side f
  FULL OUTER JOIN erp_side e
    ON e.l_number = f.l_number
   AND e.fin_year = f.fin_year
)
SELECT
  l_number,
  fin_year,
  dhet_amt,
  ibl_amt,
  diff_amt,
  CASE
    WHEN dhet_amt IS NULL AND ibl_amt IS NOT NULL THEN 'MISSING IN FILE'
    WHEN dhet_amt IS NOT NULL AND ibl_amt IS NULL THEN 'MISSING IN ERP'
    WHEN dhet_amt IS NOT NULL AND ibl_amt IS NOT NULL AND abs(diff_amt) > 0.01 THEN 'AMOUNT MISMATCH'
    ELSE 'MATCH'
  END AS status
FROM joined
/* show only differences or missing rows; comment out to see all */
WHERE dhet_amt IS NULL
   OR ibl_amt IS NULL
   OR abs(diff_amt) > 0.01
ORDER BY l_number, fin_year;

select name from ad_role where ad_role_id in (1000004,1000005)


-- no years
WITH file_side AS (
  SELECT
      UPPER(BTRIM(t."L_number")) AS l_number,
      SUM(
        NULLIF(
          regexp_replace(t."DHET", '[^0-9\.\-]', '', 'g'),
          ''
        )::numeric
      ) AS dhet_amt
  FROM adempiere.t_27025_26 t
  WHERE COALESCE(BTRIM(t."L_number"), '') <> ''
  GROUP BY UPPER(BTRIM(t."L_number"))
),
erp_side AS (
  SELECT
      UPPER(BTRIM(bp.value)) AS l_number,
      SUM(ibl.linenetamt)::numeric AS ibl_amt
  FROM adempiere.c_invoicebatchline ibl
  JOIN adempiere.c_bpartner bp
    ON bp.c_bpartner_id = ibl.c_bpartner_id
  WHERE ibl.isactive = 'Y'
   and C_InvoiceBatch_ID=1000058
  GROUP BY UPPER(BTRIM(bp.value))
),
joined AS (
  SELECT
      COALESCE(f.l_number, e.l_number) AS l_number,
      f.dhet_amt,
      e.ibl_amt,
      (COALESCE(e.ibl_amt, 0) - COALESCE(f.dhet_amt, 0)) AS diff_amt
  FROM file_side f
  FULL OUTER JOIN erp_side e
    ON e.l_number = f.l_number
)
SELECT
  l_number,
  dhet_amt,
  ibl_amt,
  diff_amt,
  CASE
    WHEN dhet_amt IS NULL AND ibl_amt IS NOT NULL THEN 'MISSING IN FILE'
    WHEN dhet_amt IS NOT NULL AND ibl_amt IS NULL THEN 'MISSING IN ERP'
    WHEN dhet_amt IS NOT NULL AND ibl_amt IS NOT NULL AND abs(diff_amt) > 0.01 THEN 'AMOUNT MISMATCH'
    ELSE 'MATCH'
  END AS status
FROM joined
WHERE dhet_amt IS NULL
   OR ibl_amt IS NULL
   OR abs(diff_amt) > 0.01
ORDER BY l_number;

--------------
WITH file_side AS (
  SELECT
      UPPER(BTRIM(t."L_number")) AS l_number,
      SUM(
        CASE
          /* keep only digits, comma, dot, minus */
          WHEN NULLIF(regexp_replace(t."DHET", '[^0-9,.\-]', '', 'g'), '') IS NULL THEN NULL

          /* If there's a comma, treat comma as decimal and dot as thousand sep */
          WHEN regexp_replace(t."DHET", '[^0-9,.\-]', '', 'g') LIKE '%,%'
            THEN (
              REPLACE(                 -- turn comma decimal to dot
                REPLACE(               -- strip thousand dots
                  regexp_replace(t."DHET", '[^0-9,.\-]', '', 'g'),
                  '.', ''
                ),
                ',', '.'
              )
            )::numeric

          /* If there is a dot (and no comma), use as-is */
          WHEN regexp_replace(t."DHET", '[^0-9,.\-]', '', 'g') LIKE '%.%'
            THEN regexp_replace(t."DHET", '[^0-9,.\-]', '', 'g')::numeric

          /* No comma or dot: treat as cents -> divide by 100 */
          ELSE (regexp_replace(t."DHET", '[^0-9,.\-]', '', 'g'))::numeric / 100.0
        END
      ) AS dhet_amt
  FROM adempiere.t_27025_26 t
  WHERE COALESCE(BTRIM(t."L_number"), '') <> ''
  GROUP BY UPPER(BTRIM(t."L_number"))
),
erp_side AS (
  SELECT
      UPPER(BTRIM(bp.value)) AS l_number,
      SUM(ibl.linenetamt)::numeric AS ibl_amt
  FROM adempiere.c_invoicebatchline ibl
  JOIN adempiere.c_bpartner bp
    ON bp.c_bpartner_id = ibl.c_bpartner_id
  WHERE ibl.isactive = 'Y'
    and C_InvoiceBatch_ID=1000079
  GROUP BY UPPER(BTRIM(bp.value))
),
joined AS (
  SELECT
      COALESCE(f.l_number, e.l_number) AS l_number,
      f.dhet_amt,
      e.ibl_amt,
      (COALESCE(e.ibl_amt, 0) + COALESCE(f.dhet_amt, 0)) AS diff_amt
  FROM file_side f
  FULL OUTER JOIN erp_side e
    ON e.l_number = f.l_number
)
SELECT
  l_number,
  dhet_amt,
  ibl_amt,
  diff_amt,
  CASE
    WHEN dhet_amt IS NULL AND ibl_amt IS NOT NULL THEN 'MISSING IN FILE'
    WHEN dhet_amt IS NOT NULL AND ibl_amt IS NULL THEN 'MISSING IN ERP'
    WHEN dhet_amt IS NOT NULL AND ibl_amt IS NOT NULL AND abs(diff_amt) > 0.01 THEN 'AMOUNT MISMATCH'
    ELSE 'MATCH'
  END AS status
FROM joined
WHERE dhet_amt IS NULL
   OR ibl_amt IS NULL
   OR abs(diff_amt) > 0.01
ORDER BY l_number;


