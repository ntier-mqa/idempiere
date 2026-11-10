create table t_zz_program_master_data_2611_1 as
select * from zz_program_master_data zpmd where  documentno = '1000032'


update ZZ_Program_Master_Data p
set zz_docaction = CASE p.ad_org_id
    WHEN 1000010 THEN 'SO'
    WHEN 1000013 THEN 'SP'
    WHEN 1000015 THEN 'SS'
    WHEN 1000009 THEN 'SQ'
    ELSE p.zz_docaction
  END,
  zz_docstatus = 'DR',
  zz_date_submitted = null,
  zz_date_approved = null,
  zz_snr_mgr_lp_id = null,
  zz_date_not_approved = null
where zz_docstatus <> 'DR'
and documentno not in ('1000032')




update ZZ_Program_Master_Data
set zz_docaction = 'SP',
zz_docstatus = 'DR',
zz_date_submitted = null
where documentno = '1000027'

select * from ZZ_Program_Master_Data
where documentno = '1000016'


select ad_org_id, name from ad_org where ad_org_id >= 1000000


WITH map(org_id, action) AS (
  VALUES (1000010,'SO'), (1000013,'SP'), (1000015,'SS'), (1000009,'SQ')
)
SELECT p.zz_program_master_data_id, p.ad_org_id, p.zz_docaction AS old_action, m.action AS new_action
FROM zz_program_master_data p
JOIN map m ON p.ad_org_id = m.org_id
WHERE p.zz_docstatus = 'DR';


UPDATE zz_program_master_data AS p
SET
  zz_docaction = CASE p.ad_org_id
    WHEN 1000010 THEN 'SO'
    WHEN 1000013 THEN 'SP'
    WHEN 1000015 THEN 'SS'
    WHEN 1000009 THEN 'SQ'
    ELSE p.zz_docaction
  END
WHERE p.zz_docstatus in ('DR','NA');

select p.documentno ,p.ad_org_id ,p.zz_docstatus ,p.zz_docaction ,
(CASE p.ad_org_id
    WHEN 1000010 THEN 'SO'
    WHEN 1000013 THEN 'SP'
    WHEN 1000015 THEN 'SS'
    WHEN 1000009 THEN 'SQ'
    ELSE p.zz_docaction
  end)
  from zz_program_master_data AS p
WHERE p.zz_docstatus in ('DR','NA');

create table t_ZZ_Program_Master_Data_1116 as
select * from ZZ_Program_Master_Data


update ZZ_Program_Master_Data p
set zz_docaction = CASE p.ad_org_id
    WHEN 1000010 THEN 'SO'
    WHEN 1000013 THEN 'SP'
    WHEN 1000015 THEN 'SS'
    WHEN 1000009 THEN 'SQ'
    ELSE p.zz_docaction
  END,
  zz_docstatus = 'DR',
  zz_date_submitted = null,
  zz_date_approved = null,
  zz_snr_mgr_lp_id = null,
  zz_date_not_approved = null
where zz_docstatus <> 'DR'
a

create table t_zz_program_master_data_2110 as
select * from zz_program_master_data zpmd 

update ZZ_Program_Master_Data p
set zz_docaction = CASE p.ad_org_id
    WHEN 1000010 THEN 'SO'
    WHEN 1000013 THEN 'SP'
    WHEN 1000015 THEN 'SS'
    WHEN 1000009 THEN 'SQ'
    ELSE p.zz_docaction
  END
where zz_docstatus = 'DR'



and documentno = '1000032'

create table t_zz_program_master_data_1711 as
select * from zz_program_master_data zpmd 

update ZZ_Program_Master_Data p
set zz_docaction = CASE p.ad_org_id
    WHEN 1000010 THEN 'SO'
    WHEN 1000013 THEN 'SP'
    WHEN 1000015 THEN 'SS'
    WHEN 1000009 THEN 'SQ'
    ELSE p.zz_docaction
  END
where zz_docstatus = 'DR'









