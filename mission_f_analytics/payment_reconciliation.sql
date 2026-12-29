-- Mission F: Billing and Payment Reconciliation

SELECT
    b.bill_id,
    b.net_amount AS bill_amount,
    COALESCE(SUM(
        CASE
            WHEN LOWER(p.payment_status) = 'completed'
            THEN p.payment_amount
            ELSE 0
        END
    ), 0) AS total_paid,

    b.net_amount - COALESCE(SUM(
        CASE
            WHEN LOWER(p.payment_status) = 'completed'
            THEN p.payment_amount
            ELSE 0
        END
    ), 0) AS balance_amount,

    CASE
        WHEN COALESCE(SUM(
            CASE
                WHEN LOWER(p.payment_status) = 'completed'
                THEN p.payment_amount
                ELSE 0
            END
        ), 0) = 0
            THEN 'Unpaid'

        WHEN COALESCE(SUM(
            CASE
                WHEN LOWER(p.payment_status) = 'completed'
                THEN p.payment_amount
                ELSE 0
            END
        ), 0) < b.net_amount
            THEN 'Partially Paid'

        WHEN COALESCE(SUM(
            CASE
                WHEN LOWER(p.payment_status) = 'completed'
                THEN p.payment_amount
                ELSE 0
            END
        ), 0) = b.net_amount
            THEN 'Fully Paid'

        ELSE 'Overpaid'
    END AS reconciliation_status

FROM dbo.billing AS b
LEFT JOIN dbo.payments AS p
    ON b.bill_id = p.bill_id

GROUP BY
    b.bill_id,
    b.net_amount

ORDER BY b.bill_id;