-- Find the average distance traveled in each hour
-- Difficulty: Easy
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10006-find-the-average-distance-traveled-in-each-hour

select `hour`,avg(travel_distance) from lyft_rides group by `hour`;
