-- Best Selling Item
-- Difficulty: Hard
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10172-best-selling-item

WITH cte AS (
    SELECT
        *,
        (unitprice * quantity) AS total_paid,
        DATE_FORMAT(invoicedate, '%c') AS months
    FROM online_retail
    WHERE invoiceno NOT LIKE 'C%'
),

cte2 AS (
    SELECT
        *,
        SUM(total_paid) AS final,
        DENSE_RANK() OVER (PARTITION BY months ORDER BY SUM(total_paid) DESC) AS rnk
    FROM cte
    GROUP BY months, description
)

SELECT
    months,
    description,
    final
FROM cte2
WHERE rnk = 1
GROUP BY months
ORDER BY total_paid
