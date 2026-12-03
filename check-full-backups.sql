-- Show the latest full backup recorded on this SQL Server instance.
-- NULL means the local backup history has no matching record.
SELECT
    d.name AS database_name,
    MAX(b.backup_finish_date) AS last_full_backup
FROM sys.databases AS d
LEFT JOIN msdb.dbo.backupset AS b
        ON b.database_name = d.name
    AND b.type = 'D'
WHERE d.name <> 'tempdb'
  AND d.source_database_id IS NULL
GROUP BY d.name
ORDER BY d.name;
