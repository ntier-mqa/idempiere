SELECT
  (SELECT setting::int FROM pg_settings WHERE name='max_connections') AS max_connections,
  count(*) AS current_connections
FROM pg_stat_activity
WHERE backend_type='client backend';