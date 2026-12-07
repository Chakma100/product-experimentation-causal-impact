
-- Model: stg_product_events
-- Description: Cleaned and standardized product interaction events.

WITH source AS (

    SELECT *
    FROM {{ source('product_raw', 'product_events_raw') }}

),

renamed AS (

    SELECT
        TRIM(event_id) AS event_id,
        TRIM(user_id) AS user_id,
        TRIM(event_name) AS event_name,
        event_timestamp,
        TRIM(platform) AS platform

    FROM source

)

SELECT *
FROM renamed
WHERE event_id IS NOT NULL
  AND user_id IS NOT NULL
