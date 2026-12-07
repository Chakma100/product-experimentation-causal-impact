
-- Retention Analysis by Experiment Group

-- 1. D7 Retention by Experiment Group

SELECT
    experiment_group,
    COUNT(*) AS total_users,

    SUM(CASE
        WHEN retained_d7 = 1 THEN 1
        ELSE 0
    END) AS d7_retained_users,

    CAST(
        AVG(CAST(retained_d7 AS FLOAT)) * 100
        AS DECIMAL(5,2)
    ) AS d7_retention_percentage

FROM dbo.experiment_outcomes_clean
WHERE outcome_window_complete = 1
GROUP BY experiment_group
ORDER BY experiment_group;


-- 2. D30 Retention by Experiment Group

SELECT
    experiment_group,
    COUNT(*) AS total_users,

    SUM(CASE
        WHEN retained_d30 = 1 THEN 1
        ELSE 0
    END) AS d30_retained_users,

    CAST(
        AVG(CAST(retained_d30 AS FLOAT)) * 100
        AS DECIMAL(5,2)
    ) AS d30_retention_percentage

FROM dbo.experiment_outcomes_clean
WHERE outcome_window_complete = 1
GROUP BY experiment_group
ORDER BY experiment_group;


-- 3. D7 and D30 Retention Comparison

SELECT
    experiment_group,
    COUNT(*) AS total_users,

    CAST(
        AVG(CAST(retained_d7 AS FLOAT)) * 100
        AS DECIMAL(5,2)
    ) AS d7_retention_percentage,

    CAST(
        AVG(CAST(retained_d30 AS FLOAT)) * 100
        AS DECIMAL(5,2)
    ) AS d30_retention_percentage

FROM dbo.experiment_outcomes_clean
WHERE outcome_window_complete = 1
GROUP BY experiment_group
ORDER BY experiment_group;


-- 4. Absolute Retention Difference
WITH retention_rates AS (
    SELECT
        experiment_group,
        AVG(CAST(retained_d7 AS FLOAT)) * 100
            AS d7_retention,
        AVG(CAST(retained_d30 AS FLOAT)) * 100
            AS d30_retention
    FROM dbo.experiment_outcomes_clean
    WHERE outcome_window_complete = 1
    GROUP BY experiment_group
)
SELECT
    MAX(CASE
        WHEN experiment_group = 'Control'
        THEN d7_retention
    END) AS control_d7,

    MAX(CASE
        WHEN experiment_group = 'Treatment'
        THEN d7_retention
    END) AS treatment_d7,

    MAX(CASE
        WHEN experiment_group = 'Treatment'
        THEN d7_retention
    END)
    -
    MAX(CASE
        WHEN experiment_group = 'Control'
        THEN d7_retention
    END) AS d7_absolute_difference,

    MAX(CASE
        WHEN experiment_group = 'Control'
        THEN d30_retention
    END) AS control_d30,

    MAX(CASE
        WHEN experiment_group = 'Treatment'
        THEN d30_retention
    END) AS treatment_d30,

    MAX(CASE
        WHEN experiment_group = 'Treatment'
        THEN d30_retention
    END)
    -
    MAX(CASE
        WHEN experiment_group = 'Control'
        THEN d30_retention
    END) AS d30_absolute_difference

FROM retention_rates;
