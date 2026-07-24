-- Monthly Active Users
-- Difficulty: Easy
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/2051-monthly-active-users

WITH n1 AS (SELECT DISTINCT
    account_id,
    user_id,
    DATE_FORMAT(record_date, '%Y-%m') AS dates
FROM sf_events)

SELECT
    account_id,
    COUNT(user_id)
FROM n1
WHERE dates = '2021-01'
GROUP BY account_id
