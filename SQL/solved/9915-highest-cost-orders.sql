-- Highest Cost Orders
-- Difficulty: Medium
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/9915-highest-cost-orders

WITH highest AS (
    SELECT
        cust_id,
        order_date,
        SUM(total_order_cost) AS order_cost,
        DENSE_RANK() OVER (PARTITION BY order_date ORDER BY SUM(total_order_cost) DESC) AS rnk
    FROM orders
    WHERE order_date BETWEEN '2019-02-01' AND '2019-05-01'
    GROUP BY order_date, cust_id
    ORDER BY order_cost DESC
)
SELECT
    first_name,
    order_date,
    order_cost
FROM highest AS h
INNER JOIN customers AS c ON h.cust_id = c.id
WHERE h.rnk = 1
