
-- Product Events
SELECT
    COUNT(*) AS total_records,
    COUNTIF(event_id IS NULL) AS missing_event_id,
    COUNTIF(user_id IS NULL) AS missing_user_id,
    COUNTIF(event_name IS NULL) AS missing_event_name,
    COUNTIF(event_timestamp IS NULL) AS missing_event_timestamp,
    COUNTIF(platform IS NULL) AS missing_platform
FROM `product-experimentation-nabin.product_raw.product_events_raw`;

-- Experiment Assignments
SELECT
    COUNT(*) AS total_records,
    COUNTIF(experiment_id IS NULL) AS missing_experiment_id,
    COUNTIF(user_id IS NULL) AS missing_user_id,
    COUNTIF(experiment_group IS NULL) AS missing_experiment_group,
    COUNTIF(assignment_timestamp IS NULL) AS missing_assignment_timestamp,
    COUNTIF(is_eligible IS NULL) AS missing_is_eligible
FROM `product-experimentation-nabin.product_raw.experiment_assignments_raw`;

-- Experiment Outcomes
SELECT
    COUNT(*) AS total_records,
    COUNTIF(experiment_id IS NULL) AS missing_experiment_id,
    COUNTIF(user_id IS NULL) AS missing_user_id,
    COUNTIF(experiment_group IS NULL) AS missing_experiment_group,
    COUNTIF(is_activated_7d IS NULL) AS missing_activation,
    COUNTIF(onboarding_completed IS NULL) AS missing_onboarding,
    COUNTIF(feature_adopted_7d IS NULL) AS missing_feature_adoption,
    COUNTIF(engaged_7d IS NULL) AS missing_engagement,
    COUNTIF(retained_d7 IS NULL) AS missing_d7,
    COUNTIF(retained_d30 IS NULL) AS missing_d30,
    COUNTIF(outcome_date IS NULL) AS missing_outcome_date,
    COUNTIF(outcome_window_complete IS NULL) AS missing_window_status
FROM `product-experimentation-nabin.product_raw.experiment_outcomes_raw`;

-- Subscriptions
SELECT
    COUNT(*) AS total_records,
    COUNTIF(subscription_id IS NULL) AS missing_subscription_id,
    COUNTIF(user_id IS NULL) AS missing_user_id,
    COUNTIF(plan_type IS NULL) AS missing_plan_type,
    COUNTIF(subscription_status IS NULL) AS missing_status,
    COUNTIF(start_date IS NULL) AS missing_start_date,
    COUNTIF(end_date IS NULL) AS missing_end_date,
    COUNTIF(monthly_price IS NULL) AS missing_monthly_price
FROM `product-experimentation-nabin.product_raw.subscriptions_raw`;

-- Sessions
SELECT
    COUNT(*) AS total_records,
    COUNTIF(session_id IS NULL) AS missing_session_id,
    COUNTIF(user_id IS NULL) AS missing_user_id,
    COUNTIF(session_start IS NULL) AS missing_session_start,
    COUNTIF(session_end IS NULL) AS missing_session_end,
    COUNTIF(session_duration_minutes IS NULL) AS missing_duration,
    COUNTIF(platform IS NULL) AS missing_platform,
    COUNTIF(events_count IS NULL) AS missing_events_count,
    COUNTIF(session_date IS NULL) AS missing_session_date
FROM `product-experimentation-nabin.product_raw.sessions_raw`;

-- Feature Usage
SELECT
    COUNT(*) AS total_records,
    COUNTIF(usage_id IS NULL) AS missing_usage_id,
    COUNTIF(user_id IS NULL) AS missing_user_id,
    COUNTIF(feature_name IS NULL) AS missing_feature_name,
    COUNTIF(usage_date IS NULL) AS missing_usage_date,
    COUNTIF(usage_count IS NULL) AS missing_usage_count,
    COUNTIF(session_duration_minutes IS NULL) AS missing_duration,
    COUNTIF(platform IS NULL) AS missing_platform
FROM `product-experimentation-nabin.product_raw.feature_usage_raw`;
