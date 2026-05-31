-- Find the number of athletes that participated in each Olympics season
-- Difficulty: Medium
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/9941-find-the-number-of-athletes-that-participated-in-each-olympics-season

SELECT
    season,
    COUNT(DISTINCT name)
FROM olympics_athletes_events
WHERE NOT season IS NULL
GROUP BY season;
