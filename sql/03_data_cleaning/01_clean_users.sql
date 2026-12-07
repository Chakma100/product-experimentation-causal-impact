
-- Step 1: Clean Users Dataset

-- Clean users data
WITH cleaned_users AS
(
    SELECT
        LTRIM(RTRIM(user_id)) AS user_id,
        TRY_CONVERT(DATE, signup_date) AS signup_date,
        LTRIM(RTRIM(country)) AS country,
        LTRIM(RTRIM(acquisition_channel)) AS acquisition_channel,
        LTRIM(RTRIM(device_type)) AS device_type,
        LTRIM(RTRIM(company_size)) AS company_size,
        LTRIM(RTRIM(industry)) AS industry,

        ROW_NUMBER() OVER (
            PARTITION BY LTRIM(RTRIM(user_id))
            ORDER BY user_id
        ) AS row_num

    FROM dbo.users
)

SELECT
    user_id,
    signup_date,
    country,
    acquisition_channel,
    device_type,
    company_size,
    industry
INTO dbo.users_clean
FROM cleaned_users
WHERE row_num = 1
  AND user_id IS NOT NULL
  AND user_id <> ''
  AND signup_date IS NOT NULL;


-- Check the Cleaned Data
SELECT TOP 10 *
FROM dbo.users_clean;

-- Check the total records:
SELECT COUNT(*) AS total_clean_users
FROM dbo.users_clean;

-- Verify
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT user_id) AS unique_users
FROM dbo.users_clean;