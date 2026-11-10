SELECT * FROM ZZ_WSP_ATR_Veri_Checklist WHERE ZZ_WSP_ATR_Veri_Checklist_ID=1000181


delete from ZZ_WSP_ATR_Veri_Checklist 
WHERE createdby = 1000016


SELECT
    tc.table_schema,
    tc.table_name,
    kcu.column_name
FROM information_schema.table_constraints tc
JOIN information_schema.key_column_usage kcu
     ON tc.constraint_name = kcu.constraint_name
WHERE tc.constraint_type = 'FOREIGN KEY'
AND kcu.ordinal_position = 1
AND tc.constraint_name IN (
    SELECT conname
    FROM pg_constraint
    WHERE confrelid = 'zz_wsp_atr_submitted'::regclass
);

