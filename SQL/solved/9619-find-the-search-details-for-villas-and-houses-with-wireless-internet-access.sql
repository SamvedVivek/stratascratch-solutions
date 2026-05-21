-- Find the search details for villas and houses with wireless internet access
-- Difficulty: Easy
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/9619-find-the-search-details-for-villas-and-houses-with-wireless-internet-access

SELECT *
FROM airbnb_search_details
WHERE (property_type = 'House' OR property_type = 'Villa') AND amenities LIKE '%Wireless Internet%';
