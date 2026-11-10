SELECT 1 FROM  ZZ_WF_Header h 
join ZZ_WF_Lines l on h.ZZ_WF_Header_ID = l.ZZ_WF_Header_ID
join ZZ_WF_Line_Role wr on l.ZZ_WF_Lines_ID = wr.ZZ_WF_Lines_ID
WHERE h.ad_table_id = 767
and l.allowedfromstatus  = 'DR'
and wr.ZZ_Is_Responsible = 'Y'
and wr.ad_role_id = 1000038

select ad_table_id from ZZ_WF_Header

select * from ZZ_WF_Lines

select *
from ZZ_WF_Line_Role

SELECT 1 FROM  ZZ_WF_Header h 
join ZZ_WF_Lines l on h.ZZ_WF_Header_ID = l.ZZ_WF_Header_ID
join ZZ_WF_Line_Role wr on l.ZZ_WF_Lines_ID = wr.ZZ_WF_Lines_ID
WHERE h.ad_table_id = 767
and l.allowedfromstatus = 'AP'
and wr.ZZ_Is_Responsible = 'Y'
and wr.ad_role_id = 1000000
