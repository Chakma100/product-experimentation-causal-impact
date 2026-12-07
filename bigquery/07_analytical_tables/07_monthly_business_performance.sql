
CREATE OR REPLACE TABLE
`product-experimentation-nabin.product_analytics.monthly_business_performance`
AS

SELECT
    DATE_TRUNC(signup_date, MONTH) AS signup_month,

    COUNT(DISTINCT user_id) AS total_new_users,

    COUNT(DISTINCT country) AS total_countries,

    COUNT(DISTINCT acquisition_channel) AS total_acquisition_channels,

    COUNT(DISTINCT device_type) AS total_device_types

FROM
`product-experimentation-nabin.product_staging.users_staging`

GROUP BY signup_month

ORDER BY signup_month;
