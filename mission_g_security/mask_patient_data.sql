
-- Mission G: Patient Data Privacy
-- Create a safe view for analytics users.

IF SCHEMA_ID('reporting') IS NULL
BEGIN
    EXEC('CREATE SCHEMA reporting');
END;
GO

CREATE OR ALTER VIEW reporting.vw_patient_safe
AS
SELECT
    patient_id,
    city,
    registration_date,
    source_system,
    updated_at
FROM dbo.patients;
GO
