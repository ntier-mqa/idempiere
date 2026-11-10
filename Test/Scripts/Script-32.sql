CREATE OR REPLACE FUNCTION rename_col_if_exists(p_table text, p_old text, p_new text)
RETURNS void LANGUAGE plpgsql AS $$
BEGIN
  IF EXISTS (
    SELECT 1
    FROM pg_catalog.pg_attribute a
    JOIN pg_catalog.pg_class c     ON c.oid = a.attrelid
    JOIN pg_catalog.pg_namespace n ON n.oid = c.relnamespace
    WHERE n.nspname = 'adempiere'          -- << was missing quotes
      AND c.relname = p_table
      AND a.attname = p_old
      AND a.attnum > 0
      AND NOT a.attisdropped
  ) THEN
    EXECUTE format(
      'ALTER TABLE %I.%I RENAME COLUMN %I TO %I',
      'adempiere', p_table, p_old, p_new    -- << schema passed as identifier
    );
  END IF;
END $$;

-- usage:
SELECT rename_col_if_exists('test_1','updated','updated_old');
