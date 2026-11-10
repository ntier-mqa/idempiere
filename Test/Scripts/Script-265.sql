SELECT * FROM C_BP_BankAccount WHERE C_BP_BankAccount_ID=1032142


update C_BP_BankAccount 
set zz_approve = 'N'
WHERE C_BP_BankAccount_ID in(1041904,1041030)

SELECT * FROM C_BP_BankAccount WHERE C_BP_BankAccount_ID=1042541


SELECT zzsdforganisation_id, createdby, zz_docstatus, documentno
FROM zzsdforganisation
WHERE c_bpartner_id = (SELECT c_bpartner_id FROM c_bpartner WHERE value = 'L020791150');

SELECT ad_user_id, name FROM ad_user WHERE ad_user_id = 1000002;

select name, email,password from ad_user where ad_user_id = 1000002

SELECT bp.value AS sdl_no, COALESCE(l.zz_parent_uploads,'N') AS stored_flag FROM adempiere.zz_wsp_atr_sub_levy_orgs slo 
JOIN adempiere.zzsdforganisation so ON so.zzsdforganisation_id = slo.zzsdforganisation_id 
JOIN adempiere.c_bpartner bp ON bp.c_bpartner_id = so.c_bpartner_id 
 JOIN adempiere.zz_wsp_atr_submitted s ON s.zz_wsp_atr_submitted_id = slo.zz_wsp_atr_submitted_id 
JOIN adempiere.zzsdforganisation pso ON pso.zzsdforganisation_id = s.zzsdforganisation_id 
LEFT JOIN adempiere.zzorganisationlinkage l ON l.c_bpartner_id = so.c_bpartner_id 
AND l.bpartner_parent_id = pso.c_bpartner_id WHERE slo.zz_wsp_atr_submitted_id = 1021581;

SELECT * FROM ZZ_BG_Job_Queue WHERE ZZ_BG_Job_Queue_ID=1000226