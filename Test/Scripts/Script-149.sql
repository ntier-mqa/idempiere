select r.name, as2.*
from ad_session as2 
join ad_role r on as2.ad_role_id  = r.ad_role_id
where as2.createdby = 1000151
and as2.created > current_date - 1

create table t_inactive_roles as
select r.ad_role_id
from ad_user_roles aur 
join ad_role r on aur.ad_role_id  = r.ad_role_id 
where r.isactive  = 'N'
and ad_user_id >= 1000000
group by r.ad_role_id

create table t_ad_user_roles as
select * from ad_user_roles aur 

delete from ad_user_roles ur
where ur.ad_role_id in (select t.ad_role_id from t_inactive_roles t)