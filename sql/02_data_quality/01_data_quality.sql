-- Check Row Counts

SELECT 'users' AS table_name, COUNT(*) AS total_rows
FROM dbo.users

UNION ALL

SELECT 'product_events', COUNT(*)
FROM dbo.product_events

UNION ALL

SELECT 'experiment_assignments', COUNT(*)
FROM dbo.experiment_assignments

UNION ALL

SELECT 'experiment_outcomes', COUNT(*)
FROM dbo.experiment_outcomes

UNION ALL

SELECT 'subscriptions', COUNT(*)
FROM dbo.subscriptions

UNION ALL

SELECT 'sessions', COUNT(*)
FROM dbo.sessions

UNION ALL

SELECT 'feature_usage', COUNT(*)
FROM dbo.feature_usage;

-- Check Missing Values

-- 1. Users
SELECT
    'users' AS table_name,
    SUM(CASE WHEN user_id IS NULL THEN 1 ELSE 0 END) AS missing_user_id,
    SUM(CASE WHEN signup_date IS NULL THEN 1 ELSE 0 END) AS missing_signup_date,
    SUM(CASE WHEN country IS NULL THEN 1 ELSE 0 END) AS missing_country
FROM dbo.users;

-- 2. Product Events
SELECT
    'product_events' AS table_name,
    SUM(CASE WHEN event_id IS NULL THEN 1 ELSE 0 END) AS missing_event_id,
    SUM(CASE WHEN user_id IS NULL THEN 1 ELSE 0 END) AS missing_user_id,
    SUM(CASE WHEN event_name IS NULL THEN 1 ELSE 0 END) AS missing_event_name
FROM dbo.product_events;

-- 3. Experiment Assignments
SELECT
    'experiment_assignments' AS table_name,
    SUM(CASE WHEN experiment_id IS NULL THEN 1 ELSE 0 END) AS missing_experiment_id,
    SUM(CASE WHEN user_id IS NULL THEN 1 ELSE 0 END) AS missing_user_id,
    SUM(CASE WHEN experiment_group IS NULL THEN 1 ELSE 0 END) AS missing_group
FROM dbo.experiment_assignments;

-- 4. Experiment Outcomes
SELECT
    'experiment_outcomes' AS table_name,
    SUM(CASE WHEN user_id IS NULL THEN 1 ELSE 0 END) AS missing_user_id,
    SUM(CASE WHEN is_activated_7d IS NULL THEN 1 ELSE 0 END) AS missing_activation,
    SUM(CASE WHEN retained_d7 IS NULL THEN 1 ELSE 0 END) AS missing_d7_retention
FROM dbo.experiment_outcomes;

-- 5. Subscriptions
SELECT
    'subscriptions' AS table_name,
    SUM(CASE WHEN subscription_id IS NULL THEN 1 ELSE 0 END) AS missing_subscription_id,
    SUM(CASE WHEN user_id IS NULL THEN 1 ELSE 0 END) AS missing_user_id,
    SUM(CASE WHEN plan_type IS NULL THEN 1 ELSE 0 END) AS missing_plan
FROM dbo.subscriptions;

-- 6. Sessions
SELECT
    'sessions' AS table_name,
    SUM(CASE WHEN session_id IS NULL THEN 1 ELSE 0 END) AS missing_session_id,
    SUM(CASE WHEN user_id IS NULL THEN 1 ELSE 0 END) AS missing_user_id,
    SUM(CASE WHEN session_start IS NULL THEN 1 ELSE 0 END) AS missing_session_start
FROM dbo.sessions;

-- 7. Feature Usage
SELECT
    'feature_usage' AS table_name,
    SUM(CASE WHEN usage_id IS NULL THEN 1 ELSE 0 END) AS missing_usage_id,
    SUM(CASE WHEN user_id IS NULL THEN 1 ELSE 0 END) AS missing_user_id,
    SUM(CASE WHEN feature_name IS NULL THEN 1 ELSE 0 END) AS missing_feature_name
FROM dbo.feature_usage;


-- Duplicate Records Analysis

-- 1. Users
SELECT user_id, COUNT(*) AS duplicate_count
FROM dbo.users
GROUP BY user_id
HAVING COUNT(*) > 1;

-- 2. Product Events
SELECT event_id, COUNT(*) AS duplicate_count
FROM dbo.product_events
GROUP BY event_id
HAVING COUNT(*) > 1;

-- 3. Experiment Assignments
SELECT experiment_id, user_id, COUNT(*) AS duplicate_count
FROM dbo.experiment_assignments
GROUP BY experiment_id, user_id
HAVING COUNT(*) > 1;

-- 4. Experiment Outcomes
SELECT experiment_id, user_id, COUNT(*) AS duplicate_count
FROM dbo.experiment_outcomes
GROUP BY experiment_id, user_id
HAVING COUNT(*) > 1;

-- 5. Subscriptions
SELECT subscription_id, COUNT(*) AS duplicate_count
FROM dbo.subscriptions
GROUP BY subscription_id
HAVING COUNT(*) > 1;

-- 6. Sessions
SELECT session_id, COUNT(*) AS duplicate_count
FROM dbo.sessions
GROUP BY session_id
HAVING COUNT(*) > 1;

-- 7. Feature Usage
SELECT usage_id, COUNT(*) AS duplicate_count
FROM dbo.feature_usage
GROUP BY usage_id
HAVING COUNT(*) > 1;


-- Data Type Validation

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
  AND TABLE_NAME IN (
      'users',
      'product_events',
      'experiment_assignments',
      'experiment_outcomes',
      'subscriptions',
      'sessions',
      'feature_usage'
  )
ORDER BY TABLE_NAME, ORDINAL_POSITION;


-- Invalid Values Analysis


-- 1. Invalid user IDs
SELECT *
FROM dbo.users
WHERE user_id IS NULL
   OR LTRIM(RTRIM(user_id)) = '';

-- 2. Invalid signup dates
SELECT *
FROM dbo.users
WHERE signup_date IS NULL
   OR TRY_CONVERT(DATE, signup_date) IS NULL;

-- 3. Invalid experiment groups
SELECT *
FROM dbo.experiment_assignments
WHERE experiment_group NOT IN ('Control', 'Treatment')
   OR experiment_group IS NULL;

-- 4. Invalid activation values
SELECT *
FROM dbo.experiment_outcomes
WHERE TRY_CONVERT(INT, is_activated_7d) NOT IN (0, 1)
   OR is_activated_7d IS NULL;

-- 5. Invalid subscription prices
SELECT *
FROM dbo.subscriptions
WHERE TRY_CONVERT(DECIMAL(10,2), monthly_price) IS NULL
   OR TRY_CONVERT(DECIMAL(10,2), monthly_price) < 0;

-- 6. Invalid session duration
SELECT *
FROM dbo.sessions
WHERE TRY_CONVERT(DECIMAL(10,2), session_duration_minutes) IS NULL
   OR TRY_CONVERT(DECIMAL(10,2), session_duration_minutes) < 0;

-- 7. Invalid feature usage counts
SELECT *
FROM dbo.feature_usage
WHERE TRY_CONVERT(INT, usage_count) IS NULL
   OR TRY_CONVERT(INT, usage_count) <= 0;


-- Data Quality Summary Report

SELECT 'users' AS table_name, COUNT(*) AS total_records
FROM dbo.users

UNION ALL

SELECT 'product_events', COUNT(*)
FROM dbo.product_events

UNION ALL

SELECT 'experiment_assignments', COUNT(*)
FROM dbo.experiment_assignments

UNION ALL

SELECT 'experiment_outcomes', COUNT(*)
FROM dbo.experiment_outcomes

UNION ALL

SELECT 'subscriptions', COUNT(*)
FROM dbo.subscriptions

UNION ALL

SELECT 'sessions', COUNT(*)
FROM dbo.sessions

UNION ALL

SELECT 'feature_usage', COUNT(*)
FROM dbo.feature_usage;


