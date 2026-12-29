-- Mission F: Daily Appointment Summary

SELECT
    CAST(a.appointment_datetime AS DATE) AS appointment_date,
    c.clinic_name,
    c.city,
    a.booking_channel,
    COUNT(*) AS total_appointments
FROM dbo.appointments AS a
JOIN dbo.clinics AS c
    ON a.clinic_id = c.clinic_id
GROUP BY
    CAST(a.appointment_datetime AS DATE),
    c.clinic_name,
    c.city,
    a.booking_channel
ORDER BY
    appointment_date,
    c.clinic_name;