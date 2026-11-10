select * from ad_pinstance ap 

update ad_pinstance ap 
set isprocessing  = 'N'
where isprocessing = 'Y'