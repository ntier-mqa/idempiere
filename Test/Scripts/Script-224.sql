create table t_ad_infowindow_uat as
select iw.ad_infowindow_uu , iw.ad_infowindow_id , a.isactive ,r."name" 
 from  AD_InfoWindow_Access  a 
 join ad_role r on a.ad_role_id  = r.ad_role_id 
 join ad_infowindow iw on a.ad_infowindow_id = iw.ad_infowindow_id 
 where a.ad_client_id  = 1000000
 
 delete from t_ad_infowindow_uat
 
 
 -- backup first
 create table t_AD_InfoWindow_Access_300626 as
 select * from AD_InfoWindow_Access
 
 select * from AD_InfoWindow_Access
 
 
 SELECT 
    
    prod_r.name AS role_name,
    prod_iw.ad_infowindow_uu,
    prod_iw.name,
    prod.isactive AS prod_isactive,
    uat.isactive AS uat_isactive
FROM AD_InfoWindow_Access prod
JOIN ad_role prod_r ON prod.ad_role_id = prod_r.ad_role_id
JOIN ad_infowindow prod_iw ON prod.ad_infowindow_id = prod_iw.ad_infowindow_id
JOIN t_ad_infowindow_uat uat 
    ON uat.name = prod_r.name
    AND uat.ad_infowindow_uu = prod_iw.ad_infowindow_uu
WHERE prod.isactive <> uat.isactive
  AND prod.ad_client_id = 1000000
ORDER BY prod_r.name, prod_iw.ad_infowindow_uu;



UPDATE AD_InfoWindow_Access
SET isactive = uat.isactive
FROM t_ad_infowindow_uat uat
JOIN ad_infowindow prod_iw ON uat.ad_infowindow_uu = prod_iw.ad_infowindow_uu
JOIN ad_role prod_r ON uat.name = prod_r.name
WHERE AD_InfoWindow_Access.ad_infowindow_id = prod_iw.ad_infowindow_id
  AND AD_InfoWindow_Access.ad_role_id = prod_r.ad_role_id
  AND AD_InfoWindow_Access.isactive <> uat.isactive
  AND AD_InfoWindow_Access.ad_client_id = 1000000;




