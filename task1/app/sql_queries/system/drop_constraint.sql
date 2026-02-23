-- drop_constraint.sql
-- Find the constraint by name and drop it regardless of which table it's on
DECLARE @sql NVARCHAR(MAX);
SELECT @sql = 'ALTER TABLE ' + QUOTENAME(s.name) + '.' + QUOTENAME(t.name) + ' DROP CONSTRAINT ' + QUOTENAME(f.name)
FROM sys.foreign_keys AS f
INNER JOIN sys.tables AS t ON f.parent_object_id = t.object_id
INNER JOIN sys.schemas AS s ON t.schema_id = s.schema_id
WHERE f.name = 'Table_2_room';

IF @sql IS NOT NULL
    EXEC sp_executesql @sql;