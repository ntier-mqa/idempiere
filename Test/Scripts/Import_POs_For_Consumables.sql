UPDATE M_Product
SET Value = RTRIM(Value),
    Name  = RTRIM(Name),
    Updated = now()
WHERE Value LIKE '% ' OR Name LIKE '% ';



delete from m_storageonhand 
WHERE M_Locator_ID=1000002 AND M_Product_ID=1000409 AND M_AttributeSetInstance_ID=0 AND DateMaterialPolicy=TO_TIMESTAMP('2026-08-18 00:00:00','YYYY-MM-DD HH24:MI:SS')

create table t_m_storageonhand_021126 as
select * from m_storageonhand

delete from m_storageonhand 
where ad_client_id = 1000000

create table t_m_storagereservation_021126 as
select * from m_storagereservation

delete from m_storagereservation 
where ad_client_id = 1000000

-- after importing to the intermediate table.  run this update before importing to the order
UPDATE I_Order o
SET M_Product_ID = (
    SELECT MAX(p.M_Product_ID)
    FROM M_Product p
    WHERE p.AD_Client_ID = o.AD_Client_ID
      AND (p.Value = o.ProductValue OR p.Name = o.ProductValue)
)
WHERE o.M_Product_ID IS NULL
  AND o.I_IsImported <> 'Y'
  AND o.ProductValue IS NOT NULL;


SELECT * FROM M_Product WHERE M_Product_ID=1000471

select value, name ,created
from m_product
where (m_attributeset_id  is null or m_attributeset_id = 0)
and ad_client_id  = 1000000 and created > current_date - 1

select value, name ,m_attributeset_id
from m_product mp 
where mp.ad_client_id  = 1000000
and created > current_date - 1

update m_product
set m_attributeset_id = 1000000
where (m_attributeset_id  is null or m_attributeset_id = 0)
and ad_client_id  = 1000000 and created > current_date - 1



















