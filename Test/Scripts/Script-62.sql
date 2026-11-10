select count(*) 
from zz_wsp_atr_biodata_detail zwabd 

create table zz_wsp_atr_biodata_detail_2511 as
select *
from zz_wsp_atr_biodata_detail zwabd 

delete from zz_wsp_atr_biodata_detail zwabd 

select *
from ad_pinstance ap 
where ap.created > current_date - 1

update ad_pinstance ap 
set isprocessing = 'N'
where ap.created > current_date - 1
and ap.isprocessing  = 'Y'

select *
from ZZ_Specializations_Ref where UPPER(TRIM(Name))=UPPER('Data Scientist')

select *
from ZZ_Specializations_Ref
where name like ('Data Scientist%')



