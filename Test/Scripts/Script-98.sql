 SELECT ZZ_Open_Application_ID 
	            FROM adempiere.ZZ_Open_Application 
	            WHERE IsActive='Y' 
	              AND now() BETWEEN StartDate AND EndDate 
	              AND ZZ_DocStatus='AP' 
	            ORDER BY StartDate DESC, EndDate DESC, ZZ_Open_Application_ID DESC 
	            LIMIT 1