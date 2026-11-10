
select zz_docstatus from 
ZZ_Open_Application
 where ZZ_Open_Application_ID=1000020
 
 select ad_role_id, ad_role_uu, name
 from ad_role ar where ad_role_id in (1000029,1000027,1000026)
 
 
 select * from zz_program_master_data zpmd where zz_program_master_data_id = 1000069
 
 
 SELECT * FROM ZZ_Open_Application WHERE ZZ_Open_Application_ID=1000023
 
 select * from r_mailtext rm where r_mailtext_uu = '00a3c0c0-93e6-40d1-ac00-962e92d0977e'
 
 
 from c_mail
 
 
 update ZZ_Open_Application
 set zz_docstatus = 'DR'  -- 'AP'
 where ZZ_Open_Application_ID = ...