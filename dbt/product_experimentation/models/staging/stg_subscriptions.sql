-- Model: stg_subscriptions
-- Description: Cleaned subscription records.

WITH source AS (

    SELECT *
    FROM {{ source('product_raw', 'subscriptions_raw') }}

),

renamed AS (

    SELECT
        TRIM(subscription_id) AS subscription_id,
        TRIM(user_id) AS user_id,
        TRIM(plan_type) AS plan_type,
        TRIM(subscription_status) AS subscription_status,
        start_date,
        end_date,
        monthly_price

    FROM source

)

SELECT *
FROM renamed
WHERE subscription_id IS NOT NULL
  AND user_id IS NOT NULL