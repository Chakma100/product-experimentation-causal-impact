
CREATE OR REPLACE TABLE
`product-experimentation-nabin.product_staging.users_staging`
AS

SELECT
    TRIM(user_id) AS user_id,
    signup_date,
    TRIM(country) AS country,
    TRIM(acquisition_channel) AS acquisition_channel,
    TRIM(device_type) AS device_type,
    TRIM(company_size) AS company_size,
    TRIM(industry) AS industry

FROM
    `product-experimentation-nabin.product_raw.users_raw`

WHERE
    user_id IS NOT NULL
    AND TRIM(user_id) != ''

QUALIFY
    ROW_NUMBER() OVER (
        PARTITION BY user_id
        ORDER BY signup_date
    ) = 1;
