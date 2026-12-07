-- Model: mart_feature_adoption
-- Description: Measures feature adoption within seven days of experiment assignment.

WITH experiment_users AS (

    SELECT
        experiment_id,
        user_id,
        experiment_group,
        assignment_timestamp,
        is_eligible
    FROM {{ ref('int_experiment_users') }}

),

feature_usage AS (

    SELECT
        user_id,
        feature_name,
        usage_date
    FROM {{ ref('stg_feature_usage') }}

),

eligible_users AS (

    SELECT
        experiment_id,
        experiment_group,
        COUNT(DISTINCT user_id) AS eligible_users
    FROM experiment_users
    WHERE is_eligible = TRUE
    GROUP BY
        experiment_id,
        experiment_group

),

adopted_users AS (

    SELECT DISTINCT
        eu.experiment_id,
        eu.experiment_group,
        eu.user_id,
        fu.feature_name

    FROM experiment_users eu

    INNER JOIN feature_usage fu
        ON eu.user_id = fu.user_id
        AND fu.usage_date >= DATE(eu.assignment_timestamp)
        AND fu.usage_date < DATE_ADD(
            DATE(eu.assignment_timestamp),
            INTERVAL 7 DAY
        )

    WHERE eu.is_eligible = TRUE

),

adoption_metrics AS (

    SELECT
        experiment_id,
        experiment_group,
        feature_name,
        COUNT(DISTINCT user_id) AS adopted_users

    FROM adopted_users

    GROUP BY
        experiment_id,
        experiment_group,
        feature_name

)

SELECT
    a.experiment_id,
    a.experiment_group,
    a.feature_name,
    e.eligible_users,
    a.adopted_users,

    SAFE_DIVIDE(
        a.adopted_users,
        e.eligible_users
    ) AS feature_adoption_rate,

    CURRENT_TIMESTAMP() AS updated_at

FROM adoption_metrics a

INNER JOIN eligible_users e
    ON a.experiment_id = e.experiment_id
    AND a.experiment_group = e.experiment_group