UPDATE adempiere.sdr_organisationdocuments d
SET sdr_wspatr_id = w.sdr_wspatr_id
FROM adempiere.mssdr_organisationdocuments md
JOIN adempiere.sdr_wspatr w ON w.id = md.wspatrid
WHERE d.id = md.id AND d.sdr_wspatr_id IS NULL;

UPDATE adempiere.sdr_organisationemails e
SET sdr_wspatr_id = w.sdr_wspatr_id
FROM adempiere.mssdr_organisationemails me
JOIN adempiere.sdr_wspatr w ON w.id = me.wspatrid
WHERE e.id = me.id AND e.sdr_wspatr_id IS NULL;