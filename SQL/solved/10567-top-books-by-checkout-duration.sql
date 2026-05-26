-- Top Books by Checkout Duration
-- Difficulty: Medium
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10567-top-books-by-checkout-duration

WITH semi AS (
    SELECT
        *,
        DATEDIFF(return_date, checkout_date) AS semi_total
    FROM library_checkouts
    WHERE NOT return_date IS NULL
),

final AS (SELECT
    *,
    SUM(semi_total) AS lifetime_value
FROM semi
GROUP BY book_id),

final1 AS (
    SELECT
        title,
        num_copies,
        lifetime_value,
        DENSE_RANK() OVER (ORDER BY lifetime_value DESC) AS rnk
    FROM final AS f INNER JOIN library_books AS l ON f.book_id = l.book_id
    WHERE l.num_copies > 10
)

SELECT
    title,
    num_copies,
    lifetime_value
FROM final1
WHERE rnk <= 3
