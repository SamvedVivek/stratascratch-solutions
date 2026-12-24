-- Find all inspections which are part of an inactive program
-- Difficulty: Easy
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10277-find-all-inspections-which-are-part-of-an-inactive-program

SELECT * FROM los_angeles_restaurant_health_inspections
WHERE program_status = 'INACTIVE';
