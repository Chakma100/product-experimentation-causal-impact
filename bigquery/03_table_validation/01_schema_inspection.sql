
SELECT
    table_name,
    column_name,
    data_type,
    is_nullable,
    ordinal_position
FROM
    `product-experimentation-nabin.product_raw.INFORMATION_SCHEMA.COLUMNS`
ORDER BY
    table_name,
    ordinal_position;
