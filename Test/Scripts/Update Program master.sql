create table t_ZZ_Program_Master_Data_160126 as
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


WITH map(org_id, action) AS (
  VALUES (1000010,'SO'), (1000013,'SP'), (1000015,'SS'), (1000009,'SQ')
)
SELECT p.zz_program_master_data_id, p.ad_org_id, p.zz_docaction AS old_action, m.action AS new_action,p.documentno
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

select documentno from zz_program_master_data zpmd where zpmd.zz_program_master_data_id  = 1000060

select ad_org_id,name
from ad_org
order by ad_org

select description from zz_program_master_data 
order by description
SELECT p.zz_program_master_data_id, p.title, p.ad_org_id,
    p.zz_docstatus AS current_docstatus, p.zz_docaction AS current_docaction,
    p.zz_date_submitted, p.zz_date_approved, p.zz_snr_mgr_lp_id, p.zz_date_not_approved,
    CASE p.ad_org_id
        WHEN 1000010 THEN 'SO'
        WHEN 1000013 THEN 'SP'
        WHEN 1000015 THEN 'SS'
        WHEN 1000009 THEN 'SQ'
        ELSE p.zz_docaction
    END AS new_docaction
FROM ZZ_Program_Master_Data p
WHERE zz_docstatus <> 'DR'
  AND p.title ILIKE ANY (ARRAY[
        'ARTISAN DEVELOPMENT GRANT',
        'AET GRANT',
        'OCCUPATIONAL HEALTH AND SAFETY (OHS)',
        'NON-ARTISAN DEVELOPMENT GRANT',
        'INTERNSHIP PROGRAMME',
        'WORKPLACE COACH DEVELOPMENT / TRAINING',
        'WORKER INITIATED TRAINING PROGRAMME'
  ]);


UPDATE ZZ_Program_Master_Data p
SET zz_docaction = CASE p.ad_org_id
        WHEN 1000010 THEN 'SO'
        WHEN 1000013 THEN 'SP'
        WHEN 1000015 THEN 'SS'
        WHEN 1000009 THEN 'SQ'
        ELSE p.zz_docaction
    END,
    zz_docstatus = 'DR',
    zz_date_submitted = NULL,
    zz_date_approved = NULL,
    zz_snr_mgr_lp_id = NULL,
    zz_date_not_approved = NULL
WHERE zz_docstatus <> 'DR'
  AND p.title ILIKE ANY (ARRAY[
        'ARTISAN DEVELOPMENT GRANT',
        'AET GRANT',
        'OCCUPATIONAL HEALTH AND SAFETY (OHS)',
        'NON-ARTISAN DEVELOPMENT GRANT',
        'INTERNSHIP PROGRAMME',
        'WORKPLACE COACH DEVELOPMENT / TRAINING',
        'WORKER INITIATED TRAINING PROGRAMME'
  ]);

--------------
14/10/2026

create table t_zz_program_master_data_14102026 as
select * from zz_program_master_data zpmd 

UPDATE ZZ_Program_Master_Data p
set ad_org_id = 1000013
WHERE  documentno = '1000051'
and ad_org_id = 1000015

select ad_org_id,name from ad_org where name = 'SRU'

select ad_org_id,name from ad_org where name = 'LP:Projects'

UPDATE ZZ_Program_Master_Data p
SET zz_docaction = CASE p.ad_org_id
        WHEN 1000010 THEN 'SO'
        WHEN 1000013 THEN 'SP'
        WHEN 1000015 THEN 'SS'
        WHEN 1000009 THEN 'SQ'
        ELSE p.zz_docaction
    END,
    zz_docstatus = 'DR',
    zz_date_submitted = NULL,
    zz_date_approved = NULL,
    zz_snr_mgr_lp_id = NULL,
    zz_date_not_approved = null
WHERE zz_docstatus <> 'DR' and
documentno = '1000051'

select *
from ZZ_Program_Master_Data
where documentno = '1000051'

select name, email,password, ad_client_id from ad_user where email = 'martinaugustine91@gmail.com'



create table t_zz_program_master_data_15102026 as
select * from zz_program_master_data zpmd 


select *
from ZZ_Program_Master_Data
where documentno = '1000051'
and ad_org_id = 1000013

UPDATE ZZ_Program_Master_Data p
set ad_org_id = 1000013
WHERE  documentno = '1000051'
and ad_org_id = 1000015

UPDATE ZZ_Program_Master_Data p
SET zz_docaction = CASE p.ad_org_id
        WHEN 1000010 THEN 'SO'
        WHEN 1000013 THEN 'SP'
        WHEN 1000015 THEN 'SS'
        WHEN 1000009 THEN 'SQ'
        ELSE p.zz_docaction
    END,
    zz_docstatus = 'DR',
    zz_date_submitted = NULL,
    zz_date_approved = NULL,
    zz_snr_mgr_lp_id = NULL,
    zz_date_not_approved = null
WHERE --zz_docstatus <> 'DR' and  // already draft.  just need to change the org to LP:projects
documentno = '1000051' and p.zz_program_master_data_id  = 1000088


create table t_zz_program_master_data_15102026_2 as
select * from zz_program_master_data zpmd 

select *
from ZZ_Program_Master_Data
where documentno = '1000052'
and ad_org_id = 0

UPDATE ZZ_Program_Master_Data p
set ad_org_id = 1000013
WHERE  documentno = '1000052'
and ad_org_id = 0 and zz_program_master_data_id = 1000087


UPDATE ZZ_Program_Master_Data p
SET zz_docaction = CASE p.ad_org_id
        WHEN 1000010 THEN 'SO'
        WHEN 1000013 THEN 'SP'
        WHEN 1000015 THEN 'SS'
        WHEN 1000009 THEN 'SQ'
        ELSE p.zz_docaction
    END,
    zz_docstatus = 'DR',
    zz_date_submitted = NULL,
    zz_date_approved = NULL,
    zz_snr_mgr_lp_id = NULL,
    zz_date_not_approved = null
WHERE --zz_docstatus <> 'DR' and  // already draft.  just need to change the org to LP:projects
documentno = '1000052' and p.zz_program_master_data_id  = 1000087

