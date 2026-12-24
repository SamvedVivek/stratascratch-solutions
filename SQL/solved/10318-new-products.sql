-- New Products
-- Difficulty: Medium
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10318-new-products

WITH yr2019 AS (SELECT
    company_name,
    COUNT(*) AS count2019
FROM car_launches
WHERE year = 2019
GROUP BY company_name),

yr2020 AS (SELECT
    company_name,
    COUNT(*) AS count2020
FROM car_launches
WHERE year = 2020
GROUP BY company_name)

SELECT
    yr2020.company_name,
    (yr2020.count2020 - yr2019.count2019)
FROM yr2020
INNER JOIN yr2019 ON yr2020.company_name = yr2019.company_name
