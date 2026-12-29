-- Mission F: Slowly Changing Dimension Type 2
-- Maintain historical patient and clinic records.

CREATE TABLE dbo.patient_history (
    patient_history_id INT IDENTITY(1,1) PRIMARY KEY,
    patient_id INT NOT NULL,
    city VARCHAR(100),
    source_system VARCHAR(100),
    effective_start_date DATE NOT NULL,
    effective_end_date DATE NULL,
    is_current BIT NOT NULL
);

CREATE TABLE dbo.clinic_history (
    clinic_history_id INT IDENTITY(1,1) PRIMARY KEY,
    clinic_id INT NOT NULL,
    clinic_name VARCHAR(150),
    city VARCHAR(100),
    region VARCHAR(100),
    effective_start_date DATE NOT NULL,
    effective_end_date DATE NULL,
    is_current BIT NOT NULL
);
GO

-- SCD Type 2: Maintain patient history

DECLARE @EffectiveDate DATE = CAST(GETUTCDATE() AS DATE);

-- Close the old patient record when details change
UPDATE h
SET
    effective_end_date = @EffectiveDate,
    is_current = 0
FROM dbo.patient_history h
INNER JOIN dbo.patients p
    ON h.patient_id = p.patient_id
WHERE h.is_current = 1
AND EXISTS (
    SELECT h.city, h.source_system
    EXCEPT
    SELECT p.city, p.source_system
);

-- Insert new patient records or updated versions
INSERT INTO dbo.patient_history
(
    patient_id, city, source_system,
    effective_start_date, effective_end_date, is_current
)
SELECT
    p.patient_id, p.city, p.source_system,
    @EffectiveDate, NULL, 1
FROM dbo.patients p
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.patient_history h
    WHERE h.patient_id = p.patient_id
      AND h.is_current = 1
);

-- SCD Type 2: Maintain clinic history

-- Close old clinic records when details change
UPDATE h
SET
    effective_end_date = @EffectiveDate,
    is_current = 0
FROM dbo.clinic_history h
INNER JOIN dbo.clinics c
    ON h.clinic_id = c.clinic_id
WHERE h.is_current = 1
AND EXISTS (
    SELECT h.clinic_name, h.city, h.region
    EXCEPT
    SELECT c.clinic_name, c.city, c.region
);

-- Insert new clinic records or updated versions
INSERT INTO dbo.clinic_history
(
    clinic_id, clinic_name, city, region,
    effective_start_date, effective_end_date, is_current
)
SELECT
    c.clinic_id, c.clinic_name, c.city, c.region,
    @EffectiveDate, NULL, 1
FROM dbo.clinics c
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.clinic_history h
    WHERE h.clinic_id = c.clinic_id
      AND h.is_current = 1
);
GO

-- Historical patient lookup
DECLARE @AsOfDate DATE = '2026-01-01';

SELECT *
FROM dbo.patient_history
WHERE effective_start_date <= @AsOfDate
  AND (
      effective_end_date IS NULL
      OR effective_end_date > @AsOfDate
  );

-- Historical clinic lookup
SELECT *
FROM dbo.clinic_history
WHERE effective_start_date <= @AsOfDate
  AND (
      effective_end_date IS NULL
      OR effective_end_date > @AsOfDate
  );
GO
