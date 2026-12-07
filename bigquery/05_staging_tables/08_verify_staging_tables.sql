
SELECT 'users_staging' AS table_name, COUNT(*) AS total_rows
FROM `product-experimentation-nabin.product_staging.users_staging`

UNION ALL

SELECT 'product_events_staging', COUNT(*)
FROM `product-experimentation-nabin.product_staging.product_events_staging`

UNION ALL

SELECT 'experiment_assignments_staging', COUNT(*)
FROM `product-experimentation-nabin.product_staging.experiment_assignments_staging`

UNION ALL

SELECT 'experiment_outcomes_staging', COUNT(*)
FROM `product-experimentation-nabin.product_staging.experiment_outcomes_staging`

UNION ALL

SELECT 'subscriptions_staging', COUNT(*)
FROM `product-experimentation-nabin.product_staging.subscriptions_staging`

UNION ALL

SELECT 'sessions_staging', COUNT(*)
FROM `product-experimentation-nabin.product_staging.sessions_staging`

UNION ALL

SELECT 'feature_usage_staging', COUNT(*)
FROM `product-experimentation-nabin.product_staging.feature_usage_staging`;
