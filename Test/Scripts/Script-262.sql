SELECT AD_Field_ID, DisplayLogic, Updated, UpdatedBy FROM AD_Field WHERE AD_Field_ID = 1007083;

UPDATE AD_Field
SET DisplayLogic = '', Updated = now(), UpdatedBy = 0
WHERE AD_Field_ID = 1007083;

SELECT t.AD_Tab_ID, t.Name, t.IsReadOnly, t.ReadOnlyLogic
FROM AD_Tab t
JOIN AD_Window w ON w.AD_Window_ID = t.AD_Window_ID
WHERE w.Name = 'Payment Selection' AND t.Name = 'Prepared Payment';