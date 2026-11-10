CREATE EXTENSION IF NOT EXISTS dblink;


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


select * from zz_year_ref order by name

CREATE TABLE adempiere.uat_ref_compare (
    table_name TEXT,
    value      TEXT,
    name       TEXT
);

SELECT * FROM uat_ref_compare;

SELECT p.table_name, p.value, p.name
FROM (
    SELECT 'zz_occupations_ref' AS table_name, value, name FROM adempiere.zz_occupations_ref
    UNION ALL
    SELECT 'zz_qualification_type_details_ref', value, name FROM adempiere.zz_qualification_type_details_ref
    UNION ALL
    SELECT 'zz_specializations_ref', value, name FROM adempiere.zz_specializations_ref
    UNION ALL
    SELECT 'zz_year_ref', value, name FROM adempiere.zz_year_ref
) p
LEFT JOIN adempiere.uat_ref_compare u USING (table_name, value, name)
WHERE u.value IS NULL
ORDER BY p.table_name, p.value;

select * from zz_qualification_type_details_ref where value = 'Recognition_of_Prior_Learning' and name = 'Diesel Mechanic – Underground Diamonds Level 3 - 16Q160011001303'


SELECT schemaname, relname,
       n_live_tup, n_dead_tup,
       round(n_dead_tup::numeric / nullif(n_live_tup,0) * 100, 1) AS dead_pct,
       last_autovacuum, last_autoanalyze
FROM pg_stat_user_tables
WHERE n_dead_tup > 1000
ORDER BY n_dead_tup DESC
LIMIT 200;

VACUUM ANALYZE adempiere.ad_sequence;
VACUUM ANALYZE adempiere.c_acctprocessor;
VACUUM ANALYZE adempiere.r_requestprocessor;
VACUUM ANALYZE adempiere.c_invoicebatch;
VACUUM ANALYZE adempiere.ad_user;
VACUUM ANALYZE adempiere.c_bpartner;
VACUUM ANALYZE adempiere.ad_session;


ALTER TABLE adempiere.c_acctprocessor SET (autovacuum_vacuum_scale_factor = 0.01);
ALTER TABLE adempiere.r_requestprocessor SET (autovacuum_vacuum_scale_factor = 0.01);
ALTER TABLE adempiere.ad_sequence SET (autovacuum_vacuum_scale_factor = 0.01);


SELECT name, value
FROM adempiere.ad_sysconfig
WHERE name ILIKE '%sequence%'
   OR name ILIKE '%nativesequence%';









