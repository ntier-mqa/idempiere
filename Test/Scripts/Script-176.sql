SELECT
    r.zz_wsp_atr_submitted_id AS zz_wsp_atr_submitted_id,
    COALESCE(v.orgname, bp.name, '') AS organisation_name,
    COALESCE(v.zz_sdl_no, bp.zz_sdl_no, '') AS sdl_number,
    COALESCE(NULLIF(bp.zzsiccode,''), '') AS sic_code,
    COALESCE(sic_rl.name, '') AS sic_title,
    COALESCE(NULLIF(bp.name2,''), bp.name, v.orgname, '') AS trading_name,
    CASE
      WHEN COALESCE(bp.zz_number_of_employees, bp.zznumberofemployeesprofile, bp.numberemployees) IS NULL THEN ''
      WHEN COALESCE(bp.zz_number_of_employees, bp.zznumberofemployeesprofile, bp.numberemployees) < 50 THEN 'Small'
      WHEN COALESCE(bp.zz_number_of_employees, bp.zznumberofemployeesprofile, bp.numberemployees) < 250 THEN 'Medium'
      ELSE 'Large'
    END AS organisation_size,
    COALESCE(subsector_rl.name, '') AS subsector,
    COALESCE(COALESCE(bp.zz_number_of_employees, bp.zznumberofemployeesprofile, bp.numberemployees)::text, '') AS total_employees,
    COALESCE(bp.zzterminatedemployees::text, '') AS employees_terminated,
    COALESCE(bl.phone, '') AS organisation_tel,
    COALESCE(u.email,'') AS organisation_email,
    COALESCE(NULLIF(TRIM(CONCAT_WS(', ', loc.address1, loc.address2, loc.city, reg.name)), ''), '') AS organisation_physical_address,
    COALESCE(NULLIF(loc.postal,''), '') AS physical_code,
    COALESCE(NULLIF(TRIM(CONCAT_WS(', ', loc.address1, loc.address2, loc.city, reg.name)), ''), '') AS organisation_postal_address,
    COALESCE(NULLIF(loc.postal,''), '') AS postal_code,
    COALESCE(NULLIF(TRIM(CONCAT_WS(' - ', reg.name, loc.city)),''), '') AS province_municipality,
    COALESCE(NULLIF(bp.zzorganisationtype,''), '') AS type_of_organisation,
    CASE 
        WHEN bp.ZZUnionised = 'Y' THEN 'Yes'
        WHEN bp.ZZUnionised IS NULL THEN ''
        ELSE 'No'
    END AS unionised,
    COALESCE(TRIM(CONCAT(v.zzfirstname, ' ', v.zzmiddlename, ' ', v.zzsurname)), '') AS sdf_name,
    COALESCE(v.phone, '') AS sdf_phone,
    COALESCE(v.phone2, '') AS sdf_cell,
    COALESCE(v.email, '') AS sdf_email,
    COALESCE(v.zzsdfroletype, '') AS sdf_role,
    COALESCE(bk.name, NULLIF(bd.bankname,''), '') AS bank_name,
    COALESCE(bd.accountno, '') AS account_number,
    COALESCE(bd.zzaccountholder, '') AS account_holder,
    COALESCE(bd.accounttype, '') AS account_type,
    COALESCE(bd.zz_branch_name, '') AS branch_name,
    COALESCE(bd.zz_branch_number, '') AS branch_code
FROM adempiere.zz_wsp_atr_report r
LEFT JOIN adempiere.zz_wsp_atr_submitted s ON s.zz_wsp_atr_submitted_id = r.zz_wsp_atr_submitted_id
LEFT JOIN adempiere.zzsdforganisation_v v ON v.zzsdforganisation_id = s.zzsdforganisation_id
LEFT JOIN adempiere.c_bpartner bp ON bp.isactive='Y' AND bp.c_bpartner_id = v.c_bpartner_id
LEFT JOIN adempiere.ad_user u ON bp.C_BPartner_ID = u.C_BPartner_ID
LEFT JOIN LATERAL (
    SELECT bl.*
    FROM adempiere.c_bpartner_location bl
    WHERE bl.isactive='Y' AND bl.c_bpartner_id = bp.c_bpartner_id
    ORDER BY bl.updated DESC
    LIMIT 1
) bl ON true
LEFT JOIN adempiere.c_location loc ON loc.c_location_id = bl.c_location_id
LEFT JOIN adempiere.c_region reg ON reg.c_region_id = loc.c_region_id
LEFT JOIN LATERAL (
    SELECT bd.*
    FROM adempiere.zzbankingdetails bd
    WHERE bd.isactive='Y' AND bd.zzsdforganisation_id = s.zzsdforganisation_id
    ORDER BY bd.updated DESC
    LIMIT 1
) bd ON true
LEFT JOIN adempiere.ad_reference sic_ref ON sic_ref.ad_reference_uu = 'cddc9d77-2c4f-4650-a8a5-58c87f72dbb4'
LEFT JOIN adempiere.ad_ref_list sic_rl ON sic_rl.isactive='Y' AND sic_rl.ad_reference_id = sic_ref.ad_reference_id AND sic_rl.value = bp.zzsiccode
LEFT JOIN adempiere.ad_table bp_tab ON bp_tab.tablename = 'C_BPartner'
LEFT JOIN adempiere.ad_column subsector_col ON subsector_col.ad_table_id = bp_tab.ad_table_id AND LOWER(subsector_col.columnname) = 'zzsubsector'
LEFT JOIN adempiere.ad_ref_list subsector_rl ON subsector_rl.isactive = 'Y' AND subsector_rl.ad_reference_id = subsector_col.ad_reference_value_id AND subsector_rl.value = bp.zzsubsector
LEFT JOIN adempiere.c_bank bk ON bk.c_bank_id = bd.c_bank_id
WHERE r.zz_wsp_atr_report_id = 1000030;


