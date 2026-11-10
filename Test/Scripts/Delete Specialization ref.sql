

create table t_ZZ_Specializations_Ref13032026 as
select * from ZZ_Specializations_Ref


delete from ZZ_Specializations_Ref

create table t_ZZ_Occupations_Ref13032026 as
select * from ZZ_Occupations_Ref

delete from ZZ_Occupations_Ref

select * from zz_lkpofooccupation

update zz_specializations_ref zsr 
set zz_occupations_ref_id = (select o.zz_occupations_ref_id from zz_occupations_ref o where o.zz_lkpofooccupationid = zsr.zz_lkpofooccupationid )
where zz_occupations_ref_id is null



