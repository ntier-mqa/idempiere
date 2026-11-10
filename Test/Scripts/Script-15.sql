UPDATE zz_program_master_data AS p
SET
  zz_docaction = CASE p.ad_org_id
    WHEN 1000010 THEN 'SO'
    WHEN 1000013 THEN 'SP'
    WHEN 1000015 THEN 'SS'
    WHEN 1000009 THEN 'SQ'
    ELSE p.zz_docaction
  END
WHERE p.zz_docstatus in ('DR','NA');

select p.documentno ,p.ad_org_id ,p.zz_docstatus ,p.zz_docaction ,
(CASE p.ad_org_id
    WHEN 1000010 THEN 'SO'
    WHEN 1000013 THEN 'SP'
    WHEN 1000015 THEN 'SS'
    WHEN 1000009 THEN 'SQ'
    ELSE p.zz_docaction
  end)
  from zz_program_master_data AS p
WHERE p.zz_docstatus in ('DR','NA');