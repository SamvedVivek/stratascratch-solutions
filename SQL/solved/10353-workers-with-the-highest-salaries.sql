-- Workers With The Highest Salaries
-- Difficulty: Easy
-- Dialect: PostgreSQL
-- https://platform.stratascratch.com/coding/10353-workers-with-the-highest-salaries

SELECT title.worker_title AS best_paid_titles
FROM title
LEFT JOIN worker ON title.worker_ref_id = worker.worker_id
GROUP BY best_paid_titles, (worker.salary)
ORDER BY worker.salary DESC
LIMIT 2;
