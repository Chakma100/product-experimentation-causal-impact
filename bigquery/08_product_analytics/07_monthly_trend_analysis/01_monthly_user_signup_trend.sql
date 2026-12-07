
WITH monthly_signups AS (

    SELECT
        DATE_TRUNC(signup_date, MONTH) AS signup_month,
        COUNT(DISTINCT user_id) AS new_users

    FROM
    `product-experimentation-nabin.product_staging.users_staging`

    GROUP BY
        signup_month
),

signup_growth AS (

    SELECT
        signup_month,
        new_users,

        LAG(new_users) OVER (
            ORDER BY signup_month
        ) AS previous_month_users

    FROM monthly_signups
)

SELECT
    signup_month,
    new_users,
    previous_month_users,

    new_users - previous_month_users AS user_growth,

    ROUND(
        SAFE_DIVIDE(
            new_users - previous_month_users,
            previous_month_users
        ) * 100,
        2
    ) AS mom_growth_percentage

FROM signup_growth

ORDER BY signup_month;
