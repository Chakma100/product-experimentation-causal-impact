
CREATE OR REPLACE TABLE
`product-experimentation-nabin.product_analytics.experiment_group_summary`
AS

SELECT

    experiment_group,

    COUNT(DISTINCT user_id) AS total_users,

    -- Activation
    COUNT(DISTINCT CASE
        WHEN is_activated_7d = TRUE
        THEN user_id
    END) AS activated_users,

    ROUND(
        SAFE_DIVIDE(
            COUNT(DISTINCT CASE
                WHEN is_activated_7d = TRUE
                THEN user_id
            END),
            COUNT(DISTINCT user_id)
        ) * 100, 2
    ) AS activation_rate_pct,

    -- Onboarding completion
    ROUND(
        SAFE_DIVIDE(
            COUNT(DISTINCT CASE
                WHEN onboarding_completed = TRUE
                THEN user_id
            END),
            COUNT(DISTINCT user_id)
        ) * 100, 2
    ) AS onboarding_completion_rate_pct,

    -- Feature adoption
    ROUND(
        SAFE_DIVIDE(
            COUNT(DISTINCT CASE
                WHEN feature_adopted_7d = TRUE
                THEN user_id
            END),
            COUNT(DISTINCT user_id)
        ) * 100, 2
    ) AS feature_adoption_rate_pct,

    -- Engagement
    ROUND(
        SAFE_DIVIDE(
            COUNT(DISTINCT CASE
                WHEN engaged_7d = TRUE
                THEN user_id
            END),
            COUNT(DISTINCT user_id)
        ) * 100, 2
    ) AS engagement_rate_pct,

    -- D7 retention
    ROUND(
        SAFE_DIVIDE(
            COUNT(DISTINCT CASE
                WHEN retained_d7 = TRUE
                THEN user_id
            END),
            COUNT(DISTINCT user_id)
        ) * 100, 2
    ) AS d7_retention_rate_pct,

    -- D30 retention
    ROUND(
        SAFE_DIVIDE(
            COUNT(DISTINCT CASE
                WHEN retained_d30 = TRUE
                THEN user_id
            END),
            COUNT(DISTINCT user_id)
        ) * 100, 2
    ) AS d30_retention_rate_pct

FROM
`product-experimentation-nabin.product_staging.experiment_outcomes_staging`

GROUP BY
    experiment_group;
