-- Recommendation System
-- Difficulty: Medium
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/2081-recommendation-system

SELECT DISTINCT
    uf.user_id,
    up.page_id
FROM users_friends AS uf
INNER JOIN users_pages AS up ON uf.friend_id = up.user_id
WHERE NOT EXISTS (
    SELECT * FROM users_pages AS pg
    WHERE pg.user_id = uf.user_id AND pg.page_id = up.page_id
);
