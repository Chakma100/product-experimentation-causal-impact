
CREATE OR REPLACE TABLE
`product-experimentation-nabin.product_analytics.user_analytics`
AS

SELECT
    user_id,
    signup_date,
    country,
    acquisition_channel,
    device_type,
    company_size,
    industry,

    EXTRACT(YEAR FROM signup_date) AS signup_year,
    EXTRACT(MONTH FROM signup_date) AS signup_month

FROM
    `product-experimentation-nabin.product_staging.users_staging`;
