-- Find the average number of stars for each state
-- Difficulty: Easy
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10052-find-the-average-number-of-stars-for-each-state

SELECT
    state,
    AVG(stars)
FROM yelp_business
GROUP BY state;
