EXEC sys.sp_executesql
N'
IF OBJECT_ID(''tempdb..#lp'') IS NOT NULL DROP TABLE #lp;
SELECT DISTINCT LearningProgrammeID
INTO #lp
FROM dbo.WSPATRWorkplaceSkillsPlan
WHERE LearningProgrammeID IS NOT NULL;
CREATE UNIQUE CLUSTERED INDEX IX_lp ON #lp (LearningProgrammeID);

IF OBJECT_ID(''tempdb..#hits'') IS NOT NULL DROP TABLE #hits;
CREATE TABLE #hits (
  CandidateTable sysname NOT NULL,
  MatchedDistinctLP int NOT NULL
);

DECLARE @sql NVARCHAR(MAX) = N'''';

;WITH candidates AS (
    SELECT s.name AS schema_name, t.name AS table_name
    FROM sys.tables t
    JOIN sys.schemas s ON s.schema_id = t.schema_id
    JOIN sys.columns c ON c.object_id = t.object_id
    JOIN sys.types ty ON ty.user_type_id = c.user_type_id
    WHERE c.name = ''ID''
      AND ty.name IN (''int'',''bigint'')
      AND t.is_ms_shipped = 0
)
SELECT @sql = @sql + N''
INSERT INTO #hits (CandidateTable, MatchedDistinctLP)
SELECT
    '''''' + schema_name + ''.'' + table_name + '''''' AS CandidateTable,
    COUNT(*) AS MatchedDistinctLP
FROM #lp
JOIN '' + QUOTENAME(schema_name) + ''.'' + QUOTENAME(table_name) + N'' x
    ON x.ID = #lp.LearningProgrammeID
HAVING COUNT(*) > 0;
''
FROM candidates;

EXEC sys.sp_executesql @sql;

SELECT CandidateTable, MatchedDistinctLP
FROM #hits
ORDER BY MatchedDistinctLP DESC, CandidateTable;
';

