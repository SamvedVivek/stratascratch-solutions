-- Submission Types
-- Difficulty: Easy
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/2002-submission-types

SELECT user_id
FROM loans
WHERE type = 'Refinance' OR type = 'inSchool'
GROUP BY user_id
HAVING COUNT(DISTINCT type) > 1;
