
SELECT

    plan_type,

    subscription_status,

    COUNT(DISTINCT subscription_id) AS total_subscriptions,

    ROUND(
        SAFE_DIVIDE(
            COUNT(DISTINCT subscription_id),
            SUM(COUNT(DISTINCT subscription_id)) OVER (
                PARTITION BY plan_type
            )
        ) * 100,
        2
    ) AS status_percentage_within_plan

FROM
`product-experimentation-nabin.product_staging.subscriptions_staging`

GROUP BY
    plan_type,
    subscription_status

ORDER BY
    plan_type,
    total_subscriptions DESC;
