
-- Mission F: Azure SQL Database Tables

CREATE TABLE dbo.patients (
    patient_id INT PRIMARY KEY,
    full_name VARCHAR(150),
    date_of_birth DATE,
    city VARCHAR(100),
    registration_date DATE,
    source_system VARCHAR(100),
    updated_at DATETIME2
);

CREATE TABLE dbo.clinics (
    clinic_id INT PRIMARY KEY,
    clinic_name VARCHAR(150),
    city VARCHAR(100),
    region VARCHAR(100),
    active_flag BIT
);

CREATE TABLE dbo.appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    clinic_id INT,
    appointment_datetime DATETIME2,
    appointment_status VARCHAR(50),
    booking_channel VARCHAR(50),
    updated_at DATETIME2
);

CREATE TABLE dbo.visits (
    visit_id INT PRIMARY KEY,
    appointment_id INT,
    patient_id INT,
    clinic_id INT,
    visit_datetime DATETIME2,
    visit_type VARCHAR(50),
    visit_status VARCHAR(50)
);

CREATE TABLE dbo.billing (
    bill_id INT PRIMARY KEY,
    visit_id INT,
    bill_date DATE,
    gross_amount DECIMAL(12,2),
    discount_amount DECIMAL(12,2),
    net_amount DECIMAL(12,2),
    bill_status VARCHAR(50),
    updated_at DATETIME2
);

CREATE TABLE dbo.payments (
    payment_id INT PRIMARY KEY,
    bill_id INT,
    payment_datetime DATETIME2,
    payment_amount DECIMAL(12,2),
    payment_status VARCHAR(50),
    payment_reference VARCHAR(100)
);
GO
