
SELECT

    u.acquisition_channel,

    COUNT(DISTINCT o.user_id) AS total_users,

    COUNT(DISTINCT CASE
        WHEN o.retained_d7 = TRUE
        THEN o.user_id
    END) AS d7_retained_users,

    ROUND(
        SAFE_DIVIDE(
            COUNT(DISTINCT CASE
                WHEN o.retained_d7 = TRUE
                THEN o.user_id
            END),
            COUNT(DISTINCT o.user_id)
        ) * 100,
        2
    ) AS d7_retention_rate,

    COUNT(DISTINCT CASE
        WHEN o.retained_d30 = TRUE
        THEN o.user_id
    END) AS d30_retained_users,

    ROUND(
        SAFE_DIVIDE(
            COUNT(DISTINCT CASE
                WHEN o.retained_d30 = TRUE
                THEN o.user_id
            END),
            COUNT(DISTINCT o.user_id)
        ) * 100,
        2
    ) AS d30_retention_rate

FROM
`product-experimentation-nabin.product_staging.experiment_outcomes_staging` o

INNER JOIN
`product-experimentation-nabin.product_staging.users_staging` u
ON o.user_id = u.user_id

GROUP BY
    u.acquisition_channel

ORDER BY
    d30_retention_rate DESC;
