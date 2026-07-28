-- Even-numbered IDs Hired in June
-- Difficulty: Easy
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10137-find-workers-with-an-even-number-for-worker-id

SELECT * FROM worker
WHERE worker_id % 2 = 0 AND DATE_FORMAT(joining_date, "%m") = "06";
