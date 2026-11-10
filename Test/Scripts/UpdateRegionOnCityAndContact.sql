select count(*)
from c_city 
where ad_client_id =  0
and c_city.c_country_id  = 305

select count(*)
from c_city 
where ad_client_id =  0
and c_city_id >= 1000000

select count(*)
from c_city 
where ad_client_id =  0
and c_city.c_country_id  is null


create table t_c_city_25112025 as
select * from c_city

create table t_c_city_26112025 as
select * from c_city


update c_city 
set ad_org_id = 0
where ad_client_id = 1000000
and ad_org_id <> 0

update c_city 
set ad_client_id = 0
where ad_client_id = 1000000

select count(*)
from c_city c
join c_region cr on c.c_region_id  = cr.c_region_id
join c_country co on cr.c_country_id  = co.c_country_id
where co.c_country_id  = 305
and c.c_country_id is null
and c."name" in (select c1.name from c_city c1 where c1.c_country_id = 305 and c1.name = c.name)


select * from zz_formcontact

SQL Error [23503]: ERROR: update or delete on table "c_city" violates foreign key constraint "ccity_zzformcontact" on table "zz_formcontact"
  Detail: Key (c_city_id)=(1024852) is still referenced from table "zz_formcontact".
  ERROR: update or delete on table "c_city" violates foreign key constraint "ccity_zzformcontact" on table "zz_formcontact"
  Detail: Key (c_city_id)=(1024852) is still referenced from table "zz_formcontact".
  ERROR: update or delete on table "c_city" violates foreign key constraint "ccity_zzformcontact" on table "zz_formcontact"
  Detail: Key (c_city_id)=(1024852) is still referenced from table "zz_formcontact".

  select c.name,     (select c1.name from c_city c1 where c1.c_country_id = 305 and c1.name = c.name
                   and c1.c_region_id = c.c_region_id and  c1.c_country_id  = 305) as name2,c.c_region_id
  from c_city c
   where  c.c_country_id is null
   and c.c_region_id > 1000000 and c.c_region_id <= 1000009
   and c.c_city_id  in (select t.c_city_id from zz_formcontact t )
   
   select name from c_region cr  where cr.c_region_id = 1000007

delete from c_city c
where  c.c_country_id is null
and c.c_region_id > 1000000 and c.c_region_id <= 1000009
and c.c_city_id not in( 1024686,1024714)


update c_city c
   set
where  c.c_country_id is null
and c.c_region_id > 1000000 and c.c_region_id <= 1000009
and c.c_city_id  in (select t.c_city_id from zz_formcontact t )

select max(c_city_id)
from c_city cc 
where c_city_id = 1029792
   


select count(*)
from c_city c
join c_region r on c.c_region_id  = r.c_region_id
where r.c_country_id  = 305
   
   

select c.*
from c_city c
join c_region r on c.c_region_id  = r.c_region_id
where c.ad_client_id =  0
--and c.c_country_id  is null
and r.c_country_id =305
and c.updatedby <> 1000003
order by c.name



select *
from c_city cc 
where cc.postal  = '4000'


create table t_c_city_09022026 as
select * from c_city

create table t_zz_formcontact_09022026 as
select * from zz_formcontact


select *
from c_city cc 
where cc.postal  = '0299'


select * 
from zz_formcontact c
where c.c_city_id  in (select cc.C_City_ID from c_city cc where cc.postal  = '0299')

//change from gauteng to NW
update c_city cc 
set c_region_id = 1000007
where cc.postal  = '0299'
and cc.c_region_id  = 1000002


update zz_formcontact c
set c_region_id = 1000007
where c.c_city_id  in (select cc.C_City_ID from c_city cc where cc.postal  = '0299')
and c.c_region_id  = 1000002

---------------------------------

select *
from c_city cc 
where cc.postal  = '2499'

select name from c_region where c_region_id = 1000005


create table t_c_city_09022026_2 as
select * from c_city

create table t_zz_formcontact_09022026_2 as
select * from zz_formcontact





select * 
from zz_formcontact c
where c.c_city_id  in (select cc.C_City_ID from c_city cc where cc.postal  = '2499')

//change from Mpumalanga to gauteng 
update c_city cc 
set c_region_id = 1000002
where cc.postal  = '2499'
and cc.c_region_id  = 1000005


update zz_formcontact c
set c_region_id = 1000002
where c.c_city_id  in (select cc.C_City_ID from c_city cc where cc.postal  = '2499')
and c.c_region_id  = 1000005








