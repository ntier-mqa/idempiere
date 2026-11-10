SELECT s.zz_wsp_atr_submitted_id
FROM zz_wsp_atr_submitted s
JOIN zzsdforganisation org ON org.zzsdforganisation_id = s.zzsdforganisation_id
JOIN c_bpartner bp ON bp.c_bpartner_id = org.c_bpartner_id
JOIN c_year y ON y.c_year_id = s.zz_finyear_id
WHERE bp.value = 'L380708711'
AND y.fiscalyear = '2026'
ORDER BY s.created DESC
LIMIT 1;

SELECT rl.Value,rl.name
FROM AD_Ref_List rl
JOIN AD_Reference r ON r.AD_Reference_ID = rl.AD_Reference_ID
WHERE r.AD_Reference_UU = '98479fb5-df5d-440d-86aa-92d77a320857'


AND UPPER(rl.Name) = UPPER(?);