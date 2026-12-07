-- User Acquisition Analysis


-- 1. Users by Acquisition Channel
SELECT
    acquisition_channel,
    COUNT(*) AS total_users
FROM dbo.users_clean
GROUP BY acquisition_channel
ORDER BY total_users DESC;


-- 2. Acquisition Channel Percentage
SELECT
    acquisition_channel,
    COUNT(*) AS total_users,
    CAST(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER ()
        AS DECIMAL(5,2)
    ) AS user_percentage
FROM dbo.users_clean
GROUP BY acquisition_channel
ORDER BY total_users DESC;


-- 3. Monthly User Signups
SELECT
    YEAR(signup_date) AS signup_year,
    MONTH(signup_date) AS signup_month,
    COUNT(*) AS new_users
FROM dbo.users_clean
GROUP BY
    YEAR(signup_date),
    MONTH(signup_date)
ORDER BY
    signup_year,
    signup_month;


-- 4. Daily User Signups
SELECT
    signup_date,
    COUNT(*) AS new_users
FROM dbo.users_clean
GROUP BY signup_date
ORDER BY signup_date;