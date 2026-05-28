-- Mobile & Web Users
-- Difficulty: Easy
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10561-mobile-web-users

WITH joined AS (
    SELECT * FROM mobile_logs
    UNION
    SELECT * FROM web_logs
)

SELECT
    log_date,
    COUNT(DISTINCT user_id)
FROM joined
GROUP BY log_date
