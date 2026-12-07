
-- Feature Usage Analysis


-- 1. Total Feature Usage Records
SELECT
    COUNT(*) AS total_usage_records
FROM dbo.feature_usage_clean;


-- 2. Feature Usage by Feature Name
SELECT
    feature_name,
    COUNT(*) AS usage_records,
    SUM(usage_count) AS total_usage_count
FROM dbo.feature_usage_clean
GROUP BY feature_name
ORDER BY total_usage_count DESC;


-- 3. Unique Users Using Each Feature
SELECT
    feature_name,
    COUNT(DISTINCT user_id) AS unique_users
FROM dbo.feature_usage_clean
GROUP BY feature_name
ORDER BY unique_users DESC;


-- 4. Average Usage per Feature
SELECT
    feature_name,
    CAST(AVG(usage_count * 1.0) AS DECIMAL(10,2))
        AS average_usage_per_record
FROM dbo.feature_usage_clean
GROUP BY feature_name
ORDER BY average_usage_per_record DESC;


-- 5. Feature Usage by Platform
SELECT
    feature_name,
    platform,
    COUNT(*) AS usage_records,
    COUNT(DISTINCT user_id) AS unique_users
FROM dbo.feature_usage_clean
GROUP BY
    feature_name,
    platform
ORDER BY usage_records DESC;


-- 6. Feature Usage by Month
SELECT
    YEAR(usage_date) AS usage_year,
    MONTH(usage_date) AS usage_month,
    feature_name,
    SUM(usage_count) AS total_usage
FROM dbo.feature_usage_clean
WHERE usage_date IS NOT NULL
GROUP BY
    YEAR(usage_date),
    MONTH(usage_date),
    feature_name
ORDER BY
    usage_year,
    usage_month,
    total_usage DESC;


-- 7. Feature Adoption Percentage
WITH feature_users AS (
    SELECT
        feature_name,
        COUNT(DISTINCT user_id) AS feature_users
    FROM dbo.feature_usage_clean
    GROUP BY feature_name
),
total_users AS (
    SELECT COUNT(DISTINCT user_id) AS total_users
    FROM dbo.users_clean
)
SELECT
    f.feature_name,
    f.feature_users,
    t.total_users,
    CAST(
        f.feature_users * 100.0 /
        NULLIF(t.total_users, 0)
        AS DECIMAL(5,2)
    ) AS adoption_percentage
FROM feature_users f
CROSS JOIN total_users t
ORDER BY adoption_percentage DESC;
