select name, ad_tree_uu from ad_tree where treetype  = 'MM' 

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


select * from (
SELECT tn.* FROM AD_TreeNodeMM tn
WHERE tn.ad_tree_id IN (
    SELECT t.ad_tree_id FROM ad_tree t 
    WHERE t.treetype = 'MM' 
    AND t.ad_tree_uu::text IN (
        SELECT tu.ad_tree_uu::text FROM t_ad_tree_uat tu
    )
)) AD_TreeNodeMM


select * from (
SELECT tn.* FROM t_AD_TreeNodeMM tn ) AD_TreeNodeMM

drop table t_ad_treenodemm 

create table t_AD_TreeNodeMM as
SELECT tn.* FROM AD_TreeNodeMM tn
WHERE tn.ad_tree_id IN (
    SELECT t.ad_tree_id FROM ad_tree t 
    WHERE t.treetype = 'MM' 
    AND t.ad_tree_uu::text IN (
        SELECT tu.ad_tree_uu::text FROM t_ad_tree_uat tu
    )
    and tn.ad_treenodemm_uu not in (select tp.AD_TreeNodeMM_uu from t_ad_treenodemm_prod tp)
)

create table t_ad_treenodemm_prod as
select AD_TreeNodeMM_uu
from AD_TreeNodeMM 

delete from t_ad_treenodemm_prod

-- from UAT
drop table t_AD_TreeNodeMM_UAT

create table t_AD_TreeNodeMM_UAT as
SELECT m.name , tn.AD_TreeNodeMM_uu, tn.createdby
FROM AD_TreeNodeMM tn
join ad_menu m on tn.node_id = m.ad_menu_id
WHERE tn.ad_tree_id IN (
    SELECT t.ad_tree_id FROM ad_tree t 
    WHERE t.treetype = 'MM' 
 ) and tn.createdby >= 1000000
 
 select ad_menu_uu, name
 from ad_menu
 
 -- In Prod
 create table t_ad_menu_uat as
 select ad_menu_uu, name
 from ad_menu
 
 delete from t_ad_menu_uat -- then import from uat
 
 select m.name,  m.ad_menu_uu
 from t_ad_menu_uat m
 where m.name not in (select mu.name from AD_MENU mu)
 
 
 -- In UAT
  create table t_ad_menu_not_prod as
 select ad_menu_uu, name
 from ad_menu
 
 delete from t_ad_menu_not_prod
 
 select t.name , m.ad_menu_id 
 from t_ad_menu_not_prod  t
 join ad_menu m on t.name = m.name
 
 
 SELECT * FROM AD_Package_Exp_Detail WHERE AD_Package_Exp_Detail_ID=1000173
 
 
 
 select tablename
 from ad_table
 where ad_table_uu = 'a290414a-8c70-4914-85ec-02416252a361'
 
 
 select name,aw.ad_window_id
 from ad_window aw 
 where aw.ad_window_uu  = '387c09b9-4c85-4731-b273-07377e224d1e'
 
 select * from ad_reference ar 
 where ar.AD_Reference_UU='9209d828-b13a-4ce8-92e2-528af4507752'
 
 
 select *
 from ad_table t
 join ad_column ac  on t.ad_table_id  = ac.ad_table_id  
 where  ac.ad_reference_id  = 1000431
 
 select *
 from ad_field af 
 where  af.ad_reference_id  = 1000431
 
 
 select *
 from ad_menu 
 where AD_Menu_UU='5b5dcbb8-4e86-4871-ae09-c83e850a08c4'
 
 select name
 from ad_menu where ad_window_id = 1000142
 
 
 
 SELECT am.*
 FROM AD_Package_Exp_Detail  p
 join ad_menu am  on p.ad_menu_id  = am.ad_menu_id 
 WHERE p.AD_Package_Exp_ID=1000057 and am.entitytype = 'MQA Learner'
 
 
 SELECT p.*
 FROM AD_Package_Imp_Detail  p
-- join ad_menu am  on p.ad_menu_id  = am.ad_menu_id 
 where p.AD_Package_Imp_Detail_ID=1141353
 
 
 
 select iw.ad_infowindow_uu , iw.ad_infowindow_id , a.isactive ,r."name" 
 from  AD_InfoWindow_Access  a 
 join ad_role r on a.ad_role_id  = r.ad_role_id 
 join ad_infowindow iw on a.ad_infowindow_id = iw.ad_infowindow_id 
 where a.ad_client_id  = 1000000
 
 
 
 
 
 
 
 
 







