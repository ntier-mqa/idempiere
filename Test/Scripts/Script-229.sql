-- Find the running/most recent instance
SELECT pi.ad_pinstance_id, pi.created, pi.updated, pi.isprocessing, pi.result, pi.errormsg
FROM ad_pinstance pi
JOIN ad_process p ON p.ad_process_id = pi.ad_process_id
WHERE p.value = 'za.co.ntier.wsp_atr.process.BulkLoadSgDocuments'
ORDER BY pi.created DESC
LIMIT 5;

-- Then tail its log (replace <id>) — this mirrors every addLog() call:
--   "Loaded: SDL=... type=... file=..." / "Unknown doc type..." / "ERROR [step=...]"
SELECT log_no, p_date, p_msg
FROM ad_pinstance_log
WHERE ad_pinstance_id = <id>
ORDER BY log_no DESC
LIMIT 50;