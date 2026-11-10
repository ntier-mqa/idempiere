select *
FROM ad_pinstance WHERE created > current_date - 1

update ad_pinstance
set isprocessing = 'N'
where isprocessing = 'Y'