-- Test: All experiment rates must be between 0 and 1.
-- Expected result: 0 rows.

SELECT *
FROM {{ ref('int_experiment_metrics') }}

WHERE
    activation_rate < 0 OR activation_rate > 1
    OR feature_adoption_rate < 0 OR feature_adoption_rate > 1
    OR d7_retention_rate < 0 OR d7_retention_rate > 1
    OR d30_retention_rate < 0 OR d30_retention_rate > 1