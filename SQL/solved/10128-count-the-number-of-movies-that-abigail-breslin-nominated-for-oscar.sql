-- Abigail Breslin Nominations
-- Difficulty: Easy
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10128-count-the-number-of-movies-that-abigail-breslin-nominated-for-oscar

SELECT COUNT(*) AS cnt FROM oscar_nominees
WHERE nominee = "Abigail Breslin"
