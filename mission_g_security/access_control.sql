
-- Mission G: Access Control

-- Allow analytics users to read approved reporting data.
GRANT SELECT ON SCHEMA::reporting
TO analytics_readonly_role;

-- Block analytics users from accessing raw patient data.
DENY SELECT ON OBJECT::dbo.patients
TO analytics_readonly_role;
GO
