--- Clean Experiment Outcomes Dataset



USE ProductExperimentationAnalytics;
GO

-- Remove the old empty clean table
DROP TABLE IF EXISTS dbo.experiment_outcomes_clean;
GO

-- Clean experiment outcomes
WITH cleaned_data AS (
    SELECT
        LTRIM(RTRIM(experiment_id)) AS experiment_id,
        LTRIM(RTRIM(user_id)) AS user_id,
        LTRIM(RTRIM(experiment_group)) AS experiment_group,

        TRY_CONVERT(BIT, is_activated_7d) AS is_activated_7d,
        TRY_CONVERT(BIT, onboarding_completed) AS onboarding_completed,
        TRY_CONVERT(BIT, feature_adopted_7d) AS feature_adopted_7d,
        TRY_CONVERT(BIT, engaged_7d) AS engaged_7d,
        TRY_CONVERT(BIT, retained_d7) AS retained_d7,
        TRY_CONVERT(BIT, retained_d30) AS retained_d30,

        TRY_CONVERT(DATE, outcome_date) AS outcome_date,

        TRY_CONVERT(
            BIT,
            LTRIM(RTRIM(outcome_window_complete))
        ) AS outcome_window_complete,

        ROW_NUMBER() OVER (
            PARTITION BY experiment_id, user_id
            ORDER BY outcome_date DESC
        ) AS row_num

    FROM dbo.experiment_outcomes
)

SELECT
    experiment_id,
    user_id,
    experiment_group,
    is_activated_7d,
    onboarding_completed,
    feature_adopted_7d,
    engaged_7d,
    retained_d7,
    retained_d30,
    outcome_date,
    outcome_window_complete
INTO dbo.experiment_outcomes_clean
FROM cleaned_data
WHERE row_num = 1
  AND experiment_id IS NOT NULL
  AND user_id IS NOT NULL;
GO


-- Verify the clean table
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT user_id) AS unique_users,
    SUM(CASE WHEN retained_d7 = 1 THEN 1 ELSE 0 END)
        AS d7_retained_users,
    SUM(CASE WHEN retained_d30 = 1 THEN 1 ELSE 0 END)
        AS d30_retained_users
FROM dbo.experiment_outcomes_clean;


