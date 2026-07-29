-- Recent Refinance Submissions
-- Difficulty: Medium
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/2003-recent-refinance-submissions

SELECT
    user_id,
    balance
FROM loans AS l
INNER JOIN submissions AS s ON l.id = s.loan_id
WHERE type = "Refinance" AND DATE_FORMAT(created_at, "%Y") = 2017;
