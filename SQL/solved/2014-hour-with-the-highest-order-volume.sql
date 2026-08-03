-- Hour With The Highest Order Volume
-- Difficulty: Medium
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/2014-hour-with-the-highest-order-volume

WITH cte AS (
    SELECT
        COUNT(*) AS cnt,
        HOUR(order_timestamp_utc) AS hr,
        DATE_FORMAT(order_timestamp_utc, "%Y-%m") AS dm
    FROM postmates_orders
    GROUP BY HOUR(order_timestamp_utc), DATE_FORMAT(order_timestamp_utc, "%Y-%m")
)

SELECT
    hr,
    AVG(cnt) AS avgg
FROM cte
GROUP BY hr
ORDER BY avgg DESC LIMIT 2
