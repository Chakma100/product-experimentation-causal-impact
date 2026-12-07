
SELECT
    u.acquisition_channel,

    COUNT(DISTINCT e.user_id) AS total_users,

    SUM(e.total_sessions) AS total_sessions,

    ROUND(
        SAFE_DIVIDE(
            SUM(e.total_sessions),
            COUNT(DISTINCT e.user_id)
        ), 2
    ) AS avg_sessions_per_user,

    SUM(e.total_session_minutes) AS total_session_minutes,

    ROUND(
        AVG(e.avg_session_duration), 2
    ) AS avg_session_duration_minutes,

    SUM(e.total_events) AS total_events,

    ROUND(
        AVG(e.active_days), 2
    ) AS avg_active_days

FROM
`product-experimentation-nabin.product_analytics.product_engagement` AS e

INNER JOIN
`product-experimentation-nabin.product_analytics.user_analytics` AS u

ON e.user_id = u.user_id

GROUP BY
    u.acquisition_channel

ORDER BY
    avg_sessions_per_user DESC;
