select
	COUNT(*)
from
	(
	select
		a.ZZ_Application_Form_ID,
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
		fc.C_Region_ID as Name,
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
		dis.zz_disciplines_ID as ZZ_Disciplines_ID,
		pdis.ZZ_Is_SPOI as ZZ_Is_SPOI,
		pt.ZZ_Trade_ID as ZZ_Trade_ID,
		pt.ZZ_Is_SPOI as ZZ_Is_SPOI,
		sa.ZZFieldStudy as ZZFieldStudy
	from
		ZZ_Application_Form a
	left outer join ZZ_Program_Master_Data p on
		a.ZZ_Program_Master_Data_ID = p.ZZ_Program_Master_Data_ID
	left outer join ZZ_FormContact fc on
		a.ZZ_Application_Form_ID = fc.ZZ_Application_Form_ID
		and fc.ZZ_ContactType = 'Physical'
	left outer join ZZ_FormContact mc on
		a.ZZ_Application_Form_ID = mc.ZZ_Application_Form_ID
		and mc.ZZ_ContactType = 'Main'
		and mc.ContactName is not null
	left outer join ZZLearnersApplied la on
		a.ZZ_Application_Form_ID = la.ZZ_Application_Form_ID
		and la.zznototallearners is not null
		and la.zznototallearners > 0
		and la.zznounemployedlearners is not null
		and la.zznounemployedlearners > 0
		and la.zznoemployedlearners is not null
		and la.zznoemployedlearners > 0
	left outer join ad_user u on
		a.username = u.name
		and u.isactive = 'Y'
	left outer join ZZ_FormDiscipline fd on
		a.zz_application_form_id = fd.zz_application_form_id
	left outer join ZZ_Program_Disciplines pdis on
		p.zz_program_master_data_id = pdis.zz_program_master_data_id
		and fd.zz_disciplines_id = pdis.zz_disciplines_id
	left outer join zz_disciplines dis on
		pdis.zz_disciplines_id = dis.zz_disciplines_id
	left outer join ZZSubAnnex sa on
		a.ZZ_Application_Form_ID = sa.ZZ_Application_Form_ID
	left outer join ZZ_Program_Trade pt on
		p.zz_program_master_data_id = pt.zz_program_master_data_id
		and sa.ZZ_Trade_ID = pt.ZZ_Trade_ID
	where
		a.IsActive = 'Y'
		and a.ZZ_DocStatus = 'SU'
		and pdis.ZZ_Is_SPOI = 'N'
	--	and pt.ZZ_Is_SPOI = 'N'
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
				and IsActive = 'Y')) ) a
				
				