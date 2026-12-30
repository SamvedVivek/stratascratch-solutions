-- Average Salaries
-- Difficulty: Easy
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/9917-average-salaries

WITH cte AS (SELECT
    *,
    AVG(salary) AS avg_sal
FROM employee
GROUP BY department)

SELECT
    e.department,
    e.first_name,
    e.salary,
    avg_sal
FROM employee AS e
LEFT JOIN cte AS c ON e.department = c.department
