-- Model: mart_experiment_performance
-- Description: Business-ready experiment performance summary.

WITH experiment_metrics AS (

    SELECT *
    FROM {{ ref('int_experiment_metrics') }}

)

SELECT
    experiment_id,
    experiment_group,

    total_users,
    eligible_users,

    activated_users,
    onboarding_completed_users,
    feature_adopted_users,
    engaged_users,

    retained_d7_users,
    retained_d30_users,

    activation_rate,
    feature_adoption_rate,
    d7_retention_rate,
    d30_retention_rate,

    CURRENT_TIMESTAMP() AS updated_at

FROM experiment_metrics