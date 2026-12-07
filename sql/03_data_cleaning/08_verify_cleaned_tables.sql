
--- Verify All Seven Cleaned Tables
USE ProductExperimentationAnalytics;
GO

SELECT 'users_clean' AS table_name, COUNT(*) AS total_rows
FROM dbo.users_clean

UNION ALL

SELECT 'product_events_clean', COUNT(*)
FROM dbo.product_events_clean

UNION ALL

SELECT 'experiment_assignments_clean', COUNT(*)
FROM dbo.experiment_assignments_clean

UNION ALL

SELECT 'experiment_outcomes_clean', COUNT(*)
FROM dbo.experiment_outcomes_clean

UNION ALL

SELECT 'subscriptions_clean', COUNT(*)
FROM dbo.subscriptions_clean

UNION ALL

SELECT 'sessions_clean', COUNT(*)
FROM dbo.sessions_clean

UNION ALL

SELECT 'feature_usage_clean', COUNT(*)
FROM dbo.feature_usage_clean;