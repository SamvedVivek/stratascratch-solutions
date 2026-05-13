-- Find searches for Los Angeles neighborhoods.
-- Difficulty: Easy
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/9618-find-distinct-searches-for-los-angeles-neighborhoods

SELECT DISTINCT neighbourhood FROM airbnb_search_details
WHERE (city = 'LA') AND NOT neighbourhood = '""';
