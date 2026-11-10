-- (a) Progress tracker must be empty for the source file
SELECT COUNT(*) AS progress_rows
FROM   ZZ_WSP_ATR_Migration_Progress
WHERE  SourceFile = 'MQAWSPATRDataDump2026.xlsx';

-- (b) ATR detail rows for L010712109 — should match Excel count (246), not 0 and not stale
SELECT COUNT(*) AS atr_detail_rows,
       SUM(c.Total_Training_Cost) AS sum_cost,
       MIN(c.Created) AS first_created,
       MAX(c.Created) AS last_created
FROM   ZZ_WSP_ATR_ATR_Detail c
JOIN   ZZ_WSP_ATR_Submitted s ON s.ZZ_WSP_ATR_Submitted_ID = c.ZZ_WSP_ATR_Submitted_ID
JOIN   ZZSdfOrganisation o   ON o.ZZSdfOrganisation_ID    = s.ZZSdfOrganisation_ID
JOIN   C_BPartner bp         ON bp.C_BPartner_ID          = o.C_BPartner_ID
WHERE  bp.Value = 'L010712109';

-- (c) Same for one of the other 3 stuck SDLs
SELECT bp.Value, COUNT(*) AS rows_, SUM(c.Total_Training_Cost) AS sum_,
       MIN(c.Created) AS first_created, MAX(c.Created) AS last_created
FROM   ZZ_WSP_ATR_ATR_Detail c
JOIN   ZZ_WSP_ATR_Submitted s ON s.ZZ_WSP_ATR_Submitted_ID = c.ZZ_WSP_ATR_Submitted_ID
JOIN   ZZSdfOrganisation o   ON o.ZZSdfOrganisation_ID    = s.ZZSdfOrganisation_ID
JOIN   C_BPartner bp         ON bp.C_BPartner_ID          = o.C_BPartner_ID
WHERE  bp.Value IN ('L010787762','L010813873','L020714947')
GROUP  BY bp.Value;


SELECT d.ZZ_Column_Letter,
       d.ZZ_Header_Name,
       c.ColumnName,
       d.IsMandatory,
       d.ignore_if_blank 
FROM   ZZ_WSP_ATR_Lookup_Mapping m
JOIN   ZZ_WSP_ATR_Lookup_Mapping_Detail d
       ON d.ZZ_WSP_ATR_Lookup_Mapping_ID = m.ZZ_WSP_ATR_Lookup_Mapping_ID
LEFT JOIN AD_Column c ON c.AD_Column_ID = d.AD_Column_ID
WHERE  m.ZZ_Tab_Name = 'Finance and Training Comparison'
  AND  d.IsActive = 'Y'
ORDER  BY d.ZZ_Column_Letter;

SELECT s.documentno ,s.ZZ_WSP_ATR_Submitted_id
from   ZZ_WSP_ATR_Submitted s 
JOIN   ZZSdfOrganisation o   ON o.ZZSdfOrganisation_ID    = s.ZZSdfOrganisation_ID
JOIN   C_BPartner bp         ON bp.C_BPartner_ID          = o.C_BPartner_ID
WHERE  bp.Value IN ('L000000001')

select * 
from ZZ_WSP_ATR_Finance f
where f.ZZ_WSP_ATR_Submitted_id = 1008507

sel

select zz_docstatus 
from ZZSdfOrganisation
group by zz_docstatus 



select *
from zzorganisationlinkage












