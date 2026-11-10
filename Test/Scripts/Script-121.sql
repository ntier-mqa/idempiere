select zpmd.zz_docstatus 
from zz_program_master_data zpmd 
where documentno = '1000050'

update zz_program_master_data zpmd 
set zz_docstatus  = 'AP'
where documentno = '1000050'