-- Model: mart_ab_test_results
-- Description: Compares Control and Treatment experiment performance.

WITH experiment_metrics AS (

    SELECT *
    FROM {{ ref('int_experiment_metrics') }}

),

control_group AS (

    SELECT *
    FROM experiment_metrics
    WHERE LOWER(experiment_group) = 'control'

),

treatment_group AS (

    SELECT *
    FROM experiment_metrics
    WHERE LOWER(experiment_group) = 'treatment'

)

SELECT
    t.experiment_id,

    c.total_users AS control_users,
    t.total_users AS treatment_users,

    c.activation_rate AS control_activation_rate,
    t.activation_rate AS treatment_activation_rate,

    t.activation_rate - c.activation_rate
        AS activation_absolute_lift,

    SAFE_DIVIDE(
        t.activation_rate - c.activation_rate,
        c.activation_rate
    ) AS activation_relative_lift,

    c.feature_adoption_rate AS control_feature_adoption_rate,
    t.feature_adoption_rate AS treatment_feature_adoption_rate,

    t.feature_adoption_rate - c.feature_adoption_rate
        AS feature_adoption_absolute_lift,

    c.d7_retention_rate AS control_d7_retention_rate,
    t.d7_retention_rate AS treatment_d7_retention_rate,

    t.d7_retention_rate - c.d7_retention_rate
        AS d7_retention_absolute_lift,

    c.d30_retention_rate AS control_d30_retention_rate,
    t.d30_retention_rate AS treatment_d30_retention_rate,

    t.d30_retention_rate - c.d30_retention_rate
        AS d30_retention_absolute_lift,

    CURRENT_TIMESTAMP() AS updated_at

FROM control_group c

INNER JOIN treatment_group t
    ON c.experiment_id = t.experiment_id