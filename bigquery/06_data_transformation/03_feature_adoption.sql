
CREATE OR REPLACE TABLE
`product-experimentation-nabin.product_analytics.feature_adoption`
AS

SELECT
    feature_name,

    COUNT(DISTINCT user_id) AS total_users,

    SUM(usage_count) AS total_usage,

    AVG(usage_count) AS avg_usage_per_record,

    SUM(session_duration_minutes) AS total_usage_minutes

FROM
    `product-experimentation-nabin.product_staging.feature_usage_staging`

GROUP BY
    feature_name;
