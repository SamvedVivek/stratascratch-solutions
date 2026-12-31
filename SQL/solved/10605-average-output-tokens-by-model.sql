-- Average Output Tokens by Model
-- Difficulty: Easy
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10605-average-output-tokens-by-model

SELECT
    TRIM(model),
    AVG(output_tokens)
FROM ai_api_requests
WHERE NOT output_tokens IS NULL AND status = 'success'
GROUP BY TRIM(model);
