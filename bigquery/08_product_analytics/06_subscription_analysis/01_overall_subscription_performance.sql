
SELECT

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
        SAFE_DIVIDE(
            COUNTIF(subscription_status = 'Cancelled'),
            COUNT(DISTINCT subscription_id)
        ) * 100,
        2
    ) AS cancelled_subscription_rate_pct,

    ROUND(
        SUM(monthly_price),
        2
    ) AS total_monthly_subscription_value,

    ROUND(
        AVG(monthly_price),
        2
    ) AS average_monthly_subscription_price

FROM
`product-experimentation-nabin.product_staging.subscriptions_staging`;
