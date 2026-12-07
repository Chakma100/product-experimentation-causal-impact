
-- Clean Feature Usage Dataset


WITH cleaned_feature_usage AS
(
    SELECT
        LTRIM(RTRIM(usage_id)) AS usage_id,
        LTRIM(RTRIM(user_id)) AS user_id,
        LTRIM(RTRIM(feature_name)) AS feature_name,
        TRY_CONVERT(DATE, usage_date) AS usage_date,
        TRY_CONVERT(INT, usage_count) AS usage_count,
        TRY_CONVERT(DECIMAL(10,2), session_duration_minutes)
            AS session_duration_minutes,
        LTRIM(RTRIM(platform)) AS platform,

        ROW_NUMBER() OVER (
            PARTITION BY LTRIM(RTRIM(usage_id))
            ORDER BY usage_date
        ) AS row_num

    FROM dbo.feature_usage
)

SELECT
    usage_id,
    user_id,
    feature_name,
    usage_date,
    usage_count,
    session_duration_minutes,
    platform
INTO dbo.feature_usage_clean
FROM cleaned_feature_usage
WHERE row_num = 1
  AND usage_id IS NOT NULL
  AND usage_id <> ''
  AND user_id IS NOT NULL
  AND user_id <> ''
  AND feature_name IS NOT NULL
  AND feature_name <> ''
  AND usage_date IS NOT NULL
  AND usage_count IS NOT NULL
  AND usage_count > 0
  AND session_duration_minutes IS NOT NULL
  AND session_duration_minutes >= 0;


-- Check Cleaned Data
SELECT TOP 10 *
FROM dbo.feature_usage_clean;

-- Check feature distribution:
SELECT
    feature_name,
    COUNT(*) AS total_records,
    SUM(usage_count) AS total_usage
FROM dbo.feature_usage_clean
GROUP BY feature_name
ORDER BY total_usage DESC;


-- Check duplicate usage IDs:
SELECT
    usage_id,
    COUNT(*) AS duplicate_count
FROM dbo.feature_usage_clean
GROUP BY usage_id
HAVING COUNT(*) > 1;