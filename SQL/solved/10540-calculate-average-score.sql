-- Calculate Average Score
-- Difficulty: Easy
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10540-calculate-average-score

WITH cte AS (
    SELECT
        project_id,
        AVG(score) AS sc,
        COUNT(DISTINCT team_member_id) AS cnt
    FROM project_data
    GROUP BY project_id
)

SELECT
    project_id,
    sc
FROM cte
WHERE cnt > 1
