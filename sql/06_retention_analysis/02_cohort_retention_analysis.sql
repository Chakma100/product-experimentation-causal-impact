-- Cohort Retention Analysis


-- 1. Cohort Size by Signup Month

SELECT
    YEAR(u.signup_date) AS signup_year,
    MONTH(u.signup_date) AS signup_month,
    COUNT(DISTINCT u.user_id) AS cohort_users
FROM dbo.users_clean u
GROUP BY
    YEAR(u.signup_date),
    MONTH(u.signup_date)
ORDER BY
    signup_year,
    signup_month;


-- 2. D7 Retention by Signup Cohort

SELECT
    YEAR(u.signup_date) AS signup_year,
    MONTH(u.signup_date) AS signup_month,
    COUNT(DISTINCT u.user_id) AS cohort_users,

    SUM(CASE
        WHEN o.retained_d7 = 1 THEN 1
        ELSE 0
    END) AS d7_retained_users,

    CAST(
        AVG(CAST(o.retained_d7 AS FLOAT)) * 100
        AS DECIMAL(5,2)
    ) AS d7_retention_percentage

FROM dbo.users_clean u
INNER JOIN dbo.experiment_outcomes_clean o
    ON u.user_id = o.user_id

WHERE o.outcome_window_complete = 1
  AND o.retained_d7 IS NOT NULL

GROUP BY
    YEAR(u.signup_date),
    MONTH(u.signup_date)
ORDER BY
    signup_year,
    signup_month;


-- 3. D30 Retention by Signup Cohort

SELECT
    YEAR(u.signup_date) AS signup_year,
    MONTH(u.signup_date) AS signup_month,
    COUNT(DISTINCT u.user_id) AS cohort_users,

    SUM(CASE
        WHEN o.retained_d30 = 1 THEN 1
        ELSE 0
    END) AS d30_retained_users,

    CAST(
        AVG(CAST(o.retained_d30 AS FLOAT)) * 100
        AS DECIMAL(5,2)
    ) AS d30_retention_percentage

FROM dbo.users_clean u
INNER JOIN dbo.experiment_outcomes_clean o
    ON u.user_id = o.user_id

WHERE o.outcome_window_complete = 1
  AND o.retained_d30 IS NOT NULL

GROUP BY
    YEAR(u.signup_date),
    MONTH(u.signup_date)
ORDER BY
    signup_year,
    signup_month



