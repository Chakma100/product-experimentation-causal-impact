
SELECT
    user_id,

    total_sessions,

    total_session_minutes,

    avg_session_duration,

    total_events,

    active_days,

    CASE
        WHEN total_sessions >= 10
            THEN 'High Engagement'

        WHEN total_sessions >= 5
            THEN 'Medium Engagement'

        ELSE 'Low Engagement'
    END AS engagement_segment

FROM
`product-experimentation-nabin.product_analytics.product_engagement`

WHERE total_sessions >= 10

ORDER BY
    total_sessions DESC,
    total_session_minutes DESC;
