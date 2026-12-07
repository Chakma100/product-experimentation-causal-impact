
-- Model: stg_users
-- Description: Cleaned and standardized user profile data.

WITH source AS (

    SELECT *
    FROM {{ source('product_raw', 'users_raw') }}

),

renamed AS (

    SELECT
        TRIM(user_id) AS user_id,
        signup_date,
        TRIM(country) AS country,
        TRIM(acquisition_channel) AS acquisition_channel,
        TRIM(device_type) AS device_type,
        TRIM(company_size) AS company_size,
        TRIM(industry) AS industry

    FROM source

)

SELECT *
FROM renamed
WHERE user_id IS NOT NULL
