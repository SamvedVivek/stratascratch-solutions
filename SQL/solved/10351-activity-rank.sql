-- Activity Rank
-- Difficulty: Medium
-- Dialect: MySQL
-- https://platform.stratascratch.com/coding/10351-activity-rank

SELECT
    from_user,
    counts,
    ROW_NUMBER() OVER (ORDER BY counts DESC, from_user ASC) AS rnk
FROM
    (SELECT * FROM
        (SELECT
            *,
            COUNT(from_user) AS counts
        FROM google_gmail_emails
        GROUP BY from_user
        ORDER BY counts DESC)
            AS a
    ORDER BY from_user)
        AS b
ORDER BY rnk
