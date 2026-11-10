DELETE FROM ad_treenodemm WHERE ad_tree_id = (SELECT ad_tree_id FROM ad_tree WHERE ad_client_id = 1000000 AND treetype = 'MM' AND isallnodes = 'Y') AND node_id = 1000466;


DELETE FROM ad_menu WHERE ad_menu_id = 1000466;


select * FROM ad_treenodemm WHERE ad_tree_id = (SELECT ad_tree_id FROM ad_tree WHERE ad_client_id = 1000000 AND treetype = 'MM' AND isallnodes = 'Y') AND node_id = 1000466;

select * from ad_menu WHERE ad_menu_id = 1000466;