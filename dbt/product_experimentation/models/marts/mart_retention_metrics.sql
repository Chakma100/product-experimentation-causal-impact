-- Model: mart_retention_metrics
-- Description: Analyzes Day 7 and Day 30 user retention.

WITH retention_data AS (

    SELECT *
    FROM {{ ref('int_user_retention') }}

)

SELECT
    experiment_id,
    experiment_group,

    COUNT(DISTINCT user_id) AS total_users,

    COUNTIF(is_eligible = TRUE) AS eligible_users,

    COUNTIF(valid_retained_d7 = TRUE) AS retained_d7_users,

    COUNTIF(valid_retained_d30 = TRUE) AS retained_d30_users,

    SAFE_DIVIDE(
        COUNTIF(valid_retained_d7 = TRUE),
        COUNTIF(is_eligible = TRUE)
    ) AS d7_retention_rate,

    SAFE_DIVIDE(
        COUNTIF(valid_retained_d30 = TRUE),
        COUNTIF(is_eligible = TRUE)
    ) AS d30_retention_rate,

    CURRENT_TIMESTAMP() AS updated_at

FROM retention_data

GROUP BY
    experiment_id,
    experiment_group