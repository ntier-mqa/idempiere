WITH uuids AS (
    SELECT * FROM (VALUES
      ('092f5ce6-1c9f-4990-a470-a3a07525aa98'),
      ('44fd5a71-dc40-4027-9be6-7ca92c35313d'),
      ('1f34e1ee-4d7c-49d0-8afa-13c4ec206da5'),
      ('3bd014ae-43d3-448d-807f-54d0dbd28e86')
    ) AS v(ad_role_uu)
)
SELECT u.ad_role_uu,
       r.ad_role_id,
       r.name
FROM uuids u
LEFT JOIN ad_role r ON r.ad_role_uu = u.ad_role_uu
ORDER BY u.ad_role_uu;


SELECT r.AD_Role_ID, r.Name,
       r.AD_Role_UU AS uat_uu,
       v.ad_role_uu AS dev_uu
FROM AD_Role r
JOIN (
    VALUES
        (1000038, '092f5ce6-1c9f-4990-a470-a3a07525aa98'),
        (1000039, '1f34e1ee-4d7c-49d0-8afa-13c4ec206da5'),
        (1000040, '3bd014ae-43d3-448d-807f-54d0dbd28e86'),
        (1000041, '44fd5a71-dc40-4027-9be6-7ca92c35313d')
) AS v(ad_role_id, ad_role_uu)
  ON r.AD_Role_ID = v.ad_role_id
WHERE COALESCE(r.AD_Role_UU, '') <> v.ad_role_uu;

create table t_ad_role_20112025 as
select * from ad_role


-- Update AD_Role_UU on UAT to match DEV
UPDATE AD_Role r
SET AD_Role_UU = v.ad_role_uu
FROM (
    VALUES
        (1000038, '092f5ce6-1c9f-4990-a470-a3a07525aa98'), -- Snr Mgr - SDR
        (1000039, '1f34e1ee-4d7c-49d0-8afa-13c4ec206da5'), -- CFO
        (1000040, '3bd014ae-43d3-448d-807f-54d0dbd28e86'), -- CEO
        (1000041, '44fd5a71-dc40-4027-9be6-7ca92c35313d')  -- Snr Mgr - Finance
) AS v(ad_role_id, ad_role_uu)
WHERE r.AD_Role_ID = v.ad_role_id
  AND COALESCE(r.AD_Role_UU, '') <> v.ad_role_uu;




