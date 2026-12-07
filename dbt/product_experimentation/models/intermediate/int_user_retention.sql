-- Model: int_user_retention
-- Description: User-level Day 7 and Day 30 retention analysis.

WITH experiment_users AS (

    SELECT *
    FROM {{ ref('int_experiment_users') }}

)

SELECT
    experiment_id,
    user_id,
    experiment_group,
    assignment_timestamp,
    outcome_date,
    outcome_window_complete,

    is_eligible,
    retained_d7,
    retained_d30,

    CASE
        WHEN outcome_window_complete = TRUE
        THEN retained_d7
        ELSE NULL
    END AS valid_retained_d7,

    CASE
        WHEN outcome_window_complete = TRUE
        THEN retained_d30
        ELSE NULL
    END AS valid_retained_d30

FROM experiment_users