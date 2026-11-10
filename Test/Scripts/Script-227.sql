DO $$
DECLARE
    rec RECORD;
    cnt BIGINT;
BEGIN
    FOR rec IN
        SELECT table_schema, table_name
        FROM information_schema.tables
        WHERE table_type = 'BASE TABLE'
          AND table_name ILIKE '%_ref'
        ORDER BY table_name
    LOOP
        EXECUTE format('SELECT COUNT(*) FROM %I.%I', rec.table_schema, rec.table_name) INTO cnt;
        RAISE NOTICE '%.% => %', rec.table_schema, rec.table_name, cnt;
    END LOOP;
END $$;