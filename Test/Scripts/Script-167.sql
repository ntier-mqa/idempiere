DO $$
DECLARE
    r RECORD;
BEGIN

FOR r IN
    SELECT
        tc.table_schema,
        tc.table_name,
        kcu.column_name
    FROM information_schema.table_constraints tc
    JOIN information_schema.key_column_usage kcu
         ON tc.constraint_name = kcu.constraint_name
    WHERE tc.constraint_type = 'FOREIGN KEY'
    AND tc.constraint_name IN (
        SELECT conname
        FROM pg_constraint
        WHERE confrelid = 'C_InvoiceBatch_ID'::regclass
    )
LOOP

    EXECUTE format(
        'DELETE FROM %I.%I Where ZZ_IS_WSP_ATR = ''Y''',
        r.table_schema,
        r.table_name,
        r.column_name
    );

END LOOP;

END $$;

DELETE FROM C_InvoiceBatch where ZZ_IS_WSP_ATR = 'Y'

