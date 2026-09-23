-- Popularity of Hack
-- Difficulty: Easy
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10061-popularity-of-hack

SELECT
    location,
    AVG(popularity)
FROM facebook_employees AS fe
INNER JOIN facebook_hack_survey AS fh ON fe.id = fh.employee_id
GROUP BY location;
