SELECT pa.AD_User_ID, u.Name AS locked_by_user, pa.IsActive
FROM AD_Private_Access pa
JOIN AD_Menu m ON m.AD_Menu_ID = pa.Record_ID
JOIN AD_User u ON u.AD_User_ID = pa.AD_User_ID
WHERE pa.AD_Table_ID = 116
  AND m.Name = 'Import GL Journal';


SELECT m.Name, t.AD_Language, t.IsActive, t.IsTranslated
FROM AD_Menu m
LEFT JOIN AD_Menu_Trl t ON t.AD_Menu_ID = m.AD_Menu_ID
WHERE m.Name IN ('Import GL Journal', 'Import Budget (GL Journal)')
ORDER BY m.Name, t.AD_Language;

SELECT m.AD_Menu_ID, m.Name AS base_name, m.AD_Window_ID, w.Name AS window_name,
       t.AD_Language, t.Name AS translated_name, t.IsActive, t.IsTranslated
FROM AD_Menu m
LEFT JOIN AD_Window w ON w.AD_Window_ID = m.AD_Window_ID
LEFT JOIN AD_Menu_Trl t ON t.AD_Menu_ID = m.AD_Menu_ID
WHERE m.Name = 'Import GL Journal'
ORDER BY t.AD_Language;


SELECT m.AD_Menu_ID, m.Name AS base_name, m.AD_Window_ID, w.Name AS window_name,
       t.AD_Language, t.Name AS translated_name, t.IsActive, t.IsTranslated
FROM AD_Menu m
LEFT JOIN AD_Window w ON w.AD_Window_ID = m.AD_Window_ID
LEFT JOIN AD_Menu_Trl t ON t.AD_Menu_ID = m.AD_Menu_ID
WHERE m.Name = 'Import GL Journal'
ORDER BY t.AD_Language;



SELECT r.AD_Role_ID, r.Name, r.AD_Client_ID, r.IsActive
FROM AD_Role r
WHERE r.Name = 'MQA Admin';

SELECT wa.AD_Role_ID, wa.AD_Window_ID, wa.IsActive, wa.IsReadWrite
FROM AD_Window_Access wa
WHERE wa.AD_Window_ID = 278;

select *
from ad_treenode t 
where t.node_id = 378



