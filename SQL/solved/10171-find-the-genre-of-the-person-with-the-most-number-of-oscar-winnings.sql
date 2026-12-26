-- Find the genre of the person with the most number of oscar winnings
-- Difficulty: Hard
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10171-find-the-genre-of-the-person-with-the-most-number-of-oscar-winnings

WITH cte AS (
    SELECT
        top_genre,
        name,
        SUM(winner) AS win
    FROM oscar_nominees AS os RIGHT JOIN nominee_information AS ni ON os.nominee = ni.name
    GROUP BY nominee
    ORDER BY win DESC
)

SELECT top_genre FROM cte LIMIT 1
