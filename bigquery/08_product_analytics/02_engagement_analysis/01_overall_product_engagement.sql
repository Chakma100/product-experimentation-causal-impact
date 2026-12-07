
SELECT

    COUNT(DISTINCT user_id) AS total_users,

    SUM(total_sessions) AS total_sessions,

    ROUND(
        SAFE_DIVIDE(
            SUM(total_sessions),
            COUNT(DISTINCT user_id)
        ), 2
    ) AS avg_sessions_per_user,

    SUM(total_session_minutes) AS total_session_minutes,

    ROUND(
        AVG(avg_session_duration), 2
    ) AS avg_session_duration_minutes,

    SUM(total_events) AS total_events,

    ROUND(
        AVG(active_days), 2
    ) AS avg_active_days

FROM
`product-experimentation-nabin.product_analytics.product_engagement`;
