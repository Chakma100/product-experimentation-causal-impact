
CREATE OR REPLACE TABLE
`product-experimentation-nabin.product_analytics.monthly_business_performance`
AS

SELECT
    DATE_TRUNC(signup_date, MONTH) AS signup_month,

    COUNT(DISTINCT user_id) AS new_users,

    COUNT(DISTINCT country) AS countries,

    COUNT(DISTINCT acquisition_channel) AS acquisition_channels,

    COUNT(DISTINCT device_type) AS device_types

FROM
    `product-experimentation-nabin.product_staging.users_staging`

GROUP BY
    signup_month
ORDER BY
    signup_month;
