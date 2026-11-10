select bp.value
from c_bpartner bp
join zz_levy_paying zlp  on bp.c_bpartner_id  = zlp.c_bpartner_id