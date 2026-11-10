SELECT * FROM AD_PrintFormatItem WHERE AD_PrintFormatItem_ID=50607

SELECT ap.name, i.*
FROM AD_PrintFormatItem i 
join ad_printformat ap on i.ad_printformat_id = ap.ad_printformat_id 
where i.printformattype  <> 'F'