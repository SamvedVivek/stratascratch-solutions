-- Top 5 Users by Messages Sent
-- Difficulty: Medium
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10595-top-5-users-by-messages-sent

WITH cte AS (SELECT
    user_id,
    message_id,
    DATE_FORMAT(sent_date, '%m-%Y') AS my
FROM ai_chat_messages),

cte2 AS (SELECT
    user_id,
    my,
    COUNT(DISTINCT message_id) AS cnt
FROM cte
WHERE my = '03-2025'
GROUP BY user_id),

cte3 AS (SELECT
    user_id,
    cnt,
    RANK() OVER (ORDER BY cnt DESC) AS rnk
FROM cte2)

SELECT
    user_id,
    cnt
FROM cte3
WHERE rnk <= 5
GROUP BY user_id
