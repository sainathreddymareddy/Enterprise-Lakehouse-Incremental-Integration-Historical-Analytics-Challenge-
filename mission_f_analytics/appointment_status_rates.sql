-- Mission F: Appointment Status Rates by Clinic

SELECT
    c.clinic_name,
    COUNT(*) AS total_appointments,

    SUM(CASE
        WHEN LOWER(a.appointment_status) = 'completed'
        THEN 1 ELSE 0
    END) AS completed_appointments,

    SUM(CASE
        WHEN LOWER(a.appointment_status) = 'cancelled'
        THEN 1 ELSE 0
    END) AS cancelled_appointments,

    SUM(CASE
        WHEN LOWER(a.appointment_status) IN ('no-show', 'no show')
        THEN 1 ELSE 0
    END) AS no_show_appointments,

    CAST(
        100.0 * SUM(CASE
            WHEN LOWER(a.appointment_status) = 'completed'
            THEN 1 ELSE 0
        END) / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS completion_rate_percent

FROM dbo.appointments AS a
JOIN dbo.clinics AS c
    ON a.clinic_id = c.clinic_id

GROUP BY c.clinic_name
ORDER BY c.clinic_name;