-- Find the date with the highest opening stock price
-- Difficulty: Easy
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/9613-find-the-date-with-the-highest-opening-stock-price

SELECT date FROM aapl_historical_stock_price
ORDER BY open DESC LIMIT 1
