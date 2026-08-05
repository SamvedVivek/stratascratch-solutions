-- Invalid Bank Transactions
-- Difficulty: Medium
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/2143-invalid-bank-transactions

WITH cte AS (
    SELECT
        *,
        CASE
            WHEN
                DAYNAME(time_stamp) = "Monday"
                OR DAYNAME(time_stamp) = "Tuesday"
                OR DAYNAME(time_stamp) = "Wednesday"
                OR DAYNAME(time_stamp) = "Thursday"
                OR DAYNAME(time_stamp) = "Friday"
            THEN "Normal" WHEN DAYNAME(time_stamp) = "Saturday" OR DAYNAME(time_stamp) = "Sunday" THEN "Holiday"
        END AS days
    FROM boi_transactions
)

SELECT transaction_id
FROM cte
WHERE
    (days = "Normal" AND HOUR(time_stamp) < '9' OR HOUR(time_stamp) >= '16')
    OR days = "holiday"
    OR DAY(time_stamp) = 25
    OR DAY(time_stamp) = 26
