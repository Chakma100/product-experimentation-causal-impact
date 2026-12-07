
-- Clean Subscriptions Dataset

WITH cleaned_subscriptions AS
(
    SELECT
        LTRIM(RTRIM(subscription_id)) AS subscription_id,
        LTRIM(RTRIM(user_id)) AS user_id,
        LTRIM(RTRIM(plan_type)) AS plan_type,
        LTRIM(RTRIM(subscription_status)) AS subscription_status,
        TRY_CONVERT(DATE, start_date) AS start_date,
        TRY_CONVERT(DATE, end_date) AS end_date,
        TRY_CONVERT(DECIMAL(10,2), monthly_price) AS monthly_price,

        ROW_NUMBER() OVER (
            PARTITION BY LTRIM(RTRIM(subscription_id))
            ORDER BY start_date
        ) AS row_num

    FROM dbo.subscriptions
)

SELECT
    subscription_id,
    user_id,
    plan_type,
    subscription_status,
    start_date,
    end_date,
    monthly_price
INTO dbo.subscriptions_clean
FROM cleaned_subscriptions
WHERE row_num = 1
  AND subscription_id IS NOT NULL
  AND subscription_id <> ''
  AND user_id IS NOT NULL
  AND user_id <> ''
  AND plan_type IN ('Free', 'Starter', 'Professional', 'Enterprise')
  AND subscription_status IN ('Active', 'Cancelled', 'Expired')
  AND start_date IS NOT NULL
  AND monthly_price IS NOT NULL
  AND monthly_price >= 0;


-- Check Cleaned Data

SELECT TOP 10 *
FROM dbo.subscriptions_clean;


-- Check subscription plans
SELECT
    plan_type,
    COUNT(*) AS total_subscriptions
FROM dbo.subscriptions_clean
GROUP BY plan_type;

-- Check subscription status:
SELECT
    subscription_status,
    COUNT(*) AS total_subscriptions
FROM dbo.subscriptions_clean
GROUP BY subscription_status;

--