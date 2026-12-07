
CREATE OR REPLACE TABLE
`product-experimentation-nabin.product_analytics.product_engagement`
AS

SELECT
    user_id,

    COUNT(DISTINCT session_id) AS total_sessions,

    SUM(session_duration_minutes) AS total_session_minutes,

    AVG(session_duration_minutes) AS avg_session_duration,

    SUM(events_count) AS total_events,

    COUNT(DISTINCT session_date) AS active_days,

    MIN(session_date) AS first_active_date,

    MAX(session_date) AS last_active_date

FROM
    `product-experimentation-nabin.product_staging.sessions_staging`

GROUP BY
    user_id;
