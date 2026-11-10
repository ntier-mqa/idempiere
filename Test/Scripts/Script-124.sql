WITH bd2 AS ( 
  SELECT 
    bd.OFO_Occupation_Code_ID, 
    COALESCE(eq.Name, eq.value, '') AS race_txt, 
    COALESCE(g.Name,  g.value,  '') AS gender_txt, 
    COALESCE(dis.Name, dis.value, '') AS disabled_txt, 
    COALESCE(sa.Name, sa.value, '') AS sa_txt, 
    CASE 
      WHEN NULLIF(regexp_replace(COALESCE(bd.Birth_Year_TRUE,''), '[^0-9]', '', 'g'), '') IS NULL THEN NULL 
      ELSE (extract(year from current_date)::int 
            - NULLIF(regexp_replace(bd.Birth_Year_TRUE, '[^0-9]', '', 'g'), '')::int) 
    END AS age_years 
  FROM ZZ_WSP_ATR_Biodata_Detail bd 
  LEFT JOIN ZZ_Equity_Ref  eq   ON eq.ZZ_Equity_Ref_ID  = bd.Race_ID 
  LEFT JOIN ZZ_Gender_Ref  g    ON g.ZZ_Gender_Ref_ID   = bd.Gender_ID 
  LEFT JOIN ZZ_No_Yes_Ref  dis  ON dis.ZZ_No_Yes_Ref_ID = bd.Disabled_ID 
  LEFT JOIN ZZ_No_Yes_Ref  sa   ON sa.ZZ_No_Yes_Ref_ID  = bd.SA_Citizen_ID 
  WHERE bd.ZZ_WSP_ATR_Submitted_ID = 1000007
) 
SELECT 
  bd2.OFO_Occupation_Code_ID AS ofo_occupation_code_id, 
  SUM(CASE WHEN bd2.race_txt ILIKE '%afric%' AND bd2.gender_txt ILIKE '%male%'   THEN 1 ELSE 0 END) AS african_male_cnt, 
  SUM(CASE WHEN bd2.race_txt ILIKE '%afric%' AND bd2.gender_txt ILIKE '%female%' THEN 1 ELSE 0 END) AS african_female_cnt, 
  SUM(CASE WHEN bd2.race_txt ILIKE '%colour%' AND bd2.gender_txt ILIKE '%male%'   THEN 1 ELSE 0 END) AS coloured_male_cnt, 
  SUM(CASE WHEN bd2.race_txt ILIKE '%colour%' AND bd2.gender_txt ILIKE '%female%' THEN 1 ELSE 0 END) AS coloured_female_cnt, 
  SUM(CASE WHEN bd2.race_txt ILIKE '%indian%' AND bd2.gender_txt ILIKE '%male%'   THEN 1 ELSE 0 END) AS indian_male_cnt, 
  SUM(CASE WHEN bd2.race_txt ILIKE '%indian%' AND bd2.gender_txt ILIKE '%female%' THEN 1 ELSE 0 END) AS indian_female_cnt, 
  SUM(CASE WHEN bd2.race_txt ILIKE '%white%'  AND bd2.gender_txt ILIKE '%male%'   THEN 1 ELSE 0 END) AS white_male_cnt, 
  SUM(CASE WHEN bd2.race_txt ILIKE '%white%'  AND bd2.gender_txt ILIKE '%female%' THEN 1 ELSE 0 END) AS white_female_cnt, 
  SUM(CASE WHEN bd2.sa_txt ILIKE '%no%' THEN 1 ELSE 0 END) AS nonsa_cnt, 
  SUM(CASE WHEN bd2.disabled_txt ILIKE '%yes%' THEN 1 ELSE 0 END) AS disabled_cnt, 
  SUM(CASE WHEN bd2.age_years IS NOT NULL AND bd2.age_years < 35 THEN 1 ELSE 0 END) AS age_u35_cnt, 
  SUM(CASE WHEN bd2.age_years IS NOT NULL AND bd2.age_years BETWEEN 35 AND 55 THEN 1 ELSE 0 END) AS age_35_55_cnt, 
  SUM(CASE WHEN bd2.age_years IS NOT NULL AND bd2.age_years > 55 THEN 1 ELSE 0 END) AS age_o55_cnt, 
  SUM(CASE WHEN bd2.gender_txt ILIKE '%male%'   THEN 1 ELSE 0 END) AS total_male_cnt, 
  SUM(CASE WHEN bd2.gender_txt ILIKE '%female%' THEN 1 ELSE 0 END) AS total_female_cnt 
FROM bd2 
WHERE bd2.OFO_Occupation_Code_ID IS NOT NULL 
GROUP BY bd2.OFO_Occupation_Code_ID 
ORDER BY bd2.OFO_Occupation_Code_ID 

select * from zz_gender_ref zgr 


SELECT 
    bd.OFO_Occupation_Code_ID, 
    COALESCE(eq.name, eq.Name, '') AS race_txt, 
    COALESCE(g.name,  g.Name,  '') AS gender_txt, 
    COALESCE(dis.name, dis.Name, '') AS disabled_txt, 
    COALESCE(sa.name, sa.Name, '') AS sa_txt, 
    CASE 
      WHEN NULLIF(regexp_replace(COALESCE(bd.Birth_Year_TRUE,''), '[^0-9]', '', 'g'), '') IS NULL THEN NULL 
      ELSE (extract(year from current_date)::int 
            - NULLIF(regexp_replace(bd.Birth_Year_TRUE, '[^0-9]', '', 'g'), '')::int) 
    END AS age_years 
  FROM ZZ_WSP_ATR_Biodata_Detail bd 
  LEFT JOIN ZZ_Equity_Ref  eq   ON eq.ZZ_Equity_Ref_ID  = bd.Race_ID 
  LEFT JOIN ZZ_Gender_Ref  g    ON g.ZZ_Gender_Ref_ID   = bd.Gender_ID 
  LEFT JOIN ZZ_No_Yes_Ref  dis  ON dis.ZZ_No_Yes_Ref_ID = bd.Disabled_ID 
  LEFT JOIN ZZ_No_Yes_Ref  sa   ON sa.ZZ_No_Yes_Ref_ID  = bd.SA_Citizen_ID 
  WHERE bd.ZZ_WSP_ATR_Submitted_ID = 1000007


