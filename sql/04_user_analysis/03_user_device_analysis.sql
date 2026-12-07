
--- User Device Analysis


-- 1. Total Users by Device
SELECT
    device_type,
    COUNT(*) AS total_users
FROM dbo.users_clean
GROUP BY device_type
ORDER BY total_users DESC;


-- 2. Device Usage Percentage
SELECT
    device_type,
    COUNT(*) AS total_users,
    CAST(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER ()
        AS DECIMAL(5,2)
    ) AS user_percentage
FROM dbo.users_clean
GROUP BY device_type
ORDER BY total_users DESC;


-- 3. Device Usage by Country
SELECT
    country,
    device_type,
    COUNT(*) AS total_users
FROM dbo.users_clean
GROUP BY country, device_type
ORDER BY country, total_users DESC;


-- 4. Device Usage by Acquisition Channel
SELECT
    acquisition_channel,
    device_type,
    COUNT(*) AS total_users
FROM dbo.users_clean
GROUP BY acquisition_channel, device_type
ORDER BY acquisition_channel, total_users DESC;