select *
from ad_attachment
where ad_table_id = (select t.ad_table_id from ad_table t where t.tablename  = 'ZZ_WSP_ATR_Submitted')
and record_id = 1000037