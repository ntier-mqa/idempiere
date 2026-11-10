select * from lkpEquity

CREATE OR REPLACE FUNCTION add_id_uu_columns(
  p_schema  text,
  p_table   text,
  p_src_id  text DEFAULT 'id'
) RETURNS void
LANGUAGE plpgsql AS $$
DECLARE
  v_schema  text := lower(p_schema);
  v_table   text := lower(p_table);
  tbl_id_col text := lower(p_table) || '_id';
  tbl_uu_col text := lower(p_table) || '_uu';
  has_src_id boolean;
BEGIN
  -- Ensure table exists (case-insensitive)
  PERFORM 1
  FROM pg_class c
  JOIN pg_namespace n ON n.oid = c.relnamespace
  WHERE lower(n.nspname) = v_schema
    AND lower(c.relname) = v_table
    AND c.relkind IN ('r','p');  -- regular or partitioned table
  IF NOT FOUND THEN
    RAISE EXCEPTION 'Table %.% not found', p_schema, p_table;
  END IF;

  -- Ensure source ID column exists (case-insensitive)
  SELECT EXISTS (
    SELECT 1
    FROM pg_attribute a
    JOIN pg_class c ON c.oid = a.attrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE lower(n.nspname) = v_schema
      AND lower(c.relname) = v_table
      AND lower(a.attname) = lower(p_src_id)
      AND a.attnum > 0
      AND NOT a.attisdropped
  ) INTO has_src_id;

  IF NOT has_src_id THEN
    RAISE EXCEPTION 'Source column "%" does not exist on table %.%', p_src_id, p_schema, p_table;
  END IF;

  -- Add the columns if missing
  EXECUTE format(
    'ALTER TABLE %I.%I ADD COLUMN IF NOT EXISTS %I NUMERIC(10);',
    v_schema, v_table, tbl_id_col
  );
  EXECUTE format(
    'ALTER TABLE %I.%I ADD COLUMN IF NOT EXISTS %I VARCHAR(36);',
    v_schema, v_table, tbl_uu_col
  );

  -- Populate <table>_id = 1000000 + <source_id>
  EXECUTE format(
    'UPDATE %I.%I SET %I = 1000000 + %I;',
    v_schema, v_table, tbl_id_col, lower(p_src_id)
  );

  -- Populate <table>_uu with random UUID
  IF to_regprocedure('gen_random_uuid()') IS NOT NULL THEN
    EXECUTE format(
      'UPDATE %I.%I SET %I = gen_random_uuid()::text;',
      v_schema, v_table, tbl_uu_col
    );
  ELSIF to_regprocedure('uuid_generate_v4()') IS NOT NULL THEN
    EXECUTE format(
      'UPDATE %I.%I SET %I = uuid_generate_v4()::text;',
      v_schema, v_table, tbl_uu_col
    );
  ELSE
    RAISE EXCEPTION 'No UUID function found. Run: CREATE EXTENSION pgcrypto;  (or uuid-ossp).';
  END IF;
END $$;

-- Example usage (case-insensitive):
SELECT add_id_uu_columns('Adempiere', 'Lkpequity', 'ID');

CREATE OR REPLACE FUNCTION add_id_uu_columns_bulk(
  p_default_schema text,
  p_tables_csv     text,             -- e.g. 'table_a, table_b, other.schema_table'
  p_src_id         text DEFAULT 'id',
  p_stop_on_error  boolean DEFAULT false
) RETURNS void
LANGUAGE plpgsql AS $$
DECLARE
  raw_item   text;
  item       text;
  v_schema   text;
  v_table    text;
BEGIN
  IF p_tables_csv IS NULL OR btrim(p_tables_csv) = '' THEN
    RAISE EXCEPTION 'p_tables_csv is empty';
  END IF;

  -- Split on commas, trimming surrounding spaces
  FOR raw_item IN
    SELECT regexp_split_to_table(p_tables_csv, '\s*,\s*')
  LOOP
    -- Strip optional double-quotes and trim again
    item := btrim(replace(replace(raw_item, '"', ''), '''', ''));

    -- Skip empties
    IF item = '' THEN
      CONTINUE;
    END IF;

    -- Allow schema-qualified entries; else use default schema
    IF strpos(item, '.') > 0 THEN
      v_schema := split_part(item, '.', 1);
      v_table  := split_part(item, '.', 2);
      IF v_table = '' THEN
        -- Edge case: "schema." -> treat as empty, skip
        RAISE NOTICE 'Skipping invalid entry "%"', raw_item;
        CONTINUE;
      END IF;
    ELSE
      v_schema := p_default_schema;
      v_table  := item;
    END IF;

    BEGIN
      PERFORM add_id_uu_columns(v_schema, v_table, p_src_id);
      RAISE NOTICE 'Processed %.% (src id "%")', v_schema, v_table, p_src_id;
    EXCEPTION
      WHEN OTHERS THEN
        IF p_stop_on_error THEN
          RAISE; -- bubble up
        ELSE
          RAISE NOTICE 'Skipping %.% due to error: %', v_schema, v_table, SQLERRM;
        END IF;
    END;
  END LOOP;
END $$;

-- 1) Drop the primary key from a single table
CREATE OR REPLACE FUNCTION drop_primary_key(
  p_schema   text,
  p_table    text,
  p_cascade  boolean DEFAULT false
) RETURNS void
LANGUAGE plpgsql AS $$
DECLARE
  v_exists    boolean;
  v_schema    text;
  v_table     text;
  v_pk_name   text;
BEGIN
  -- Does the table exist? (case-insensitive lookup)
  SELECT TRUE, n.nspname, c.relname
    INTO v_exists, v_schema, v_table
  FROM pg_class c
  JOIN pg_namespace n ON n.oid = c.relnamespace
  WHERE lower(n.nspname) = lower(p_schema)
    AND lower(c.relname) = lower(p_table)
    AND c.relkind IN ('r','p');   -- regular or partitioned table

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Table %.% not found', p_schema, p_table;
  END IF;

  -- Find the PK constraint name (there can be only one)
  SELECT con.conname
    INTO v_pk_name
  FROM pg_constraint con
  WHERE con.contype = 'p'
    AND con.conrelid = (
          SELECT c.oid
          FROM pg_class c
          JOIN pg_namespace n ON n.oid = c.relnamespace
          WHERE n.nspname = v_schema
            AND c.relname = v_table
        );

  IF v_pk_name IS NULL THEN
    RAISE NOTICE 'No primary key on %.%', v_schema, v_table;
    RETURN;
  END IF;

  -- Drop the PK (CASCADE optional; will drop dependent FKs if set!)
  EXECUTE (
    format('ALTER TABLE %I.%I DROP CONSTRAINT %I', v_schema, v_table, v_pk_name)
    || CASE WHEN p_cascade THEN ' CASCADE' ELSE '' END
  );

  RAISE NOTICE 'Dropped primary key % on %.%', v_pk_name, v_schema, v_table;
END $$;


CREATE OR REPLACE FUNCTION drop_primary_keys_bulk(
  p_default_schema text,
  p_tables_csv     text,            -- e.g. 'foo, "Bar", other_schema.baz'
  p_cascade        boolean DEFAULT false,
  p_stop_on_error  boolean DEFAULT false
) RETURNS void
LANGUAGE plpgsql AS $$
DECLARE
  raw_item  text;
  item      text;
  v_schema  text;
  v_table   text;
BEGIN
  IF p_tables_csv IS NULL OR btrim(p_tables_csv) = '' THEN
    RAISE EXCEPTION 'p_tables_csv is empty';
  END IF;

  FOR raw_item IN
    SELECT regexp_split_to_table(p_tables_csv, '\s*,\s*')
  LOOP
    -- Strip optional quotes and whitespace
    item := btrim(replace(replace(raw_item, '"', ''), '''', ''));

    IF item = '' THEN CONTINUE; END IF;

    -- Resolve schema.table if provided; else use default schema
    IF strpos(item, '.') > 0 THEN
      v_schema := split_part(item, '.', 1);
      v_table  := split_part(item, '.', 2);
      IF v_table = '' THEN
        RAISE NOTICE 'Skipping invalid entry "%"', raw_item;
        CONTINUE;
      END IF;
    ELSE
      v_schema := p_default_schema;
      v_table  := item;
    END IF;

    BEGIN
      PERFORM drop_primary_key(v_schema, v_table, p_cascade);
    EXCEPTION
      WHEN OTHERS THEN
        IF p_stop_on_error THEN
          RAISE;
        ELSE
          RAISE NOTICE 'Skipping %.% due to error: %', v_schema, v_table, SQLERRM;
        END IF;
    END;
  END LOOP;
END $$;

