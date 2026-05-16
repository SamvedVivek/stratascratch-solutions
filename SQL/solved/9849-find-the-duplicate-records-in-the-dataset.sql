-- Find the duplicate records in the dataset
-- Difficulty: Medium
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/9849-find-the-duplicate-records-in-the-dataset

SELECT
    worker_title,
    affected_from,
    COUNT(*) AS counts
FROM title
GROUP BY worker_title, affected_from
HAVING counts > 1;
