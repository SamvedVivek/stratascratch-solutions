-- Athletes On Single Or Multiple Teams
-- Difficulty: Medium
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/9949-athletes-on-single-or-multiple-teams

SELECT DISTINCT
    name,
    CASE
        WHEN COUNT(DISTINCT team) > 1 OR team LIKE '%/%' THEN 'Multiple Teams'
        ELSE 'One Team'
    END AS type
FROM olympics_athletes_events
GROUP BY name;
