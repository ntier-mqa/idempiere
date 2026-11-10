BEGIN;

INSERT INTO M_CostQueue (
    M_CostQueue_ID, AD_Client_ID, AD_Org_ID, IsActive,
    Created, CreatedBy, Updated, UpdatedBy,
    M_Product_ID, M_AttributeSetInstance_ID, M_CostType_ID, C_AcctSchema_ID, M_CostElement_ID,
    CurrentCostPrice, CurrentQty
)
SELECT
    nextval('m_costqueue_sq'), p.AD_Client_ID, 0, 'Y',
    now(), 0, now(), 0,
    p.M_Product_ID, 1000575, as1.M_CostType_ID, as1.C_AcctSchema_ID, ce.M_CostElement_ID,
    10.00, 1
FROM M_Product p, C_AcctSchema as1, M_CostElement ce
WHERE p.Value = 'CLEAN0002'
  AND as1.Name = 'MQA UN/35 Rand'
  AND ce.Name = 'Fifo';

COMMIT;


SELECT iol.M_InOutLine_ID, iol.M_AttributeSetInstance_ID, asi.*
FROM M_InOutLine iol
JOIN M_InOut io ON iol.M_InOut_ID = io.M_InOut_ID
LEFT JOIN M_AttributeSetInstance asi ON asi.M_AttributeSetInstance_ID = iol.M_AttributeSetInstance_ID
WHERE io.DocumentNo = '1000011';

BEGIN;

SELECT M_CostQueue_ID, CurrentQty, CurrentCostPrice, M_Product_ID, M_CostElement_ID
FROM M_CostQueue
WHERE M_AttributeSetInstance_ID = 1000575;

-- Sanity check first: make sure nothing already exists for the real ASI
UPDATE M_CostQueue
SET CurrentQty = CurrentQty - 1
WHERE M_CostQueue_ID = 1000035;




SELECT * FROM M_Cost WHERE M_AttributeSetInstance_ID = 1000575;
SELECT * FROM M_CostQueue WHERE M_AttributeSetInstance_ID = 1000575;


// for all products ,  set the seeed

INSERT INTO M_CostQueue (
    M_CostQueue_ID, AD_Client_ID, AD_Org_ID, IsActive,
    Created, CreatedBy, Updated, UpdatedBy,
    M_Product_ID, M_AttributeSetInstance_ID, M_CostType_ID, C_AcctSchema_ID, M_CostElement_ID,
    CurrentCostPrice, CurrentQty
)
SELECT
    nextval('m_costqueue_sq'), soh.AD_Client_ID, 0, 'Y',
    now(), 0, now(), 0,
    soh.M_Product_ID, soh.M_AttributeSetInstance_ID, as1.M_CostType_ID, as1.C_AcctSchema_ID, ce.M_CostElement_ID,
    src.CurrentCostPrice, SUM(soh.QtyOnHand)
FROM M_StorageOnHand soh
JOIN M_Product p ON p.M_Product_ID = soh.M_Product_ID
CROSS JOIN C_AcctSchema as1
JOIN M_CostElement ce ON ce.CostingMethod = 'F' AND ce.CostElementType = 'M' AND ce.IsActive = 'Y'
JOIN M_Cost src ON src.M_Product_ID = soh.M_Product_ID
              AND src.M_AttributeSetInstance_ID = soh.M_AttributeSetInstance_ID
              AND src.C_AcctSchema_ID = as1.C_AcctSchema_ID
              AND src.CurrentCostPrice > 0   -- pull a known-good price (e.g. from Average PO) as the opening cost
WHERE as1.Name = 'MQA UN/35 Rand'
  AND soh.QtyOnHand <> 0
  AND NOT EXISTS (
      SELECT 1 FROM M_CostQueue cq
      WHERE cq.M_Product_ID = soh.M_Product_ID
        AND cq.M_AttributeSetInstance_ID = soh.M_AttributeSetInstance_ID
        AND cq.M_CostElement_ID = ce.M_CostElement_ID
  )
GROUP BY soh.AD_Client_ID, soh.M_Product_ID, soh.M_AttributeSetInstance_ID, as1.M_CostType_ID, as1.C_AcctSchema_ID, ce.M_CostElement_ID, src.CurrentCostPrice;




