SELECT y.C_Year_ID
FROM zz_sdr_configuration s
JOIN C_Year y ON s.ZZ_FinYear_ID = y.C_Year_ID
WHERE s.ad_client_id = 1000000 
  AND s.isactive = 'Y'
ORDER BY s.updated DESC
FETCH FIRST 1 ROWS ONLY;