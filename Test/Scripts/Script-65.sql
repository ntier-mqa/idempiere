create table t_c_city_25112025_3 as
select * from c_city

create table t_c_city_25112025_2 as
select * from c_city


update c_city 
set ad_org_id = 0
where ad_client_id = 1000000
and ad_org_id <> 0


select count(*)
from c_city 
where ad_client_id =  0
and c_city.c_country_id  = 305

select count(*)
select *
from c_city 
where ad_client_id =  0
and c_city_id < 1000000

select c.*
from c_city c
join c_region r on c.c_region_id  = r.c_region_id
where c.ad_client_id =  0
--and c.c_country_id  is null
and r.c_country_id =305
and c.updatedby <> 1000003
order by c.name

select name from ad_user where ad_user_id = 1000003

select count(*)
from c_city c
join c_region r on c.c_region_id  = r.c_region_id
where r.c_country_id  = 305

select *
from c_city cc 
where cc.postal  = '2001'




