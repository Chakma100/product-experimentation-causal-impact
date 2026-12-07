
CREATE OR REPLACE TABLE
`product-experimentation-nabin.product_staging.subscriptions_staging`
AS

SELECT
    TRIM(subscription_id) AS subscription_id,
    TRIM(user_id) AS user_id,
    TRIM(plan_type) AS plan_type,
    TRIM(subscription_status) AS subscription_status,
    start_date,
    end_date,
    CAST(monthly_price AS NUMERIC) AS monthly_price

FROM
    `product-experimentation-nabin.product_raw.subscriptions_raw`

WHERE
    subscription_id IS NOT NULL
    AND TRIM(subscription_id) != ''
    AND user_id IS NOT NULL
    AND TRIM(user_id) != ''
    AND monthly_price >= 0

QUALIFY
    ROW_NUMBER() OVER (
        PARTITION BY subscription_id
        ORDER BY start_date
    ) = 1;
