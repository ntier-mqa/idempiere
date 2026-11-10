SELECT
    r.Name                         AS role_name,
    u.AD_User_ID,
    u.Name                         AS user_name,
    u.EMail                        AS email,
    bp.C_BPartner_ID,
    bp.Name                        AS bp_name
FROM AD_User_Roles ur
JOIN AD_Role r        ON r.AD_Role_ID = ur.AD_Role_ID
JOIN AD_User u        ON u.AD_User_ID = ur.AD_User_ID
LEFT JOIN C_BPartner bp ON bp.C_BPartner_ID = u.C_BPartner_ID
WHERE ur.IsActive='Y'
  AND r.IsActive='Y'
  AND u.IsActive='Y'
  -- MQA filter: adjust this to match your actual MQA BP naming or criteria
  AND bp.Name ILIKE '%MQA%'
ORDER BY r.Name, u.Name;
