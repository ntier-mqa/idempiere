select
	COUNT(*)
from
	(
	select
		distinct a.ZZ_Application_Form_ID,
		a.DocumentNo as DocumentNo,
		p.ZZ_Program_Master_Data_ID as Title,
		a.ZZ_DocStatus as ZZ_DocStatus,
		a.ZZTotalNumberApplied as ZZTotalNumberApplied,
		(case
			when a.NumberEmployees between 0 and 49 then 'Small'
			when a.NumberEmployees between 50 and 149 then 'Medium'
			when a.NumberEmployees >= 150 then 'Large'
			else 'Unknown'
		end) as NumberEmployees,
		a.NumberEmployees as NumberEmployees,
		a.ZZ_SDL_No as ZZ_SDL_No,
		a.OrgName as Name,
		(
		select
			max(fc.C_Region_ID)
		from
			ZZ_FormContact fc
		where
			a.ZZ_Application_Form_ID = fc.ZZ_Application_Form_ID
			and fc.ZZ_ContactType = 'Physical') as Name,
		p.C_Year_ID as C_Year_ID,
		a.DateDoc as DateDoc,
		u.name as Name,
		u.email as EMail,
		u.phone as Phone,
		mc.ContactName as ContactName,
		mc.ZZ_Designation as ZZ_Designation,
		mc.Phone as Phone,
		mc.Phone2 as Phone2,
		mc.EMail as EMail,
		la.ZZNoUnEmployedLearners as ZZNoUnEmployedLearners,
		la.ZZNoEmployedLearners as ZZNoEmployedLearners,
		(case
			when exists (
			select
				1
			from
				zzsdforganisation org
			join zz_wsp_atr_submitted wsp on
				wsp.zzsdforganisation_id = org.zzsdforganisation_id
				and wsp.ZZ_FinYear_ID = year
				and wsp.ZZ_DocStatus = 'SU'
			where
				org.C_BPartner_ID = bp.C_BPartner_ID) then 'Y'
			else 'N'
		end) as WSP_Submitted
	from
		ZZ_Application_Form a
	left outer join C_BPartner bp on
		bp.C_BPartner_ID = a.C_BPartner_ID
	left outer join ZZ_Program_Master_Data p on
		a.ZZ_Program_Master_Data_ID = p.ZZ_Program_Master_Data_ID
	left outer join ZZ_FormContact mc on
		a.ZZ_Application_Form_ID = mc.ZZ_Application_Form_ID
		and mc.ZZ_ContactType = 'Main'
		and mc.ContactName is not null
		and mc.email is not null
	left outer join v_zz_application_form_learners_totals la
  on
		la.ZZ_Application_Form_ID = a.ZZ_Application_Form_ID
	left outer join ad_user u on
		a.createdby = u.ad_user_id
		and u.isactive = 'Y'
	left outer join ZZ_FormDiscipline fd on
		a.zz_application_form_id = fd.zz_application_form_id
	left outer join ZZ_Program_Disciplines pdis on
		p.zz_program_master_data_id = pdis.zz_program_master_data_id
		and fd.zz_disciplines_id = pdis.zz_disciplines_id
		and Disciplines > 0
	left outer join zz_disciplines dis on
		pdis.zz_disciplines_id = dis.zz_disciplines_id
	left outer join ZZSubAnnex sa on
		a.ZZ_Application_Form_ID = sa.ZZ_Application_Form_ID
		and Trade > 0
	left outer join ZZ_Program_Trade pt on
		p.zz_program_master_data_id = pt.zz_program_master_data_id
		and sa.ZZ_Trade_ID = pt.ZZ_Trade_ID
	where
		a.IsActive = 'Y'
		and a.ZZ_DocStatus = ?
		and (case
			when exists (
			select
				1
			from
				zzsdforganisation org
			join zz_wsp_atr_submitted wsp on
				wsp.zzsdforganisation_id = org.zzsdforganisation_id
				and wsp.ZZ_FinYear_ID = 0
				and wsp.ZZ_DocStatus = 'SU'
			where
				org.C_BPartner_ID = bp.C_BPartner_ID) then 'Y'
			else 'N'
		end) = ?
		and a.AD_Client_ID in (0, 1000000)
		and (a.ZZ_Application_Form_ID is null
			or a.ZZ_Application_Form_ID not in (
			select
				Record_ID
			from
				AD_Private_Access
			where
				AD_Table_ID = 1000048
				and AD_User_ID <> 1000003
				and IsActive = 'Y'))
		and (bp.C_BPartner_ID is null
			or bp.C_BPartner_ID not in (
			select
				Record_ID
			from
				AD_Private_Access
			where
				AD_Table_ID = 291
				and AD_User_ID <> 1000003
				and IsActive = 'Y')) ) a
				
				
				select * from zz_disciplines
				
				
				
				