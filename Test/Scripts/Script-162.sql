WITH parent AS (
   SELECT s.zz_wsp_atr_submitted_id AS parent_submitted_id,
          so.c_bpartner_id AS parent_bp
   FROM adempiere.zz_wsp_atr_submitted s
   JOIN adempiere.zzsdforganisation so
     ON so.zzsdforganisation_id = s.zzsdforganisation_id
   WHERE s.zz_wsp_atr_submitted_id = 1000039
),
children_bp AS (
   SELECT l.c_bpartner_id AS child_bp
   FROM adempiere.zzorganisationlinkage l
   JOIN parent p
     ON l.bpartner_parent_id = p.parent_bp
   WHERE l.isactive = 'Y'
     AND l.zz_parent_uploads = 'Y'
),
children_orgs AS (
   SELECT DISTINCT so.zzsdforganisation_id
   FROM adempiere.zzsdforganisation so
   JOIN children_bp cb
     ON cb.child_bp = so.c_bpartner_id
   WHERE so.isactive = 'Y' 
   and so.zz_docStatus <> 'UnSdfOrg'
)
SELECT zzsdforganisation_id
FROM children_orgs
ORDER BY zzsdforganisation_id;


SELECT l.c_bpartner_id AS child_bp
   FROM adempiere.zzorganisationlinkage l
   JOIN C_BPartner p
     ON l.bpartner_parent_id = 1053114
   WHERE l.isactive = 'Y'
     AND l.zz_parent_uploads = 'Y'
     and p.C_
     
     
     select *
     from c_bpartner cb 
     where cb.bpartner_parent_id  = 1053114
     
     select * from zzsdforganisation z 
     where z.zzsdforganisation_id in (1000002,1000003)
     
     
     SELECT q.zz_wsp_atr_submitted_id
FROM (
    SELECT 1000039 AS zz_wsp_atr_submitted_id, 0 AS sort_no
    UNION
    SELECT DISTINCT ON (s.zzsdforganisation_id)
           s.zz_wsp_atr_submitted_id,
           1 AS sort_no
    FROM adempiere.zz_wsp_atr_sub_levy_orgs slo
    JOIN adempiere.zz_wsp_atr_submitted s
      ON s.zzsdforganisation_id = slo.zzsdforganisation_id
    WHERE slo.zz_wsp_atr_submitted_id = 1000039
      AND s.isactive = 'Y'
      AND s.zz_docstatus IN ('Imported','Uploaded','Query')
    ORDER BY s.zzsdforganisation_id,
             s.updated DESC,
             s.zz_wsp_atr_submitted_id DESC
) q
ORDER BY q.sort_no, q.zz_wsp_atr_submitted_id;


SELECT q.zz_wsp_atr_submitted_id
FROM (
    SELECT 1000039 AS zz_wsp_atr_submitted_id, 0 AS sort_no

    UNION

    SELECT sub.zz_wsp_atr_submitted_id, 1 AS sort_no
    FROM (
        SELECT DISTINCT ON (s.zzsdforganisation_id)
               s.zz_wsp_atr_submitted_id,
               s.zzsdforganisation_id
        FROM adempiere.zz_wsp_atr_sub_levy_orgs slo
        JOIN adempiere.zz_wsp_atr_submitted s
          ON s.zzsdforganisation_id = slo.zzsdforganisation_id
        WHERE slo.zz_wsp_atr_submitted_id = 1000039
          AND s.isactive = 'Y'
          AND s.zz_docstatus IN ('Imported','Uploaded','Query')
        ORDER BY
              s.zzsdforganisation_id,
              s.updated DESC,
              s.zz_wsp_atr_submitted_id DESC
    ) sub
) q
ORDER BY q.sort_no, q.zz_wsp_atr_submitted_id;
     
     
     
     
     
     
     