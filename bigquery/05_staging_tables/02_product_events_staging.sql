
CREATE OR REPLACE TABLE
`product-experimentation-nabin.product_staging.product_events_staging`
AS

SELECT
    TRIM(event_id) AS event_id,
    TRIM(user_id) AS user_id,
    TRIM(event_name) AS event_name,
    event_timestamp,
    TRIM(platform) AS platform

FROM
    `product-experimentation-nabin.product_raw.product_events_raw`

WHERE
    event_id IS NOT NULL
    AND TRIM(event_id) != ''
    AND user_id IS NOT NULL
    AND TRIM(user_id) != ''

QUALIFY
    ROW_NUMBER() OVER (
        PARTITION BY event_id
        ORDER BY event_timestamp
    ) = 1;
