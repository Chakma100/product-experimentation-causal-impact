
WITH monthly_feature_usage AS (

    SELECT
        DATE_TRUNC(usage_date, MONTH) AS usage_month,

        feature_name,

        COUNT(DISTINCT user_id) AS unique_users,

        SUM(usage_count) AS total_usage_count,

        ROUND(
            AVG(usage_count),
            2
        ) AS average_usage_per_record,

        ROUND(
            SUM(session_duration_minutes),
            2
        ) AS total_usage_minutes

    FROM
    `product-experimentation-nabin.product_staging.feature_usage_staging`

    GROUP BY
        usage_month,
        feature_name
),

feature_growth AS (

    SELECT
        usage_month,
        feature_name,
        unique_users,
        total_usage_count,
        average_usage_per_record,
        total_usage_minutes,

        LAG(total_usage_count) OVER (
            PARTITION BY feature_name
            ORDER BY usage_month
        ) AS previous_month_usage

    FROM monthly_feature_usage
)

SELECT
    usage_month,
    feature_name,
    unique_users,
    total_usage_count,
    average_usage_per_record,
    total_usage_minutes,
    previous_month_usage,

    total_usage_count - previous_month_usage
        AS usage_growth,

    ROUND(
        SAFE_DIVIDE(
            total_usage_count - previous_month_usage,
            previous_month_usage
        ) * 100,
        2
    ) AS mom_usage_growth_pct

FROM feature_growth

ORDER BY
    usage_month,
    total_usage_count DESC;
