select *
from ZZDocumentUpload
where ZZDocumentUpload_ID=1000011

create table t_ZZDocumentUpload_150126 as
select *
from ZZDocumentUpload

create table t_zzdocumentuploadfile_510126 as
select *
from zzdocumentuploadfile f

select *
from ZZDocumentUpload
where zz_program_master_data_id = 1000028

delete 
from ZZDocumentUpload
where zz_program_master_data_id = 1000028

select *
from zzdocumentuploadfile f
where f.ZZDocumentUpload_id in (select fl.ZZDocumentUpload_id
from ZZDocumentUpload fl
where fl.zz_program_master_data_id = 1000028)

update zzdocumentuploadfile f
set ZZDocumentUpload_id = null
where f.ZZDocumentUpload_id in (select fl.ZZDocumentUpload_id
from ZZDocumentUpload fl
where fl.zz_program_master_data_id = 1000028)


