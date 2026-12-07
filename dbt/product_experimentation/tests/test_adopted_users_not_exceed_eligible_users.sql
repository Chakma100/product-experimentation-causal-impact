-- Test: Adopted users must not exceed eligible users.
-- Expected result: 0 rows.

SELECT *
FROM {{ ref('int_experiment_metrics') }}

WHERE
    activated_users > eligible_users
    OR onboarding_completed_users > eligible_users
    OR feature_adopted_users > eligible_users
    OR engaged_users > eligible_users
    OR retained_d7_users > eligible_users
    OR retained_d30_users > eligible_users