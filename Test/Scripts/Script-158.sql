SELECT 
                bio.*, 
               o.value AS ofo_value 
              FROM zz_wsp_atr_biodata_detail bio 
              LEFT JOIN ZZ_Specializations_Ref  sf 
                ON sf.ZZ_Specializations_Ref_id = bio.ofo_specialisation_id 
              LEFT JOIN zz_occupations_ref o 
                ON o.zz_occupations_ref_id = sf.zz_occupations_ref_id 