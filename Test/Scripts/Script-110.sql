IF OBJECT_ID('tempdb..##desc_matches_87213') IS NOT NULL DROP TABLE ##desc_matches_87213;

CREATE TABLE ##desc_matches_87213 (
  TableName sysname NOT NULL,
  Matches   int     NOT NULL
);

EXEC sys.sp_executesql N'
DECLARE @sql NVARCHAR(MAX) = N''''; 

;WITH t AS (
    SELECT
        s.name AS schema_name,
        tb.name AS table_name
    FROM sys.tables tb
    JOIN sys.schemas s ON s.schema_id = tb.schema_id
    JOIN sys.columns c ON c.object_id = tb.object_id
    WHERE tb.is_ms_shipped = 0
      AND c.name = ''Description''
)
SELECT @sql = @sql + N''
INSERT INTO ##desc_matches_87213 (TableName, Matches)
SELECT
  '''''' + schema_name + ''.'' + table_name + '''''',
  COUNT(*)
FROM '' + QUOTENAME(schema_name) + ''.'' + QUOTENAME(table_name) + N''
WHERE [Description] = ''''Human Resource Management and Services''''
HAVING COUNT(*) > 0;
''
FROM t;

EXEC sys.sp_executesql @sql;
';


-----------

SELECT *
FROM ##desc_matches_87213
ORDER BY Matches DESC, TableName;

