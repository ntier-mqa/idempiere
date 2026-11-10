create table t_ZZ_FormContact as
select *
from ZZ_FormContact


SELECT
    conrelid::regclass      AS referencing_table,
    a.attname               AS referencing_column,
    confrelid::regclass     AS referenced_table
FROM pg_constraint c
JOIN pg_attribute a
  ON a.attnum = ANY (c.conkey)
 AND a.attrelid = c.conrelid
WHERE c.contype = 'f'
  AND c.confrelid = 'c_city'::regclass;


SELECT
    'SELECT * FROM ' || conrelid::regclass ||
    ' WHERE ' || a.attname || ' = 1004631;'
FROM pg_constraint c
JOIN pg_attribute a
  ON a.attnum = ANY (c.conkey)
 AND a.attrelid = c.conrelid
WHERE c.contype = 'f'
  AND c.confrelid = 'c_city'::regclass;

-- SELECT * FROM c_location WHERE c_city_id = 1004631;

-- SELECT * FROM i_fixedasset WHERE c_city_id = 1004631;

SELECT * FROM zz_formcontact WHERE c_city_id = 1004631;

SELECT * FROM zz_formdiscipline WHERE c_city_id = 1004631;

SELECT * FROM zzlearnersapplied WHERE c_city_id = 1004631;

--SELECT * FROM zzpersonaddress WHERE c_city_id = 1004631;
CREATE TABLE t_zz_formcontact280126 AS
SELECT *
FROM zz_formcontact;

CREATE TABLE t_zz_formdiscipline280126 AS
SELECT *
FROM zz_formdiscipline;

CREATE TABLE t_zzlearnersapplied280126 AS
SELECT *
FROM zzlearnersapplied;


BEGIN;

-- zz_formcontact: city + region
UPDATE zz_formcontact
SET c_city_id   = 1029820,
    c_region_id = 1000007
WHERE c_city_id = 1004631;

-- zz_formdiscipline: city only
UPDATE zz_formdiscipline
SET c_city_id = 1029820
WHERE c_city_id = 1004631;

-- zzlearnersapplied: city only
UPDATE zzlearnersapplied
SET c_city_id = 1029820
WHERE c_city_id = 1004631;

COMMIT;
-- ROLLBACK;  -- if anything looks wrong









