-- Find the lowest score for each facility in Hollywood Boulevard
-- Difficulty: Medium
-- Dialect: PostgreSQL
-- https://platform.stratascratch.com/coding/10180-find-the-lowest-score-for-each-facility-in-hollywood-boulevard

WITH cte AS (
    SELECT
        score,
        facility_address,
        facility_name,
        RANK() OVER (PARTITION BY facility_name ORDER BY score) AS rnk
    FROM los_angeles_restaurant_health_inspections
    WHERE facility_address LIKE '%HOLLYWOOD BLVD%'
)

SELECT
    facility_name,
    score
FROM cte
WHERE rnk = 1
