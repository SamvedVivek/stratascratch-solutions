-- Finding Updated Records
-- Difficulty: Easy
-- Dialect: PostgreSQL
-- https://platform.stratascratch.com/coding/10299-finding-updated-records

SELECT
    id,
    first_name,
    last_name,
    MAX(department_id),
    MAX(salary)
FROM ms_employee_salary
WHERE
    id IN (
        SELECT id FROM ms_employee_salary
        GROUP BY id
        ORDER BY id
    )
GROUP BY id, first_name, last_name
ORDER BY id;
