with next as (
select
	zz_bg_job_queue_id
from
	zz_bg_job_queue
where
	ad_client_id =1000000
	and ad_process_id =1000051
	and status = 'Q'
	and isactive = 'Y'
order by
	created for
	update
		skip locked
	limit 1 )
update
	zz_bg_job_queue q
set
	status = 'R',
	updated = now()
from
	next
where
	q.zz_bg_job_queue_id = next.zz_bg_job_queue_id returning q.zz_bg_job_queue_id
	
	SELECT CASE WHEN pg_try_advisory_lock(1000000, 1000051) THEN 1 ELSE 0 end
	
	SELECT pg_advisory_unlock(1000000, 1000051)
	
	SELECT pg_try_advisory_lock(1, 2);
SELECT pg_advisory_unlock(1, 2);


select ad_pinstance_id, ad_process_id, isprocessing, isrunasjob, updated
from ad_pinstance
where isprocessing='Y' and isrunasjob='Y'
order by updated desc

update ad_pinstance
set isprocessing  = 'N'
where isprocessing='Y' and isrunasjob='Y'

SELECT pid, locktype, classid, objid, objsubid, granted
FROM pg_locks
WHERE locktype='advisory';

SELECT pid, usename, application_name, client_addr, state, query, backend_start, xact_start
FROM pg_stat_activity
WHERE pid = 250539;

select email,name, password from ad_user where name like 'Sadha%'





	
	
	