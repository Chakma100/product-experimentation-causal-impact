-- Model: int_feature_adoption
-- Description: Summarizes feature usage by user.

WITH feature_usage AS (

    SELECT *
    FROM {{ ref('stg_feature_usage') }}

),

user_features AS (

    SELECT
        user_id,
        feature_name,

        COUNT(*) AS usage_records,
        SUM(usage_count) AS total_usage_count,

        SUM(session_duration_minutes) AS total_session_minutes,

        MIN(usage_date) AS first_usage_date,
        MAX(usage_date) AS last_usage_date

    FROM feature_usage

    GROUP BY
        user_id,
        feature_name

)

SELECT
    user_id,
    feature_name,
    usage_records,
    total_usage_count,
    total_session_minutes,
    first_usage_date,
    last_usage_date

FROM user_features