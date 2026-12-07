-- Test: Activation absolute lift must equal treatment rate minus control rate.
-- Expected result: 0 rows.

SELECT *
FROM {{ ref('mart_ab_test_results') }}

WHERE ABS(
    activation_absolute_lift -
    (treatment_activation_rate - control_activation_rate)
) > 0.000001