SELECT 1 FROM  ZZ_WF_Header h 
join ZZ_WF_Lines l on h.ZZ_WF_Header_ID = l.ZZ_WF_Header_ID
join ZZ_WF_Line_Role wr on l.ZZ_WF_Lines_ID = wr.ZZ_WF_Lines_ID
WHERE h.ad_table_id = 1000154
and l.allowedfromstatus = 'PE'
and wr.ZZ_Is_Responsible = 'Y'
and wr.ad_role_id = 1000044


SELECT * FROM  ZZ_WF_Header h 