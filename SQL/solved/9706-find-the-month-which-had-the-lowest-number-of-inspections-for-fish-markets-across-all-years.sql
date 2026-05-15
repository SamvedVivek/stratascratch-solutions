-- Find the month which had the lowest number of inspections across all years
-- Difficulty: Medium
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/9706-find-the-month-which-had-the-lowest-number-of-inspections-for-fish-markets-across-all-years

WITH lowest AS (
    SELECT
        COUNT(*) AS counts,
        DATE_FORMAT(activity_date, '%Y') AS years,
        DATE_FORMAT(activity_date, '%m') AS months
    FROM los_angeles_restaurant_health_inspections
    GROUP BY months
)

SELECT
    months,
    counts
FROM lowest
ORDER BY counts LIMIT 1
