
CREATE OR REPLACE TABLE
`product-experimentation-nabin.product_staging.sessions_staging`
AS

SELECT
    TRIM(session_id) AS session_id,
    TRIM(user_id) AS user_id,
    session_start,
    session_end,
    session_duration_minutes,
    TRIM(platform) AS platform,
    events_count,
    session_date

FROM
    `product-experimentation-nabin.product_raw.sessions_raw`

WHERE
    session_id IS NOT NULL
    AND TRIM(session_id) != ''
    AND user_id IS NOT NULL
    AND TRIM(user_id) != ''
    AND session_duration_minutes >= 0
    AND events_count >= 0
    AND session_end >= session_start

QUALIFY
    ROW_NUMBER() OVER (
        PARTITION BY session_id
        ORDER BY session_start
    ) = 1;
