
-- Step : Clean Product Events Dataset


WITH cleaned_events AS
(
    SELECT
        LTRIM(RTRIM(event_id)) AS event_id,
        LTRIM(RTRIM(user_id)) AS user_id,
        LTRIM(RTRIM(event_name)) AS event_name,
        TRY_CONVERT(DATETIME2, event_timestamp) AS event_timestamp,
        LTRIM(RTRIM(platform)) AS platform,

        ROW_NUMBER() OVER (
            PARTITION BY LTRIM(RTRIM(event_id))
            ORDER BY event_timestamp
        ) AS row_num

    FROM dbo.product_events
)

SELECT
    event_id,
    user_id,
    event_name,
    event_timestamp,
    platform
INTO dbo.product_events_clean
FROM cleaned_events
WHERE row_num = 1
  AND event_id IS NOT NULL
  AND event_id <> ''
  AND user_id IS NOT NULL
  AND user_id <> ''
  AND event_name IS NOT NULL
  AND event_name <> ''
  AND event_timestamp IS NOT NULL;


-- Check Cleaned Data
SELECT TOP 10 *
FROM dbo.product_events_clean;

-- Check total records
SELECT COUNT(*) AS total_clean_events
FROM dbo.product_events_clean;

-- Check duplicate event IDs:
SELECT
    event_id,
    COUNT(*) AS duplicate_count
FROM dbo.product_events_clean
GROUP BY event_id
HAVING COUNT(*) > 1;