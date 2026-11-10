SELECT AD_InfoColumn_ID, AD_InfoWindow_ID, Name, ColumnName, SelectClause, IsKey
FROM AD_InfoColumn
WHERE SelectClause ILIKE '%C_Invoice_v_ID%';