select password,name,ad_client_id from ad_user where email = 'ynaidoo@ntier.co.za'


update ad_user
set password = 'Dazzle@07'
where email = 'ynaidoo@ntier.co.za'
and password is not null

