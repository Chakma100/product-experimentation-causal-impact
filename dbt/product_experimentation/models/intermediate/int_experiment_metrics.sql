-- Model: int_experiment_metrics
-- Description: Calculates experiment-level performance metrics by group.

WITH experiment_data AS (

    SELECT *
    FROM {{ ref('int_experiment_users') }}

)

SELECT
    experiment_id,
    experiment_group,

    COUNT(DISTINCT user_id) AS total_users,

    COUNTIF(is_eligible = TRUE) AS eligible_users,

    COUNTIF(is_activated_7d = TRUE) AS activated_users,

    COUNTIF(onboarding_completed = TRUE) AS onboarding_completed_users,

    COUNTIF(feature_adopted_7d = TRUE) AS feature_adopted_users,

    COUNTIF(engaged_7d = TRUE) AS engaged_users,

    COUNTIF(retained_d7 = TRUE) AS retained_d7_users,

    COUNTIF(retained_d30 = TRUE) AS retained_d30_users,

    SAFE_DIVIDE(
        COUNTIF(is_activated_7d = TRUE),
        COUNTIF(is_eligible = TRUE)
    ) AS activation_rate,

    SAFE_DIVIDE(
        COUNTIF(feature_adopted_7d = TRUE),
        COUNTIF(is_eligible = TRUE)
    ) AS feature_adoption_rate,

    SAFE_DIVIDE(
        COUNTIF(retained_d7 = TRUE),
        COUNTIF(is_eligible = TRUE)
    ) AS d7_retention_rate,

    SAFE_DIVIDE(
        COUNTIF(retained_d30 = TRUE),
        COUNTIF(is_eligible = TRUE)
    ) AS d30_retention_rate

FROM experiment_data

GROUP BY
    experiment_id,
    experiment_group