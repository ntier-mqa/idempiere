SELECT
    r.AD_Role_ID,
    r.Name,
    r.AD_Role_UU
FROM AD_Role r
WHERE r.AD_Role_UU IN ('dc989fbd-8ed7-493e-98cb-e6cfb7a4218e')


(
    '092f5ce6-1c9f-4990-a470-a3a07525aa98',
    '44fd5a71-dc40-4027-9be6-7ca92c35313d',
    '1f34e1ee-4d7c-49d0-8afa-13c4ec206da5',
    '3bd014ae-43d3-448d-807f-54d0dbd28e86'
);

create table t_ad_role_171225 as
select * from ad_role

update AD_Role r
set ad_role_uu = '0dc25b56-cb10-4007-9193-3b83fa04cd76'
WHERE r.AD_Role_UU IN ('dc989fbd-8ed7-493e-98cb-e6cfb7a4218e')


0dc25b56-cb10-4007-9193-3b83fa04cd76
