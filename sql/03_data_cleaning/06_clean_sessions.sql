-- Clean Sessions Dataset

WITH cleaned_sessions AS
(
    SELECT
        LTRIM(RTRIM(session_id)) AS session_id,
        LTRIM(RTRIM(user_id)) AS user_id,
        TRY_CONVERT(DATETIME2, session_start) AS session_start,
        TRY_CONVERT(DATETIME2, session_end) AS session_end,
        TRY_CONVERT(DECIMAL(10,2), session_duration_minutes)
            AS session_duration_minutes,
        LTRIM(RTRIM(platform)) AS platform,
        TRY_CONVERT(INT, events_count) AS events_count,
        TRY_CONVERT(DATE, session_date) AS session_date,

        ROW_NUMBER() OVER (
            PARTITION BY LTRIM(RTRIM(session_id))
            ORDER BY session_start
        ) AS row_num

    FROM dbo.sessions
)

SELECT
    session_id,
    user_id,
    session_start,
    session_end,
    session_duration_minutes,
    platform,
    events_count,
    session_date
INTO dbo.sessions_clean
FROM cleaned_sessions
WHERE row_num = 1
  AND session_id IS NOT NULL
  AND session_id <> ''
  AND user_id IS NOT NULL
  AND user_id <> ''
  AND session_start IS NOT NULL
  AND session_end IS NOT NULL
  AND session_end >= session_start
  AND session_duration_minutes IS NOT NULL
  AND session_duration_minutes >= 0
  AND events_count IS NOT NULL
  AND events_count >= 0
  AND session_date IS NOT NULL;


-- Check Cleaned Data
SELECT TOP 10 *
FROM dbo.sessions_clean;

-- Check total sessions:
SELECT COUNT(*) AS total_clean_sessions
FROM dbo.sessions_clean;

-- Check platform distribution:
SELECT
    platform,
    COUNT(*) AS total_sessions
FROM dbo.sessions_clean
GROUP BY platform;