-- Captain Base Pay
-- Difficulty: Easy
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/9972-find-the-base-pay-for-police-captains

SELECT
    employeename,
    basepay
FROM sf_public_salaries
WHERE jobtitle LIKE "%CAPTAIN%";
