-- Highest Crime Rate
-- Difficulty: Easy
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10132-highest-crime-rate

SELECT
    day_of_week,
    COUNT(*)
FROM sf_crime_incidents_2014_01
GROUP BY day_of_week;
