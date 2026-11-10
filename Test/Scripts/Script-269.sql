SELECT
    dc.PA_DashboardContent_ID,
    dc.Name,
    dc.PA_DashboardContent_ID >= 1000000 AS is_custom_gated
FROM PA_DashboardContent_Access dca
JOIN PA_DashboardContent dc ON dc.PA_DashboardContent_ID = dca.PA_DashboardContent_ID
JOIN AD_Role r ON r.AD_Role_ID = dca.AD_Role_ID
WHERE r.Name = 'Agent - DG Application' AND dca.IsActive = 'Y'
ORDER BY dc.PA_DashboardContent_ID;


SELECT
    dp.PA_DashboardPreference_ID,
    dp.AD_User_ID,
    u.Name AS user_name,
    dp.AD_Role_ID,
    dp.PA_DashboardContent_ID,
    dc.Name AS content_name,
    dp.ColumnNo,
    dp.Line,
    dp.IsShowInDashboard,
    dp.IsActive
FROM PA_DashboardPreference dp
JOIN AD_Role r ON r.AD_Role_ID = dp.AD_Role_ID
LEFT JOIN AD_User u ON u.AD_User_ID = dp.AD_User_ID
LEFT JOIN PA_DashboardContent dc ON dc.PA_DashboardContent_ID = dp.PA_DashboardContent_ID
WHERE r.Name = 'Agent - DG Application'
ORDER BY u.Name, dp.ColumnNo, dp.Line;


SELECT ad_user_id, name, email
FROM AD_User
WHERE email = 'maugustine@ntier.co.za'
   OR LOWER(name) = 'martin';

SELECT PA_DashboardPreference_ID, PA_DashboardContent_ID,
       (SELECT Name FROM PA_DashboardContent WHERE PA_DashboardContent_ID = dp.PA_DashboardContent_ID) AS content_name,
       ColumnNo, Line, IsShowInDashboard, IsActive
FROM PA_DashboardPreference dp
WHERE AD_User_ID = 1000003
  AND AD_Role_ID = 1000023
ORDER BY ColumnNo;




