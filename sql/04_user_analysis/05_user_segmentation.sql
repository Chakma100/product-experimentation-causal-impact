
-- User Segmentation


-- 1. User Segmentation by Company Size
SELECT
    COALESCE(company_size, 'Unknown') AS company_size,
    COUNT(*) AS total_users,
    CAST(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER()
        AS DECIMAL(5,2)
    ) AS user_percentage
FROM dbo.users_clean
GROUP BY company_size
ORDER BY total_users DESC;


-- 2. User Segmentation by Industry
SELECT
    COALESCE(industry, 'Unknown') AS industry,
    COUNT(*) AS total_users
FROM dbo.users_clean
GROUP BY industry
ORDER BY total_users DESC;


-- 3. User Segmentation by Acquisition Channel
SELECT
    COALESCE(acquisition_channel, 'Unknown') AS acquisition_channel,
    COALESCE(company_size, 'Unknown') AS company_size,
    COUNT(*) AS total_users
FROM dbo.users_clean
GROUP BY
    acquisition_channel,
    company_size
ORDER BY total_users DESC;


-- 4. User Segmentation by Device Type
SELECT
    COALESCE(device_type, 'Unknown') AS device_type,
    COALESCE(industry, 'Unknown') AS industry,
    COUNT(*) AS total_users
FROM dbo.users_clean
GROUP BY
    device_type,
    industry
ORDER BY total_users DESC;


-- 5. User Signup Cohort by Month
SELECT
    YEAR(signup_date) AS signup_year,
    MONTH(signup_date) AS signup_month,
    COUNT(*) AS total_users
FROM dbo.users_clean
WHERE signup_date IS NOT NULL
GROUP BY
    YEAR(signup_date),
    MONTH(signup_date)
ORDER BY
    signup_year,
    signup_month;
