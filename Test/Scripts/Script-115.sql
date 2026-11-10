

create table t_ZZ_Open_Application_922026 as
select * from ZZ_Open_Application

select *
from ad_tab
where ad_tab.readonlylogic  is not null