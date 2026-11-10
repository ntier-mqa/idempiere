-- Find the running/most recent instance
SELECT pi.ad_pinstance_id, pi.created, pi.updated, pi.isprocessing, pi.result, pi.errormsg
FROM ad_pinstance pi
JOIN ad_process p ON p.ad_process_id = pi.ad_process_id
WHERE p.classname  = 'za.co.ntier.wsp_atr.process.BulkLoadSgDocuments'
ORDER BY pi.created DESC
LIMIT 5;

-- Then tail its log (replace <id>) — this mirrors every addLog() call:
--   "Loaded: SDL=... type=... file=..." / "Unknown doc type..." / "ERROR [step=...]"
SELECT log_no, p_date, p_msg
FROM ad_pinstance_log
WHERE ad_pinstance_id = 1005969
ORDER BY log_no DESC
LIMIT 50;


SELECT count(*) AS loaded, min(u.created) AS started, max(u.created) AS last_row
FROM zz_wsp_atr_uploads u
JOIN zz_wsp_atr_submitted s ON s.zz_wsp_atr_submitted_id = u.zz_wsp_atr_submitted_id
JOIN c_year y ON y.c_year_id = s.zz_finyear_id
WHERE y.fiscalyear = '2026';

SELECT date_trunc('minute', u.created) AS minute, count(*)
FROM zz_wsp_atr_uploads u
JOIN zz_wsp_atr_submitted s ON s.zz_wsp_atr_submitted_id = u.zz_wsp_atr_submitted_id
JOIN c_year y ON y.c_year_id = s.zz_finyear_id
WHERE y.fiscalyear = '2026'
GROUP BY 1
ORDER BY 1 DESC
LIMIT 20;


select * from zzsdf z where z.zz_id_passport_no like '%9102270267086'

select * from ad_user where ad_user_id  = 1002318

SELECT s.zzsdf_id,
       s.ad_user_id,
       s.zzfirstname  AS sdf_first,   u.zzfirstname  AS user_first,
       s.zzmiddlename AS sdf_middle,  u.zzmiddlename AS user_middle,
       s.zzsurname    AS sdf_surname, u.zzsurname    AS user_surname
FROM   zzsdf   s
JOIN   ad_user u ON u.ad_user_id = s.ad_user_id
WHERE  (s.zzfirstname  IS DISTINCT FROM u.zzfirstname
   OR  s.zzmiddlename IS DISTINCT FROM u.zzmiddlename
   OR  s.zzsurname    IS DISTINCT FROM u.zzsurname)
   and s.zzsdf_id  = 1000007
   
ORDER BY s.zzsdf_id;


-- backup
create table t_zzsdf_02072026  as
select * from zzsdf

UPDATE zzsdf s
SET    zzfirstname  = CASE WHEN u.zzfirstname  IS NOT NULL THEN u.zzfirstname  ELSE s.zzfirstname  END,
       zzmiddlename = CASE WHEN u.zzmiddlename IS NOT NULL THEN u.zzmiddlename ELSE s.zzmiddlename END,
       zzsurname    = CASE WHEN u.zzsurname    IS NOT NULL THEN u.zzsurname    ELSE s.zzsurname    END,
       updated      = now(),
       updatedby    = 1000003
FROM   ad_user u
WHERE  u.ad_user_id = s.ad_user_id
  AND (
        (u.zzfirstname  IS NOT NULL AND s.zzfirstname  IS DISTINCT FROM u.zzfirstname)
     OR (u.zzmiddlename IS NOT NULL AND s.zzmiddlename IS DISTINCT FROM u.zzmiddlename)
     OR (u.zzsurname    IS NOT NULL AND s.zzsurname    IS DISTINCT FROM u.zzsurname)
  );

SELECT s.zzsdf_id,
       s.ad_user_id,
       s.zzfirstname,
       s.zzmiddlename,
       s.zzsurname,
       s.isactive
FROM   zzsdf s
LEFT JOIN ad_user u ON u.ad_user_id = s.ad_user_id
WHERE  u.ad_user_id IS NULL
ORDER BY s.zzsdf_id;

select s.created, s.createdby,s.zz_id_passport_no ,u.name, 
       s.zzsdf_id,
       s.ad_user_id,
       s.zzfirstname  AS sdf_first,   u.zzfirstname  AS user_first,
       s.zzmiddlename AS sdf_middle,  u.zzmiddlename AS user_middle,
       s.zzsurname    AS sdf_surname, u.zzsurname    AS user_surname
FROM   zzsdf   s
JOIN   ad_user u ON u.ad_user_id = s.ad_user_id
where u.zz_id_passport_no  = '7805250026080'

WHERE   s.zzsdf_id  = 1000007
   
ORDER BY s.zzsdf_id;

select * from ad_user

select * from zzsdf





