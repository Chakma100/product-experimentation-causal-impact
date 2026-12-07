
CREATE OR REPLACE TABLE
`product-experimentation-nabin.product_analytics.subscription_summary`
AS

SELECT

    plan_type,

    COUNT(DISTINCT subscription_id) AS total_subscriptions,

    COUNT(DISTINCT CASE
        WHEN subscription_status = 'Active'
        THEN subscription_id
    END) AS active_subscriptions,

    COUNT(DISTINCT CASE
        WHEN subscription_status = 'Cancelled'
        THEN subscription_id
    END) AS cancelled_subscriptions,

    COUNT(DISTINCT CASE
        WHEN subscription_status = 'Expired'
        THEN subscription_id
    END) AS expired_subscriptions,

    ROUND(
        SAFE_DIVIDE(
            COUNT(DISTINCT CASE
                WHEN subscription_status = 'Active'
                THEN subscription_id
            END),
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
    plan_type;
