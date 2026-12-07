-- Session Analysis




-- 1. Total Sessions
SELECT
    COUNT(*) AS total_sessions
FROM dbo.sessions_clean;


-- 2. Unique Users with Sessions
SELECT
    COUNT(DISTINCT user_id) AS unique_users
FROM dbo.sessions_clean;


-- 3. Average Session Duration
SELECT
    CAST(AVG(session_duration_minutes) AS DECIMAL(10,2))
        AS average_session_duration_minutes
FROM dbo.sessions_clean;


-- 4. Total Session Duration
SELECT
    CAST(SUM(session_duration_minutes) AS DECIMAL(12,2))
        AS total_session_duration_minutes
FROM dbo.sessions_clean;


-- 5. Sessions by Platform
SELECT
    platform,
    COUNT(*) AS total_sessions,
    CAST(AVG(session_duration_minutes) AS DECIMAL(10,2))
        AS average_duration_minutes
FROM dbo.sessions_clean
GROUP BY platform
ORDER BY total_sessions DESC;


-- 6. Sessions by User
SELECT
    user_id,
    COUNT(*) AS total_sessions,
    CAST(AVG(session_duration_minutes) AS DECIMAL(10,2))
        AS average_session_duration
FROM dbo.sessions_clean
GROUP BY user_id
ORDER BY total_sessions DESC;


-- 7. Daily Session Trend
SELECT
    CAST(session_start AS DATE) AS session_date,
    COUNT(*) AS total_sessions,
    COUNT(DISTINCT user_id) AS unique_users
FROM dbo.sessions_clean
WHERE session_start IS NOT NULL
GROUP BY CAST(session_start AS DATE)
ORDER BY session_date;


-- 8. Monthly Session Trend
SELECT
    YEAR(session_start) AS session_year,
    MONTH(session_start) AS session_month,
    COUNT(*) AS total_sessions,
    COUNT(DISTINCT user_id) AS unique_users,
    CAST(AVG(session_duration_minutes) AS DECIMAL(10,2))
        AS average_duration_minutes
FROM dbo.sessions_clean
WHERE session_start IS NOT NULL
GROUP BY
    YEAR(session_start),
    MONTH(session_start)
ORDER BY
    session_year,
    session_month;
