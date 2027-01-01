-- Car Part Price
-- Difficulty: Medium
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10570-car-part-price

WITH cte AS (SELECT DISTINCT
    car_part_id,
    model_year,
    price
FROM car_parts)

SELECT DISTINCT
    car_part_id,
    model_year,
    price,
    price - LAG(price) OVER (PARTITION BY car_part_id ORDER BY model_year) AS price_change
FROM cte
ORDER BY car_part_id, model_year
