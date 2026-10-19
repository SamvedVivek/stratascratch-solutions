-- Common Friends Script
-- Difficulty: Medium
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10365-common-friends-script

WITH cte AS (
    SELECT f.user_id AS us FROM users AS u INNER JOIN friends AS f ON u.user_id = f.friend_id
    WHERE user_name = "karl" OR user_name = "Hans" AND f.user_id = f.friend_id
)

SELECT
    user_id,
    user_name
FROM cte INNER JOIN users ON cte.us = users.user_id
