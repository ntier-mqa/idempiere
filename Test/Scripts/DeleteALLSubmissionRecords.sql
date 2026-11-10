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
    WHERE confrelid = 'zz_wsp_atr_report'::regclass
);

-- Delete all report records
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
        WHERE confrelid = 'zz_wsp_atr_report'::regclass
    )
LOOP

    EXECUTE format(
        'DELETE FROM %I.%I WHERE %I in(select zz_wsp_atr_report_id from zz_wsp_atr_report r where r.zz_wsp_atr_submitted_id >= 1000000)',
        r.table_schema,
        r.table_name,
        r.column_name
    );

END LOOP;

END $$;

delete from zz_wsp_atr_report r where r.zz_wsp_atr_submitted_id = 1000042;

----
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

-- Delete all submission tabs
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
        WHERE confrelid = 'zz_wsp_atr_submitted'::regclass
    )
LOOP

    EXECUTE format(
        'DELETE FROM %I.%I WHERE %I >= 1000000',
        r.table_schema,
        r.table_name,
        r.column_name
    );

END LOOP;

END $$;

DELETE FROM zz_wsp_atr_submitted
WHERE zz_wsp_atr_submitted_id >= 1000000;

--- Delete All, Not just one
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
        WHERE confrelid = 'zz_wsp_atr_report'::regclass
    )
LOOP

    EXECUTE format(
        'DELETE FROM %I.%I WHERE %I in(select zz_wsp_atr_report_id from zz_wsp_atr_report r)',
        r.table_schema,
        r.table_name,
        r.column_name
    );

END LOOP;

END $$;

delete from zz_wsp_atr_report

-- Delete all submission tabs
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
        WHERE confrelid = 'zz_wsp_atr_submitted'::regclass
    )
LOOP

    EXECUTE format(
        'Delete from  %I.%I',
        r.table_schema,
        r.table_name,
        r.column_name
    );

END LOOP;

END $$;

select * from zzsdforganisation

select count(*) from zz_wsp_atr_submitted

DELETE FROM zz_wsp_atr_submitted

drop table t_c_bpartner_created2;

create table t_c_bpartner_created2 as
select * from  C_BPartner bp
where created > current_date - 30
and createdby = 1000003

delete from zzsdforganisation s
where  s.c_bpartner_id in (select t.c_bpartner_id from t_c_bpartner_created2 t)

delete from C_BPartner bp
where created > current_date - 30
and createdby = 1000003

delete from  ZZ_WSP_Employees

delete from zzsdforganisation where createdby = 1000003


select count(*) from zz_wsp_atr_biodata_detail

DELETE FROM ZZ_WSP_ATR_Migration_Progress
 WHERE SourceFile = 'MQAWSPATRDataDump2026.xlsx';



CREATE TABLE IF NOT EXISTS ZZ_WSP_ATR_Migration_Progress (
    AD_Client_ID  INTEGER      NOT NULL,
    SourceFile    VARCHAR(255) NOT NULL,
    TabName       VARCHAR(255) NOT NULL,
    LineNo        INTEGER      NOT NULL,
    ProcessedAt   TIMESTAMP    NOT NULL DEFAULT NOW(),
    CONSTRAINT ZZ_WSP_ATR_Migration_Progress_pk
        PRIMARY KEY (AD_Client_ID, SourceFile, TabName, LineNo)
);

CREATE INDEX IF NOT EXISTS ZZ_WSP_ATR_Migration_Progress_idx
    ON ZZ_WSP_ATR_Migration_Progress (AD_Client_ID, SourceFile, TabName);


delete from  ZZ_WSP_ATR_TopUp_Skills


select max(lineno) from ZZ_WSP_ATR_Migration_Progress where tabname = 'Finance and Training Comparison' and lineno > 20402

SELECT C_BP_Group_ID,name FROM C_BP_Group

select * from ZZ_WSP_ATR_Migration_Progress where tabname = 'Top-up Skills Survey'

delete from ZZ_WSP_ATR_Migration_Progress where tabname = 'Top-up Skills Survey'


SELECT rl.value,rl.name FROM AD_Ref_List rl
                 JOIN AD_Reference r ON r.AD_Reference_ID = rl.AD_Reference_ID
                 WHERE r.AD_Reference_UU = '98479fb5-df5d-440d-86aa-92d77a320857'

delete from zzbankingdetails


delete from zzsdforganisation s

select * from zzsdf where createdby = 1000003

delete from zzsdf where createdby = 1000003

-- check for dupliate employee records

CREATE INDEX IF NOT EXISTS zz_wsp_employees_value_idx ON zz_wsp_employees (value);

CREATE INDEX IF NOT EXISTS zz_wsp_employees_value_upper_idx 
ON zz_wsp_employees (UPPER(value));

select count(*) from ZZ_WSP_Employees

create table t_ZZ_WSP_Employees as
  select * from ZZ_WSP_Employees

SELECT e.*
FROM ZZ_WSP_Employees e
JOIN (
    SELECT value
    FROM ZZ_WSP_Employees
    GROUP BY value
    HAVING COUNT(*) > 1
) dupes ON dupes.value = e.value
ORDER BY e.value, e.ZZ_WSP_Employees_ID;

// will be deleted
SELECT *
FROM (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY value ORDER BY zz_wsp_employees_id) AS rn
    FROM zz_wsp_employees
) x
WHERE rn > 1
ORDER BY value;

-- delete (Run until 0 returned)
DELETE FROM zz_wsp_employees
WHERE zz_wsp_employees_id IN (
    SELECT zz_wsp_employees_id
    FROM (
        SELECT zz_wsp_employees_id,
               ROW_NUMBER() OVER (PARTITION BY value ORDER BY zz_wsp_employees_id) AS rn
        FROM zz_wsp_employees
    ) x
    WHERE rn > 1
    LIMIT 10000
);

select value from zz_wsp_employees

strip "
SELECT COUNT(*) FROM zz_wsp_employees WHERE value LIKE '"%';

CREATE INDEX IF NOT EXISTS zz_wsp_employees_value_upper_idx 
ON zz_wsp_employees (UPPER(value));

SELECT zz_wsp_employees_id, value, name
FROM zz_wsp_employees
WHERE value LIKE '"%'
LIMIT 20;

UPDATE zz_wsp_employees
SET value = LTRIM(value, '"')
WHERE value LIKE '"%';


SELECT COUNT(*) FROM zz_wsp_employees WHERE value ~ '^[''"]';

UPDATE zz_wsp_employees
SET value = BTRIM(value, '"''')
WHERE value ~ '^[''"]';


-- Check first
SELECT zz_wsp_employees_id, value
FROM zz_wsp_employees
WHERE value ~ '[^a-zA-Z0-9]'
LIMIT 20;

-- Clean
UPDATE zz_wsp_employees
SET value = REGEXP_REPLACE(value, '[^a-zA-Z0-9]', '', 'g')
WHERE value ~ '[^a-zA-Z0-9]';

------------------  Lets delete all records.
SELECT COUNT(*) FROM zz_wsp_atr_biodata_detail WHERE zz_wsp_employees_id IS NOT NULL;

TRUNCATE TABLE zz_wsp_employees RESTART IDENTITY;

SELECT tc.table_name, kcu.column_name
FROM information_schema.table_constraints tc
JOIN information_schema.key_column_usage kcu
    ON tc.constraint_name = kcu.constraint_name
JOIN information_schema.referential_constraints rc
    ON tc.constraint_name = rc.constraint_name
JOIN information_schema.table_constraints tc2
    ON rc.unique_constraint_name = tc2.constraint_name
WHERE tc.constraint_type = 'FOREIGN KEY'
AND tc2.table_name = 'zz_wsp_employees';

select * from zz_wsp_atr_atr_detail

TRUNCATE TABLE zz_wsp_employees CASCADE;



SELECT count(*) FROM ZZ_WSP_ATR_ATR_Detail 

SELECT c.ZZ_TopUpSkill_ID, COUNT(*)
FROM ZZ_WSP_ATR_TopUp_Skills c
LEFT JOIN ZZ_Topup_Skills_Ref r ON r.ZZ_Topup_Skills_Ref_ID = c.ZZ_TopUpSkill_ID
WHERE r.ZZ_Topup_Skills_Ref_ID IS NULL
GROUP BY c.ZZ_TopUpSkill_ID;


update  zz_wsp_atr_submitted
set zz_docstatus = 'RE'
where documentno in ('1018233','1018161','1018162')

L490768985,L420747976,L420750137

select * from ZZ_WSP_ATR_TopUp_Skills 

SELECT r.ZZ_Topup_Skills_Ref_V_ID, r.Value ,
FROM ZZ_Topup_Skills_Ref_V r
WHERE r.ZZ_Topup_Skills_Ref_V_ID IN (SELECT DISTINCT zz_topupskill_id FROM ZZ_WSP_ATR_TopUp_Skills)
LIMIT 20;


SELECT * FROM ZZ_Topup_Skills_Ref_V LIMIT 5;

SELECT bp.Value AS sdl,
       LOWER(COALESCE(r.Value, CAST(c.ZZ_TopUpSkill_ID AS TEXT))) AS label,
       COUNT(*) AS cnt
  FROM ZZ_WSP_ATR_TopUp_Skills c
  JOIN ZZ_WSP_ATR_Submitted s   ON s.ZZ_WSP_ATR_Submitted_ID = c.ZZ_WSP_ATR_Submitted_ID
  JOIN ZZSdfOrganisation org    ON org.ZZSdfOrganisation_ID  = s.ZZSdfOrganisation_ID
  JOIN C_BPartner         bp    ON bp.C_BPartner_ID          = org.C_BPartner_ID
  LEFT JOIN ZZ_Topup_Skills_Ref_V r ON r.ZZ_Topup_Skills_Ref_V_ID = c.ZZ_TopUpSkill_ID
 WHERE c.IsActive='Y'
 GROUP BY bp.Value, LOWER(COALESCE(r.Value, CAST(c.ZZ_TopUpSkill_ID AS TEXT)))

select * from ZZ_WSP_ATR_Lookup_Mapping
select * from ZZ_WSP_ATR_Lookup_Mapping_Detail

SELECT d.ZZ_Column_Letter, d.ZZ_Header_Name, c.ColumnName, m.zz_tab_name, m.zz_is_for_bulk
FROM ZZ_WSP_ATR_Lookup_Mapping_Detail d
JOIN ZZ_WSP_ATR_Lookup_Mapping m 
  ON m.ZZ_WSP_ATR_Lookup_Mapping_ID = d.ZZ_WSP_ATR_Lookup_Mapping_ID
LEFT JOIN AD_Column c ON c.AD_Column_ID = d.AD_Column_ID
WHERE m.ZZ_Tab_Name = 'Top-up Skills Survey'
  AND (c.ColumnName ILIKE '%TopUpSkill%' 
    OR d.ZZ_Header_Name ILIKE '%TopUpSkill%'
    OR d.ZZ_Header_Name ILIKE '%Generic%'
    OR d.ZZ_Header_Name ILIKE '%Skill%')
  AND d.IsActive='Y';


