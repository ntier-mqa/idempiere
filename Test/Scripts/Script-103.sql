BEGIN
    DECLARE @id BIGINT = 2175;   -- change this
    DECLARE @sql NVARCHAR(MAX) = N'';

    SELECT @sql = @sql + '
    IF EXISTS (
        SELECT 1
        FROM ' + QUOTENAME(s.name) + '.' + QUOTENAME(t.name) + '
        WHERE [ID] = @id
    )
    BEGIN
        SELECT
            ''' + s.name + '.' + t.name + ''' AS TableName,
            COUNT(*) AS Cnt
        FROM ' + QUOTENAME(s.name) + '.' + QUOTENAME(t.name) + '
        WHERE [ID] = @id;
    END;'
    FROM sys.tables t
    JOIN sys.schemas s ON s.schema_id = t.schema_id
    JOIN sys.columns c ON c.object_id = t.object_id
    JOIN sys.types ty ON ty.user_type_id = c.user_type_id
    WHERE c.name = 'ID'
      AND t.is_ms_shipped = 0
      AND ty.name IN ('int','bigint','smallint','tinyint');

    EXEC sp_executesql
        @sql,
        N'@id BIGINT',
        @id = @id;
END;


