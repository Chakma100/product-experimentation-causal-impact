
SELECT
    u.industry,

    f.feature_name,

    COUNT(DISTINCT f.user_id) AS total_users,

    SUM(f.usage_count) AS total_usage,

    ROUND(
        AVG(f.usage_count), 2
    ) AS avg_usage_per_record,

    SUM(f.session_duration_minutes) AS total_usage_minutes

FROM
`product-experimentation-nabin.product_staging.feature_usage_staging` AS f

INNER JOIN
`product-experimentation-nabin.product_analytics.user_analytics` AS u

ON f.user_id = u.user_id

GROUP BY
    u.industry,
    f.feature_name

ORDER BY
    u.industry,
    total_usage DESC;
