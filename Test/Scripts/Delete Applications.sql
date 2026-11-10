create table t_zz_application_form1801 as
select * 
from zz_application_form;

create table t_zz_formcontact1801 as
select * from zz_formcontact;

create table t_zzsubannex1801 as
select * from zzsubannex

create table t_zzdocumentuploadfile1801 as
select * from zzdocumentuploadfile

create table t_zzformdiscipline1801 as
select * from zzformdiscipline

create table t_zzannexure1801 as
select * from zzannexure z 

create table t_zzlearnersapplied1801 as
select * from zzlearnersapplied z 


create table t_zzstandardsettings1801 as
select * from zzstandardsettings


create table t_zzbankingdetails1801 as
select * from zzbankingdetails


create table t_zzlearningmaterial1801 as
select * from zzlearningmaterial z 


create table t_zzdetailsmallbusinesse as
select * from zzdetailsmallbusinesse z 


delete 
from zz_formcontact
where zz_application_form_id = 1000179;

delete from zz_application_form
where zz_application_form_id = 1000179;

select * from zzsubannex s
where s.zz_application_form_id in (select f.zz_application_form_id from zz_application_form f where f.documentno in ('1000278','1000284','1000293'));

select * from zzdocumentuploadfile s
where s.zz_application_form_id in (select f.zz_application_form_id from zz_application_form f where f.documentno in ('1000278','1000284','1000293'));

select *
from zz_application_form
where zz_application_form_id = 1000179;

delete from zz_formcontact fc
where fc.zz_application_form_id in (select f.zz_application_form_id from zz_application_form f where f.documentno in ('1000278','1000284','1000293'));

delete from zzsubannex s
where s.zz_application_form_id in (select f.zz_application_form_id from zz_application_form f where f.documentno in ('1000278','1000284','1000293'));

delete from zzdocumentuploadfile s
where s.zz_application_form_id in (select f.zz_application_form_id from zz_application_form f where f.documentno in ('1000278','1000284','1000293'));


delete from zz_application_form f
where  f.documentno in ('1000278','1000284','1000293')




// Find related tables
SELECT
    tc.table_schema,
    tc.table_name,
    kcu.column_name,
    ccu.table_name AS referenced_table,
    ccu.column_name AS referenced_column
FROM information_schema.table_constraints tc
JOIN information_schema.key_column_usage kcu
  ON tc.constraint_name = kcu.constraint_name
 AND tc.table_schema = kcu.table_schema
JOIN information_schema.constraint_column_usage ccu
  ON ccu.constraint_name = tc.constraint_name
 AND ccu.table_schema = tc.table_schema
WHERE tc.constraint_type = 'FOREIGN KEY'
  AND ccu.table_name = 'zz_application_form';




-- MAIN
CREATE TABLE t_zz_application_form1801 AS
SELECT * FROM zz_application_form;

-- RELATED TABLES
CREATE TABLE t_zz_formcontact1801 AS
SELECT * FROM zz_formcontact;

CREATE TABLE t_zz_formdiscipline1801 AS
SELECT * FROM zz_formdiscipline;

CREATE TABLE t_zzannexure1801 AS
SELECT * FROM zzannexure;

CREATE TABLE t_zzsubannex1801 AS
SELECT * FROM zzsubannex;

CREATE TABLE t_zzdocumentuploadfile1801 AS
SELECT * FROM zzdocumentuploadfile;

CREATE TABLE t_zzlearnersapplied1801 AS
SELECT * FROM zzlearnersapplied;

CREATE TABLE t_zzdetailsmallbusinesse1801 AS
SELECT * FROM zzdetailsmallbusinesse;

CREATE TABLE t_zzstandardsetting1801 AS
SELECT * FROM zzstandardsetting;

CREATE TABLE t_zzlearningmaterial1801 AS
SELECT * FROM zzlearningmaterial;

CREATE TABLE t_zzbankingdetails1801 AS
SELECT * FROM zzbankingdetails;



... check what will be deleted

-


-- Delete all the records
BEGIN;

-- Delete child records linked to forms on/after 2025-11-03
DELETE FROM zz_formcontact c
USING zz_application_form f
WHERE f.zz_application_form_id = c.zz_application_form_id
  AND f.datedoc >= DATE '2025-11-03';

DELETE FROM zz_formdiscipline d
USING zz_application_form f
WHERE f.zz_application_form_id = d.zz_application_form_id
  AND f.datedoc >= DATE '2025-11-03';

DELETE FROM zzsubannex sa
USING zz_application_form f
WHERE f.zz_application_form_id = sa.zz_application_form_id
  AND f.datedoc >= DATE '2025-11-03';

-- subannex usually depends on annexure too, so delete it before annexure
DELETE FROM zzannexure a
USING zz_application_form f
WHERE f.zz_application_form_id = a.zz_application_form_id
  AND f.datedoc >= DATE '2025-11-03';

DELETE FROM zzdocumentuploadfile uf
USING zz_application_form f
WHERE f.zz_application_form_id = uf.zz_application_form_id
  AND f.datedoc >= DATE '2025-11-03';

DELETE FROM zzlearnersapplied la
USING zz_application_form f
WHERE f.zz_application_form_id = la.zz_application_form_id
  AND f.datedoc >= DATE '2025-11-03';

DELETE FROM zzdetailsmallbusinesse sb
USING zz_application_form f
WHERE f.zz_application_form_id = sb.zz_application_form_id
  AND f.datedoc >= DATE '2025-11-03';

DELETE FROM zzstandardsetting ss
USING zz_application_form f
WHERE f.zz_application_form_id = ss.zz_application_form_id
  AND f.datedoc >= DATE '2025-11-03';

DELETE FROM zzlearningmaterial lm
USING zz_application_form f
WHERE f.zz_application_form_id = lm.zz_application_form_id
  AND f.datedoc >= DATE '2025-11-03';

DELETE FROM zzbankingdetails bd
USING zz_application_form f
WHERE f.zz_application_form_id = bd.zz_application_form_id
  AND f.datedoc >= DATE '2025-11-03';

-- Finally delete the parent forms
DELETE FROM zz_application_form
WHERE datedoc >= DATE '2025-11-03';

COMMIT;
-- If anything looks wrong, use ROLLBACK instead of COMMIT

--- 
--for doc numbers
SELECT *
FROM (
    SELECT 'zz_application_form' AS table_name, COUNT(*)::bigint AS rows_to_delete
    FROM zz_application_form
    WHERE documentno IN ('1000328', '1000331')

    UNION ALL
    SELECT 'zz_formcontact', COUNT(*)::bigint
    FROM zz_formcontact c
    JOIN zz_application_form f
      ON f.zz_application_form_id = c.zz_application_form_id
    WHERE f.documentno IN ('1000328', '1000331')

    UNION ALL
    SELECT 'zz_formdiscipline', COUNT(*)::bigint
    FROM zz_formdiscipline d
    JOIN zz_application_form f
      ON f.zz_application_form_id = d.zz_application_form_id
    WHERE f.documentno IN ('1000328', '1000331')

    UNION ALL
    SELECT 'zzannexure', COUNT(*)::bigint
    FROM zzannexure a
    JOIN zz_application_form f
      ON f.zz_application_form_id = a.zz_application_form_id
    WHERE f.documentno IN ('1000328', '1000331')

    UNION ALL
    SELECT 'zzsubannex', COUNT(*)::bigint
    FROM zzsubannex sa
    JOIN zz_application_form f
      ON f.zz_application_form_id = sa.zz_application_form_id
    WHERE f.documentno IN ('1000328', '1000331')

    UNION ALL
    SELECT 'zzdocumentuploadfile', COUNT(*)::bigint
    FROM zzdocumentuploadfile uf
    JOIN zz_application_form f
      ON f.zz_application_form_id = uf.zz_application_form_id
    WHERE f.documentno IN ('1000328', '1000331')

    UNION ALL
    SELECT 'zzlearnersapplied', COUNT(*)::bigint
    FROM zzlearnersapplied la
    JOIN zz_application_form f
      ON f.zz_application_form_id = la.zz_application_form_id
    WHERE f.documentno IN ('1000328', '1000331')

    UNION ALL
    SELECT 'zzdetailsmallbusinesse', COUNT(*)::bigint
    FROM zzdetailsmallbusinesse sb
    JOIN zz_application_form f
      ON f.zz_application_form_id = sb.zz_application_form_id
    WHERE f.documentno IN ('1000328', '1000331')

    UNION ALL
    SELECT 'zzstandardsetting', COUNT(*)::bigint
    FROM zzstandardsetting ss
    JOIN zz_application_form f
      ON f.zz_application_form_id = ss.zz_application_form_id
    WHERE f.documentno IN ('1000328', '1000331')

    UNION ALL
    SELECT 'zzlearningmaterial', COUNT(*)::bigint
    FROM zzlearningmaterial lm
    JOIN zz_application_form f
      ON f.zz_application_form_id = lm.zz_application_form_id
    WHERE f.documentno IN ('1000328', '1000331')

    UNION ALL
    SELECT 'zzbankingdetails', COUNT(*)::bigint
    FROM zzbankingdetails bd
    JOIN zz_application_form f
      ON f.zz_application_form_id = bd.zz_application_form_id
    WHERE f.documentno IN ('1000328', '1000331')
) x
ORDER BY table_name;



BEGIN;

-- Child tables (FK -> zz_application_form)

DELETE FROM zz_formcontact c
USING zz_application_form f
WHERE f.zz_application_form_id = c.zz_application_form_id
  AND f.documentno IN ('1000328', '1000331');

DELETE FROM zz_formdiscipline d
USING zz_application_form f
WHERE f.zz_application_form_id = d.zz_application_form_id
  AND f.documentno IN ('1000328', '1000331');

-- zzsubannex usually depends on zzannexure
DELETE FROM zzsubannex sa
USING zz_application_form f
WHERE f.zz_application_form_id = sa.zz_application_form_id
  AND f.documentno IN ('1000328', '1000331');

DELETE FROM zzannexure a
USING zz_application_form f
WHERE f.zz_application_form_id = a.zz_application_form_id
  AND f.documentno IN ('1000328', '1000331');

DELETE FROM zzdocumentuploadfile uf
USING zz_application_form f
WHERE f.zz_application_form_id = uf.zz_application_form_id
  AND f.documentno IN ('1000328', '1000331');

DELETE FROM zzlearnersapplied la
USING zz_application_form f
WHERE f.zz_application_form_id = la.zz_application_form_id
  AND f.documentno IN ('1000328', '1000331');

DELETE FROM zzdetailsmallbusinesse sb
USING zz_application_form f
WHERE f.zz_application_form_id = sb.zz_application_form_id
  AND f.documentno IN ('1000328', '1000331');

DELETE FROM zzstandardsetting ss
USING zz_application_form f
WHERE f.zz_application_form_id = ss.zz_application_form_id
  AND f.documentno IN ('1000328', '1000331');

DELETE FROM zzlearningmaterial lm
USING zz_application_form f
WHERE f.zz_application_form_id = lm.zz_application_form_id
  AND f.documentno IN ('1000328', '1000331');

DELETE FROM zzbankingdetails bd
USING zz_application_form f
WHERE f.zz_application_form_id = bd.zz_application_form_id
  AND f.documentno IN ('1000328', '1000331');

-- Parent table LAST
DELETE FROM zz_application_form
WHERE documentno IN ('1000328', '1000331');

COMMIT;
-- If anything looks wrong, run ROLLBACK instead

// 28/01/2026


CREATE TABLE t_zz_application_form2801 AS
SELECT * FROM zz_application_form;

-- RELATED TABLES
CREATE TABLE t_zz_formcontact2801 AS
SELECT * FROM zz_formcontact;

CREATE TABLE t_zz_formdiscipline2801 AS
SELECT * FROM zz_formdiscipline;

CREATE TABLE t_zzannexure2801 AS
SELECT * FROM zzannexure;

CREATE TABLE t_zzsubannex2801 AS
SELECT * FROM zzsubannex;

CREATE TABLE t_zzdocumentuploadfile2801 AS
SELECT * FROM zzdocumentuploadfile;

CREATE TABLE t_zzlearnersapplied2801 AS
SELECT * FROM zzlearnersapplied;

CREATE TABLE t_zzdetailsmallbusinesse2801 AS
SELECT * FROM zzdetailsmallbusinesse;

CREATE TABLE t_zzstandardsetting2801 AS
SELECT * FROM zzstandardsetting;

CREATE TABLE t_zzlearningmaterial2801 AS
SELECT * FROM zzlearningmaterial;

CREATE TABLE t_zzbankingdetails2801 AS
SELECT * FROM zzbankingdetails;




SELECT documentno, COUNT(*)
FROM zz_application_form
WHERE documentno IN (
    '1000369','1000381','1000395','1000415','1000434',
    '1000442','1000445','1000453','1000456','1000465','1000520'
)
GROUP BY documentno
ORDER BY documentno;


-- Child tables (FK -> zz_application_form)

BEGIN;

DELETE FROM zz_formcontact c
USING zz_application_form f
WHERE f.zz_application_form_id = c.zz_application_form_id
  AND f.documentno IN (
      '1000369','1000381','1000395','1000415','1000434',
      '1000442','1000445','1000453','1000456','1000465','1000520'
  );

DELETE FROM zz_formdiscipline d
USING zz_application_form f
WHERE f.zz_application_form_id = d.zz_application_form_id
  AND f.documentno IN (
      '1000369','1000381','1000395','1000415','1000434',
      '1000442','1000445','1000453','1000456','1000465','1000520'
  );

-- zzsubannex before zzannexure
DELETE FROM zzsubannex sa
USING zz_application_form f
WHERE f.zz_application_form_id = sa.zz_application_form_id
  AND f.documentno IN (
      '1000369','1000381','1000395','1000415','1000434',
      '1000442','1000445','1000453','1000456','1000465','1000520'
  );

DELETE FROM zzannexure a
USING zz_application_form f
WHERE f.zz_application_form_id = a.zz_application_form_id
  AND f.documentno IN (
      '1000369','1000381','1000395','1000415','1000434',
      '1000442','1000445','1000453','1000456','1000465','1000520'
  );

DELETE FROM zzdocumentuploadfile uf
USING zz_application_form f
WHERE f.zz_application_form_id = uf.zz_application_form_id
  AND f.documentno IN (
      '1000369','1000381','1000395','1000415','1000434',
      '1000442','1000445','1000453','1000456','1000465','1000520'
  );

DELETE FROM zzlearnersapplied la
USING zz_application_form f
WHERE f.zz_application_form_id = la.zz_application_form_id
  AND f.documentno IN (
      '1000369','1000381','1000395','1000415','1000434',
      '1000442','1000445','1000453','1000456','1000465','1000520'
  );

DELETE FROM zzdetailsmallbusinesse sb
USING zz_application_form f
WHERE f.zz_application_form_id = sb.zz_application_form_id
  AND f.documentno IN (
      '1000369','1000381','1000395','1000415','1000434',
      '1000442','1000445','1000453','1000456','1000465','1000520'
  );

DELETE FROM zzstandardsetting ss
USING zz_application_form f
WHERE f.zz_application_form_id = ss.zz_application_form_id
  AND f.documentno IN (
      '1000369','1000381','1000395','1000415','1000434',
      '1000442','1000445','1000453','1000456','1000465','1000520'
  );

DELETE FROM zzlearningmaterial lm
USING zz_application_form f
WHERE f.zz_application_form_id = lm.zz_application_form_id
  AND f.documentno IN (
      '1000369','1000381','1000395','1000415','1000434',
      '1000442','1000445','1000453','1000456','1000465','1000520'
  );

DELETE FROM zzbankingdetails bd
USING zz_application_form f
WHERE f.zz_application_form_id = bd.zz_application_form_id
  AND f.documentno IN (
      '1000369','1000381','1000395','1000415','1000434',
      '1000442','1000445','1000453','1000456','1000465','1000520'
  );

-- Parent table LAST
DELETE FROM zz_application_form
WHERE documentno IN (
    '1000369','1000381','1000395','1000415','1000434',
    '1000442','1000445','1000453','1000456','1000465','1000520'
);

COMMIT;
-- If anything looks wrong, run ROLLBACK instead

----    14/02/2026  in Prod
CREATE TABLE t_zz_application_form1402 AS
SELECT * FROM zz_application_form;

-- RELATED TABLES
CREATE TABLE t_zz_formcontact1402 AS
SELECT * FROM zz_formcontact;

CREATE TABLE t_zz_formdiscipline1402 AS
SELECT * FROM zz_formdiscipline;

CREATE TABLE t_zzannexure1402 AS
SELECT * FROM zzannexure;

CREATE TABLE t_zzsubannex1402 AS
SELECT * FROM zzsubannex;

CREATE TABLE t_zzdocumentuploadfile1402 AS
SELECT * FROM zzdocumentuploadfile;

CREATE TABLE t_zzlearnersapplied1402 AS
SELECT * FROM zzlearnersapplied;

CREATE TABLE t_zzdetailsmallbusinesse1402 AS
SELECT * FROM zzdetailsmallbusinesse;

CREATE TABLE t_zzstandardsetting1402 AS
SELECT * FROM zzstandardsetting;

CREATE TABLE t_zzlearningmaterial1402 AS
SELECT * FROM zzlearningmaterial;

CREATE TABLE t_zzbankingdetails1402 AS
SELECT * FROM zzbankingdetails;


--------
SELECT documentno, COUNT(*)
FROM zz_application_form
WHERE documentno = '1001127'
GROUP BY documentno
ORDER BY documentno;


BEGIN;

-- Child tables (FK -> zz_application_form)

DELETE FROM zz_formcontact c
USING zz_application_form f
WHERE f.zz_application_form_id = c.zz_application_form_id
  AND f.documentno = '1001127';

DELETE FROM zz_formdiscipline d
USING zz_application_form f
WHERE f.zz_application_form_id = d.zz_application_form_id
  AND f.documentno = '1001127';

-- zzsubannex before zzannexure
DELETE FROM zzsubannex sa
USING zz_application_form f
WHERE f.zz_application_form_id = sa.zz_application_form_id
  AND f.documentno = '1001127';

DELETE FROM zzannexure a
USING zz_application_form f
WHERE f.zz_application_form_id = a.zz_application_form_id
  AND f.documentno = '1001127';

DELETE FROM zzdocumentuploadfile uf
USING zz_application_form f
WHERE f.zz_application_form_id = uf.zz_application_form_id
  AND f.documentno = '1001127';

DELETE FROM zzlearnersapplied la
USING zz_application_form f
WHERE f.zz_application_form_id = la.zz_application_form_id
  AND f.documentno = '1001127';

DELETE FROM zzdetailsmallbusinesse sb
USING zz_application_form f
WHERE f.zz_application_form_id = sb.zz_application_form_id
  AND f.documentno = '1001127';

DELETE FROM zzstandardsetting ss
USING zz_application_form f
WHERE f.zz_application_form_id = ss.zz_application_form_id
  AND f.documentno = '1001127';

DELETE FROM zzlearningmaterial lm
USING zz_application_form f
WHERE f.zz_application_form_id = lm.zz_application_form_id
  AND f.documentno = '1001127';

DELETE FROM zzbankingdetails bd
USING zz_application_form f
WHERE f.zz_application_form_id = bd.zz_application_form_id
  AND f.documentno = '1001127';

-- Parent table LAST
DELETE FROM zz_application_form
WHERE documentno = '1001127';

COMMIT;




---

16/2/2026

CREATE TABLE t_zz_application_form1602 AS
SELECT * FROM zz_application_form;

-- RELATED TABLES
CREATE TABLE t_zz_formcontact1602 AS
SELECT * FROM zz_formcontact;

CREATE TABLE t_zz_formdiscipline1602 AS
SELECT * FROM zz_formdiscipline;

CREATE TABLE t_zzannexure1602 AS
SELECT * FROM zzannexure;

CREATE TABLE t_zzsubannex1602 AS
SELECT * FROM zzsubannex;

CREATE TABLE t_zzdocumentuploadfile1602 AS
SELECT * FROM zzdocumentuploadfile;

CREATE TABLE t_zzlearnersapplied1602 AS
SELECT * FROM zzlearnersapplied;

CREATE TABLE t_zzdetailsmallbusinesse1602 AS
SELECT * FROM zzdetailsmallbusinesse;

CREATE TABLE t_zzstandardsetting1602 AS
SELECT * FROM zzstandardsetting;

CREATE TABLE t_zzlearningmaterial1602 AS
SELECT * FROM zzlearningmaterial;

CREATE TABLE t_zzbankingdetails1602 AS
SELECT * FROM zzbankingdetails;



SELECT documentno, COUNT(*)
FROM zz_application_form
WHERE documentno = '1000573'
GROUP BY documentno
ORDER BY documentno;


BEGIN;

-- Child tables (FK -> zz_application_form)

DELETE FROM zz_formcontact c
USING zz_application_form f
WHERE f.zz_application_form_id = c.zz_application_form_id
  AND f.documentno = '1000573';

DELETE FROM zz_formdiscipline d
USING zz_application_form f
WHERE f.zz_application_form_id = d.zz_application_form_id
  AND f.documentno = '1000573';

-- zzsubannex before zzannexure
DELETE FROM zzsubannex sa
USING zz_application_form f
WHERE f.zz_application_form_id = sa.zz_application_form_id
  AND f.documentno = '1000573';

DELETE FROM zzannexure a
USING zz_application_form f
WHERE f.zz_application_form_id = a.zz_application_form_id
  AND f.documentno = '1000573';

DELETE FROM zzdocumentuploadfile uf
USING zz_application_form f
WHERE f.zz_application_form_id = uf.zz_application_form_id
  AND f.documentno = '1000573';

DELETE FROM zzlearnersapplied la
USING zz_application_form f
WHERE f.zz_application_form_id = la.zz_application_form_id
  AND f.documentno = '1000573';

DELETE FROM zzdetailsmallbusinesse sb
USING zz_application_form f
WHERE f.zz_application_form_id = sb.zz_application_form_id
  AND f.documentno = '1000573';

DELETE FROM zzstandardsetting ss
USING zz_application_form f
WHERE f.zz_application_form_id = ss.zz_application_form_id
  AND f.documentno = '1000573';

DELETE FROM zzlearningmaterial lm
USING zz_application_form f
WHERE f.zz_application_form_id = lm.zz_application_form_id
  AND f.documentno = '1000573';

DELETE FROM zzbankingdetails bd
USING zz_application_form f
WHERE f.zz_application_form_id = bd.zz_application_form_id
  AND f.documentno = '1000573';

-- Parent table LAST
DELETE FROM zz_application_form
WHERE documentno = '1000573';

COMMIT;

-----
--16102026

CREATE TABLE t_zz_application_form16102026 AS
SELECT * FROM zz_application_form;

-- RELATED TABLES
CREATE TABLE t_zz_formcontact16102026 AS
SELECT * FROM zz_formcontact;

CREATE TABLE t_zz_formdiscipline16102026 AS
SELECT * FROM zz_formdiscipline;

CREATE TABLE t_zzannexure16102026 AS
SELECT * FROM zzannexure;

CREATE TABLE t_zzsubannex16102026 AS
SELECT * FROM zzsubannex;

CREATE TABLE t_zzdocumentuploadfile16102026 AS
SELECT * FROM zzdocumentuploadfile;

CREATE TABLE t_zzlearnersapplied16102026 AS
SELECT * FROM zzlearnersapplied;

CREATE TABLE t_zzdetailsmallbusinesse16102026 AS
SELECT * FROM zzdetailsmallbusinesse;

CREATE TABLE t_zzstandardsetting16102026 AS
SELECT * FROM zzstandardsetting;

CREATE TABLE t_zzlearningmaterial16102026 AS
SELECT * FROM zzlearningmaterial;

CREATE TABLE t_zzbankingdetails16102026 AS
SELECT * FROM zzbankingdetails;



SELECT documentno, COUNT(*)
FROM zz_application_form
WHERE documentno IN ('1003631', '1003632')
GROUP BY documentno
ORDER BY documentno;


BEGIN;

-- Child tables (FK -> zz_application_form)

DELETE FROM zz_formcontact c
USING zz_application_form f
WHERE f.zz_application_form_id = c.zz_application_form_id
  AND f.documentno IN ('1003631', '1003632');

DELETE FROM zz_formdiscipline d
USING zz_application_form f
WHERE f.zz_application_form_id = d.zz_application_form_id
  AND f.documentno IN ('1003631', '1003632');

-- zzsubannex before zzannexure
DELETE FROM zzsubannex sa
USING zz_application_form f
WHERE f.zz_application_form_id = sa.zz_application_form_id
  AND f.documentno IN ('1003631', '1003632');

DELETE FROM zzannexure a
USING zz_application_form f
WHERE f.zz_application_form_id = a.zz_application_form_id
  AND f.documentno IN ('1003631', '1003632');

DELETE FROM zzdocumentuploadfile uf
USING zz_application_form f
WHERE f.zz_application_form_id = uf.zz_application_form_id
  AND f.documentno IN ('1003631', '1003632');

DELETE FROM zzlearnersapplied la
USING zz_application_form f
WHERE f.zz_application_form_id = la.zz_application_form_id
  AND f.documentno IN ('1003631', '1003632');

DELETE FROM zzdetailsmallbusinesse sb
USING zz_application_form f
WHERE f.zz_application_form_id = sb.zz_application_form_id
  AND f.documentno IN ('1003631', '1003632');

DELETE FROM zzstandardsetting ss
USING zz_application_form f
WHERE f.zz_application_form_id = ss.zz_application_form_id
  AND f.documentno IN ('1003631', '1003632');

DELETE FROM zzlearningmaterial lm
USING zz_application_form f
WHERE f.zz_application_form_id = lm.zz_application_form_id
  AND f.documentno IN ('1003631', '1003632');

DELETE FROM zzbankingdetails bd
USING zz_application_form f
WHERE f.zz_application_form_id = bd.zz_application_form_id
  AND f.documentno IN ('1003631', '1003632');

-- Parent table LAST
DELETE FROM zz_application_form
WHERE documentno IN ('1003631', '1003632');

-- Review results above, then either:
-- COMMIT;
-- or
-- ROLLBACK;