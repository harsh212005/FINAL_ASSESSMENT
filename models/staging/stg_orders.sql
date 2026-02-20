WITH source AS (
    SELECT * FROM {{ source('superstore_raw_source', 'superstore_raw') }}
)

SELECT DISTINCT
    order_id,
    order_date,
    ship_date,
    customer_id,
FROM source