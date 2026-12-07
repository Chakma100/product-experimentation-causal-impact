
WITH monthly_subscriptions AS (

    SELECT
        DATE_TRUNC(start_date, MONTH) AS subscription_month,

        COUNT(DISTINCT subscription_id) AS new_subscriptions,

        COUNT(DISTINCT CASE
            WHEN subscription_status = 'Active'
            THEN subscription_id
        END) AS active_subscriptions_started,

        COUNT(DISTINCT CASE
            WHEN subscription_status = 'Cancelled'
            THEN subscription_id
        END) AS cancelled_subscriptions_started,

        ROUND(AVG(monthly_price), 2) AS average_monthly_price

    FROM
    `product-experimentation-nabin.product_staging.subscriptions_staging`

    WHERE start_date IS NOT NULL

    GROUP BY
        subscription_month
),

subscription_growth AS (

    SELECT
        subscription_month,
        new_subscriptions,
        active_subscriptions_started,
        cancelled_subscriptions_started,
        average_monthly_price,

        LAG(new_subscriptions) OVER (
            ORDER BY subscription_month
        ) AS previous_month_subscriptions

    FROM monthly_subscriptions
)

SELECT
    subscription_month,
    new_subscriptions,
    active_subscriptions_started,
    cancelled_subscriptions_started,
    average_monthly_price,
    previous_month_subscriptions,

    new_subscriptions - previous_month_subscriptions
        AS subscription_growth,

    ROUND(
        SAFE_DIVIDE(
            new_subscriptions - previous_month_subscriptions,
            previous_month_subscriptions
        ) * 100,
        2
    ) AS mom_growth_percentage

FROM subscription_growth

ORDER BY subscription_month;
