select * from lkpEquity

select * from lkpgender

SELECT add_id_uu_columns('Adempiere', 'Lkpequity', 'ID');

SELECT add_id_uu_columns_bulk('adempiere', 'lkpgender, lkptitle', 'ID');