
-- Users
SELECT
    user_id,
    COUNT(*) AS duplicate_count
FROM `product-experimentation-nabin.product_raw.users_raw`
GROUP BY user_id
HAVING COUNT(*) > 1;

-- Product Events
SELECT
    event_id,
    COUNT(*) AS duplicate_count
FROM `product-experimentation-nabin.product_raw.product_events_raw`
GROUP BY event_id
HAVING COUNT(*) > 1;

-- Experiment Assignments
SELECT
    experiment_id,
    user_id,
    COUNT(*) AS duplicate_count
FROM `product-experimentation-nabin.product_raw.experiment_assignments_raw`
GROUP BY experiment_id, user_id
HAVING COUNT(*) > 1;

-- Experiment Outcomes
SELECT
    experiment_id,
    user_id,
    COUNT(*) AS duplicate_count
FROM `product-experimentation-nabin.product_raw.experiment_outcomes_raw`
GROUP BY experiment_id, user_id
HAVING COUNT(*) > 1;

-- Subscriptions
SELECT
    subscription_id,
    COUNT(*) AS duplicate_count
FROM `product-experimentation-nabin.product_raw.subscriptions_raw`
GROUP BY subscription_id
HAVING COUNT(*) > 1;

-- Sessions
SELECT
    session_id,
    COUNT(*) AS duplicate_count
FROM `product-experimentation-nabin.product_raw.sessions_raw`
GROUP BY session_id
HAVING COUNT(*) > 1;

-- Feature Usage
SELECT
    usage_id,
    COUNT(*) AS duplicate_count
FROM `product-experimentation-nabin.product_raw.feature_usage_raw`
GROUP BY usage_id
HAVING COUNT(*) > 1;
