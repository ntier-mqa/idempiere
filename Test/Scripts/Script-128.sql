select * from ad_column ac 
where AD_Column_uu ='1495c934-0f71-4a17-b5a4-afc7cae1b408'


select tablename
from ad_table t
where t.ad_table_id  = 1000164


select tablename
from ad_table at2 
where at2.ad_table_uu = '419a40ec-6999-4c46-899d-422c3048c97d'


select *
from ad_display
where AD_Display_uu =37d5850a-737f-4b7f-84fd-839464e1ab6a

select * from 
ad_ref_table art 
where AD_Ref_Table_UU='ff932e2b-2e26-4a1f-93d4-90734ebbe1f'

select *
from ad_reference ar 
where AD_Reference_UU='7dd080cf-204b-4a33-8d0a-aa779eea62bc'


select * 
from ad_window 
where AD_Window_UU='63cc3cbb-a0c9-4d8a-9c6e-93715c13eeb8'

create table t_ad_column_1902 as
select *
from ad_column ac 
where  AD_Table_ID=1000166


update ad_column ac 
set entitytype = 'U'
where  AD_Table_ID=1000166
and ac.entitytype <> 'U'


select tablename,t.ad_table_id 
from ad_table t
join ad_column ac  on t.ad_table_id  = ac.ad_table_id
where t.tablename  like 'ZZ_WSP_ATR_%'
and ac.entitytype = 'D'
group by t.tablename ,t.ad_table_id



update ad_column ac 
set entitytype = 'U'
where  AD_Table_ID in (1000163,1000164)
and ac.entitytype <> 'U'


select * from ZZ_WSPlearningProgramme
where id = '1783'


where zz_wsplearningprogramme.sysendtime is null

select * from zz_achievement_status_ref zasr 

ALTER TABLE adempiere.zz_wsplearningprogramme
  ALTER COLUMN created      TYPE timestamp USING (created      AT TIME ZONE 'Africa/Johannesburg'),
  ALTER COLUMN updated      TYPE timestamp USING (updated      AT TIME ZONE 'Africa/Johannesburg'),
  ALTER COLUMN sysstarttime TYPE timestamp USING (sysstarttime AT TIME ZONE 'Africa/Johannesburg'),
  ALTER COLUMN sysendtime   TYPE timestamp USING (sysendtime   AT TIME ZONE 'Africa/Johannesburg');


SELECT *
FROM adempiere.zz_wsplearningprogramme
WHERE sysstarttime >= timestamp '10000-01-01'
   OR sysendtime   >= timestamp '10000-01-01';

UPDATE adempiere.zz_wsplearningprogramme
SET sysstarttime = NULL
WHERE sysstarttime >= timestamp '10000-01-01';

UPDATE adempiere.zz_wsplearningprogramme
SET sysendtime = NULL
WHERE sysendtime >= timestamp '10000-01-01';

















