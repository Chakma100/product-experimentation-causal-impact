-- Model: mart_activation_metrics
-- Description: Analyzes user activation and onboarding performance.

WITH experiment_users AS (

    SELECT *
    FROM {{ ref('int_experiment_users') }}

)

SELECT
    experiment_id,
    experiment_group,

    COUNT(DISTINCT user_id) AS total_users,

    COUNTIF(is_eligible = TRUE) AS eligible_users,

    COUNTIF(is_activated_7d = TRUE) AS activated_users,

    COUNTIF(onboarding_completed = TRUE)
        AS onboarding_completed_users,

    SAFE_DIVIDE(
        COUNTIF(is_activated_7d = TRUE),
        COUNTIF(is_eligible = TRUE)
    ) AS activation_rate,

    SAFE_DIVIDE(
        COUNTIF(onboarding_completed = TRUE),
        COUNTIF(is_eligible = TRUE)
    ) AS onboarding_completion_rate,

    SAFE_DIVIDE(
        COUNTIF(
            is_activated_7d = TRUE
            AND onboarding_completed = TRUE
        ),
        COUNTIF(is_eligible = TRUE)
    ) AS activation_and_onboarding_rate,

    CURRENT_TIMESTAMP() AS updated_at

FROM experiment_users

GROUP BY
    experiment_id,
    experiment_group