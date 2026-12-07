-- Model: stg_feature_usage
-- Description: Cleaned feature usage records.

WITH source AS (

    SELECT *
    FROM {{ source('product_raw', 'feature_usage_raw') }}

),

renamed AS (

    SELECT
        TRIM(usage_id) AS usage_id,
        TRIM(user_id) AS user_id,
        TRIM(feature_name) AS feature_name,
        usage_date,
        usage_count,
        session_duration_minutes,
        TRIM(platform) AS platform

    FROM source

)

SELECT *
FROM renamed
WHERE usage_id IS NOT NULL
  AND user_id IS NOT NULL