-- Employee With Lowest Pay
-- Difficulty: Medium
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/9980-employee-with-lowest-pay

WITH cte AS (
    SELECT
        basepay,
        otherpay,
        totalpaybenefits,
        LOWER(employeename) AS first_name
    FROM sf_public_salaries
    WHERE otherpay > basepay
),

cte1 AS (
    SELECT
        totalpaybenefits,
        REGEXP_SUBSTR(first_name, '[a-z]+') AS first_name1,
        DENSE_RANK() OVER (ORDER BY totalpaybenefits) AS rnk
    FROM cte LIMIT 1
)

SELECT
    first_name1,
    totalpaybenefits
FROM cte1
