create table t_ad_user3110 as
select * from ad_user



select name, email,notificationtype  from ad_user 
where isactive = 'Y'
and email like ('%ntier%') or
email like ('%gmail%') or
email like ('%hasuvimex%')

select notificationtype from ad_user

update ad_user u
set notificationtype = 'X'
where not( email like ('%ntier%') or
email like ('%gmail%') or
email like ('%hasuvimex%'))




