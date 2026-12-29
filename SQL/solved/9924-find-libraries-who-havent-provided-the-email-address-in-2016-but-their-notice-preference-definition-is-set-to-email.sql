-- Email Preference Missing
-- Difficulty: Easy
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/9924-find-libraries-who-havent-provided-the-email-address-in-2016-but-their-notice-preference-definition-is-set-to-email

SELECT DISTINCT home_library_code
FROM library_usage
WHERE circulation_active_year = 2016 AND provided_email_address = 0 AND notice_preference_definition = 'email';
