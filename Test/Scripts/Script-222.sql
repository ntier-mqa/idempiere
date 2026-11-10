SELECT
    'CREATE TABLE t_' ||
    lower((regexp_match(sqlstatement, '(?i)from\s+(\S+)'))[1]) ||
    '_290626 AS ' ||
    trim(sqlstatement) || ';'  AS backup_sql
FROM AD_Package_Exp_Detail
WHERE AD_Package_Exp_ID = 1000077
  AND sqlstatement IS NOT NULL;


SELECT
    'DELETE FROM ' ||
    (regexp_match(sqlstatement, '(?i)from\s+(\S+)'))[1] ||
    ';'  AS delete_sql
FROM AD_Package_Exp_Detail
WHERE AD_Package_Exp_ID = 1000077
  AND sqlstatement IS NOT NULL;