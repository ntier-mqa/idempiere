SELECT ad_client_id, ad_org_id, created, createdby, isactive, sdr_comment, sdr_documentrelates_id, sdr_filepath, sdr_organisationdocuments_id, sdr_organisationdocuments_uu, sdr_organisation_id, sdr_originalfilename, sdr_savedfilename, sdr_wspatr_id, updated, updatedby, id
FROM adempiere.sdr_organisationdocuments
where sdr_originalfilename  like '%Approval_Letter%'