-- Variable vs Fixed Rates
-- Difficulty: Medium
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/2000-variable-vs-fixed-rates

SELECT
    loan_id,
    CASE
        WHEN rate_type = 'fixed' THEN 1 ELSE 0
    END AS fixed,
    CASE
        WHEN rate_type = 'variable' THEN 1 ELSE 0
    END AS variable
FROM submissions
GROUP BY loan_id, rate_type;
