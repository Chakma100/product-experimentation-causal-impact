-- Model: stg_experiment_outcomes
-- Description: Cleaned experiment outcome records.

WITH source AS (

    SELECT *
    FROM {{ source('product_raw', 'experiment_outcomes_raw') }}

),

renamed AS (

    SELECT
        TRIM(experiment_id) AS experiment_id,
        TRIM(user_id) AS user_id,
        TRIM(experiment_group) AS experiment_group,
        is_activated_7d,
        onboarding_completed,
        feature_adopted_7d,
        engaged_7d,
        retained_d7,
        retained_d30,
        outcome_date,
        outcome_window_complete

    FROM source

)

SELECT *
FROM renamed
WHERE experiment_id IS NOT NULL
  AND user_id IS NOT NULL