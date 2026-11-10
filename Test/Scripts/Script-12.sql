select * from ad_pinstance where created > current_date - 1

update ad_pinstance 
set isprocessing  = 'N'
where created > current_date - 1 and ad_pinstance.ad_pinstance_id  > 1000000 and ad_pinstance.isprocessing  = 'Y'