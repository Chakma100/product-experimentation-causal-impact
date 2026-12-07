
SELECT

    plan_type,

    COUNT(DISTINCT subscription_id) AS total_subscriptions,

    COUNTIF(subscription_status = 'Active')
        AS active_subscriptions,

    COUNTIF(subscription_status = 'Cancelled')
        AS cancelled_subscriptions,

    COUNTIF(subscription_status = 'Expired')
        AS expired_subscriptions,

    ROUND(
        SAFE_DIVIDE(
            COUNTIF(subscription_status = 'Active'),
            COUNT(DISTINCT subscription_id)
        ) * 100,
        2
    ) AS active_subscription_rate_pct,

    ROUND(
        AVG(monthly_price),
        2
    ) AS average_monthly_price,

    ROUND(
        SUM(monthly_price),
        2
    ) AS total_listed_monthly_value

FROM
`product-experimentation-nabin.product_staging.subscriptions_staging`

GROUP BY
    plan_type

ORDER BY
    total_subscriptions DESC;
