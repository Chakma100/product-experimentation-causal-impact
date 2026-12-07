
SELECT

    COUNT(DISTINCT user_id) AS total_users,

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
        ) * 100, 2
    ) AS d7_retention_rate,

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
        ) * 100, 2
    ) AS d30_retention_rate,

    ROUND(
        (
            SAFE_DIVIDE(
                COUNT(DISTINCT CASE
                    WHEN retained_d7 = TRUE
                    THEN user_id
                END),
                COUNT(DISTINCT user_id)
            )
            -
            SAFE_DIVIDE(
                COUNT(DISTINCT CASE
                    WHEN retained_d30 = TRUE
                    THEN user_id
                END),
                COUNT(DISTINCT user_id)
            )
        ) * 100, 2
    ) AS d7_d30_retention_gap_percentage_points

FROM
`product-experimentation-nabin.product_staging.experiment_outcomes_staging`;
