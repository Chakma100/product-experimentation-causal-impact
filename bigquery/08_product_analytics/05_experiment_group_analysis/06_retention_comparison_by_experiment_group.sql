
SELECT

    experiment_group,

    COUNT(DISTINCT user_id) AS total_users,

    -- D7 Retention
    COUNT(DISTINCT CASE
        WHEN retained_d7 = TRUE
        THEN user_id
    END) AS d7_retained_users,

    ROUND(
        SAFE_DIVIDE(
            COUNT(DISTINCT CASE
                WHEN retained_d7 = TRUE
                THEN user_id
            END),
            COUNT(DISTINCT user_id)
        ) * 100,
        2
    ) AS d7_retention_rate_pct,

    -- D30 Retention
    COUNT(DISTINCT CASE
        WHEN retained_d30 = TRUE
        THEN user_id
    END) AS d30_retained_users,

    ROUND(
        SAFE_DIVIDE(
            COUNT(DISTINCT CASE
                WHEN retained_d30 = TRUE
                THEN user_id
            END),
            COUNT(DISTINCT user_id)
        ) * 100,
        2
    ) AS d30_retention_rate_pct

FROM
`product-experimentation-nabin.product_staging.experiment_outcomes_staging`

GROUP BY
    experiment_group

ORDER BY
    experiment_group;
