CREATE OR REPLACE VIEW adempiere.ZZ_Topup_Skills_Ref_V AS
SELECT
    zz_topup_skills_ref_id AS ZZ_Topup_Skills_Ref_V_ID,
    ad_client_id,
    ad_org_id,
    created,
    createdby,
    updated,
    updatedby,
    isactive,

    "name" AS value,
    description AS "name",
    description,

    zz_topup_skills_ref_uu as zz_topup_skills_ref_V_uu
FROM adempiere.zz_topup_skills_ref;

drop view adempiere.ZZ_Topup_Skills_Ref_V

select * from ZZ_Topup_Skills_Ref_V

SELECT AD_Client_ID,AD_Org_ID,Created,CreatedBy,IsActive,Row_No,Updated,UpdatedBy,ZZ_WSP_ATR_TopUp_Skills_ID,ZZ_WSP_ATR_TopUp_Skills_UU,
ZZ_WSP_ATR_Submitted_ID,ZZ_OFO_Specialisation_ID,ZZ_TopUpSkill_ID,Comments,ZZ_Specializations_ID
FROM ZZ_WSP_ATR_TopUp_Skills WHERE ZZ_WSP_ATR_TopUp_Skills_ID=


SELECT AD_Client_ID,AD_Org_ID,Created,CreatedBy,Description,IsActive,Name,Updated,UpdatedBy,Value,ZZ_Topup_Skills_Ref_V_ID,ZZ_Topup_Skills_Ref_V_UU 
FROM ZZ_Topup_Skills_Ref_V WHERE ZZ_Topup_Skills_Ref_V_ID=? [240]

SELECT * FROM AD_Ref_Table WHERE AD_Reference_ID=1000113

 PackInHandler.dumpUnresolvedElements: AD_Ref_Table [AD_Client_ID=0, AD_Org_ID=0, AD_Reference_ID=c8cb6775-448a-490d-93f1-a42331c454fa, AD_Table_ID=1b0813c0-0f79-46df-8db9-0c4fdb5df2a8, 
 WhereClause=, OrderByClause=, IsActive=Y, IsValueDisplayed=Y, EntityType=U, AD_Window_ID=, AD_Ref_Table_UU=173bfc45-45a1-4a3a-98d1-70e70f0a81f0, AD_InfoWindow_ID=,
 AD_Display=809e8b35-29e7-4dc7-8df2-f4f88515f315, AD_Key=aa82da4b-f625-496a-bcce-064094557ca7] unresolved [AD_Table_ID, AD_Display, AD_Key]
 
 select tablename
 from ad_table t 
 --where t.ad_table_id  = 1000154
 
 where t.ad_table_uu  = '1b0813c0-0f79-46df-8db9-0c4fdb5df2a8'
 
 select create_invoice_batch_lines  from ZZ_Monthly_Levy_Files_Hdr
 
 select *
 from ad_column where ad_column_uu = '8fb88a1c-d4d8-4f91-95f9-29bfcf58ed4f'
 
 select tablename
 from ad_table t
  where t.ad_table_id  = 1000154
  
  
  select name
  from ad_window
  where ad_window_uu = 'a1e681ea-5a1f-4422-b5a1-c2bf8aa9df65'
  
  
  
  select * from AD_Ref_List_Trl 
  where length(name) > 60
  
  
  SELECT * FROM AD_Package_Exp_Detail WHERE AD_Package_Exp_Detail_ID=1000200
  
  select w.name , t.tablename , c.columnname 
  from ad_column c
  join ad_table t on c.ad_table_id  = t.ad_table_id 
  join ad_tab ta on ta.ad_table_id  = t.ad_table_id 
  join ad_window w on ta.ad_window_id = w.ad_window_id 
  where c.ad_column_uu  = 'd0e1a78b-4a1a-4721-9b00-986417d9f079'
  
  
  
  select w.name
  from ad_column c
  join ad_table t on c.ad_table_id  = t.ad_table_id 
  join ad_tab ta on ta.ad_table_id  = t.ad_table_id 
  join ad_window w on ta.ad_window_id = w.ad_window_id 
  join ZZ_WF_Header wf on t.ad_table_id = wf.ad_table_id 
  group by w.name
  
  
  where c.ad_column_uu  = 'f560c293-2a88-45e8-b0d6-8b7323ef916b'
  
  
SELECT
    tc.table_name,
    tc.constraint_name,
    tc.constraint_type,
    kcu.column_name
FROM information_schema.table_constraints tc
JOIN information_schema.key_column_usage kcu 
    ON tc.constraint_name = kcu.constraint_name
    AND tc.table_schema = kcu.table_schema
WHERE upper(tc.constraint_name) = 'ZZLIDISABILITY_ZZSDF';


select tablename
from ad_table t 
where t.ad_table_uu  = '9585b365-bffd-4cc5-bc62-3200871f08b2'

t.ad_table_id = 1000080

select * from zzsdf z 


SELECT * FROM AD_Column WHERE AD_Column_ID=1002059

update AD_Column 
set ad_column_uu = '628e75fa-2380-4bb3-9c90-d33bcf1dc011'
WHERE AD_Column_ID=1002059

create table t_ad_column290626 as
select * from ad_column

select *
from ad_reference
where AD_Reference_UU='e119904b-476f-4b3d-9a25-d1aeaf5fa87e'

select *
from zz_wf_header 
where ZZ_WF_Header_UU='5787ff63-6847-4034-b0a8-807cc5a3c1e4'

select wf."name" 
from zz_wf_lines zwl 
join zz_wf_header wf on zwl.zz_wf_header_id  = wf.zz_wf_header_id 
where zwl.zz_wf_lines_id  = 1000007


select *
from zz_wf_line_role
where zz_wf_line_role_uu = 'bcde8095-b693-46c8-a2f0-4c9998dd6c1c'

select * from zz_wf_lines zwl 
where zwl.zz_wf_lines_id = 1000007

create table t_zz_wf_line_role290626  as
select * from zz_wf_line_role

select r.zz_wf_line_role_uu from zz_wf_line_role r where not exists (select 'x' from zz_wf_lines l where l.zz_wf_lines_id = r.zz_wf_lines_id)

delete from zz_wf_line_role r where not exists (select 'x' from zz_wf_lines l where l.zz_wf_lines_id = r.zz_wf_lines_id)

create table t_ad_treenode_290626 as
select * from ad_treenode t where t.ad_client_id  = 1000000


select max(node_id) from ad_treenode where ad_tree_id = 1000007 and node_id = 1000039

select * from ad_tree t where treetype = 'MM'

select * from ad_tree

select * from (select r.* from ad_tree r where  r.treetype = 'MM' and r.name not in ('Menu','DGEC','Admin - Finance','MQA Menu','MQA Staff','Applications','LP - Ops','LP - Projects','SRU','QA','SPU','SDR - Mgt','SDR')
) ad_tree

select * from AD_Tree where ad_tree_uu  = '47e655b7-4bab-4daf-8fe3-9b1895c4bf75'

select ad_tree_uu,name from AD_Tree where name = 'SPU'

create table t_ad_tree290626 as
select * from ad_tree

CREATE TABLE t_ad_tree_uat (
    name VARCHAR(100),
    ad_tree_uu UUID
);

INSERT INTO t_ad_tree_uat (name, ad_tree_uu) VALUES
('Menu',                    'f1e7d2de-0ed8-4709-941f-853902276b43'),
('Admin - Finance',         'bf1b534f-c713-460b-9a47-b92c455e258f'),
('MQA Staff',               '92b0e95c-5a6d-440c-aaee-1ee5a0b6ca73'),
('Applications',            'f7184db1-d573-4b34-b0f7-1c090d8c1613'),
('LP - Ops',                'e0cb8337-f9a8-4f95-8893-22cb877db105'),
('LP - Projects',           'bfaeb692-972c-445b-8499-303ce61fd999'),
('SRU',                     'ea188ae3-e634-4e16-b62e-ad914cb29397'),
('QA',                      '3dabe571-4618-45fd-b63a-3e589e56c238'),
('SPU',                     '47e655b7-4bab-4daf-8fe3-9b1895c4bf75'),
('Finance',                 'd7db77f6-f271-4300-ba01-aacb2ffd77ec'),
('SDR',                     'a3c7d796-d290-43f5-889f-61e821a6196d'),
('SDF',                     '4cbe5413-b0d7-49be-96ed-9286a5c3cacc'),
('QA - Accreditation',      '7dd4753c-c8db-4126-936a-812fd1ce0a66'),
('Primary SDP',             '2e37e120-6cbb-43bb-afee-338434babde3'),
('SDR - Mgt',               '54af991c-da59-42f9-9ce7-44e406e73ec3'),
('QA - AI',                 '3b5c0699-5ff5-477e-9335-cb67112d6f85');

SELECT 
    t.name,
    t.ad_tree_uu        AS uat_uuid,
    a.ad_tree_uu        AS prod_uuid
FROM t_ad_tree_uat t
JOIN ad_tree a ON lower(trim(t.name)) = lower(trim(a.name))
WHERE t.ad_tree_uu::text <> a.ad_tree_uu::text;


update ad_tree t 
set ad_tree_uu = '47e655b7-4bab-4daf-8fe3-9b1895c4bf75'
where name = 'SPU'
  


sELECT
	AD_Tree_Favorite_Node_ID, Parent_ID, SeqNo, Name, IsSummary, AD_Menu_ID, IsCollapsible, IsFavourite,
	CASE
	    WHEN AD_Tree_Favorite_ID=? THEN '1'
	    ELSE '2'
	END AS src
FROM
	AD_Tree_Favorite_Node
WHERE
	IsActive='Y'
	AND AD_Client_ID IN (0,?)
	AND (AD_Tree_Favorite_ID=?
		OR AD_Tree_Favorite_ID IN
			(
				SELECT AD_Tree_Favorite_ID FROM AD_Tree_Favorite WHERE ad_role_id = ?
			)
	)

ORDER BY
	COALESCE(Parent_ID, -1), src, SeqNo, Name
	
	
	select *
	from ad_session
	where AD_Role_ID=1000042
	
	
	update ad_session
	set ad_role_id = 1000101
	where AD_Role_ID=1000042
  
	select * from ad_role where ad_role_id = 1000042
  
		
	select * from  AD_User_Roles
	where AD_Role_ID=1000042
	
	update AD_User_Roles
	set ad_role_id = 1000101
	where AD_Role_ID=1000042
  
  
  
SELECT
    cl.relname AS table_name,
    att.attname AS column_name,
    format('SELECT count(*) FROM %I WHERE %I = 1000042;', cl.relname, att.attname) AS check_sql
FROM pg_constraint con
JOIN pg_class cl ON cl.oid = con.conrelid
JOIN pg_class ref ON ref.oid = con.confrelid
JOIN pg_attribute att ON att.attrelid = con.conrelid AND att.attnum = ANY(con.conkey)
WHERE con.contype = 'f'
  AND ref.relname = 'ad_role'
ORDER BY cl.relname;
 

SELECT count(*) FROM ad_alertrecipient WHERE ad_role_id = 1000042;
SELECT count(*) FROM ad_broadcastmessage WHERE ad_role_id = 1000042;
SELECT count(*) FROM ad_column_access WHERE ad_role_id = 1000042;
SELECT count(*) FROM ad_document_action_access WHERE ad_role_id = 1000042;
SELECT count(*) FROM ad_form_access WHERE ad_role_id = 1000042;
SELECT count(*) FROM ad_importtemplateaccess WHERE ad_role_id = 1000042;
SELECT count(*) FROM ad_infowindow_access WHERE ad_role_id = 1000042;
SELECT count(*) FROM ad_package_exp_common WHERE ad_role_id = 1000042;
SELECT count(*) FROM ad_package_exp_detail WHERE ad_role_id = 1000042;
SELECT count(*) FROM ad_process_access WHERE ad_role_id = 1000042;
SELECT count(*) FROM ad_recentitem WHERE ad_role_id = 1000042;
SELECT count(*) FROM ad_record_access WHERE ad_role_id = 1000042;
SELECT count(*) FROM ad_role_included WHERE included_role_id = 1000042;
SELECT count(*) FROM ad_role_included WHERE ad_role_id = 1000042;
SELECT count(*) FROM ad_role_orgaccess WHERE ad_role_id = 1000042;
SELECT count(*) FROM ad_schedulerrecipient WHERE ad_role_id = 1000042;
SELECT count(*) FROM ad_session WHERE ad_role_id = 1000042;
SELECT count(*) FROM ad_table_access WHERE ad_role_id = 1000042;
SELECT count(*) FROM ad_tablevalrule WHERE ad_role_id = 1000042;
SELECT count(*) FROM ad_task_access WHERE ad_role_id = 1000042;
SELECT count(*) FROM ad_toolbarbuttonrestrict WHERE ad_role_id = 1000042;
SELECT count(*) FROM ad_tree_favorite WHERE ad_role_id = 1000042;
SELECT count(*) FROM ad_user_roles WHERE ad_role_id = 1000042;
SELECT count(*) FROM ad_userdef_info WHERE ad_role_id = 1000042;
SELECT count(*) FROM ad_userdef_proc WHERE ad_role_id = 1000042;
SELECT count(*) FROM ad_userdef_theme WHERE ad_role_id = 1000042;
SELECT count(*) FROM ad_userdef_win WHERE ad_role_id = 1000042;
SELECT count(*) FROM ad_userquery WHERE ad_role_id = 1000042;
SELECT count(*) FROM ad_wf_responsible WHERE ad_role_id = 1000042;
SELECT count(*) FROM ad_window_access WHERE ad_role_id = 1000042;
SELECT count(*) FROM ad_workflow_access WHERE ad_role_id = 1000042;
SELECT count(*) FROM cm_accesslistrole WHERE ad_role_id = 1000042;
SELECT count(*) FROM pa_dashboardcontent WHERE ad_role_id = 1000042;
SELECT count(*) FROM pa_dashboardcontent_access WHERE ad_role_id = 1000042;
SELECT count(*) FROM pa_dashboardpreference WHERE ad_role_id = 1000042;
SELECT count(*) FROM pa_documentstatus WHERE ad_role_id = 1000042;
SELECT count(*) FROM pa_documentstatusaccess WHERE ad_role_id = 1000042;
SELECT count(*) FROM pa_goal WHERE ad_role_id = 1000042;
SELECT count(*) FROM r_request WHERE ad_role_id = 1000042;
SELECT count(*) FROM r_requestaction WHERE ad_role_id = 1000042;
SELECT count(*) FROM u_rolemenu WHERE ad_role_id = 1000042;
SELECT count(*) FROM ws_webservicetypeaccess WHERE ad_role_id = 1000042;
SELECT count(*) FROM zz_wf_line_role WHERE ad_role_id = 1000042;
SELECT count(*) FROM zz_wf_lines WHERE zz_resp_role_id = 1000042;
 

DO $$
DECLARE
    r RECORD;
    pk RECORD;
    cnt INTEGER;
    pk_cols TEXT;
    del_sql TEXT;
BEGIN
    FOR r IN
        SELECT cl.relname AS table_name, att.attname AS column_name
        FROM pg_constraint con
        JOIN pg_class cl ON cl.oid = con.conrelid
        JOIN pg_class ref ON ref.oid = con.confrelid
        JOIN pg_attribute att ON att.attrelid = con.conrelid AND att.attnum = ANY(con.conkey)
        WHERE con.contype = 'f'
          AND ref.relname = 'ad_role'
        ORDER BY cl.relname
    LOOP
        EXECUTE format('SELECT COUNT(*) FROM %I WHERE %I = 1000042', r.table_name, r.column_name) INTO cnt;
        IF cnt > 0 THEN
            -- Get primary key columns (excluding the role column)
            SELECT string_agg(format('a.%I = b.%I', pa.attname, pa.attname), ' AND ') INTO pk_cols
            FROM pg_constraint pc
            JOIN pg_class pcl ON pcl.oid = pc.conrelid
            JOIN pg_attribute pa ON pa.attrelid = pc.conrelid AND pa.attnum = ANY(pc.conkey)
            WHERE pc.contype = 'p'
              AND pcl.relname = r.table_name
              AND pa.attname != r.column_name;

            IF pk_cols IS NOT NULL THEN
                -- Delete rows from 1000042 where matching PK already exists under 1000101
                del_sql := format(
                    'DELETE FROM %I a USING %I b WHERE a.%I = 1000042 AND b.%I = 1000101 AND %s',
                    r.table_name, r.table_name, r.column_name, r.column_name, pk_cols
                );
                EXECUTE del_sql;
                GET DIAGNOSTICS cnt = ROW_COUNT;
                IF cnt > 0 THEN
                    RAISE NOTICE 'Deleted % duplicate rows from %', cnt, r.table_name;
                END IF;
            END IF;

            -- Now update the remaining rows safely
            EXECUTE format('UPDATE %I SET %I = 1000101 WHERE %I = 1000042', r.table_name, r.column_name, r.column_name);
            GET DIAGNOSTICS cnt = ROW_COUNT;
            RAISE NOTICE 'Updated % rows in %', cnt, r.table_name;
        END IF;
    END LOOP;
END $$;

DELETE FROM ad_document_action_access
WHERE ad_role_id = 1000042
AND (ad_role_id, c_doctype_id, ad_ref_list_id) IN (
    SELECT 1000042, c_doctype_id, ad_ref_list_id
    FROM ad_document_action_access
    WHERE ad_role_id = 1000101
);
 
create table t_ad_infowindow_uat as
select iw.ad_infowindow_uu , iw.ad_infowindow_uu , a.isactive ,r."name" 
 from  AD_InfoWindow_Access  a 
 join ad_role r on a.ad_role_id  = r.ad_role_id 
 join ad_infowindow iw on a.ad_infowindow_id = iw.ad_infowindow_id 
 where a.ad_client_id  = 1000000
 

