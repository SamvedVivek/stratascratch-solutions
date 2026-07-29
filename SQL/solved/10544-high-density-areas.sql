-- High-Density Areas
-- Difficulty: Medium
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10544-high-density-areas

WITH cte AS (
    SELECT
        area_name,
        (COUNT(DISTINCT customer_id) / area_size) AS cust_density
    FROM transaction_records AS tr INNER JOIN stores AS s ON tr.store_id = s.store_id
    GROUP BY area_name
    ORDER BY cust_density DESC
),

cte2 AS (SELECT
    area_name,
    cust_density,
    DENSE_RANK() OVER (ORDER BY cust_density DESC) AS rnk
FROM cte)

SELECT
    area_name,
    cust_density
FROM cte2
WHERE rnk <= 3
