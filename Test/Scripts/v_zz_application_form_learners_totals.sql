CREATE OR REPLACE VIEW v_zz_application_form_learners_totals AS
SELECT
    x.ZZ_Application_Form_ID,
    SUM(x.zznounemployedlearners) AS zznounemployedlearners,
    SUM(x.zznoemployedlearners)   AS zznoemployedlearners
FROM (
    SELECT
        ZZ_Application_Form_ID,
        SUM(COALESCE(zznounemployedlearners, 0)) AS zznounemployedlearners,
        SUM(COALESCE(zznoemployedlearners, 0))   AS zznoemployedlearners
    FROM ZZLearnersApplied
    GROUP BY ZZ_Application_Form_ID
    UNION ALL
    SELECT
        d1.ZZ_Application_Form_ID,
        SUM(d1.zznounemployedlearners) AS zznounemployedlearners,
        SUM(d1.zznoemployedlearners)   AS zznoemployedlearners
    FROM (
        SELECT
            ZZ_Application_Form_ID,
            zz_learnerships_id,
            max(COALESCE(zznounemployedlearners, 0)) AS zznounemployedlearners,
            max(COALESCE(zznoemployedlearners, 0))   AS zznoemployedlearners
        FROM ZZ_FormDiscipline
        GROUP BY ZZ_Application_Form_ID, zz_learnerships_id
    ) d1
    GROUP BY d1.ZZ_Application_Form_ID
) x
GROUP BY x.ZZ_Application_Form_ID;


