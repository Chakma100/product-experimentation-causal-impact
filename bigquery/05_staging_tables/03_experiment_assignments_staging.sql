
CREATE OR REPLACE TABLE
`product-experimentation-nabin.product_staging.experiment_assignments_staging`
AS

SELECT
    TRIM(experiment_id) AS experiment_id,
    TRIM(user_id) AS user_id,
    TRIM(experiment_group) AS experiment_group,
    assignment_timestamp,
    is_eligible

FROM
    `product-experimentation-nabin.product_raw.experiment_assignments_raw`

WHERE
    experiment_id = 'EXP001'
    AND user_id IS NOT NULL
    AND TRIM(user_id) != ''
    AND experiment_group IN ('Control', 'Treatment')
    AND is_eligible IS NOT NULL

QUALIFY
    ROW_NUMBER() OVER (
        PARTITION BY experiment_id, user_id
        ORDER BY assignment_timestamp
    ) = 1;
