select * from ad_pinstance ap  where created >= current_date and ad_process_id = 1000058

update ad_pinstance ap  
set isprocessing = 'N'
where created >= current_date and ad_process_id = 1000058

select * from ad_pinstance


select ac.columnname ,ac.name, t.tablename 
from ad_column ac 
join ad_table t on ac.ad_table_id  = t.ad_table_id 
where ac.AD_Column_UU='5638d25c-53c8-4706-b56a-089c7fef6a52'


