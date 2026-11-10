select * from zz_wf_line_role lr
where not exists (select 'x' from zz_wf_lines l where l.zz_wf_lines_id = lr.zz_wf_lines_id)

create table t_zz_wf_line_role  as
select * from zz_wf_line_role lr

delete from zz_wf_line_role 
where zz_wf_line_role_Id = 1000045