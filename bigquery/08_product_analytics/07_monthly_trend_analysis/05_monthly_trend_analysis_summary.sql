
CREATE OR REPLACE TABLE
`product-experimentation-nabin.product_analytics.monthly_trend_summary`
AS

WITH monthly_signups AS (

    SELECT
        DATE_TRUNC(signup_date, MONTH) AS report_month,
        COUNT(DISTINCT user_id) AS new_users

    FROM
    `product-experimentation-nabin.product_staging.users_staging`

    GROUP BY report_month
),

monthly_subscriptions AS (

    SELECT
        DATE_TRUNC(start_date, MONTH) AS report_month,

        COUNT(DISTINCT subscription_id) AS new_subscriptions,

        COUNT(DISTINCT CASE
            WHEN subscription_status = 'Active'
            THEN subscription_id
        END) AS active_subscriptions_started,

        COUNT(DISTINCT CASE
            WHEN subscription_status = 'Cancelled'
            THEN subscription_id
        END) AS cancelled_subscriptions_started

    FROM
    `product-experimentation-nabin.product_staging.subscriptions_staging`

    WHERE start_date IS NOT NULL

    GROUP BY report_month
),

monthly_engagement AS (

    SELECT
        DATE_TRUNC(session_date, MONTH) AS report_month,

        COUNT(DISTINCT session_id) AS total_sessions,

        COUNT(DISTINCT user_id) AS monthly_active_users,

        ROUND(
            SUM(session_duration_minutes),
            2
        ) AS total_engagement_minutes

    FROM
    `product-experimentation-nabin.product_staging.sessions_staging`

    GROUP BY report_month
),

monthly_features AS (

    SELECT
        DATE_TRUNC(usage_date, MONTH) AS report_month,

        COUNT(DISTINCT user_id) AS feature_users,

        SUM(usage_count) AS total_feature_usage,

        ROUND(
            SUM(session_duration_minutes),
            2
        ) AS total_feature_usage_minutes

    FROM
    `product-experimentation-nabin.product_staging.feature_usage_staging`

    GROUP BY report_month
)

SELECT
    COALESCE(
        s.report_month,
        sub.report_month,
        e.report_month,
        f.report_month
    ) AS report_month,

    COALESCE(s.new_users, 0) AS new_users,

    COALESCE(sub.new_subscriptions, 0) AS new_subscriptions,

    COALESCE(sub.active_subscriptions_started, 0)
        AS active_subscriptions_started,

    COALESCE(sub.cancelled_subscriptions_started, 0)
        AS cancelled_subscriptions_started,

    COALESCE(e.total_sessions, 0) AS total_sessions,

    COALESCE(e.monthly_active_users, 0) AS monthly_active_users,

    COALESCE(e.total_engagement_minutes, 0)
        AS total_engagement_minutes,

    COALESCE(f.feature_users, 0) AS feature_users,

    COALESCE(f.total_feature_usage, 0) AS total_feature_usage,

    COALESCE(f.total_feature_usage_minutes, 0)
        AS total_feature_usage_minutes

FROM monthly_signups s

FULL OUTER JOIN monthly_subscriptions sub
    ON s.report_month = sub.report_month

FULL OUTER JOIN monthly_engagement e
    ON COALESCE(s.report_month, sub.report_month) = e.report_month

FULL OUTER JOIN monthly_features f
    ON COALESCE(
        s.report_month,
        sub.report_month,
        e.report_month
    ) = f.report_month

ORDER BY report_month;
