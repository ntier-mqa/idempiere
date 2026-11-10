
        
        
        SELECT
    'DELETE FROM ' || tc.table_schema || '.' || tc.table_name ||
    ' WHERE ' || kcu.column_name || ' = :batch_id;'
FROM information_schema.table_constraints tc
JOIN information_schema.key_column_usage kcu
  ON tc.constraint_name = kcu.constraint_name
JOIN information_schema.constraint_column_usage ccu
  ON ccu.constraint_name = tc.constraint_name
WHERE tc.constraint_type = 'FOREIGN KEY'
  AND ccu.table_name = 'c_invoicebatch';
        
        
        DELETE FROM adempiere.c_invoicebatchline l 
        where l.c_invoicebatch_id in (select h.c_invoicebatch_id from C_invoicebatch h where h.ZZ_IS_WSP_ATR = 'Y')
        
        
        DO $$
DECLARE
    r RECORD;
    v_batch_id NUMERIC := 1000007;
BEGIN
    FOR r IN
        SELECT tc.table_schema, tc.table_name, kcu.column_name
        FROM information_schema.table_constraints tc
        JOIN information_schema.key_column_usage kcu
          ON tc.constraint_name = kcu.constraint_name
        JOIN information_schema.constraint_column_usage ccu
          ON ccu.constraint_name = tc.constraint_name
        WHERE tc.constraint_type = 'FOREIGN KEY'
          AND ccu.table_name = 'c_invoicebatch'
    LOOP
        EXECUTE format(
            'DELETE FROM %I.%I WHERE %I = $1',
            r.table_schema,
            r.table_name,
            r.column_name
        ) USING v_batch_id;
    END LOOP;

    -- delete parent last
    DELETE FROM adempiere.c_invoicebatch
    WHERE c_invoicebatch_id = v_batch_id;

END $$;

select * from c_invoicebatch
where  ZZ_Monthly_Levy_Files_Hdr_ID in (1000015)

create table t_zz_monthly_levy_fileshdr30042026 as
select * from zz_monthly_levy_files_hdr

create table t_zz_monthly_levy_files30042026 as
select * from zz_monthly_levy_files

delete from zz_monthly_levy_files --where ZZ_Monthly_Levy_Files_Hdr_ID in (1000015);

delete from zz_monthly_levy_files_hdr --where ZZ_Monthly_Levy_Files_Hdr_ID in (1000015);

DELETE FROM adempiere.c_invoicebatchline --where c_invoicebatch_ID in (select i.c_invoicebatch_id from c_invoicebatch i where i.ZZ_Monthly_Levy_Files_Hdr_ID in (1000015))
--WHERE c_invoicebatch_id = 1000007;

-- 3. batch itself
DELETE FROM adempiere.c_invoicebatch --where  ZZ_Monthly_Levy_Files_Hdr_ID in (1000015)


-- 2. batch lines
DELETE FROM adempiere.c_invoicebatchline where created > current_date - 1;
--WHERE c_invoicebatch_id = 1000007;

-- 3. batch itself
DELETE FROM adempiere.c_invoicebatch where  created > current_date - 1;
--WHERE c_invoicebatch_id = 1000007;

create table t_c_invoicebatchline_300426 as
select * from c_invoicebatchline

create table t_c_invoicebatch_300426 as
select * from c_invoicebatch
---

update zz_monthly_levy_files set C_InvoicebatchLine_ID = null



DELETE FROM adempiere.c_invoicebatchline;

DELETE FROM adempiere.c_invoicebatch;

delete from zz_monthly_levy_files;

delete from zz_monthly_levy_files_hdr;






        

