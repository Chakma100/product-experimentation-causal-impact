
-- User Analysis Summary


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


-- 3. Users by Acquisition Channel
SELECT
    acquisition_channel,
    COUNT(*) AS total_users
FROM dbo.users_clean
GROUP BY acquisition_channel
ORDER BY total_users DESC;


-- 4. Users by Device Type
SELECT
    device_type,
    COUNT(*) AS total_users
FROM dbo.users_clean
GROUP BY device_type
ORDER BY total_users DESC;


-- 5. Users by Company Size
SELECT
    company_size,
    COUNT(*) AS total_users
FROM dbo.users_clean
GROUP BY company_size
ORDER BY total_users DESC;


-- 6. Users by Industry
SELECT
    industry,
    COUNT(*) AS total_users
FROM dbo.users_clean
GROUP BY industry
ORDER BY total_users DESC;


-- 7. Monthly Signup Summary
SELECT
    YEAR(signup_date) AS signup_year,
    MONTH(signup_date) AS signup_month,
    COUNT(*) AS total_signups
FROM dbo.users_clean
WHERE signup_date IS NOT NULL
GROUP BY
    YEAR(signup_date),
    MONTH(signup_date)
ORDER BY signup_year, signup_month;


-- 8. User Data Quality Check
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT user_id) AS unique_users,
    SUM(CASE WHEN user_id IS NULL THEN 1 ELSE 0 END) AS null_user_ids,
    SUM(CASE WHEN signup_date IS NULL THEN 1 ELSE 0 END) AS null_signup_dates
FROM dbo.users_clean;
