-- Customers with Large Orders
-- Difficulty: Medium
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/2172-customers-with-large-orders

SELECT
    oc.customer_id,
    customer_name
FROM online_store_customers AS oc
INNER JOIN online_store_orders AS oo ON oc.customer_id = oo.customer_id
WHERE amount > 100
GROUP BY oc.customer_id;
