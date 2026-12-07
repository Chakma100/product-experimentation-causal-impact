
-- User Country Analysis


-- 1. Total Users by Country
SELECT
    country,
    COUNT(*) AS total_users
FROM dbo.users_clean
GROUP BY country
ORDER BY total_users DESC;


-- 2. Country-wise User Percentage
SELECT
    country,
    COUNT(*) AS total_users,
    CAST(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER ()
        AS DECIMAL(5,2)
    ) AS user_percentage
FROM dbo.users_clean
GROUP BY country
ORDER BY total_users DESC;


-- 3. Country-wise Acquisition Channel
SELECT
    country,
    acquisition_channel,
    COUNT(*) AS total_users
FROM dbo.users_clean
GROUP BY country, acquisition_channel
ORDER BY country, total_users DESC;


-- 4. Country-wise Company Size
SELECT
    country,
    company_size,
    COUNT(*) AS total_users
FROM dbo.users_clean
GROUP BY country, company_size
ORDER BY country, total_users DESC;