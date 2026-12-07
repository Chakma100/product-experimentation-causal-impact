-- Model: mart_user_engagement
-- Description: Analyzes user engagement and session activity.

WITH user_activity AS (

    SELECT *
    FROM {{ ref('int_user_activity') }}

),

experiment_users AS (

    SELECT
        experiment_id,
        user_id,
        experiment_group,
        is_eligible,
        engaged_7d
    FROM {{ ref('int_experiment_users') }}

)

SELECT
    eu.experiment_id,
    eu.experiment_group,

    COUNT(DISTINCT eu.user_id) AS eligible_users,

    COUNTIF(eu.engaged_7d = TRUE) AS engaged_users,

    SAFE_DIVIDE(
        COUNTIF(eu.engaged_7d = TRUE),
        COUNTIF(eu.is_eligible = TRUE)
    ) AS engagement_rate,

    AVG(ua.total_events) AS avg_events_per_user,

    AVG(ua.total_sessions) AS avg_sessions_per_user,

    AVG(ua.total_session_minutes) AS avg_session_minutes_per_user,

    AVG(ua.avg_session_duration) AS avg_session_duration_minutes,

    CURRENT_TIMESTAMP() AS updated_at

FROM experiment_users eu

LEFT JOIN user_activity ua
    ON eu.user_id = ua.user_id

WHERE eu.is_eligible = TRUE

GROUP BY
    eu.experiment_id,
    eu.experiment_group