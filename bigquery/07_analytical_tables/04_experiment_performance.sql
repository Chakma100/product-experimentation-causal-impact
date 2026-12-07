
CREATE OR REPLACE TABLE
`product-experimentation-nabin.product_analytics.experiment_performance`
AS

SELECT
    experiment_id,
    experiment_group,

    COUNT(DISTINCT user_id) AS total_users,

    COUNTIF(is_activated_7d = TRUE) AS activated_users,

    SAFE_DIVIDE(
        COUNTIF(is_activated_7d = TRUE),
        COUNT(DISTINCT user_id)
    ) AS activation_rate,

    COUNTIF(onboarding_completed = TRUE) AS onboarding_completed_users,

    SAFE_DIVIDE(
        COUNTIF(onboarding_completed = TRUE),
        COUNT(DISTINCT user_id)
    ) AS onboarding_completion_rate,

    COUNTIF(feature_adopted_7d = TRUE) AS feature_adopted_users,

    SAFE_DIVIDE(
        COUNTIF(feature_adopted_7d = TRUE),
        COUNT(DISTINCT user_id)
    ) AS feature_adoption_rate,

    COUNTIF(engaged_7d = TRUE) AS engaged_users,

    SAFE_DIVIDE(
        COUNTIF(engaged_7d = TRUE),
        COUNT(DISTINCT user_id)
    ) AS engagement_rate

FROM
`product-experimentation-nabin.product_staging.experiment_outcomes_staging`

GROUP BY
    experiment_id,
    experiment_group;
