-- Number Of Records By Variety
-- Difficulty: Easy
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10168-number-of-records-by-variety

SELECT
    variety,
    COUNT(*)
FROM iris
GROUP BY variety;
