-- Class Performance
-- Difficulty: Medium
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10310-class-performance

WITH cte AS (SELECT
    id,
    (assignment1 + assignment2 + assignment3) AS total
FROM box_scores
GROUP BY student)

SELECT MAX(total) - MIN(total) FROM cte
