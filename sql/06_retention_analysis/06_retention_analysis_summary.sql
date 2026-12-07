-- Retention Analysis Summary

USE ProductExperimentationAnalytics;
GO

-- 1. Overall D7 and D30 Retention
SELECT
    COUNT(*) AS Total_Users,

    SUM(CASE
        WHEN retained_d7 = 1 THEN 1
        ELSE 0
    END) AS D7_Retained_Users,

    CAST(
        100.0 * SUM(CASE WHEN retained_d7 = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS D7_Retention_Rate,

    SUM(CASE
        WHEN retained_d30 = 1 THEN 1
        ELSE 0
    END) AS D30_Retained_Users,

    CAST(
        100.0 * SUM(CASE WHEN retained_d30 = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS D30_Retention_Rate

FROM dbo.experiment_outcomes_clean
WHERE outcome_window_complete = 1;


-- 2. Retention by Acquisition Channel
SELECT
    u.acquisition_channel,
    COUNT(DISTINCT u.user_id) AS Total_Users,

    CAST(
        100.0 * AVG(CAST(o.retained_d7 AS FLOAT))
        AS DECIMAL(10,2)
    ) AS D7_Retention_Rate,

    CAST(
        100.0 * AVG(CAST(o.retained_d30 AS FLOAT))
        AS DECIMAL(10,2)
    ) AS D30_Retention_Rate

FROM dbo.users_clean u
INNER JOIN dbo.experiment_outcomes_clean o
    ON u.user_id = o.user_id

WHERE o.outcome_window_complete = 1

GROUP BY u.acquisition_channel
ORDER BY D7_Retention_Rate DESC;


-- 3. Retention by Device
SELECT
    u.device_type,
    COUNT(DISTINCT u.user_id) AS Total_Users,

    CAST(
        100.0 * AVG(CAST(o.retained_d7 AS FLOAT))
        AS DECIMAL(10,2)
    ) AS D7_Retention_Rate,

    CAST(
        100.0 * AVG(CAST(o.retained_d30 AS FLOAT))
        AS DECIMAL(10,2)
    ) AS D30_Retention_Rate

FROM dbo.users_clean u
INNER JOIN dbo.experiment_outcomes_clean o
    ON u.user_id = o.user_id

WHERE o.outcome_window_complete = 1

GROUP BY u.device_type
ORDER BY D7_Retention_Rate DESC;


-- 4. Retention by Experiment Group
SELECT
    experiment_group,
    COUNT(*) AS Total_Users,

    CAST(
        100.0 * AVG(CAST(retained_d7 AS FLOAT))
        AS DECIMAL(10,2)
    ) AS D7_Retention_Rate,

    CAST(
        100.0 * AVG(CAST(retained_d30 AS FLOAT))
        AS DECIMAL(10,2)
    ) AS D30_Retention_Rate

FROM dbo.experiment_outcomes_clean
WHERE outcome_window_complete = 1

GROUP BY experiment_group
ORDER BY experiment_group;


-- 5. Retention by Signup Cohort
SELECT
    FORMAT(u.signup_date, 'yyyy-MM') AS Signup_Cohort,
    COUNT(DISTINCT u.user_id) AS Total_Users,

    CAST(
        100.0 * AVG(CAST(o.retained_d7 AS FLOAT))
        AS DECIMAL(10,2)
    ) AS D7_Retention_Rate,

    CAST(
        100.0 * AVG(CAST(o.retained_d30 AS FLOAT))
        AS DECIMAL(10,2)
    ) AS D30_Retention_Rate

FROM dbo.users_clean u
INNER JOIN dbo.experiment_outcomes_clean o
    ON u.user_id = o.user_id

WHERE o.outcome_window_complete = 1

GROUP BY FORMAT(u.signup_date, 'yyyy-MM')
ORDER BY Signup_Cohort;
GO
