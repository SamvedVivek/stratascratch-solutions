-- Number of Comments Per User in 30 days before 2020-02-10
-- Difficulty: Easy
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/2004-number-of-comments-per-user-in-past-30-days

WITH not_null AS (
    SELECT * FROM fb_comments_count
    WHERE number_of_comments IS NOT NULL
)

SELECT
    user_id,
    SUM(number_of_comments)
FROM not_null
WHERE created_at >= DATE_SUB('2020-02-10', INTERVAL 30 DAY) AND created_at <= '2020-02-10'
GROUP BY user_id
