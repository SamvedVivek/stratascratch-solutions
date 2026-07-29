-- Identify Never-Sold Inventory Products
-- Difficulty: Easy
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10552-identify-never-sold-inventory-products

SELECT
    i.product_id,
    product_name
FROM sales_transactions AS st
RIGHT JOIN inventory_current_stock AS i ON st.product_id = i.product_id
WHERE quantity_sold IS NULL OR quantity_sold = 0;
