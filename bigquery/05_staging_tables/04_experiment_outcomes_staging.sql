
CREATE OR REPLACE TABLE
`product-experimentation-nabin.product_staging.experiment_outcomes_staging`
AS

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

FROM
    `product-experimentation-nabin.product_raw.experiment_outcomes_raw`

WHERE
    experiment_id = 'EXP001'
    AND user_id IS NOT NULL
    AND TRIM(user_id) != ''
    AND experiment_group IN ('Control', 'Treatment')
    AND outcome_window_complete = TRUE

QUALIFY
    ROW_NUMBER() OVER (
        PARTITION BY experiment_id, user_id
        ORDER BY outcome_date DESC
    ) = 1;
