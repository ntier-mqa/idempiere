
create table t_ZZ_Program_Master_Data_2210  as
select * from ZZ_Program_Master_Data 

-- 1) Preview: which rows would change? (old vs new)
WITH candidates AS (
  SELECT
    p.zz_program_master_data_id,  -- adjust if your PK is named differently
    p.ad_org_id,
    p.zz_docstatus,
    p.zz_docaction AS old_action,
    CASE p.ad_org_id
      WHEN 1000010 THEN 'SO'
      WHEN 1000013 THEN 'SP'
      WHEN 1000015 THEN 'SS'
      WHEN 1000009 THEN 'SQ'
      ELSE p.zz_docaction
    END AS new_action
  FROM ZZ_Program_Master_Data p
  WHERE p.zz_docstatus = 'DR'
)
SELECT *
FROM candidates
WHERE COALESCE(old_action, '') <> COALESCE(new_action, '');


BEGIN;

WITH candidates AS (
  SELECT
    p.zz_program_master_data_id,
    p.ad_org_id,
    p.zz_docaction AS old_action,
    CASE p.ad_org_id
      WHEN 1000010 THEN 'SO'
      WHEN 1000013 THEN 'SP'
      WHEN 1000015 THEN 'SS'
      WHEN 1000009 THEN 'SQ'
      ELSE p.zz_docaction
    END AS new_action
  FROM ZZ_Program_Master_Data p
  WHERE p.zz_docstatus = 'DR'
),
to_change AS (
  SELECT *
  FROM candidates
  WHERE COALESCE(old_action,'') <> COALESCE(new_action,'')
)
UPDATE ZZ_Program_Master_Data p
SET zz_docaction = t.new_action
FROM to_change t
WHERE p.zz_program_master_data_id = t.zz_program_master_data_id
RETURNING p.zz_program_master_data_id, p.ad_org_id, t.old_action, t.new_action;

-- COMMIT;  -- If everything looks right
-- ROLLBACK; -- If you want to undo
