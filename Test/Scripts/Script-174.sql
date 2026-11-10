WITH 
major_group_map AS ( 
  SELECT 
    value, 
    MIN(zz_wsp_atr_ofo_major_group_ref_id) AS major_group_id 
  FROM zz_wsp_atr_ofo_major_group_ref 
  GROUP BY value 
), 
bucketed_planned AS ( 
  SELECT 
    mg.major_group_id AS major_group_id, 
    CASE 
      WHEN lpr.name ILIKE '%induct%' OR lpr.value ILIKE '%induct%' THEN 'INDUCTION' 
      WHEN lpr.name ILIKE '%refres%' OR lpr.value ILIKE '%refres%' THEN 'REFRESHER' 
      WHEN lpr.name ILIKE '%ex%leave%' OR lpr.value ILIKE '%ex%leave%' 
        OR lpr.name ILIKE '%ex-leave%' OR lpr.value ILIKE '%ex-leave%' THEN 'EXLEAVE' 
      ELSE 'OTHER' 
    END AS bucket, 
    (COALESCE(w.zz_male,0) + COALESCE(w.zz_female,0))::numeric AS planned_total 
  FROM zz_wsp_atr_wsp w 
  JOIN zz_occupations_ref occ 
    ON occ.zz_occupations_ref_id = w.zz_ofo_specialisation_id 
  JOIN major_group_map mg 
    ON mg.value = LEFT(occ.value, 6) 
  JOIN zz_learning_programme_ref lpr 
    ON lpr.zz_learning_programme_ref_id = w.zz_learning_programme_type_id 
  WHERE w.zz_wsp_atr_submitted_id IN ( 1000047 )
), 
planned AS ( 
  SELECT 
    major_group_id, 
    SUM(CASE WHEN bucket='INDUCTION' THEN planned_total ELSE 0 END)::numeric AS induction_planned, 
    SUM(CASE WHEN bucket='EXLEAVE'   THEN planned_total ELSE 0 END)::numeric AS exleave_planned, 
    SUM(CASE WHEN bucket='REFRESHER' THEN planned_total ELSE 0 END)::numeric AS refresher_planned 
  FROM bucketed_planned 
  GROUP BY major_group_id 
), 
bucketed_trained AS ( 
  SELECT 
    mg.major_group_id AS major_group_id, 
    d.employee_number_id, 
    CASE 
      WHEN lpr.name ILIKE '%induct%' OR lpr.value ILIKE '%induct%' THEN 'INDUCTION' 
      WHEN lpr.name ILIKE '%refres%' OR lpr.value ILIKE '%refres%' THEN 'REFRESHER' 
      WHEN lpr.name ILIKE '%ex%leave%' OR lpr.value ILIKE '%ex%leave%' 
        OR lpr.name ILIKE '%ex-leave%' OR lpr.value ILIKE '%ex-leave%' THEN 'EXLEAVE' 
      ELSE 'OTHER' 
    END AS bucket 
  FROM zz_wsp_atr_atr_detail d 
  JOIN zz_learning_programme_ref lpr 
    ON lpr.zz_learning_programme_ref_id = d.qualification_type_id 
  JOIN zz_wsp_atr_biodata_detail bd 
    ON bd.ZZ_WSP_Employees_ID = d.ZZ_WSP_Employees_ID 
   AND bd.zz_wsp_atr_submitted_id = d.zz_wsp_atr_submitted_id 
  JOIN zz_occupations_ref occ 
    ON occ.zz_occupations_ref_id = bd.ofo_occupation_code_id 
  JOIN major_group_map mg 
    ON mg.value = LEFT(occ.value, 6) 
  WHERE d.zz_wsp_atr_submitted_id IN ( 1000047 )
    AND d.employee_number_id IS NOT NULL 
), 
trained AS ( 
  SELECT 
    major_group_id, 
    COUNT(DISTINCT CASE WHEN bucket='INDUCTION' THEN employee_number_id END)::numeric AS induction_trained, 
    COUNT(DISTINCT CASE WHEN bucket='EXLEAVE'   THEN employee_number_id END)::numeric AS exleave_trained, 
    COUNT(DISTINCT CASE WHEN bucket='REFRESHER' THEN employee_number_id END)::numeric AS refresher_trained 
  FROM bucketed_trained 
  GROUP BY major_group_id 
), 
merged AS ( 
  SELECT 
    COALESCE(p.major_group_id, t.major_group_id) AS major_group_id, 
    COALESCE(t.induction_trained, 0)::numeric AS induction_trained, 
    COALESCE(t.exleave_trained,   0)::numeric AS exleave_trained, 
    COALESCE(t.refresher_trained, 0)::numeric AS refresher_trained, 
    COALESCE(p.induction_planned, 0)::numeric AS induction_planned, 
    COALESCE(p.exleave_planned,   0)::numeric AS exleave_planned, 
    COALESCE(p.refresher_planned, 0)::numeric AS refresher_planned 
  FROM planned p 
  FULL OUTER JOIN trained t 
    ON t.major_group_id = p.major_group_id 
) 
SELECT 
  m.major_group_id, 
  m.induction_trained, 
  m.exleave_trained, 
  m.refresher_trained, 
  m.induction_planned, 
  m.exleave_planned, 
  m.refresher_planned 
FROM merged m 
ORDER BY m.major_group_id;

