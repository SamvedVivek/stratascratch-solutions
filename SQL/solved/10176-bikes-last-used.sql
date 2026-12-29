-- Bikes Last Used
-- Difficulty: Easy
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10176-bikes-last-used

WITH cte AS (
    SELECT
        bike_number,
        (end_time) AS max,
        ROW_NUMBER() OVER (PARTITION BY bike_number ORDER BY end_time DESC) AS rnk
    FROM dc_bikeshare_q1_2012
    WHERE NOT end_time IS NULL
    GROUP BY bike_number, end_time
)

SELECT
    bike_number,
    max
FROM cte
WHERE rnk = 1
