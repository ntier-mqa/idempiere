WITH emp AS (
  SELECT DISTINCT ON (a.zz_wsp_employees_id)
    a.zz_wsp_employees_id AS emp_id
  FROM zz_wsp_atr_atr_detail a
  WHERE a.zz_wsp_atr_submitted_id IN (1000044)
    AND a.isactive = 'Y'
    AND a.zz_wsp_employees_id IS NOT NULL
  ORDER BY
    a.zz_wsp_employees_id,
    a.row_no NULLS LAST,
    a.zz_wsp_atr_atr_detail_id
),
bio AS (
  SELECT
    e.emp_id,
    b.gender_id,
    b.race_id,
    b.disabled_id,
    b.sa_citizen_id,
    b.birth_year_true,
    b.ofo_specialisation_id
  FROM emp e
  JOIN zz_wsp_atr_biodata_detail b
    ON b.zz_wsp_employees_id = e.emp_id
   AND b.zz_wsp_atr_submitted_id IN (1000044)
),
occ AS (
  SELECT
    bio.*,
    sf.value AS ofo_value
  FROM bio
  LEFT JOIN zz_specializations_ref sf
    ON sf.zz_specializations_ref_id = bio.ofo_specialisation_id
  LEFT JOIN zz_occupations_ref o
    ON o.zz_occupations_ref_id = sf.zz_occupations_ref_id
),
mg AS (
  SELECT
    occ.*,
    mgref.zz_wsp_atr_ofo_major_group_ref_id AS major_group_id
  FROM occ
  LEFT JOIN zz_wsp_atr_ofo_major_group_ref mgref
    ON mgref.value = substring(occ.ofo_value from 1 for 6)
)
SELECT
  mg.major_group_id,
  SUM(CASE WHEN eq.name ILIKE 'African%'  AND ge.name ILIKE 'Male%'   THEN 1 ELSE 0 END) AS african_male,
  SUM(CASE WHEN eq.name ILIKE 'African%'  AND ge.name ILIKE 'Female%' THEN 1 ELSE 0 END) AS african_female,
  SUM(CASE WHEN eq.name ILIKE 'Coloured%' AND ge.name ILIKE 'Male%'   THEN 1 ELSE 0 END) AS coloured_male,
  SUM(CASE WHEN eq.name ILIKE 'Coloured%' AND ge.name ILIKE 'Female%' THEN 1 ELSE 0 END) AS coloured_female,
  SUM(CASE WHEN eq.name ILIKE 'Indian%'   AND ge.name ILIKE 'Male%'   THEN 1 ELSE 0 END) AS indian_male,
  SUM(CASE WHEN eq.name ILIKE 'Indian%'   AND ge.name ILIKE 'Female%' THEN 1 ELSE 0 END) AS indian_female,
  SUM(CASE WHEN eq.name ILIKE 'White%'    AND ge.name ILIKE 'Male%'   THEN 1 ELSE 0 END) AS white_male,
  SUM(CASE WHEN eq.name ILIKE 'White%'    AND ge.name ILIKE 'Female%' THEN 1 ELSE 0 END) AS white_female,
  SUM(CASE WHEN ge.name ILIKE 'Male%'   THEN 1 ELSE 0 END) AS total_male,
  SUM(CASE WHEN ge.name ILIKE 'Female%' THEN 1 ELSE 0 END) AS total_female,
  SUM(CASE WHEN dis.value = 'Y' THEN 1 ELSE 0 END) AS disabled_cnt,
  SUM(CASE WHEN sa.value = 'N' THEN 1 ELSE 0 END) AS nonsa_cnt,
  SUM(
    CASE
      WHEN mg.birth_year_true ~ '^[0-9]{4}$'
       AND (2024 - mg.birth_year_true::int) < 35
      THEN 1 ELSE 0
    END
  ) AS age_u35,
  SUM(
    CASE
      WHEN mg.birth_year_true ~ '^[0-9]{4}$'
       AND (2024 - mg.birth_year_true::int) BETWEEN 35 AND 55
      THEN 1 ELSE 0
    END
  ) AS age_35_55,
  SUM(
    CASE
      WHEN mg.birth_year_true ~ '^[0-9]{4}$'
       AND (2024 - mg.birth_year_true::int) > 55
      THEN 1 ELSE 0
    END
  ) AS age_o55
FROM mg
LEFT JOIN zz_equity_ref eq
  ON eq.zz_equity_ref_id = mg.race_id
LEFT JOIN zz_gender_ref ge
  ON ge.zz_gender_ref_id = mg.gender_id
LEFT JOIN zz_no_yes_ref dis
  ON dis.zz_no_yes_ref_id = mg.disabled_id
LEFT JOIN zz_no_yes_ref sa
  ON sa.zz_no_yes_ref_id = mg.sa_citizen_id
WHERE mg.major_group_id IS NOT NULL
GROUP BY mg.major_group_id
ORDER BY mg.major_group_id;






WITH emp AS (
  SELECT DISTINCT ON (a.zz_wsp_employees_id)
    a.zz_wsp_employees_id AS emp_id
  FROM zz_wsp_atr_atr_detail a
  WHERE a.zz_wsp_atr_submitted_id IN (1000044)
    AND a.isactive = 'Y'
    AND a.zz_wsp_employees_id IS NOT NULL
  ORDER BY
    a.zz_wsp_employees_id,
    a.row_no NULLS LAST,
    a.zz_wsp_atr_atr_detail_id
),
bio AS (
  SELECT
    e.emp_id,
    b.gender_id,
    b.race_id,
    b.disabled_id,
    b.sa_citizen_id,
    b.birth_year_true,
    b.ofo_specialisation_id
  FROM emp e
  JOIN zz_wsp_atr_biodata_detail b
    ON b.zz_wsp_employees_id = e.emp_id
   AND b.zz_wsp_atr_submitted_id IN (1000044)
),
occ AS (
  SELECT
    bio.*,
    o.value AS ofo_value,
    sf.zz_occupations_ref_id
  FROM bio
  LEFT JOIN zz_specializations_ref sf
    ON sf.zz_specializations_ref_id = bio.ofo_specialisation_id
  LEFT JOIN zz_occupations_ref o
    ON o.zz_occupations_ref_id = sf.zz_occupations_ref_id
)
select occ.* from occ



mg AS (
  SELECT
    occ.*,
    mgref.zz_wsp_atr_ofo_major_group_ref_id AS major_group_id
  FROM occ
  LEFT JOIN zz_wsp_atr_ofo_major_group_ref mgref
    ON mgref.value = substring(occ.ofo_value from 1 for 6)
)
SELECT *
FROM mg
ORDER BY emp_id;


select *
from zz_wsp_atr_ofo_major_group_ref


select *
from zz_occupations_ref






