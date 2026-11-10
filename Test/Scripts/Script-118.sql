select ZZ_Application_Form_ID,count(*) from 
ZZ_FormDiscipline
where ZZ_FormDiscipline.zznoemployedlearners > 0
group by ZZ_Application_Form_ID,zz_learnerships_id

zz_learnerships_id


select *
from ZZ_FormDiscipline
where ZZ_Application_Form_ID = 1000633

select max(ZZ_Application_Form_ID),count(*) 
from ZZLearnersApplied
where zzlearnersapplied.zznoemployedlearners > 0
group by ZZ_Application_Form_ID,zz_trade_id




select * from ZZLearnersApplied

select documentno
from zz_application_form zaf 
where zaf.zz_application_form_id  = 1000633

select *
from zzlearnersapplied z 
where zz_application_form_id  = 1000581




select *
from zz_formdiscipline zf

select * 
 from v_zz_application_form_learners_totals la
  where la.ZZ_Application_Form_ID = 1000633
  
  
  SELECT
        d1.ZZ_Application_Form_ID,
        SUM(d1.zznounemployedlearners) AS zznounemployedlearners,
        SUM(d1.zznoemployedlearners)   AS zznoemployedlearners
    FROM (
        SELECT
            ZZ_Application_Form_ID,
            zz_learnerships_id,
            SUM(COALESCE(zznounemployedlearners, 0)) AS zznounemployedlearners,
            SUM(COALESCE(zznoemployedlearners, 0))   AS zznoemployedlearners
        FROM ZZ_FormDiscipline
        GROUP BY ZZ_Application_Form_ID, zz_learnerships_id
    ) d1
    where d1.zz_application_form_id  = 1000633
    
    GROUP BY d1.ZZ_Application_Form_ID
    
    
      SELECT
        d1.ZZ_Application_Form_ID,
        d1.zznounemployedlearners AS zznounemployedlearners,
        d1.zznoemployedlearners   AS zznoemployedlearners
    FROM (
        SELECT
            ZZ_Application_Form_ID,
            zz_learnerships_id,
            max(COALESCE(zznounemployedlearners, 0)) AS zznounemployedlearners,
            max(COALESCE(zznoemployedlearners, 0))   AS zznoemployedlearners
        FROM ZZ_FormDiscipline
        GROUP BY ZZ_Application_Form_ID, zz_learnerships_id
    ) d1
    where d1.zz_application_form_id  = 1000633
    
    
    
    
    
  
  
  
  