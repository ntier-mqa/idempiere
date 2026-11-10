IF OBJECT_ID('tempdb..##lp_87213') IS NOT NULL DROP TABLE ##lp_87213;

SELECT DISTINCT LearningProgrammeID
INTO ##lp_87213
FROM dbo.WSPATRWorkplaceSkillsPlan
WHERE LearningProgrammeID IS NOT NULL;

CREATE UNIQUE CLUSTERED INDEX IX_lp_87213 ON ##lp_87213 (LearningProgrammeID);

IF OBJECT_ID('tempdb..##hits_87213') IS NOT NULL DROP TABLE ##hits_87213;

CREATE TABLE ##hits_87213 (
  CandidateTable sysname NOT NULL,
  MatchedDistinctLP int NOT NULL
);



---------

DECLARE @sql NVARCHAR(MAX) = N'';

;WITH candidates AS (
    SELECT s.name AS schema_name, t.name AS table_name
    FROM sys.tables t
    JOIN sys.schemas s ON s.schema_id = t.schema_id
    JOIN sys.columns c ON c.object_id = t.object_id
    JOIN sys.types ty ON ty.user_type_id = c.user_type_id
    WHERE c.name = 'ID'
      AND ty.name IN ('int','bigint')
      AND t.is_ms_shipped = 0
)
SELECT @sql = @sql + N'
INSERT INTO ##hits_87213 (CandidateTable, MatchedDistinctLP)
SELECT ''' + schema_name + '.' + table_name + ''', COUNT(*)
FROM ##lp_87213 lp
JOIN ' + QUOTENAME(schema_name) + '.' + QUOTENAME(table_name) + N' x
  ON x.ID = lp.LearningProgrammeID
HAVING COUNT(*) > 0;
'
FROM candidates;

EXEC sys.sp_executesql @sql;
