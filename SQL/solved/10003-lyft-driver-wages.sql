-- Lyft Driver Wages
-- Difficulty: Easy
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10003-lyft-driver-wages

SELECT * FROM lyft_drivers
WHERE yearly_salary <= 30000 OR yearly_salary >= 70000;
