SELECT tn.AD_Tree_ID, tn.Node_ID, tn.Parent_ID, tn.SeqNo, tn.IsActive,
       m.Name AS menu_name, pm.Name AS parent_menu_name
FROM AD_TreeNode tn
JOIN AD_Menu m ON tn.Node_ID = m.AD_Menu_ID
LEFT JOIN AD_TreeNode ptn ON ptn.Node_ID = tn.Parent_ID AND ptn.AD_Tree_ID = tn.AD_Tree_ID
LEFT JOIN AD_Menu pm ON ptn.Node_ID = pm.AD_Menu_ID
WHERE m.Name IN ('Import GL Journal', 'Import Budget (GL Journal)')
ORDER BY tn.AD_Tree_ID;