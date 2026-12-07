
SELECT 'users_raw' AS table_name, COUNT(*) AS total_rows
FROM `product-experimentation-nabin.product_raw.users_raw`

UNION ALL

SELECT 'product_events_raw', COUNT(*)
FROM `product-experimentation-nabin.product_raw.product_events_raw`

UNION ALL

SELECT 'experiment_assignments_raw', COUNT(*)
FROM `product-experimentation-nabin.product_raw.experiment_assignments_raw`

UNION ALL

SELECT 'experiment_outcomes_raw', COUNT(*)
FROM `product-experimentation-nabin.product_raw.experiment_outcomes_raw`

UNION ALL

SELECT 'subscriptions_raw', COUNT(*)
FROM `product-experimentation-nabin.product_raw.subscriptions_raw`

UNION ALL

SELECT 'sessions_raw', COUNT(*)
FROM `product-experimentation-nabin.product_raw.sessions_raw`

UNION ALL

SELECT 'feature_usage_raw', COUNT(*)
FROM `product-experimentation-nabin.product_raw.feature_usage_raw`;
