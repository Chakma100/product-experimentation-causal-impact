
CREATE OR REPLACE TABLE
`product-experimentation-nabin.product_staging.feature_usage_staging`
AS

SELECT
    TRIM(usage_id) AS usage_id,
    TRIM(user_id) AS user_id,
    TRIM(feature_name) AS feature_name,
    usage_date,
    usage_count,
    session_duration_minutes,
    TRIM(platform) AS platform

FROM
    `product-experimentation-nabin.product_raw.feature_usage_raw`

WHERE
    usage_id IS NOT NULL
    AND TRIM(usage_id) != ''
    AND user_id IS NOT NULL
    AND TRIM(user_id) != ''
    AND usage_count > 0
    AND session_duration_minutes >= 0

QUALIFY
    ROW_NUMBER() OVER (
        PARTITION BY usage_id
        ORDER BY usage_date
    ) = 1;
