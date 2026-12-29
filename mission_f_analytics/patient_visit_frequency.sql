-- Mission F: Patient Visit Frequency

SELECT
    patient_id,
    COUNT(*) AS total_visits,
    MIN(CAST(visit_datetime AS DATE)) AS first_visit_date,
    MAX(CAST(visit_datetime AS DATE)) AS latest_visit_date
FROM dbo.visits
WHERE LOWER(visit_status) = 'completed'
GROUP BY patient_id
ORDER BY total_visits DESC;