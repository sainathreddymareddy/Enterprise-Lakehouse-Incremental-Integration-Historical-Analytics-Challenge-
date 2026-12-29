
-- Mission G: Security Audit Logging

IF OBJECT_ID('dbo.security_audit_log', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.security_audit_log (
        audit_id BIGINT IDENTITY(1,1) PRIMARY KEY,
        event_type VARCHAR(100) NOT NULL,
        database_user VARCHAR(128),
        object_name VARCHAR(200),
        event_time DATETIME2 DEFAULT SYSUTCDATETIME(),
        event_status VARCHAR(50),
        event_details VARCHAR(500)
    );
END;
GO
