select *
from ad_changelog ac 
where ad_table_id = 102

select at2.name,at2.tablename, au.name
from ad_table at2 
join ad_user au on at2.createdby = au.ad_user_id
--where createdby =1000017
order by at2.created desc