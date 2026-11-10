SELECT COALESCE(SUM(coalesce(zz_male,0) + coalesce(zz_female,0)),0) 
	        FROM ZZ_WSP_ATR_WSP 
	        WHERE ZZ_WSP_ATR_Submitted_ID=1000029
	        
	        
	        SELECT SUM(zz_male)
	        FROM ZZ_WSP_ATR_WSP 
	        WHERE ZZ_WSP_ATR_Submitted_ID=1000029
	        
	        
	        SELECT SUM(zz_female)
	        FROM ZZ_WSP_ATR_WSP 
	        WHERE ZZ_WSP_ATR_Submitted_ID=1000029
	        
	        
	        select 1 + null 

