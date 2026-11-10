
 update ZZSdfOrganisation
 set zz_docaction = 'AP'
 where zz_docaction = 'SU'
 
 select * from ZZSdfOrganisation
 
 
 
 update ZZSdfOrganisation
 set zz_docstatus = 'PE'
 where zz_docaction = 'DR'
 
  select * from ZZSdfOrganisation
 where ZZSdfOrganisation_ID=1000005
 

 