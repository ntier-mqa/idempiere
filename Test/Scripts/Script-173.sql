SELECT
    r.zz_wsp_atr_submitted_id                                      AS zz_wsp_atr_submitted_id,
    COALESCE(v.orgname, bp.name, '<Organisation Name>')           AS organisation_name,
    COALESCE(v.zz_sdl_no, bp.zz_sdl_no, '<SDL Number>')           AS sdl_number,
    COALESCE(NULLIF(bp.zzsiccode,''), '<SIC Code>')               AS sic_code,
    COALESCE(sic_rl.name, '<SIC Title>')                          AS sic_title,
    COALESCE(NULLIF(bp.name2,''), bp.name, v.orgname, '<Trading Name>') AS trading_name,
    CASE
      WHEN COALESCE(bp.zz_number_of_employees, bp.zznumberofemployeesprofile, bp.numberemployees) IS NULL THEN '<Organisation Size>'
      WHEN COALESCE(bp.zz_number_of_employees, bp.zznumberofemployeesprofile, bp.numberemployees) < 50 THEN 'Small'
      WHEN COALESCE(bp.zz_number_of_employees, bp.zznumberofemployeesprofile, bp.numberemployees) < 250 THEN 'Medium'
      ELSE 'Large'
    END                                                          AS organisation_size,
    COALESCE(subsector_rl.name, '')                    AS subsector, bp.ZZSubSector,
    COALESCE(COALESCE(bp.zz_number_of_employees, bp.zznumberofemployeesprofile, bp.numberemployees)::text, '<Total Employees>')
                                                                  AS employees_terminated,
    COALESCE( bl.phone, '<Organisation Tel No>')                  AS organisation_tel,
    COALESCE(u.email,'<Organisation Email>')            AS organisation_email,
    COALESCE(
      NULLIF(
        TRIM(CONCAT_WS(', ',
          loc.address1,
          loc.address2,
          loc.city,
          reg.name
        )), ''
      ),
      '<Organisation Physical Address>'
    )                                                             AS organisation_physical_address,
    COALESCE(NULLIF(loc.postal,''), '<Physical Code>')            AS physical_code,
    COALESCE(
      NULLIF(
        TRIM(CONCAT_WS(', ',
          loc.address1,
          loc.address2,
          loc.city,
          reg.name
        )), ''
      ),
      '<Organisation Postal Address>'
    )                                                             AS organisation_postal_address,
    COALESCE(NULLIF(loc.postal,''), '<Postal Code>')              AS postal_code,
    COALESCE(NULLIF(TRIM(CONCAT_WS(' - ', reg.name, loc.city)),''), '<Province - Municipality>')
                                                                  AS province_municipality,
    COALESCE(NULLIF(bp.zzorganisationtype,''), '<Type of Organisation>')
                                                                  AS type_of_organisation,
    COALESCE(NULLIF(bp.ZZUnionised,'N'))                           AS unionised,
    COALESCE(TRIM(CONCAT(v.zzfirstname, ' ', v.zzmiddlename, ' ', v.zzsurname)), '<SDF Name>')
                                                                  AS sdf_name,
    COALESCE(v.phone, '<Phone Number>')                           AS sdf_phone,
    COALESCE(v.phone2, '<Cell Number>')                           AS sdf_cell,
    COALESCE(v.email, '<Email Address>')                          AS sdf_email,
    COALESCE(v.zzsdfroletype, '<SDF Role>')                       AS sdf_role,
    COALESCE(bk.name, NULLIF(bd.bankname,''), '<Bank Name>') AS bank_name,
    COALESCE(bd.accountno, '<Account Number>')                    AS account_number,
    COALESCE(bd.zzaccountholder, '<Account Holder>')              AS account_holder,
    COALESCE(bd.accounttype, '<Type of Account>')                 AS account_type,
    COALESCE(bd.zz_branch_name, '<Branch Name>')                  AS branch_name,
    COALESCE(bd.zz_branch_number, '<Branch Code>')                AS branch_code
FROM adempiere.zz_wsp_atr_report r
LEFT JOIN adempiere.zz_wsp_atr_submitted s
       ON s.zz_wsp_atr_submitted_id = r.zz_wsp_atr_submitted_id
LEFT JOIN adempiere.zzsdforganisation_v v
       ON v.zzsdforganisation_id = s.zzsdforganisation_id
LEFT JOIN adempiere.c_bpartner bp
       ON bp.isactive='Y'
      AND bp.c_bpartner_id = v.c_bpartner_id      
LEFT JOIN adempiere.ad_user u
     ON bp.C_BPartner_ID = u.C_BPartner_ID
LEFT JOIN LATERAL (
    SELECT bl.*
    FROM adempiere.c_bpartner_location bl
    WHERE bl.isactive='Y'
      AND bl.c_bpartner_id = bp.c_bpartner_id
    ORDER BY bl.updated DESC
    LIMIT 1
) bl ON true
LEFT JOIN adempiere.c_location loc
       ON loc.c_location_id = bl.c_location_id
LEFT JOIN adempiere.c_region reg
       ON reg.c_region_id = loc.c_region_id
LEFT JOIN LATERAL (
    SELECT bd.*
    FROM adempiere.zzbankingdetails bd
    WHERE bd.isactive='Y'
      AND bd.zzsdforganisation_id = s.zzsdforganisation_id
    ORDER BY bd.updated DESC
    LIMIT 1
) bd ON true
LEFT JOIN adempiere.ad_reference sic_ref
       ON sic_ref.ad_reference_uu = 'cddc9d77-2c4f-4650-a8a5-58c87f72dbb4'
LEFT JOIN adempiere.ad_ref_list sic_rl
       ON sic_rl.isactive='Y'
      AND sic_rl.ad_reference_id = sic_ref.ad_reference_id
      AND sic_rl.value = bp.zzsiccode
LEFT JOIN adempiere.ad_table bp_tab
       ON bp_tab.tablename = 'C_BPartner'
LEFT JOIN adempiere.ad_column subsector_col
       ON subsector_col.ad_table_id = bp_tab.ad_table_id
      AND LOWER(subsector_col.columnname) = 'subsector'
LEFT JOIN adempiere.ad_ref_list subsector_rl
       ON subsector_rl.isactive = 'Y'
      AND subsector_rl.ad_reference_id = subsector_col.ad_reference_value_id
      AND subsector_rl.value = bp.zzsubsector
left join adempiere.c_bank bk 
       on bk.c_bank_id = bd.c_bank_id
WHERE r.zz_wsp_atr_report_id = 
      
LEFT JOIN adempiere.ad_table bd_tab
       ON bd_tab.tablename = 'ZZBankingDetails'
LEFT JOIN adempiere.ad_column bank_col
       ON bank_col.ad_table_id = bd_tab.ad_table_id
      AND LOWER(bank_col.columnname) = 'bank'
LEFT JOIN adempiere.ad_ref_list bank_rl
       ON bank_rl.isactive = 'Y'
      AND bank_rl.ad_reference_id = bank_col.ad_reference_value_id
      AND bank_rl.value = bd.bank
WHERE r.zz_wsp_atr_report_id = 1000032


select * from zzbankingdetails

select 




