
-- Mission G: Role-Based Access Control

-- Create separate roles for different responsibilities.

IF NOT EXISTS (
    SELECT 1 FROM sys.database_principals
    WHERE name = 'ingestion_role'
)
    CREATE ROLE ingestion_role;
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.database_principals
    WHERE name = 'transformation_role'
)
    CREATE ROLE transformation_role;
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.database_principals
    WHERE name = 'analytics_readonly_role'
)
    CREATE ROLE analytics_readonly_role;
GO
