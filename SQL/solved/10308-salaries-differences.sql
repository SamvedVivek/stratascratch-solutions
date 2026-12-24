-- Salaries Differences
-- Difficulty: Easy
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10308-salaries-differences

WITH salary1 AS (
    SELECT
        department,
        MAX(salary) AS marketing_salary
    FROM db_employee AS de INNER JOIN db_dept AS dd ON de.department_id = dd.id
    WHERE dd.department = 'marketing'
    GROUP BY dd.department
),

salary2 AS (
    SELECT
        department,
        MAX(salary) AS engineering_salary
    FROM db_employee AS de INNER JOIN db_dept AS dd ON de.department_id = dd.id
    WHERE dd.department = 'engineering'
    GROUP BY dd.department
)

SELECT ABS(marketing_salary - engineering_salary) AS difference FROM salary1 INNER JOIN salary2
