select password, email,ad_client_id,isactive,name  from ad_user where email like 'martin%'


select documentno ,zz_is_refreshment_req,c_doctype_id ,
 ( select c_doctype_id from c_doctype where c_doctype.ad_client_id=m_inventory.ad_client_id and c_doctype.docsubtypeinv='IU' ) 
 as doctype
from M_Inventory where ad_client_id = 1000000


select * from m_inventory mi 