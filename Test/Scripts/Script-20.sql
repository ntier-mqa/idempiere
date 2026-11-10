select * from ad_pinstance where created >= current_date

update
ad_pinstance
set isprocessing = 'N'
where created >= current_date