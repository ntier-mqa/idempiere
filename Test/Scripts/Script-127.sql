SELECT * FROM AD_Package_Exp_Detail WHERE AD_Package_Exp_Detail_ID=1000200

select tablename
from ad_table 
where tablename like 'ZZ_%_Rep'

SELECT string_agg(t.tablename, ', ' ORDER BY t.tablename) AS tablename_list
FROM ad_table t
WHERE t.tablename LIKE 'ZZ\_%\_Rep' ESCAPE '\';