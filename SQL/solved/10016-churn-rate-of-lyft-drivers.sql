-- Churn Rate Of Lyft Drivers
-- Difficulty: Medium
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10016-churn-rate-of-lyft-drivers

WITH cte1 AS (
    SELECT COUNT(*) AS cnt FROM lyft_drivers
    WHERE NOT end_date IS NULL
),

cte2 AS (SELECT COUNT(*) AS cnt1 FROM lyft_drivers)

SELECT cnt / (SELECT cnt1 FROM cte2) FROM cte1
