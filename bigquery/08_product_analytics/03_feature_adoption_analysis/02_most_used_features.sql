
SELECT
    feature_name,

    COUNT(DISTINCT user_id) AS total_users,

    SUM(usage_count) AS total_usage,

    ROUND(
        AVG(usage_count), 2
    ) AS avg_usage_per_record,

    SUM(session_duration_minutes) AS total_usage_minutes,

    DENSE_RANK() OVER (
        ORDER BY SUM(usage_count) DESC
    ) AS feature_usage_rank

FROM
`product-experimentation-nabin.product_staging.feature_usage_staging`

GROUP BY
    feature_name

ORDER BY
    total_usage DESC;
