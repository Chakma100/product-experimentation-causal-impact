
CREATE OR REPLACE TABLE
`product-experimentation-nabin.product_analytics.retention_analytics`
AS

SELECT
    experiment_group,

    COUNT(*) AS total_users,

    COUNTIF(retained_d7 = TRUE) AS d7_retained_users,

    SAFE_DIVIDE(
        COUNTIF(retained_d7 = TRUE),
        COUNT(*)
    ) AS d7_retention_rate,

    COUNTIF(retained_d30 = TRUE) AS d30_retained_users,

    SAFE_DIVIDE(
        COUNTIF(retained_d30 = TRUE),
        COUNT(*)
    ) AS d30_retention_rate

FROM
    `product-experimentation-nabin.product_staging.experiment_outcomes_staging`

GROUP BY
    experiment_group;
