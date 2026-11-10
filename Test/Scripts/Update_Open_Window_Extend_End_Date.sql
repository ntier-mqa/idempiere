SELECT * FROM ZZ_Open_Application WHERE ZZ_Open_Application_ID=1000024



create table t_zz_open_application_10112026 as
SELECT * FROM ZZ_Open_Application


update ZZ_Open_Application
set zz_docstatus = 'DR'
WHERE ZZ_Open_Application_ID=1000024

update ZZ_Open_Application
set zz_docstatus = 'AP'
WHERE ZZ_Open_Application_ID=1000024

