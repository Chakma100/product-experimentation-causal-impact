
-- Product Engagement Analysis

-- Analyze total product events



-- 1. Total Product Events
SELECT
    COUNT(*) AS total_events
FROM dbo.product_events_clean;


-- 2. Events by Event Name
SELECT
    event_name,
    COUNT(*) AS total_events
FROM dbo.product_events_clean
GROUP BY event_name
ORDER BY total_events DESC;


-- 3. Events by Platform
SELECT
    platform,
    COUNT(*) AS total_events
FROM dbo.product_events_clean
GROUP BY platform
ORDER BY total_events DESC;


-- 4. Unique Users Performing Events
SELECT
    COUNT(DISTINCT user_id) AS unique_active_users
FROM dbo.product_events_clean;


-- 5. Average Events per User
SELECT
    COUNT(*) AS total_events,
    COUNT(DISTINCT user_id) AS unique_users,
    CAST(
        COUNT(*) * 1.0 /
        NULLIF(COUNT(DISTINCT user_id), 0)
        AS DECIMAL(10,2)
    ) AS average_events_per_user
FROM dbo.product_events_clean;

-- Analyze daily product engagement
-- 6. Daily Product Events
SELECT
    CAST(event_timestamp AS DATE) AS event_date,
    COUNT(*) AS total_events,
    COUNT(DISTINCT user_id) AS unique_users
FROM dbo.product_events_clean
WHERE event_timestamp IS NOT NULL
GROUP BY CAST(event_timestamp AS DATE)
ORDER BY event_date;

-- Analyze monthly product engagement
-- 7. Monthly Product Events
SELECT
    YEAR(event_timestamp) AS event_year,
    MONTH(event_timestamp) AS event_month,
    COUNT(*) AS total_events,
    COUNT(DISTINCT user_id) AS unique_users
FROM dbo.product_events_clean
WHERE event_timestamp IS NOT NULL
GROUP BY
    YEAR(event_timestamp),
    MONTH(event_timestamp)
ORDER BY
    event_year,
    event_month;

