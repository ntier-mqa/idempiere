


DO $$
DECLARE
    r RECORD;
    cnt INTEGER;
BEGIN
    -- Step 1: Update all FK references from 1000101 -> 1000042
    FOR r IN
        SELECT cl.relname AS table_name, att.attname AS column_name
        FROM pg_constraint con
        JOIN pg_class cl ON cl.oid = con.conrelid
        JOIN pg_class ref ON ref.oid = con.confrelid
        JOIN pg_attribute att ON att.attrelid = con.conrelid AND att.attnum = ANY(con.conkey)
        WHERE con.contype = 'f'
          AND ref.relname = 'ad_role'
        ORDER BY cl.relname
    LOOP
        EXECUTE format(
            'SELECT COUNT(*) FROM %I WHERE %I = 1000101',
            r.table_name, r.column_name
        ) INTO cnt;

        IF cnt > 0 THEN
            EXECUTE format(
                'UPDATE %I SET %I = 1000042 WHERE %I = 1000101',
                r.table_name, r.column_name, r.column_name
            );
            GET DIAGNOSTICS cnt = ROW_COUNT;
            RAISE NOTICE 'Updated % rows in %.%', cnt, r.table_name, r.column_name;
        END IF;
    END LOOP;

    -- Step 2: Update the PK on ad_role itself
    UPDATE ad_role SET ad_role_id = 1000042 WHERE ad_role_id = 1000101;
    GET DIAGNOSTICS cnt = ROW_COUNT;
    RAISE NOTICE 'Updated % rows in ad_role (PK)', cnt;
END $$;