CREATE TABLE t_zz_application_form06112026 AS
SELECT * FROM zz_application_form;

-- RELATED TABLES
CREATE TABLE t_zz_formcontact06112026 AS
SELECT * FROM zz_formcontact;

CREATE TABLE t_zz_formdiscipline06112026 AS
SELECT * FROM zz_formdiscipline;

CREATE TABLE t_zzannexure06112026 AS
SELECT * FROM zzannexure;

CREATE TABLE t_zzsubannex06112026 AS
SELECT * FROM zzsubannex;

CREATE TABLE t_zzdocumentuploadfile06112026 AS
SELECT * FROM zzdocumentuploadfile;

CREATE TABLE t_zzlearnersapplied06112026 AS
SELECT * FROM zzlearnersapplied;

CREATE TABLE t_zzdetailsmallbusinesse06112026 AS
SELECT * FROM zzdetailsmallbusinesse;

CREATE TABLE t_zzstandardsetting06112026 AS
SELECT * FROM zzstandardsetting;

CREATE TABLE t_zzlearningmaterial06112026 AS
SELECT * FROM zzlearningmaterial;

CREATE TABLE t_zzbankingdetails06112026 AS
SELECT * FROM zzbankingdetails;



SELECT documentno, COUNT(*)
FROM zz_application_form
WHERE documentno IN (
  '1003646','1003647','1003648','1003650','1003657','1003660','1003679','1003687',
  '1003712','1003732','1003733','1003736','1003740','1003743','1003755','1003760',
  '1003781','1003785','1003788','1003789','1003791','1003792','1003794','1003795',
  '1003800','1003814','1003818','1003819','1003824','1003825'
)
GROUP BY documentno
ORDER BY documentno;


BEGIN;

-- Child tables (FK -> zz_application_form)

DELETE FROM zz_formcontact c
USING zz_application_form f
WHERE f.zz_application_form_id = c.zz_application_form_id
  AND f.documentno IN (
    '1003646','1003647','1003648','1003650','1003657','1003660','1003679','1003687',
    '1003712','1003732','1003733','1003736','1003740','1003743','1003755','1003760',
    '1003781','1003785','1003788','1003789','1003791','1003792','1003794','1003795',
    '1003800','1003814','1003818','1003819','1003824','1003825'
  );

DELETE FROM zz_formdiscipline d
USING zz_application_form f
WHERE f.zz_application_form_id = d.zz_application_form_id
  AND f.documentno IN (
    '1003646','1003647','1003648','1003650','1003657','1003660','1003679','1003687',
    '1003712','1003732','1003733','1003736','1003740','1003743','1003755','1003760',
    '1003781','1003785','1003788','1003789','1003791','1003792','1003794','1003795',
    '1003800','1003814','1003818','1003819','1003824','1003825'
  );

-- zzsubannex before zzannexure
DELETE FROM zzsubannex sa
USING zz_application_form f
WHERE f.zz_application_form_id = sa.zz_application_form_id
  AND f.documentno IN (
    '1003646','1003647','1003648','1003650','1003657','1003660','1003679','1003687',
    '1003712','1003732','1003733','1003736','1003740','1003743','1003755','1003760',
    '1003781','1003785','1003788','1003789','1003791','1003792','1003794','1003795',
    '1003800','1003814','1003818','1003819','1003824','1003825'
  );

DELETE FROM zzannexure a
USING zz_application_form f
WHERE f.zz_application_form_id = a.zz_application_form_id
  AND f.documentno IN (
    '1003646','1003647','1003648','1003650','1003657','1003660','1003679','1003687',
    '1003712','1003732','1003733','1003736','1003740','1003743','1003755','1003760',
    '1003781','1003785','1003788','1003789','1003791','1003792','1003794','1003795',
    '1003800','1003814','1003818','1003819','1003824','1003825'
  );

DELETE FROM zzdocumentuploadfile uf
USING zz_application_form f
WHERE f.zz_application_form_id = uf.zz_application_form_id
  AND f.documentno IN (
    '1003646','1003647','1003648','1003650','1003657','1003660','1003679','1003687',
    '1003712','1003732','1003733','1003736','1003740','1003743','1003755','1003760',
    '1003781','1003785','1003788','1003789','1003791','1003792','1003794','1003795',
    '1003800','1003814','1003818','1003819','1003824','1003825'
  );

DELETE FROM zzlearnersapplied la
USING zz_application_form f
WHERE f.zz_application_form_id = la.zz_application_form_id
  AND f.documentno IN (
    '1003646','1003647','1003648','1003650','1003657','1003660','1003679','1003687',
    '1003712','1003732','1003733','1003736','1003740','1003743','1003755','1003760',
    '1003781','1003785','1003788','1003789','1003791','1003792','1003794','1003795',
    '1003800','1003814','1003818','1003819','1003824','1003825'
  );

DELETE FROM zzdetailsmallbusinesse sb
USING zz_application_form f
WHERE f.zz_application_form_id = sb.zz_application_form_id
  AND f.documentno IN (
    '1003646','1003647','1003648','1003650','1003657','1003660','1003679','1003687',
    '1003712','1003732','1003733','1003736','1003740','1003743','1003755','1003760',
    '1003781','1003785','1003788','1003789','1003791','1003792','1003794','1003795',
    '1003800','1003814','1003818','1003819','1003824','1003825'
  );

DELETE FROM zzstandardsetting ss
USING zz_application_form f
WHERE f.zz_application_form_id = ss.zz_application_form_id
  AND f.documentno IN (
    '1003646','1003647','1003648','1003650','1003657','1003660','1003679','1003687',
    '1003712','1003732','1003733','1003736','1003740','1003743','1003755','1003760',
    '1003781','1003785','1003788','1003789','1003791','1003792','1003794','1003795',
    '1003800','1003814','1003818','1003819','1003824','1003825'
  );

DELETE FROM zzlearningmaterial lm
USING zz_application_form f
WHERE f.zz_application_form_id = lm.zz_application_form_id
  AND f.documentno IN (
    '1003646','1003647','1003648','1003650','1003657','1003660','1003679','1003687',
    '1003712','1003732','1003733','1003736','1003740','1003743','1003755','1003760',
    '1003781','1003785','1003788','1003789','1003791','1003792','1003794','1003795',
    '1003800','1003814','1003818','1003819','1003824','1003825'
  );

DELETE FROM zzbankingdetails bd
USING zz_application_form f
WHERE f.zz_application_form_id = bd.zz_application_form_id
  AND f.documentno IN (
    '1003646','1003647','1003648','1003650','1003657','1003660','1003679','1003687',
    '1003712','1003732','1003733','1003736','1003740','1003743','1003755','1003760',
    '1003781','1003785','1003788','1003789','1003791','1003792','1003794','1003795',
    '1003800','1003814','1003818','1003819','1003824','1003825'
  );

-- Parent table LAST
DELETE FROM zz_application_form
WHERE documentno IN (
  '1003646','1003647','1003648','1003650','1003657','1003660','1003679','1003687',
  '1003712','1003732','1003733','1003736','1003740','1003743','1003755','1003760',
  '1003781','1003785','1003788','1003789','1003791','1003792','1003794','1003795',
  '1003800','1003814','1003818','1003819','1003824','1003825'
);

-- Review results above, then either:
-- COMMIT;
-- or
-- ROLLBACK;