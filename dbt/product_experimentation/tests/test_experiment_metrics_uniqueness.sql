-- Test: Each experiment should have one row per experiment group.
-- Expected result: 0 rows.

SELECT
    experiment_id,
    experiment_group,
    COUNT(*) AS record_count

FROM {{ ref('int_experiment_metrics') }}

GROUP BY
    experiment_id,
    experiment_group

HAVING COUNT(*) > 1