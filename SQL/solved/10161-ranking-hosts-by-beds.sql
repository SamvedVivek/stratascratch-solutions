-- Ranking Hosts By Beds
-- Difficulty: Medium
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10161-ranking-hosts-by-beds

WITH cte AS (SELECT
    *,
    SUM(n_beds) AS total_beds
FROM airbnb_apartments
GROUP BY host_id
ORDER BY n_beds DESC)

SELECT
    host_id,
    total_beds,
    DENSE_RANK() OVER (ORDER BY total_beds DESC) AS rnk
FROM cte
