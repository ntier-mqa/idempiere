select *
from c_bpartner
where name like '%MQA%'


select u.ad_user_id 
from ad_user u
where u.c_bpartner_id in (select bp.C_Bpartner_ID from c_bpartner bp where bp.c_bpartner_uu  = '73d60f8a-08b5-4c2c-b911-3e8e4df4b476' )

