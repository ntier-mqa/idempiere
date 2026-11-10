CREATE OR REPLACE FUNCTION add_underscore_id_columns_for_table(
  p_table     text,
  p_schema    text DEFAULT 'adempiere',
  p_increment bigint DEFAULT 1000000
) RETURNS void
LANGUAGE plpgsql AS $$
DECLARE
  v_schema_catalog text;   -- actual schema name as stored
  v_table_catalog  text;   -- actual table name as stored
  rec record;
  v_new_col text;
BEGIN
  -- Resolve actual catalog names (case-insensitive inputs)
  SELECT n.nspname, c.relname
  INTO   v_schema_catalog, v_table_catalog
  FROM pg_class c
  JOIN pg_namespace n ON n.oid = c.relnamespace
  WHERE lower(n.nspname) = lower(p_schema)
    AND lower(c.relname) = lower(p_table)
    AND c.relkind IN ('r','p');

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Table %.% not found', p_schema, p_table;
  END IF;

  -- Find columns: end with 'id' (but not already '_id'), numeric type, and NOT exactly 'id'
  FOR rec IN
    SELECT
      a.attname                            AS src_col,
      format_type(a.atttypid, a.atttypmod) AS src_type,
      t.typcategory                        AS typcat
    FROM pg_attribute a
    JOIN pg_type t      ON t.oid = a.atttypid
    JOIN pg_class c     ON c.oid = a.attrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE n.nspname = v_schema_catalog
      AND c.relname  = v_table_catalog
      AND a.attnum > 0
      AND NOT a.attisdropped
      AND a.attname ~* 'id$'          -- ends with id
      AND a.attname !~* '_id$'        -- but not already _id
      AND lower(a.attname) <> 'id'    -- ignore exact 'id'
  LOOP
    -- Only numeric types (int, bigint, numeric/decimal, float, etc.)
    IF rec.typcat <> 'N' THEN
      RAISE NOTICE 'Skipping %.% column % (non-numeric type %)',
        v_schema_catalog, v_table_catalog, rec.src_col, rec.src_type;
      CONTINUE;
    END IF;

    -- New column name (snake_case): e.g. PersonID -> person_id
    v_new_col := lower(regexp_replace(rec.src_col, 'id$', '_id', 'i'));

    -- Create the new column (same data type) if missing
    EXECUTE format(
      'ALTER TABLE %I.%I ADD COLUMN IF NOT EXISTS %I %s',
      v_schema_catalog, v_table_catalog, v_new_col, rec.src_type
    );

    -- Backfill only where original is NOT NULL and NOT 0 (and avoid redundant writes)
    EXECUTE format(
      'UPDATE %I.%I
         SET %I = %I + $1
       WHERE %I IS NOT NULL
         AND %I <> 0
         AND (%I IS DISTINCT FROM %I + $1)',
      v_schema_catalog, v_table_catalog,
      v_new_col, rec.src_col,
      rec.src_col,
      rec.src_col,
      v_new_col, rec.src_col
    )
    USING p_increment;

    RAISE NOTICE 'Created/updated %.%: % <- % + % (skipped rows where % is NULL or 0)',
      v_schema_catalog, v_table_catalog, v_new_col, rec.src_col, p_increment, rec.src_col;
  END LOOP;
END $$;

-- Examples:
-- SELECT add_underscore_id_columns_for_table('PersonAddress');  -- schema defaults to 'adempiere'
-- SELECT add_underscore_id_columns_for_table('PERSONADDRESS', 'ADEMPIERE', 1000000);


-- Examples (all work regardless of input casing):
-- SELECT add_underscore_id_columns_for_table('PersonAddress');               -- schema defaults to 'adempiere'
-- SELECT add_underscore_id_columns_for_table('personaddress', 'ADEMPIERE');
-- SELECT add_underscore_id_columns_for_table('PERSONADDRESS', 'adempiere', 1000);


 SELECT add_underscore_id_columns_for_table('PersonAddress'); 
select * from personaddress
limit 20

select *
from person p 
where person_id = 1403361

SELECT drop_primary_keys_bulk('adempiere', 'lkpsuburb,lkpcity', false, true);

SELECT drop_primary_keys_bulk('adempiere','lkpsuburb,lkpcity', false, true); 

SELECT drop_primary_keys_bulk('adempiere','lkpsuburb, lkpcity, lkpmunicipality, lkpurbanrural, lkpprovince, lkphealthfunctioningstatus, lkphealthfunctioningrating', false, true); 




-- Example usage:
-- SELECT add_underscore_id_columns_for_table('PersonAddress');                  -- schema defaults to 'adempiere'
-- SELECT add_underscore_id_columns_for_table('PersonAddress', 'mqA');          -- case-insensitive schema/table
-- SELECT add_underscore_id_columns_for_table('personaddress', 'adempiere', 1000);
