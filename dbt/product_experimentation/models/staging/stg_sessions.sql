-- Model: stg_sessions
-- Description: Cleaned user session records.

WITH source AS (

    SELECT *
    FROM {{ source('product_raw', 'sessions_raw') }}

),

renamed AS (

    SELECT
        TRIM(session_id) AS session_id,
        TRIM(user_id) AS user_id,
        session_start,
        session_end,
        session_duration_minutes,
        TRIM(platform) AS platform,
        events_count,
        session_date

    FROM source

)

SELECT *
FROM renamed
WHERE session_id IS NOT NULL
  AND user_id IS NOT NULL