-- Model: int_user_activity
-- Description: User-level activity summary.

WITH users AS (

    SELECT *
    FROM {{ ref('stg_users') }}

),

events AS (

    SELECT
        user_id,
        COUNT(*) AS total_events,
        COUNT(DISTINCT event_name) AS unique_event_types,
        MAX(event_timestamp) AS last_event_timestamp
    FROM {{ ref('stg_product_events') }}
    GROUP BY user_id

),

sessions AS (

    SELECT
        user_id,
        COUNT(*) AS total_sessions,
        SUM(session_duration_minutes) AS total_session_minutes,
        AVG(session_duration_minutes) AS avg_session_duration
    FROM {{ ref('stg_sessions') }}
    GROUP BY user_id

)

SELECT
    u.user_id,
    u.signup_date,
    u.country,
    u.acquisition_channel,
    u.device_type,
    u.company_size,
    u.industry,

    COALESCE(e.total_events, 0) AS total_events,
    COALESCE(e.unique_event_types, 0) AS unique_event_types,
    e.last_event_timestamp,

    COALESCE(s.total_sessions, 0) AS total_sessions,
    COALESCE(s.total_session_minutes, 0) AS total_session_minutes,
    s.avg_session_duration

FROM users u

LEFT JOIN events e
    ON u.user_id = e.user_id

LEFT JOIN sessions s
    ON u.user_id = s.user_id