WITH source AS (
    SELECT * FROM {{ source('superstore_raw_source', 'superstore_raw') }}
)

SELECT
    order_id,
    sales,
    quantity,
    profit,
FROM source