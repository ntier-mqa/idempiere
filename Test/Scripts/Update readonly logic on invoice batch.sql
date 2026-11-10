select ad_role_id from ad_role where name = 'Mgr - Admin Finance'

SELECT af.AD_Field_ID, af.Name, af.ReadOnlyLogic,t."name" 
FROM AD_Field af
join ad_tab t on af.ad_tab_id = t.ad_tab_id 
WHERE af.AD_Tab_ID = (SELECT AD_Tab_ID FROM AD_Field WHERE AD_Field_ID = 1000214)
  AND af.ReadOnlyLogic IS NOT NULL
ORDER BY af.AD_Field_ID;


SELECT AD_Field_ID, Name, ReadOnlyLogic
FROM AD_Field
WHERE AD_Field_ID IN (1000207,1000208,1000209,1000210,1000211,1000212,1000214,1000215,1000216)
ORDER BY AD_Field_ID;

UPDATE AD_Field
SET ReadOnlyLogic = '(@ZZ_Status@ = "I" & @#AD_Role_ID@ ! 1000004) | @#AD_Role_ID@ = 1000005',
    Updated = now(),
    UpdatedBy = 0
WHERE AD_Field_ID IN (1000207,1000208,1000209,1000210,1000211,1000212,1000214,1000215,1000216);

update C_InvoiceBatch 
set zz_status = 'I'
WHERE C_InvoiceBatch_ID=1000247


SELECT af.AD_Field_ID, af.Name, af.ReadOnlyLogic,t."name" 
FROM AD_Field af
join ad_tab t on af.ad_tab_id = t.ad_tab_id 
WHERE af.AD_Tab_ID = 1000010
  AND af.ReadOnlyLogic IS NOT null 
ORDER BY af.AD_Field_ID;

UPDATE AD_Field
SET ReadOnlyLogic = '(@ZZ_Status@ = I & @#AD_Role_ID@ ! 1000004) | @#AD_Role_ID@ = 1000005',
    Updated = now(),
    UpdatedBy = 0
WHERE AD_Field_ID IN (1000223,1000225,1000227,1000229,1000230,1000231,1000232,1000233,
                      1000234,1000235,1000236,1000237,1000238,1000239,1000240,1000242);


-- revert the header
UPDATE AD_Field
SET ReadOnlyLogic = '@ZZ_Status@ = I | @#AD_Role_ID@ = 1000004 | @#AD_Role_ID@ = 1000005',
    Updated = now(),
    UpdatedBy = 0
WHERE AD_Field_ID IN (1000207,1000209);

UPDATE AD_Field
SET ReadOnlyLogic = '@ZZ_Status@ = "I" | @#AD_Role_ID@ = 1000004 | @#AD_Role_ID@ = 1000005',
    Updated = now(),
    UpdatedBy = 0
WHERE AD_Field_ID IN (1000208,1000210,1000211,1000212,1000214,1000215,1000216);







