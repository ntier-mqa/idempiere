SELECT y.FiscalYear 
            FROM zz_sdr_configuration s
            Join C_Year y on s.ZZ_FinYear_ID = y.C_Year_ID 
            wHERE s.ad_client_id=1000000 AND s.isactive='Y' 
            ORDER BY s.updated DESC 
            FETCH FIRST 1 ROWS ONLY