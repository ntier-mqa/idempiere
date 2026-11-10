-- Delete C_BPartner, zzsdf, zzsdforganisation and AD_User records for client 1000000
-- Conditions:
--   1. AD_User has no password set
--   2. AD_User has a linked zzsdf record (via zzsdf.ad_user_id)
-- Order: zzsdforganisation first, then zzsdf, then C_BPartner, then ad_user

-- Preview users to be affected:
SELECT u.ad_user_id, u.name, u.email, u.c_bpartner_id
FROM ad_user u
WHERE u.ad_client_id = 1000000
  AND (u.password IS NULL OR TRIM(u.password) = '')
  AND EXISTS (
      SELECT 1
      FROM zzsdf s
      WHERE s.ad_user_id = u.ad_user_id
  );

drop table tmp_sdf_users_to_delete

-- Capture qualifying user IDs, zzsdf IDs and bpartner IDs before any deletes:
CREATE TEMP TABLE tmp_sdf_users_to_delete AS
SELECT u.ad_user_id, u.c_bpartner_id, s.zzsdf_id
FROM ad_user u
JOIN zzsdf s ON s.ad_user_id = u.ad_user_id
WHERE u.ad_client_id = 1000000
  AND (u.password IS NULL OR TRIM(u.password) = '');

-- Step 1: Delete zzsdforganisation records linked to the qualifying C_BPartner records:
DELETE FROM zzsdforganisation o
--WHERE o.c_bpartner_id IN (SELECT c_bpartner_id FROM tmp_sdf_users_to_delete);

-- Step 2: Delete zzsdf records:
DELETE FROM zzsdf s
WHERE s.zzsdf_id IN (SELECT zzsdf_id FROM tmp_sdf_users_to_delete);

-- Step 3: Delete C_BPartner records:
DELETE FROM c_bpartner bp
WHERE bp.c_bpartner_id IN (SELECT c_bpartner_id FROM tmp_sdf_users_to_delete);

-- Step 4: Delete the AD_User records:
DELETE FROM ad_user u
WHERE u.ad_user_id IN (SELECT ad_user_id FROM tmp_sdf_users_to_delete);

DROP TABLE tmp_sdf_users_to_delete;
