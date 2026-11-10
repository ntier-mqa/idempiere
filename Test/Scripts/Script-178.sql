SELECT
    COALESCE((SELECT y.FiscalYear
              FROM ZZ_WSP_ATR_Report r2
              LEFT JOIN ZZ_WSP_ATR_Submitted s2 ON s2.ZZ_WSP_ATR_Submitted_ID = r2.ZZ_WSP_ATR_Submitted_ID
              LEFT JOIN C_Year y ON y.C_Year_ID = s2.ZZ_FinYear_ID
              WHERE r2.ZZ_WSP_ATR_Report_ID = 1000030), '') AS fiscal_year,
    COALESCE(occ.Value, '') AS occ_code,
    COALESCE(occ.Name,  '') AS occ_title,
    COALESCE(lpt.Name, '')  AS programme_type,
    COALESCE(lp.Name,  '')  AS learning_programme,
    COALESCE(t.ZZ_Qualification, '') AS qualification_txt,
    COALESCE(t.ZZ_Male,0)::int     AS male_cnt,
    COALESCE(t.ZZ_Female,0)::int   AS female_cnt,
    COALESCE(t.ZZ_African,0)::int  AS african_cnt,
    COALESCE(t.ZZ_Coloured,0)::int AS coloured_cnt,
    COALESCE(t.ZZ_Indian,0)::int   AS indian_cnt,
    COALESCE(t.ZZ_White,0)::int    AS white_cnt,
    COALESCE(t.ZZ_Disabled,0)::int AS disabled_cnt,
    ( COALESCE(t.ZZ_African,0)
    + COALESCE(t.ZZ_Coloured,0)
    + COALESCE(t.ZZ_Indian,0)
    + COALESCE(t.ZZ_White,0)
    )::int AS total_to_be_trained
FROM ZZ_WSP_ATR_Summ_Planned_Emp_Training_Inter_Rep t
LEFT JOIN ZZ_Occupations_Ref occ
       ON occ.ZZ_Occupations_Ref_ID = t.ZZ_OFO_Specialisation_ID
LEFT JOIN ZZ_Learning_Programme_Ref lpt
       ON lpt.ZZ_Learning_Programme_Ref_ID = t.ZZ_Learning_Programme_Type_ID
LEFT JOIN ZZ_Qualification_Type_Details_Ref lp
       ON lp.ZZ_Qualification_Type_Details_Ref_ID = t.ZZ_Learning_Programme_ID
WHERE t.ZZ_WSP_ATR_Report_ID = 1000030
  AND COALESCE(t.ZZ_Report_Section,'') = '4.3.1'
ORDER BY t.Row_No, occ.Value, lp.Name


