select *
from ZZSdfOrganisation

update ZZSdfOrganisation
set ZZ_docaction = 'AP'
where zz_docaction = 'SU'