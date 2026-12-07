-- Clean Experiment Assignments Dataset

WITH cleaned_assignments AS
(
    SELECT
        LTRIM(RTRIM(experiment_id)) AS experiment_id,
        LTRIM(RTRIM(user_id)) AS user_id,
        LTRIM(RTRIM(experiment_group)) AS experiment_group,
        TRY_CONVERT(DATETIME2, assignment_timestamp) AS assignment_timestamp,
        TRY_CONVERT(INT, is_eligible) AS is_eligible,

        ROW_NUMBER() OVER (
            PARTITION BY
                LTRIM(RTRIM(experiment_id)),
                LTRIM(RTRIM(user_id))
            ORDER BY assignment_timestamp
        ) AS row_num

    FROM dbo.experiment_assignments
)

SELECT
    experiment_id,
    user_id,
    experiment_group,
    assignment_timestamp,
    is_eligible
INTO dbo.experiment_assignments_clean
FROM cleaned_assignments
WHERE row_num = 1
  AND experiment_id IS NOT NULL
  AND experiment_id <> ''
  AND user_id IS NOT NULL
  AND user_id <> ''
  AND experiment_group IN ('Control', 'Treatment')
  AND assignment_timestamp IS NOT NULL
  AND is_eligible IN (0, 1);


--- Check Cleaned Data
SELECT TOP 10 *
FROM dbo.experiment_assignments_clean;


-- Check experiment groups:
SELECT
    experiment_group,
    COUNT(*) AS total_users
FROM dbo.experiment_assignments_clean
GROUP BY experiment_group;


-- Check duplicate assignments:
SELECT
    experiment_id,
    user_id,
    COUNT(*) AS duplicate_count
FROM dbo.experiment_assignments_clean
GROUP BY experiment_id, user_id
HAVING COUNT(*) > 1;