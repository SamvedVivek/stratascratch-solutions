-- Records With '?'
-- Difficulty: Easy
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10055-records-with

SELECT * FROM yelp_reviews
WHERE stars LIKE "%?%";
