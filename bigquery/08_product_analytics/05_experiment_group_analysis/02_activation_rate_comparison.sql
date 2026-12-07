
SELECT

    experiment_group,

    COUNT(DISTINCT user_id) AS total_users,

    COUNT(DISTINCT CASE
        WHEN is_activated_7d = TRUE
        THEN user_id
    END) AS activated_users,

    COUNT(DISTINCT CASE
        WHEN is_activated_7d = FALSE
        THEN user_id
    END) AS not_activated_users,

    ROUND(
        SAFE_DIVIDE(
            COUNT(DISTINCT CASE
                WHEN is_activated_7d = TRUE
                THEN user_id
            END),
            COUNT(DISTINCT user_id)
        ) * 100,
        2
    ) AS activation_rate_pct

FROM
`product-experimentation-nabin.product_staging.experiment_outcomes_staging`

GROUP BY
    experiment_group

ORDER BY
    experiment_group;
