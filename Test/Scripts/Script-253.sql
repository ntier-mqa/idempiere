update ZZ_Monthly_Levy_Files
set c_invoicebatchline_id  = null
where ZZ_Monthly_Levy_Files_Hdr_ID in (1000008,

create table t_zz_monthly_levy_file as 
select * from ZZ_Monthly_Levy_Files

create table t_ZZ_Monthly_Levy_Files_Hdr as
select * from ZZ_Monthly_Levy_Files_Hdr


delete from ZZ_Monthly_Levy_Files where ad_client_id = 1000000

update ZZ_Monthly_Levy_Files
set c_invoicebatchline_id  = null
where ad_client_id = 1000000

update c_invoicebatch
set zz_monthly_levy_files_hdr_id = null
where ad_client_id  = 1000000

delete from ZZ_Monthly_Levy_Files_Hdr where ad_client_id = 1000000