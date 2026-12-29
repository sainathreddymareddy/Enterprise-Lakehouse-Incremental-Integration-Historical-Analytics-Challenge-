-- Mission F: Clinic Operational Scorecard

WITH appointment_summary AS (
    SELECT
        clinic_id,
        COUNT(*) AS total_appointments,
        SUM(CASE
            WHEN LOWER(appointment_status) = 'completed'
            THEN 1 ELSE 0
        END) AS completed_appointments,
        SUM(CASE
            WHEN LOWER(appointment_status) = 'cancelled'
            THEN 1 ELSE 0
        END) AS cancelled_appointments
    FROM dbo.appointments
    GROUP BY clinic_id
),

visit_summary AS (
    SELECT
        clinic_id,
        COUNT(*) AS total_visits
    FROM dbo.visits
    WHERE LOWER(visit_status) = 'completed'
    GROUP BY clinic_id
),

billing_summary AS (
    SELECT
        v.clinic_id,
        SUM(b.gross_amount) AS gross_revenue,
        SUM(b.discount_amount) AS total_discounts,
        SUM(b.net_amount) AS net_revenue
    FROM dbo.billing AS b
    JOIN dbo.visits AS v
        ON b.visit_id = v.visit_id
    GROUP BY v.clinic_id
)

SELECT
    c.clinic_id,
    c.clinic_name,
    c.city,
    COALESCE(a.total_appointments, 0) AS total_appointments,
    COALESCE(a.completed_appointments, 0) AS completed_appointments,
    COALESCE(a.cancelled_appointments, 0) AS cancelled_appointments,
    COALESCE(v.total_visits, 0) AS completed_visits,
    COALESCE(b.gross_revenue, 0) AS gross_revenue,
    COALESCE(b.total_discounts, 0) AS total_discounts,
    COALESCE(b.net_revenue, 0) AS net_revenue

FROM dbo.clinics AS c
LEFT JOIN appointment_summary AS a
    ON c.clinic_id = a.clinic_id
LEFT JOIN visit_summary AS v
    ON c.clinic_id = v.clinic_id
LEFT JOIN billing_summary AS b
    ON c.clinic_id = b.clinic_id

ORDER BY c.clinic_name;