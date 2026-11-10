CREATE OR REPLACE FUNCTION add_underscore_id_columns_for_table(
  p_table     text,
  p_schema    text DEFAULT 'adempiere',
  p_increment bigint DEFAULT 1000000
) RETURNS void
LANGUAGE plpgsql AS $$
DECLARE
  v_schema_catalog text;
  v_table_catalog  text;

  rec record;
  v_new_col   text;
BEGIN
  -- Resolve actual catalog names (case-insensitive lookup)
  SELECT n.nspname, c.relname
  INTO   v_schema_catalog, v_table_catalog
  FROM pg_class c
  JOIN pg_namespace n ON n.oid = c.relnamespace
  WHERE lower(n.nspname) = lower(p_schema)
    AND lower(c.relname) = lower(p_table)
    AND c.relkind IN ('r','p');          -- table or partitioned table

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Table %.% not found', p_schema, p_table;
  END IF;

  /*
    Find columns that:
      - are real (attnum > 0, not dropped)
      - end with 'id' (case-insensitive)
      - and do NOT already end with '_id'
  */
  FOR rec IN
    SELECT
      a.attname                                 AS src_col,
      format_type(a.atttypid, a.atttypmod)      AS src_type,
      t.typcategory                              AS typcat
    FROM pg_attribute a
    JOIN pg_type t        ON t.oid = a.atttypid
    JOIN pg_class c       ON c.oid = a.attrelid
    JOIN pg_namespace n   ON n.oid = c.relnamespace
    WHERE n.nspname = v_schema_catalog
      AND c.relname  = v_table_catalog
      AND a.attnum > 0
      AND NOT a.attisdropped
      AND a.attname ~* 'id$'
      AND a.attname !~* '_id$'
  LOOP
    -- Only handle numeric-like types (typcategory 'N' = numeric: int, bigint, numeric/decimal, float)
    IF rec.typcat <> 'N' THEN
      RAISE NOTICE 'Skipping %.% column % (non-numeric type %)',
        v_table_catalog, rec.src_col, rec.src_type;
      CONTINUE;
    END IF;

    -- Build new column name: replace trailing 'id' with '_id' (lowercase result, Postgres style)
    v_new_col := lower(regexp_replace(rec.src_col, 'id$', '_id', 'i'));

    -- Add the new column if missing, using the same type
    EXECUTE format(
      'ALTER TABLE %I.%I ADD COLUMN IF NOT EXISTS %I %s',
      v_schema_catalog, v_table_catalog, v_new_col, rec.src_type
    );

    -- Backfill: new_col = old_col + p_increment
    EXECUTE format(
      'UPDATE %I.%I SET %I = %I + $1',
      v_schema_catalog, v_table_catalog, v_new_col, rec.src_col
    )
    USING p_increment;

    RAISE NOTICE 'Created/updated %.%: % = % + %',
      v_table_catalog, v_new_col, rec.src_col, p_increment;
  END LOOP;
END $$;

-- Example usage:
-- SELECT add_underscore_id_columns_for_table('PersonAddress');                  -- schema defaults to 'adempiere'
-- SELECT add_underscore_id_columns_for_table('PersonAddress', 'mqA');          -- case-insensitive schema/table
-- SELECT add_underscore_id_columns_for_table('personaddress', 'adempiere', 1000);
