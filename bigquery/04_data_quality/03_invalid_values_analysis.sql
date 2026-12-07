
SELECT *
FROM `product-experimentation-nabin.product_raw.users_raw`
WHERE
    user_id IS NULL
    OR TRIM(user_id) = ''
    OR signup_date > CURRENT_DATE()
    OR TRIM(country) = ''
    OR TRIM(acquisition_channel) = ''
    OR TRIM(device_type) = '';

SELECT *
FROM `product-experimentation-nabin.product_raw.experiment_assignments_raw`
WHERE
    experiment_group NOT IN ('Control', 'Treatment')
    OR experiment_id != 'EXP001'
    OR is_eligible IS NULL;

SELECT *
FROM `product-experimentation-nabin.product_raw.subscriptions_raw`
WHERE
    monthly_price < 0
    OR plan_type NOT IN ('Free', 'Starter', 'Professional', 'Enterprise')
    OR subscription_status NOT IN ('Active', 'Cancelled', 'Expired')
    OR start_date > CURRENT_DATE();

SELECT *
FROM `product-experimentation-nabin.product_raw.sessions_raw`
WHERE
    session_duration_minutes < 0
    OR events_count < 0
    OR session_end < session_start;

SELECT *
FROM `product-experimentation-nabin.product_raw.feature_usage_raw`
WHERE
    usage_count <= 0
    OR session_duration_minutes < 0;
