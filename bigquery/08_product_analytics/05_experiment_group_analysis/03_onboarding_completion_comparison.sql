
SELECT

    experiment_group,

    COUNT(DISTINCT user_id) AS total_users,

    COUNT(DISTINCT CASE
        WHEN onboarding_completed = TRUE
        THEN user_id
    END) AS completed_users,

    COUNT(DISTINCT CASE
        WHEN onboarding_completed = FALSE
        THEN user_id
    END) AS incomplete_users,

    ROUND(
        SAFE_DIVIDE(
            COUNT(DISTINCT CASE
                WHEN onboarding_completed = TRUE
                THEN user_id
            END),
            COUNT(DISTINCT user_id)
        ) * 100,
        2
    ) AS onboarding_completion_rate_pct

FROM
`product-experimentation-nabin.product_staging.experiment_outcomes_staging`

GROUP BY
    experiment_group

ORDER BY
    experiment_group;
