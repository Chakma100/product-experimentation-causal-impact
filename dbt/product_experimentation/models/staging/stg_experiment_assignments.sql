-- Model: stg_experiment_assignments
-- Description: Cleaned experiment assignment records.

WITH source AS (

    SELECT *
    FROM {{ source('product_raw', 'experiment_assignments_raw') }}

),

renamed AS (

    SELECT
        TRIM(experiment_id) AS experiment_id,
        TRIM(user_id) AS user_id,
        TRIM(experiment_group) AS experiment_group,
        assignment_timestamp,
        is_eligible

    FROM source

)

SELECT *
FROM renamed
WHERE experiment_id IS NOT NULL
  AND user_id IS NOT NULL