select ispaid  from C_Invoice where ad_client_id  = 1000000



DROP TABLE IF EXISTS sdr_siccodechamber;


DROP TABLE IF EXISTS sdr_saqadatasuppliers;

SELECT * FROM ZZ_Open_Application WHERE ZZ_Open_Application_ID=1000011


update ZZ_Open_Application 
set enddate = to_date('31122026','ddmmyyyy')
WHERE ZZ_Open_Application_ID=1000018


SELECT * FROM 
update
ZZ_WSP_ATR_Submitted 
set zz_docstatus = 'IM'
WHERE ZZ_WSP_ATR_Submitted_ID=1020958


SELECT extname, n.nspname AS schema FROM pg_extension e JOIN pg_namespace n ON n.oid = e.extnamespace 
WHERE extname = 'uuid-ossp';

SELECT to_regprocedure('uuid_generate_v4()') AS bare, to_regprocedure('public.uuid_generate_v4()') AS qualified;

SELECT r.rolname, d.datname, s.setconfig 
FROM pg_db_role_setting s LEFT JOIN pg_roles r ON r.oid = s.setrole LEFT JOIN pg_database d ON d.oid = s.setdatabase;


CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

SELECT current_database() AS db, version() AS pg_version, 
(SELECT s.setconfig FROM pg_db_role_setting s JOIN pg_roles r ON r.oid = s.setrole 
WHERE r.rolname = 'adempiere') AS adempiere_search_path, (SELECT n.nspname 
FROM pg_proc p JOIN pg_namespace n ON n.oid = p.pronamespace WHERE p.proname = 'uuid_generate_v4' LIMIT 1) AS uuid_fn_schema;


ALTER EXTENSION "uuid-ossp" SET SCHEMA adempiere;
SET search_path = adempiere, pg_catalog; SELECT generate_uuid(); RESET search_path;
