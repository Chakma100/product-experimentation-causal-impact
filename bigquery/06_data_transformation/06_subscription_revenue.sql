
CREATE OR REPLACE TABLE
`product-experimentation-nabin.product_analytics.subscription_revenue`
AS

SELECT
    plan_type,
    subscription_status,

    COUNT(*) AS total_subscriptions,

    SUM(monthly_price) AS total_monthly_price,

    AVG(monthly_price) AS avg_monthly_price

FROM
    `product-experimentation-nabin.product_staging.subscriptions_staging`

GROUP BY
    plan_type,
    subscription_status;
