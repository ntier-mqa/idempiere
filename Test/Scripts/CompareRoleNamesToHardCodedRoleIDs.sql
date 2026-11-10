WITH expected_roles AS (
    SELECT *
    FROM (VALUES
        (1000026, 'ROLE_COO_ID'),
        (1000027, 'ROLE_EMCS_ID'),
        (1000021, 'ROLE_SNR_MGR_SPU'),
        (1000022, 'ROLE_MANAGER_LP_OPS'),
        (1000032, 'ROLE_MANAGER_LP_PROJECTS'),
        (1000029, 'ROLE_MANAGER_SPU'),
        (1000037, 'ROLE_MANAGER_SRU'),
        (1000034, 'ROLE_MANAGER_QA'),
        (1000019, 'ROLE_SNR_MANAGER_LP_OPS'),
        (1000031, 'ROLE_SNR_MANAGER_QA'),
        (1000036, 'ROLE_SNR_MANAGER_SRU'),
        (1000030, 'ROLE_SNR_MANAGER_LP_PROJECTS')
    ) AS v(ad_role_id, expected_name)
)
SELECT
    e.ad_role_id,
    e.expected_name,
    r.name AS db_role_name,
    CASE
        WHEN r.ad_role_id IS NULL THEN 'MISSING IN DB'
        WHEN LOWER(TRIM(r.name)) = LOWER(TRIM(e.expected_name)) THEN 'MATCH'
        ELSE 'DIFF'
    END AS name_compare
FROM expected_roles e
LEFT JOIN ad_role r
    ON r.ad_role_id = e.ad_role_id
ORDER BY e.ad_role_id;
