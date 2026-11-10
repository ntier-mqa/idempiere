-- 1. Confirm the product and get its ID
SELECT M_Product_ID, Value, Name FROM M_Product WHERE Value = 'STAT0001';

-- 2. Receipt + line + the real ASI ID, with timestamps
SELECT io.M_InOut_ID, io.DocumentNo, io.DocStatus, io.Posted,
       io.Created AS ReceiptCreated, io.Updated AS ReceiptUpdated,
       iol.M_InOutLine_ID, iol.M_AttributeSetInstance_ID, iol.QtyEntered
FROM M_InOut io
JOIN M_InOutLine iol ON iol.M_InOut_ID = io.M_InOut_ID
WHERE io.DocumentNo = '1000012';

-- 3. The PO line price — this is the cost basis that should seed the queue
SELECT pol.C_OrderLine_ID, pol.PriceActual, pol.QtyOrdered, po.DocumentNo
FROM C_OrderLine pol
JOIN C_Order po ON po.C_Order_ID = pol.C_Order_ID
WHERE po.DocumentNo = '800015';

-- 4. Cost Queue state + when it was actually created
SELECT cq.M_CostQueue_ID, cq.M_AttributeSetInstance_ID, cq.CurrentQty, cq.CurrentCostPrice,
       cq.Created AS QueueCreated, cq.Updated AS QueueUpdated
FROM M_CostQueue cq
WHERE cq.M_Product_ID = (SELECT M_Product_ID FROM M_Product WHERE Value = 'STAT0001')
ORDER BY cq.Created;

-- 5. Cost Detail entries (the audit trail of what wrote to the queue, and when)
SELECT cd.M_CostDetail_ID, cd.M_AttributeSetInstance_ID, cd.Qty, cd.Amt,
        cd.Processed, cd.Created
FROM M_CostDetail cd
WHERE cd.M_Product_ID = (SELECT M_Product_ID FROM M_Product WHERE Value = 'STAT0001')
ORDER BY cd.Created;

-- 6. M_Cost row itself
SELECT c.M_Cost_uu, c.M_AttributeSetInstance_ID, c.CurrentCostPrice, c.CurrentQty, c.Created, c.Updated
FROM M_Cost c
WHERE c.M_Product_ID = (SELECT M_Product_ID FROM M_Product WHERE Value = 'STAT0001');

