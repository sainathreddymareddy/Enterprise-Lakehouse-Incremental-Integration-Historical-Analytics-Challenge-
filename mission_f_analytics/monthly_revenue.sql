-- Mission F: Monthly Revenue by Clinic

SELECT
    YEAR(b.bill_date) AS revenue_year,
    MONTH(b.bill_date) AS revenue_month,
    c.clinic_name,

    SUM(b.gross_amount) AS total_gross_revenue,
    SUM(b.discount_amount) AS total_discounts,
    SUM(b.net_amount) AS total_net_revenue

FROM dbo.billing AS b
JOIN dbo.visits AS v
    ON b.visit_id = v.visit_id
JOIN dbo.clinics AS c
    ON v.clinic_id = c.clinic_id

GROUP BY
    YEAR(b.bill_date),
    MONTH(b.bill_date),
    c.clinic_name

ORDER BY
    revenue_year,
    revenue_month,
    c.clinic_name;