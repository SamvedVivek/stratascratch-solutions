-- Average Cost Of Each Request
-- Difficulty: Easy
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10007-average-cost-of-each-request

SELECT
    request_status,
    AVG(monetary_cost)
FROM uber_ride_requests
GROUP BY request_status;
