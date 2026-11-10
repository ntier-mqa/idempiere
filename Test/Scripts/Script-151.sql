SELECT * FROM ZZ_WSP_ATR_Report WHERE ZZ_WSP_ATR_Report_ID=1000013
select * from zzorganisationlinkage

update ZZ_WSP_ATR_Report 
set isactive = 'N'
WHERE ZZ_WSP_ATR_Report_ID=1000013


with parent as (
select
	s.zz_wsp_atr_submitted_id as parent_submitted_id,
	so.c_bpartner_id as parent_bp
from
	adempiere.zz_wsp_atr_submitted s
join adempiere.zzsdforganisation so on
	so.zzsdforganisation_id = s.zzsdforganisation_id
where
	s.zz_wsp_atr_submitted_id = 1000033 ),
children_bp as (
select
	l.c_bpartner_id as child_bp
from
	adempiere.zzorganisationlinkage l
join parent p on
	l.bpartner_parent_id = p.parent_bp
where
	l.isactive = 'Y'
	and l.zz_parent_uploads = 'Y' ),
children_submitted as (
select
	s.zz_wsp_atr_submitted_id
from
	adempiere.zz_wsp_atr_submitted s
join adempiere.zzsdforganisation so on
	so.zzsdforganisation_id = s.zzsdforganisation_id
join children_bp cb on
	cb.child_bp = so.c_bpartner_id
where
	s.isactive = 'Y'
	and s.zz_docstatus in ('IM', 'UP', 'QR') )
select
	parent_submitted_id
from
	parent
union all
select
	zz_wsp_atr_submitted_id
from
	children_submitted
order by
	1
	
	
	
	
	
	select
	l.c_bpartner_id as child_bp
from
	adempiere.zzorganisationlinkage l
join (select
	s.zz_wsp_atr_submitted_id as parent_submitted_id,
	so.c_bpartner_id as parent_bp
from
	adempiere.zz_wsp_atr_submitted s
join adempiere.zzsdforganisation so on
	so.zzsdforganisation_id = s.zzsdforganisation_id
where
	s.zz_wsp_atr_submitted_id = 1000033  ) p on
	l.bpartner_parent_id = p.parent_bp
where
	l.isactive = 'Y'
	and l.zz_parent_uploads = 'Y' 
	
	parent 1051198
	child 1051735
	
	select name ,value from c_bpartner cb where c_bpartner_id = 1053114
	
	
	select name ,value from c_bpartner cb where c_bpartner_id = 1051198
	
	
	
	
	
	
	select
	l.c_bpartner_id as child_bp
from
	adempiere.zzorganisationlinkage l
where 
	l.bpartner_parent_id = 1053114
where
	l.isactive = 'Y'
	and l.zz_parent_uploads = 'Y' 
	
	
	select s.*
--	s.zz_wsp_atr_submitted_id, s.createdby
from
	adempiere.zz_wsp_atr_submitted s
join adempiere.zzsdforganisation so on
	so.zzsdforganisation_id = s.zzsdforganisation_id
where
	s.isactive = 'Y'
	and s.zz_docstatus in ('IM', 'UP', 'QR')
	and so.c_bpartner_id  = 1051735
	
	
	update zz_wsp_atr_submitted
	set isactive = 'N'
	where createdby <> 1000003
	
	
	update ad_pinstance ap 
	set isprocessing = 'N'
	where ap.isprocessing  = 'Y'
	
	
	
	
	
	