SELECT count(*) FROM adempiere.person;

SELECT pid, state, query
FROM pg_stat_activity
WHERE datname='mqa' AND query ILIKE '%COPY%' ;

SELECT l.pid, c.relname, n.nspname AS schema, l.mode, l.granted
FROM pg_locks l
JOIN pg_class c ON c.oid = l.relation
JOIN pg_namespace n ON n.oid = c.relnamespace
WHERE n.nspname = 'adempiere' AND c.relname = 'person';


SELECT relid::regclass AS table_being_copied,
       bytes_processed, bytes_total, tuples_processed, elapsed
FROM pg_stat_progress_copy


SELECT l.pid, c.relname, n.nspname AS schema, l.mode, l.granted
FROM pg_locks l
JOIN pg_class c ON c.oid = l.relation
JOIN pg_namespace n ON n.oid = c.relnamespace
WHERE n.nspname = 'adempiere' AND c.relname = 'person';


SELECT
  pid,
  datname,
  relid::regclass AS table_being_copied,
  bytes_processed,
  bytes_total,
  tuples_processed
FROM pg_stat_progress_copy;


SELECT column_name
FROM information_schema.columns
WHERE table_schema = 'pg_catalog'
  AND table_name  = 'pg_stat_progress_copy'
ORDER BY ordinal_position;



SELECT pid, state, wait_event_type, wait_event, xact_start, query_start, application_name,
       left(query, 400) AS query_prefix
FROM pg_stat_activity
WHERE application_name = 'pgloader';


SELECT pid, state, wait_event_type, wait_event, xact_start, query_start, application_name,
       left(query, 400) AS query_prefix
FROM pg_stat_activity
WHERE application_name = 'pgloader';



SELECT
  pg_size_pretty(pg_table_size('adempiere.person')) AS table_size,
  pg_size_pretty(pg_total_relation_size('adempiere.person')) AS total_with_indexes;


SELECT l.pid, n.nspname AS schema, c.relname AS table, l.mode, l.granted
FROM pg_locks l
JOIN pg_class c ON c.oid = l.relation
JOIN pg_namespace n ON n.oid = c.relnamespace
WHERE n.nspname='adempiere' AND c.relname='person';


SELECT
  a.pid        AS waiter,
  a.state,
  a.wait_event_type,
  a.wait_event,
  b.pid        AS blocker,
  b.state      AS blocker_state,
  now() - b.query_start AS blocker_age,
  left(b.query, 200)    AS blocker_query
FROM pg_stat_activity a
JOIN pg_stat_activity b
  ON b.pid = ANY (pg_blocking_pids(a.pid))
WHERE a.application_name = 'pgloader';



SELECT pid, state, wait_event_type, wait_event,
       xact_start, query_start, application_name,
       left(query, 400) AS query_prefix
FROM pg_stat_activity
WHERE application_name = 'pgloader';





