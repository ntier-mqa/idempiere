SELECT * 
FROM AD_Window_Access 
WHERE AD_Window_ID=1000161 AND AD_Role_ID=1000064

create table ad_window_access as
select * from ad_window_access

dev
update AD_Window_Access 
set isreadwrite  = 'N'
WHERE AD_Window_ID=1000161 AND AD_Role_ID<>1000064

update AD_Window_Access 
set isreadwrite  = 'Y'
WHERE AD_Window_ID=1000161 AND AD_Role_ID=1000064

select * from ad_window_access awa 
where awa.isreadwrite = 'N'


UAT
SELECT * FROM AD_Window_Access WHERE AD_Window_ID=1000158 AND AD_Role_ID=1000072

update AD_Window_Access 
set isreadwrite  = 'N'
WHERE AD_Window_ID=1000158 AND AD_Role_ID<>1000072