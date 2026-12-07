-- Model: int_experiment_users
-- Description: Combines experiment assignments with user profiles and outcomes.

WITH assignments AS (

    SELECT *
    FROM {{ ref('stg_experiment_assignments') }}

),

users AS (

    SELECT *
    FROM {{ ref('stg_users') }}

),

outcomes AS (

    SELECT *
    FROM {{ ref('stg_experiment_outcomes') }}

)

SELECT
    a.experiment_id,
    a.user_id,
    a.experiment_group,
    a.assignment_timestamp,
    a.is_eligible,

    u.signup_date,
    u.country,
    u.acquisition_channel,
    u.device_type,
    u.company_size,
    u.industry,

    o.is_activated_7d,
    o.onboarding_completed,
    o.feature_adopted_7d,
    o.engaged_7d,
    o.retained_d7,
    o.retained_d30,
    o.outcome_date,
    o.outcome_window_complete

FROM assignments a

LEFT JOIN users u
    ON a.user_id = u.user_id

LEFT JOIN outcomes o
    ON a.experiment_id = o.experiment_id
    AND a.user_id = o.user_id