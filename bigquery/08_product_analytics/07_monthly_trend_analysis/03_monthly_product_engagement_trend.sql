
WITH monthly_engagement AS (

    SELECT
        DATE_TRUNC(session_date, MONTH) AS engagement_month,

        COUNT(DISTINCT session_id) AS total_sessions,

        COUNT(DISTINCT user_id) AS monthly_active_users,

        ROUND(
            SUM(session_duration_minutes),
            2
        ) AS total_engagement_minutes,

        ROUND(
            AVG(session_duration_minutes),
            2
        ) AS average_session_duration,

        ROUND(
            SAFE_DIVIDE(
                COUNT(DISTINCT session_id),
                COUNT(DISTINCT user_id)
            ),
            2
        ) AS average_sessions_per_user

    FROM
    `product-experimentation-nabin.product_staging.sessions_staging`

    GROUP BY
        engagement_month
),

engagement_growth AS (

    SELECT
        engagement_month,
        total_sessions,
        monthly_active_users,
        total_engagement_minutes,
        average_session_duration,
        average_sessions_per_user,

        LAG(monthly_active_users) OVER (
            ORDER BY engagement_month
        ) AS previous_month_active_users

    FROM monthly_engagement
)

SELECT
    engagement_month,
    total_sessions,
    monthly_active_users,
    total_engagement_minutes,
    average_session_duration,
    average_sessions_per_user,
    previous_month_active_users,

    monthly_active_users - previous_month_active_users
        AS active_user_growth,

    ROUND(
        SAFE_DIVIDE(
            monthly_active_users - previous_month_active_users,
            previous_month_active_users
        ) * 100,
        2
    ) AS mom_active_user_growth_pct

FROM engagement_growth

ORDER BY engagement_month;
