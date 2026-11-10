drop view zzsdforganisation_v

CREATE OR REPLACE VIEW adempiere.zzsdforganisation_v
AS SELECT sdf.zzfirstname,
    sdf.zzmiddlename,
    sdf.zzsurname,
    usr.zz_id_passport_no,
    usr.phone,
    usr.phone2,
    usr.email,
    sdf.zz_li_highesteducation_id,
    sdf.zzhighesteducationdesc,
    sdf.zzaccreditedtrainingprovider,
    sdf.zzexperience,
    sdf.zzcurrentoccupation,
    sdf.zzyearsinoccupation,
    org.name AS orgname,
    org.c_bpartner_id,
    org.value AS zz_sdl_no,
    orglink.zzactingforemployer,
    orglink.zzsdffunction,
    orglink.zzappointmentprocedure,
    orglink.zzreplacingprimarysdf,
    orglink.zzsecondarysdf,
    orglink.ad_client_id,
    orglink.ad_org_id,
    orglink.created,
    orglink.createdby,
    orglink.isactive,
    orglink.updated,
    orglink.updatedby,
    orglink.zzsdforganisation_id,
    orglink.zz_docstatus,
    orglink.zz_docaction,
    orglink.zz_date_approved,
    orglink.zzsdforganisation_id AS zzsdforganisation_v_id,
    orglink.zz_date_rejected,
    orglink.zzsdforganisation_uu AS zzsdforganisation_v_uu,
    orglink.zz_approved_id,
    orglink.zz_rejected_id,
    usr.ad_user_id,
    orglink.zzsdfroletype,
    orglink.documentno,
    org.zzmaintainstatus,
    orglink.zz_submission_date,
    (org.value::text || '-'::text) || org.name::text AS sdl_no_name
   FROM adempiere.zzsdforganisation orglink
     JOIN adempiere.zzsdf sdf ON orglink.zzsdf_id = sdf.zzsdf_id
     JOIN adempiere.ad_user usr ON sdf.ad_user_id = usr.ad_user_id
     JOIN adempiere.c_bpartner org ON orglink.c_bpartner_id = org.c_bpartner_id;


select value
from c_bpartner cb 
where length(name2) > 60





