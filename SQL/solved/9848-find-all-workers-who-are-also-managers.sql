-- Workers Who Are Also Managers
-- Difficulty: Medium
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/9848-find-all-workers-who-are-also-managers

SELECT
    w.first_name,
    t.worker_title
FROM worker AS w
INNER JOIN title AS t ON w.worker_id = t.worker_ref_id
WHERE t.worker_title = 'Manager' OR t.worker_title LIKE '%Manager%';
