select au.ad_client_Id ,name,email,password
from ad_user au 
where au.email = 'ynaidoo@ntier.co.za'


select
	1
from
	zz_open_application oa
where
	oa.isactive = 'Y'
	and oa.zz_programs is not null
	and now() between oa.startdate and oa.enddate
	and position(',' || 1000054 || ',' in ',' || oa.zz_programs || ',') > 0
	and oa.zz_docstatus = 'AP'
limit 1