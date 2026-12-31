-- Cities With The Most Expensive Homes
-- Difficulty: Medium
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10315-cities-with-the-most-expensive-homes

WITH final AS (
    SELECT * FROM zillow_transactions AS a
    GROUP BY a.city
    HAVING AVG(a.mkt_price) > (SELECT AVG(b.mkt_price) FROM zillow_transactions AS b)
)

SELECT city FROM final
