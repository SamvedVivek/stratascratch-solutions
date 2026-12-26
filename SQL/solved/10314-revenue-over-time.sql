-- Revenue Over Time
-- Difficulty: Hard
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10314-revenue-over-time

WITH cte AS (
    SELECT
        user_id,
        SUM(purchase_amt) AS revenue,
        DATE_FORMAT(created_at, '%Y-%m') AS ym
    FROM amazon_purchases
    WHERE purchase_amt >= 0
    GROUP BY ym
)

SELECT
    ym,
    AVG(revenue) OVER (ORDER BY ym ROWS BETWEEN 2 PRECEDING AND CURRENT ROW)
FROM cte
