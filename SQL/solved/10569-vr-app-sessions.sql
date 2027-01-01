-- VR App Sessions
-- Difficulty: Medium
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10569-vr-app-sessions

WITH count AS (SELECT
    app_name,
    COUNT(DISTINCT session_id) AS counts
FROM vr_sessions
GROUP BY app_name, session_id)

SELECT
    app_name,
    SUM(counts)
FROM count
GROUP BY app_name
