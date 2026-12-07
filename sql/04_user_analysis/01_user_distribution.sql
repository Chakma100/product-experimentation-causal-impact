-- Step 1: User Distribution Analysis

-- 1. Total Users
SELECT
    COUNT(*) AS total_users
FROM dbo.users_clean;


-- 2. Users by Country
SELECT
    country,
    COUNT(*) AS total_users
FROM dbo.users_clean
GROUP BY country
ORDER BY total_users DESC;


-- 3. Users by Device
SELECT
    device_type,
    COUNT(*) AS total_users
FROM dbo.users_clean
GROUP BY device_type
ORDER BY total_users DESC;


-- 4. Users by Company Size
SELECT
    company_size,
    COUNT(*) AS total_users
FROM dbo.users_clean
GROUP BY company_size
ORDER BY total_users DESC;


-- 5. Users by Industry
SELECT
    industry,
    COUNT(*) AS total_users
FROM dbo.users_clean
GROUP BY industry
ORDER BY total_users DESC;