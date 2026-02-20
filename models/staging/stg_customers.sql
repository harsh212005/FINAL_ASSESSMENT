WITH source AS (
    SELECT * FROM {{ source('superstore_raw_source', 'superstore_raw') }}
)

SELECT
    customer_id,
    segment,
    country,
    region,
FROM source