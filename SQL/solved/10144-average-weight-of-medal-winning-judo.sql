-- Average Weight of Medal-Winning Judo
-- Difficulty: Medium
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10144-average-weight-of-medal-winning-judo

SELECT
    team,
    AVG(weight)
FROM olympics_athletes_events
WHERE (age >= 20 AND age <= 30 AND medal IS NOT NULL AND weight IS NOT NULL AND team IS NOT NULL AND sport = 'Judo')
GROUP BY team;
