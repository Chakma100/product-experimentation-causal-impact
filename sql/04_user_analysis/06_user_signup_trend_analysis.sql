
-- User Signup Trend Analysis


-- 1. Monthly Signup Trend
SELECT
    YEAR(signup_date) AS signup_year,
    MONTH(signup_date) AS signup_month,
    COUNT(*) AS total_signups
FROM dbo.users_clean
WHERE signup_date IS NOT NULL
GROUP BY
    YEAR(signup_date),
    MONTH(signup_date)
ORDER BY
    signup_year,
    signup_month;


-- 2. Monthly Signup Growth
WITH monthly_signups AS (
    SELECT
        DATEFROMPARTS(
            YEAR(signup_date),
            MONTH(signup_date),
            1
        ) AS signup_month,
        COUNT(*) AS total_signups
    FROM dbo.users_clean
    WHERE signup_date IS NOT NULL
    GROUP BY
        YEAR(signup_date),
        MONTH(signup_date)
)
SELECT
    signup_month,
    total_signups,
    LAG(total_signups) OVER (
        ORDER BY signup_month
    ) AS previous_month_signups,
    total_signups -
    LAG(total_signups) OVER (
        ORDER BY signup_month
    ) AS signup_difference
FROM monthly_signups
ORDER BY signup_month;


-- 3. Daily Signup Trend
SELECT
    CAST(signup_date AS DATE) AS signup_day,
    COUNT(*) AS total_signups
FROM dbo.users_clean
WHERE signup_date IS NOT NULL
GROUP BY CAST(signup_date AS DATE)
ORDER BY signup_day;


-- 4. Monthly Signups by Acquisition Channel
SELECT
    YEAR(signup_date) AS signup_year,
    MONTH(signup_date) AS signup_month,
    COALESCE(acquisition_channel, 'Unknown') AS acquisition_channel,
    COUNT(*) AS total_signups
FROM dbo.users_clean
WHERE signup_date IS NOT NULL
GROUP BY
    YEAR(signup_date),
    MONTH(signup_date),
    acquisition_channel
ORDER BY
    signup_year,
    signup_month,
    total_signups DESC;


-- 5. Highest Signup Month
SELECT TOP 1
    YEAR(signup_date) AS signup_year,
    MONTH(signup_date) AS signup_month,
    COUNT(*) AS total_signups
FROM dbo.users_clean
WHERE signup_date IS NOT NULL
GROUP BY
    YEAR(signup_date),
    MONTH(signup_date)
ORDER BY total_signups DESC;
