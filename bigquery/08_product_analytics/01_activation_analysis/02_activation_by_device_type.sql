
SELECT
    u.device_type,

    COUNT(DISTINCT u.user_id) AS total_users,

    COUNT(DISTINCT CASE
        WHEN o.is_activated_7d = TRUE
        THEN u.user_id
    END) AS activated_users,

    SAFE_DIVIDE(
        COUNT(DISTINCT CASE
            WHEN o.is_activated_7d = TRUE
            THEN u.user_id
        END),
        COUNT(DISTINCT u.user_id)
    ) AS activation_rate

FROM
`product-experimentation-nabin.product_analytics.user_analytics` AS u

INNER JOIN
`product-experimentation-nabin.product_staging.experiment_outcomes_staging` AS o

ON u.user_id = o.user_id

GROUP BY
    u.device_type

ORDER BY
    activation_rate DESC;
