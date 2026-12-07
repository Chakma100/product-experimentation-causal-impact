-- Retention Analysis by Device Type


-- 1. D7 Retention by Device Type

SELECT
    COALESCE(u.device_type, 'Unknown') AS device_type,

    COUNT(DISTINCT u.user_id) AS total_users,

    COUNT(DISTINCT CASE
        WHEN o.retained_d7 = 1 THEN u.user_id
    END) AS d7_retained_users,

    CAST(
        COUNT(DISTINCT CASE
            WHEN o.retained_d7 = 1 THEN u.user_id
        END) * 100.0 /
        NULLIF(COUNT(DISTINCT u.user_id), 0)
        AS DECIMAL(5,2)
    ) AS d7_retention_percentage

FROM dbo.users_clean u
INNER JOIN dbo.experiment_outcomes_clean o
    ON u.user_id = o.user_id

WHERE o.outcome_window_complete = 1

GROUP BY u.device_type
ORDER BY d7_retention_percentage DESC;


-- 2. D30 Retention by Device Type

SELECT
    COALESCE(u.device_type, 'Unknown') AS device_type,

    COUNT(DISTINCT u.user_id) AS total_users,

    COUNT(DISTINCT CASE
        WHEN o.retained_d30 = 1 THEN u.user_id
    END) AS d30_retained_users,

    CAST(
        COUNT(DISTINCT CASE
            WHEN o.retained_d30 = 1 THEN u.user_id
        END) * 100.0 /
        NULLIF(COUNT(DISTINCT u.user_id), 0)
        AS DECIMAL(5,2)
    ) AS d30_retention_percentage

FROM dbo.users_clean u
INNER JOIN dbo.experiment_outcomes_clean o
    ON u.user_id = o.user_id

WHERE o.outcome_window_complete = 1

GROUP BY u.device_type
ORDER BY d30_retention_percentage DESC;


-- 3. D7 vs D30 Retention Comparison

SELECT
    COALESCE(u.device_type, 'Unknown') AS device_type,

    COUNT(DISTINCT u.user_id) AS total_users,

    CAST(
        AVG(CAST(o.retained_d7 AS FLOAT)) * 100
        AS DECIMAL(5,2)
    ) AS d7_retention_percentage,

    CAST(
        AVG(CAST(o.retained_d30 AS FLOAT)) * 100
        AS DECIMAL(5,2)
    ) AS d30_retention_percentage

FROM dbo.users_clean u
INNER JOIN dbo.experiment_outcomes_clean o
    ON u.user_id = o.user_id

WHERE o.outcome_window_complete = 1

GROUP BY u.device_type
ORDER BY d7_retention_percentage DESC;
