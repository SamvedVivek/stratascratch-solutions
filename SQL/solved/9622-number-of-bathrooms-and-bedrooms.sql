-- Number Of Bathrooms And Bedrooms
-- Difficulty: Easy
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/9622-number-of-bathrooms-and-bedrooms

SELECT
    city,
    property_type,
    AVG(bathrooms) AS avg_bath,
    AVG(bedrooms) AS avg_beds
FROM airbnb_search_details
GROUP BY property_type, city;
