
-- Product Engagement Summary

-- 1. Overall Product Engagement
SELECT
    (SELECT COUNT(*)
     FROM dbo.product_events_clean) AS total_events,

    (SELECT COUNT(DISTINCT user_id)
     FROM dbo.product_events_clean) AS users_with_events,

    (SELECT COUNT(*)
     FROM dbo.sessions_clean) AS total_sessions,

    (SELECT COUNT(DISTINCT user_id)
     FROM dbo.sessions_clean) AS users_with_sessions,

    (SELECT COUNT(*)
     FROM dbo.feature_usage_clean) AS feature_usage_records,

    (SELECT COUNT(DISTINCT user_id)
     FROM dbo.feature_usage_clean) AS users_using_features;


-- 2. Engagement by User
WITH event_data AS (
    SELECT
        user_id,
        COUNT(*) AS total_events
    FROM dbo.product_events_clean
    GROUP BY user_id
),
session_data AS (
    SELECT
        user_id,
        COUNT(*) AS total_sessions,
        AVG(session_duration_minutes * 1.0)
            AS average_session_duration
    FROM dbo.sessions_clean
    GROUP BY user_id
),
feature_data AS (
    SELECT
        user_id,
        COUNT(DISTINCT feature_name) AS unique_features_used
    FROM dbo.feature_usage_clean
    GROUP BY user_id
)
SELECT
    u.user_id,
    COALESCE(e.total_events, 0) AS total_events,
    COALESCE(s.total_sessions, 0) AS total_sessions,
    CAST(
        s.average_session_duration AS DECIMAL(10,2)
    ) AS average_session_duration,
    COALESCE(f.unique_features_used, 0) AS unique_features_used
FROM dbo.users_clean u
LEFT JOIN event_data e
    ON u.user_id = e.user_id
LEFT JOIN session_data s
    ON u.user_id = s.user_id
LEFT JOIN feature_data f
    ON u.user_id = f.user_id
ORDER BY total_events DESC;


-- 3. Users with High Feature Diversity
SELECT
    user_id,
    COUNT(DISTINCT feature_name) AS unique_features_used,
    SUM(usage_count) AS total_feature_usage
FROM dbo.feature_usage_clean
GROUP BY user_id
HAVING COUNT(DISTINCT feature_name) >= 3
ORDER BY unique_features_used DESC, total_feature_usage DESC;


-- 4. Engagement by Platform
SELECT
    platform,
    COUNT(*) AS total_sessions,
    COUNT(DISTINCT user_id) AS unique_users,
    CAST(
        AVG(session_duration_minutes * 1.0)
        AS DECIMAL(10,2)
    ) AS average_session_duration
FROM dbo.sessions_clean
GROUP BY platform
ORDER BY total_sessions DESC;


-- 5. Top 10 Users by Product Events
SELECT TOP 10
    user_id,
    COUNT(*) AS total_events
FROM dbo.product_events_clean
GROUP BY user_id
ORDER BY total_events DESC;
