-- Top Customers With Dense Ranking
-- Difficulty: Easy
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10549-top-customers-with-dense-ranking

WITH ranks AS (
    SELECT
        customer_id,
        total_purchase_value,
        DENSE_RANK() OVER (ORDER BY total_purchase_value DESC) AS rnk
    FROM customer_purchase
    GROUP BY customer_id
)

SELECT * FROM ranks
WHERE rnk < 6
