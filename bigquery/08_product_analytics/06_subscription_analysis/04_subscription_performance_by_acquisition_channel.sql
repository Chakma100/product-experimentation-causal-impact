
SELECT

    u.acquisition_channel,

    COUNT(DISTINCT s.subscription_id) AS total_subscriptions,

    COUNT(DISTINCT CASE
        WHEN s.subscription_status = 'Active'
        THEN s.subscription_id
    END) AS active_subscriptions,

    COUNT(DISTINCT CASE
        WHEN s.subscription_status = 'Cancelled'
        THEN s.subscription_id
    END) AS cancelled_subscriptions,

    COUNT(DISTINCT CASE
        WHEN s.subscription_status = 'Expired'
        THEN s.subscription_id
    END) AS expired_subscriptions,

    ROUND(
        SAFE_DIVIDE(
            COUNT(DISTINCT CASE
                WHEN s.subscription_status = 'Active'
                THEN s.subscription_id
            END),
            COUNT(DISTINCT s.subscription_id)
        ) * 100,
        2
    ) AS active_subscription_rate_pct,

    ROUND(
        AVG(s.monthly_price),
        2
    ) AS average_monthly_price

FROM
`product-experimentation-nabin.product_staging.subscriptions_staging` s

INNER JOIN
`product-experimentation-nabin.product_staging.users_staging` u

ON s.user_id = u.user_id

GROUP BY
    u.acquisition_channel

ORDER BY
    total_subscriptions DESC;
