
-- User Retention Analysis

-- Analyze overall D7 and D30 retention


-- 1. Overall D7 and D30 Retention

SELECT
    COUNT(*) AS total_users,

    SUM(CASE
        WHEN retained_d7 = 1 THEN 1
        ELSE 0
    END) AS d7_retained_users,

    SUM(CASE
        WHEN retained_d30 = 1 THEN 1
        ELSE 0
    END) AS d30_retained_users,

    CAST(
        AVG(CAST(retained_d7 AS FLOAT)) * 100
        AS DECIMAL(5,2)
    ) AS d7_retention_percentage,

    CAST(
        AVG(CAST(retained_d30 AS FLOAT)) * 100
        AS DECIMAL(5,2)
    ) AS d30_retention_percentage

FROM dbo.experiment_outcomes_clean
WHERE outcome_window_complete = 1;


-- Analyze D7 retention by experiment group
-- 2. D7 Retention by Experiment Group

SELECT
    experiment_group,
    COUNT(*) AS total_users,

    SUM(CASE
        WHEN retained_d7 = 1 THEN 1
        ELSE 0
    END) AS retained_users,

    CAST(
        AVG(CAST(retained_d7 AS FLOAT)) * 100
        AS DECIMAL(5,2)
    ) AS d7_retention_percentage

FROM dbo.experiment_outcomes_clean
WHERE outcome_window_complete = 1
GROUP BY experiment_group
ORDER BY experiment_group;


-- Analyze D30 retention by experiment group

-- 3. D30 Retention by Experiment Group

SELECT
    experiment_group,
    COUNT(*) AS total_users,

    SUM(CASE
        WHEN retained_d30 = 1 THEN 1
        ELSE 0
    END) AS retained_users,

    CAST(
        AVG(CAST(retained_d30 AS FLOAT)) * 100
        AS DECIMAL(5,2)
    ) AS d30_retention_percentage

FROM dbo.experiment_outcomes_clean
WHERE outcome_window_complete = 1
GROUP BY experiment_group
ORDER BY experiment_group;

-- Compare D7 and D30 retention
-- 4. D7 vs D30 Retention by Experiment Group

SELECT
    experiment_group,

    COUNT(*) AS total_users,

    CAST(
        AVG(CAST(retained_d7 AS FLOAT)) * 100
        AS DECIMAL(5,2)
    ) AS d7_retention,

    CAST(
        AVG(CAST(retained_d30 AS FLOAT)) * 100
        AS DECIMAL(5,2)
    ) AS d30_retention

FROM dbo.experiment_outcomes_clean
WHERE outcome_window_complete = 1
GROUP BY experiment_group
ORDER BY experiment_group;